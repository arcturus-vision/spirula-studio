"""Exercise automatic reconstruction/training in an isolated running GUI."""
import argparse
import hashlib
import io
import json
from pathlib import Path
import time
import urllib.parse
import urllib.request
import uuid
import zipfile

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--config-dir', type=Path, required=True,
                    help='Isolated spirula-studio configuration directory')
parser.add_argument('--capture', type=Path, required=True)
parser.add_argument('--worker-url', default='http://127.0.0.1:9487')
args = parser.parse_args()
config = args.config_dir.resolve()
assert config != (Path.home()/'.config/spirula-studio').resolve(), 'Use an isolated GUI configuration'
automation = json.loads((config/'automation.json').read_text())


def request(path, method='GET', body=None):
    if isinstance(body, dict):
        body = json.dumps(body).encode()
    req = urllib.request.Request(args.worker_url + path, data=body, method=method, headers={"X-Arcturus-Protocol": "1"})
    with urllib.request.urlopen(req, timeout=30) as response:
        data = response.read()
        return json.loads(data) if response.headers.get_content_type() == 'application/json' else data


def state():
    query = urllib.parse.urlencode({'token': automation['token']})
    with urllib.request.urlopen(f"http://127.0.0.1:{automation['port']}/ui/state?{query}", timeout=10) as response:
        return json.load(response)


def wait(predicate, timeout=180):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        value = predicate()
        if value:
            return value
        time.sleep(.2)
    raise AssertionError('Timed out waiting for automatic processing')


assert request('/v1/worker')['id'] == (config/'desktop-inbox/identity').read_text().strip()
initial = state()
assert initial['screen'] == 'home' and initial['dataset'], 'Load an existing dataset, then return Home'
previous = initial['dataset']
payload = args.capture.read_bytes()
for attempt in range(2):
    wait(lambda: not request('/v1/worker')['busy'])
    ident = uuid.uuid4().hex
    route = '/v1/jobs/' + ident
    request('/v1/jobs', 'POST', {
        'schema': 'arcturus-desktop-job/v1', 'id': ident, 'title': f'Automatic handoff test {attempt + 1}',
        'capture': {'bytes': len(payload), 'sha256': hashlib.sha256(payload).hexdigest()},
        'options': {'mode': 'automatic', 'iterations': 3, 'maxFrames': 14, 'fps': 2},
    })
    for offset in range(0, len(payload), 4 * 1024 * 1024):
        request(route + f'/capture?offset={offset}', 'PUT', payload[offset:offset + 4 * 1024 * 1024])
    request(route + '/submit', 'POST')
    stages = []

    def completed():
        job = request(route)
        label = job['state'] + ':' + job.get('stage', '')
        if not stages or stages[-1] != label:
            stages.append(label)
            print(attempt + 1, label, flush=True)
        assert job['state'] not in ('failed', 'cancelled'), job
        return job if job['state'] == 'completed' else None

    result = wait(completed)['result']
    wait(lambda: state()['screen'] == 'home')
    current = state()
    assert current['dataset'] != previous and ident in current['dataset'], current
    previous = current['dataset']
    bundle = request(route + '/result')
    assert len(bundle) == result['bytes']
    assert hashlib.sha256(bundle).hexdigest() == result['sha256']
    with zipfile.ZipFile(io.BytesIO(bundle)) as archive:
        manifest = json.loads(archive.read('manifest.json'))
        for level in manifest['levels']:
            data = archive.read(level['file'])
            assert len(data) == level['bytes'] and hashlib.sha256(data).hexdigest() == level['sha256']
    request(route + '/ack', 'POST')
    assert request(route)['state'] == 'delivered'
    print(f'PASS attempt {attempt + 1}: saved result, automatic return Home, verified delivery', flush=True)
