import os
import time

import httpx

BACKEND_HEALTH_URL = os.getenv("BACKEND_HEALTH_URL", "http://backend:8000/api/health")
INTERVAL = int(os.getenv("WORKER_INTERVAL", "10"))


def run() -> None:
    while True:
        try:
            with httpx.Client(timeout=5) as client:
                response = client.get(BACKEND_HEALTH_URL)
                response.raise_for_status()
                print(f"worker heartbeat ok: {response.json()}")
        except Exception as exc:
            print(f"worker heartbeat failed: {exc}")

        time.sleep(INTERVAL)


if __name__ == "__main__":
    run()
