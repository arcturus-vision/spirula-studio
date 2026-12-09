"""Native transport checks; driver simulates GUI progress without a GPU."""
import hashlib
import json
import io
from pathlib import Path
import socket
import subprocess
import sys
import tempfile
import time
import urllib.request
import urllib.error
import uuid
import zipfile

with tempfile.TemporaryDirectory() as temp:
    root = Path(temp)
    model = root / 'model'
    model.mkdir()
    (model / 'splat.ply').write_bytes(b'ply\nformat binary_little_endian 1.0\nelement vertex 1\nend_header\n' + bytes(64))
    (model / 'splat.xrSceneTransform.json').write_text(json.dumps({'transform': [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]}))
    with socket.socket() as sock:
        sock.bind(('127.0.0.1', 0))
        port = sock.getsockname()[1]
    queue = root / 'queue'
    queue.mkdir()
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.bind(('127.0.0.1', 0))
        discovery_port = sock.getsockname()[1]
    driver = None
    def start():
        global driver
        driver = subprocess.Popen([sys.argv[1], str(queue), str(port), str(discovery_port), str(model)], stdout=subprocess.PIPE, text=True)
        assert driver.stdout.readline().strip() == 'ready'
    def stop():
        (queue / 'stop').touch()
        driver.wait(timeout=10)
        assert driver.returncode == 0
        (queue / 'stop').unlink()
    def request(path, method='GET', body=None, headers=None):
        if isinstance(body, dict): body = json.dumps(body).encode()
        req = urllib.request.Request(f'http://127.0.0.1:{port}{path}', data=body, method=method, headers={"X-Arcturus-Protocol":"1", **(headers or {})})
        with urllib.request.urlopen(req, timeout=10) as response:
            data = response.read()
            return json.loads(data) if response.headers.get_content_type() == 'application/json' else data
    def rejected(path, method, body=None, headers=None):
        try: request(path, method, body, headers)
        except urllib.error.HTTPError: return
        raise AssertionError('request accepted: ' + path)
    def wait(ident, state):
        for _ in range(250):
            job = request('/v1/jobs/' + ident)
            if job['state'] == state: return job
            time.sleep(.02)
        raise AssertionError(job)
    payload = b'test capture bytes'
    def create(mode):
        for _ in range(100):
            if not request('/v1/worker')['busy']: break
            time.sleep(.02)
        ident = uuid.uuid4().hex
        value = {'schema':'arcturus-desktop-job/v1', 'id':ident, 'title':'Workshop / take 2',
                 'capture':{'bytes':len(payload),'sha256':hashlib.sha256(payload).hexdigest()},
                 'options':{'iterations':3,'maxFrames':12,'fps':0,'mode':mode}}
        request('/v1/jobs','POST',value)
        return ident, value
    try:
        start()
        nonce = uuid.uuid4().hex
        with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
            sock.settimeout(2)
            sock.sendto(json.dumps({'schema':'arcturus-worker-discovery/v2','nonce':nonce}).encode(),('127.0.0.1',discovery_port))
            reply = json.loads(sock.recv(2048))
            assert reply['nonce'] == nonce and reply['gui'] and reply['port'] == port
            assert reply['protocolVersion'] == 1
            identity = reply['id']
        worker = request('/v1/worker')
        assert worker['id'] == identity and worker['protocolVersion'] == 1
        for version in (None, '', '0', '2', '1.0', 'bogus'):
            for path, method in [('/v1/frames', 'POST'), ('/v1/jobs', 'POST'),
                                 ('/v1/jobs/' + 'a' * 32 + '/capture?offset=0', 'PUT'),
                                 ('/v1/jobs/' + 'a' * 32 + '/result', 'GET'),
                                 ('/v1/jobs/' + 'a' * 32 + '/ack', 'POST')]:
                headers = {} if version is None else {'X-Arcturus-Protocol': version}
                req = urllib.request.Request(f'http://127.0.0.1:{port}{path}', method=method, headers=headers)
                try:
                    urllib.request.urlopen(req, timeout=3)
                    raise AssertionError('incompatible client accepted')
                except urllib.error.HTTPError as error:
                    assert error.code == 409
                    failure = json.loads(error.read())
                    assert failure['protocolVersion'] == 1
                    assert failure['error']['code'] == 'protocol_mismatch'
        assert not list(queue.glob('*/job.json')), 'version rejection created a job'

        corrupt, _ = create('review')
        corrupt_route = '/v1/jobs/' + corrupt
        request(corrupt_route+'/capture?offset=0', 'PUT', b'x' * len(payload))
        request(corrupt_route+'/cancel', 'POST')
        rejected(corrupt_route+'/retry', 'POST')
        assert request(corrupt_route)['state'] == 'failed'

        ident, value = create('review')
        route = '/v1/jobs/' + ident
        assert request('/v1/worker')['busy']
        rejected('/v1/jobs', 'POST', dict(value, id=uuid.uuid4().hex))
        request(route+'/capture?offset=0','PUT',payload[:5])
        request(route+'/cancel','POST')
        stop(); start()
        resumed = request(route+'/retry','POST')
        assert resumed['state'] == 'receiving' and resumed['uploadedBytes'] == 5
        rejected(route+'/submit','POST')
        assert request(route)['uploadedBytes'] == 5
        rejected(route+'/capture?offset=0','PUT',payload)
        request(route+'/capture?offset=5','PUT',payload[5:])
        rejected(route+'/submit','POST',headers={'Origin':'https://example.com'})
        request(route+'/submit','POST')
        assert wait(ident,'queued')['queuePosition'] == 1
        rejected('/v1/jobs', 'POST', dict(value, id=uuid.uuid4().hex))
        (queue/('open-'+ident)).touch()
        wait(ident,'processing')
        time.sleep(.1)
        view = request(route)
        assert view['stage'] == 'awaiting_review' and 'estimatedTrainingSeconds' not in view
        stop(); start()
        assert request(route)['state'] == 'failed'
        request(route+'/retry','POST')
        wait(ident,'processing')
        request(route+'/cancel','POST')
        wait(ident,'cancelled')
        cancelled_route = route
        ident, value = create('automatic')
        route = '/v1/jobs/'+ident
        request(route+'/capture?offset=0','PUT',payload)
        request(route+'/submit','POST')
        wait(ident,'processing'); time.sleep(.1)
        assert request(route)['estimatedTrainingSeconds'] == 13
        busy_request = dict(value, id=uuid.uuid4().hex)
        rejected('/v1/jobs', 'POST', busy_request)
        assert not (queue/busy_request['id']).exists()
        assert request('/v1/jobs', 'POST', value)['id'] == ident
        (queue/'matching').touch()
        time.sleep(.1)
        matching = request(route)
        assert matching['stageDetail'] == 'Selecting image pairs'
        assert matching['progress'] == .25 and 'estimatedTrainingSeconds' not in matching
        (queue/'matching').unlink()
        time.sleep(.1)
        assert 'stageDetail' not in request(route)
        (queue/'finish').touch()
        result = wait(ident,'completed')['result']
        bundle = request(route+'/result')
        assert len(bundle) == result['bytes'] and hashlib.sha256(bundle).hexdigest() == result['sha256']
        assert request(route+'/result', headers={'Range':'bytes=19-'}) == bundle[19:]
        assert request(route+'/result', headers={'Range':'bytes=3-18'}) == bundle[3:19]
        for range_value in ('bytes=999999-', 'bytes=-1', 'bytes=5-2', 'bytes=0-1,3-4', 'bytes=invalid-'):
            rejected(route+'/result', 'GET', headers={'Range':range_value})
        with zipfile.ZipFile(io.BytesIO(bundle)) as z:
            manifest = json.loads(z.read('manifest.json'))
            assert manifest['entry'] == 'Workshop _ take 2.ply'
            assert set(z.namelist()) == {'manifest.json', manifest['entry'], 'Workshop _ take 2.xrSceneTransform.json'}
            assert z.read(manifest['entry']) == (model/'splat.ply').read_bytes()
            assert z.read('Workshop _ take 2.xrSceneTransform.json') == (model/'splat.xrSceneTransform.json').read_bytes()
            for item in manifest['levels']:
                content = z.read(item['file'])
                assert len(content) == item['bytes'] and hashlib.sha256(content).hexdigest() == item['sha256']
        request(route+'/ack','POST')
        assert request(route)['state'] == 'delivered'
        invalid = dict(value, id=uuid.uuid4().hex, options=dict(value['options'], iterations=3.5))
        rejected('/v1/jobs','POST',invalid)
        manual, _ = create('review')
        route = '/v1/jobs/' + manual
        request(route+'/capture?offset=0','PUT',payload)
        request(route+'/submit','POST')
        wait(manual,'queued')
        (queue/('open-'+manual)).touch()
        wait(manual,'awaiting_send')
        rejected(route+'/result','GET')
        stop(); start()
        assert request(route)['state'] == 'awaiting_send'
        rejected(route+'/result','GET')
        (queue/'send').touch()
        wait(manual,'completed')
        assert request(route+'/result')
        request(route+'/ack','POST')
        (queue/'send').unlink()
        frame = {'id':uuid.uuid4().hex, 'name':'Test Frame'}
        assert request('/v1/frames', 'POST', frame)['deliveries'] == []
        rejected('/v1/frames', 'POST', {'id':'../escape', 'name':'Invalid'})
        (queue/'not-home').touch()
        time.sleep(.1)
        assert request('/v1/worker')['homeRequired']
        rejected('/v1/jobs', 'POST', dict(value, id=uuid.uuid4().hex))
        rejected(cancelled_route+'/retry', 'POST')
        (queue/'not-home').unlink()
        queued, _ = create('automatic')
        request('/v1/jobs/'+queued+'/capture?offset=0','PUT',payload)
        request('/v1/jobs/'+queued+'/submit','POST')
        wait(queued, 'completed')
        request('/v1/jobs/'+queued+'/ack','POST')
        def send_local():
            (queue/'send-local').touch()
            for _ in range(100):
                deliveries = request('/v1/frames', 'POST', frame)['deliveries']
                if deliveries:
                    assert len(deliveries) == 1
                    return deliveries[0]['id']
                time.sleep(.05)
            raise AssertionError('No delivery for the registered Frame')

        outgoing = send_local()
        assert request('/v1/frames','POST',{'id':uuid.uuid4().hex})['deliveries'] == []
        stop(); start()
        assert request('/v1/frames','POST',frame)['deliveries'][0]['id'] == outgoing
        assert request('/v1/jobs/'+outgoing+'/result')
        request('/v1/jobs/'+outgoing+'/ack','POST')
        assert request('/v1/frames','POST',frame)['deliveries'] == []
        # A delivered model can be sent again, including a standalone PLY without placement metadata.
        (model/'splat.xrSceneTransform.json').unlink()
        resent = send_local()
        assert resent != outgoing
        with zipfile.ZipFile(io.BytesIO(request('/v1/jobs/'+resent+'/result'))) as archive:
            name = 'Local training.xrSceneTransform.json'
            assert set(archive.namelist()) == {'manifest.json', 'Local training.ply', name}
            sidecar = archive.read(name)
            assert json.loads(sidecar)['transform'] == [[1,0,0,3],[0,0,1,4],[0,-1,0,5],[0,0,0,1]]
            levels = json.loads(archive.read('manifest.json'))['levels']
            assert next(item for item in levels if item['file'] == name) == {
                'file': name, 'bytes': len(sidecar), 'sha256': hashlib.sha256(sidecar).hexdigest()}
            assert not (model/'splat.xrSceneTransform.json').exists()
            assert archive.read('Local training.ply') == (model/'splat.ply').read_bytes()
        request('/v1/jobs/'+resent+'/ack','POST')
        (queue/'disabled').touch()
        time.sleep(.1)
        rejected('/v1/frames','POST',frame)
        stop()
        print('Desktop inbox transport checks passed')
    finally:
        if driver and driver.poll() is None:
            driver.terminate(); driver.wait(timeout=10)
