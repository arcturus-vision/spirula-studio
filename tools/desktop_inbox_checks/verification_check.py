"""Insert a delivery and cancel a job while upload verification is unlocked."""
import concurrent.futures
import hashlib
import json
from pathlib import Path
import socket
import subprocess
import sys
import tempfile
import time
import urllib.error
import urllib.request


def wait(predicate):
    until = time.monotonic() + 10
    while time.monotonic() < until:
        if predicate():
            return
        time.sleep(.02)
    raise AssertionError("Timed out")


with tempfile.TemporaryDirectory() as temp:
    root = Path(temp)
    model = root / "model"
    model.mkdir()
    (model / "splat.ply").write_bytes(b"ply\nend_header\n")
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        port = sock.getsockname()[1]
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.bind(("127.0.0.1", 0))
        discovery = sock.getsockname()[1]
    proc = subprocess.Popen([sys.argv[1], str(root), str(port), str(discovery), str(model)],
                            stdout=subprocess.PIPE, text=True)
    try:
        assert proc.stdout.readline().strip() == "ready"

        def request(method, path, body=b""):
            if isinstance(body, dict):
                body = json.dumps(body).encode()
            req = urllib.request.Request(f"http://127.0.0.1:{port}/v1/" + path,
                                         data=body if method != "GET" else None, method=method,
                                         headers={"X-Arcturus-Protocol": "1"})
            try:
                with urllib.request.urlopen(req, timeout=15) as response:
                    return response.status, response.read()
            except urllib.error.HTTPError as error:
                return error.code, error.read()

        request("POST", "frames", {"id": "f" * 32, "name": "Test Frame"})
        for cancel in (False, True):
            job = ("b" if cancel else "a") * 32
            payload = b"capture"
            assert request("POST", "jobs", {
                "schema": "arcturus-desktop-job/v1", "id": job, "title": "Verification test",
                "capture": {"bytes": len(payload), "sha256": hashlib.sha256(payload).hexdigest()},
                "options": {"mode": "review"}})[0] == 200
            assert request("PUT", f"jobs/{job}/capture?offset=0", payload)[0] == 200
            (root / "hashing").unlink(missing_ok=True)
            (root / "pause-hash").touch()
            with concurrent.futures.ThreadPoolExecutor() as executor:
                submission = executor.submit(request, "POST", f"jobs/{job}/submit")
                wait(lambda: (root / "hashing").exists())
                if cancel:
                    (root / ("cancel-" + job)).touch()
                    wait(lambda: json.loads((root / job / "job.json").read_text())["state"] == "cancelled")
                else:
                    # The first push grows the vector containing the receiving job.
                    (root / "send-local").touch()
                    wait(lambda: len(list(root.glob("*/job.json"))) == 2)
                (root / "pause-hash").unlink()
                status, body = submission.result(timeout=15)
                assert status == (409 if cancel else 200), (status, body)
            state = json.loads(request("GET", f"jobs/{job}")[1])["state"]
            assert state == ("cancelled" if cancel else "queued"), state
            request("POST", f"jobs/{job}/cancel")
        # Hold a standalone export open while a reviewed recording is sent.
        def deliveries():
            return json.loads(request("POST", "frames", {"id": "f" * 32})[1])["deliveries"]
        wait(deliveries)
        delivery = deliveries()[0]["id"]
        assert request("POST", f"jobs/{delivery}/ack")[0] == 200
        (model / "splat.xrSceneTransform.json").write_text("{}")
        job = "a" * 32
        assert request("POST", f"jobs/{job}/retry")[0] == 200
        (root / ("open-" + job)).touch()
        (root / "finish").touch()
        def job_state():
            return json.loads(request("GET", f"jobs/{job}")[1])["state"]
        wait(lambda: job_state() == "awaiting_send")
        (root / "pause-export").touch()
        (root / "send-local").touch()
        wait(lambda: (root / "exporting").exists())
        (root / "send").touch()
        wait(lambda: job_state() == "processing")
        (root / "not-home").touch()
        wait(lambda: json.loads(request("GET", "worker")[1])["homeRequired"])
        (root / "pause-export").unlink()
        wait(lambda: job_state() == "completed")
        assert request("GET", f"jobs/{job}/result")[0] == 200
        print("PASS: GUI remains responsive while a second result is prepared")
        print("PASS: delivery insertion during hashing; cancelled job is never queued")
    finally:
        (root / "pause-export").unlink(missing_ok=True)
        (root / "pause-hash").unlink(missing_ok=True)
        (root / "stop").touch()
        proc.wait(timeout=10)
        assert proc.returncode == 0
