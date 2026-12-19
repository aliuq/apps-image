#!/usr/bin/env bash
set -euo pipefail

image=${1:?Pass the local image tag as the first argument}
timeout=${WAIT_SECONDS:-120}
if [[ ! $timeout =~ ^[1-9][0-9]*$ ]]; then
  echo "WAIT_SECONDS must be a positive integer" >&2
  exit 2
fi

container=$(docker create --pull=never --network none --no-healthcheck "$image")
trap 'docker rm -fv "$container" >/dev/null' EXIT
trap 'exit 130' INT TERM

fail() {
  echo "FAIL $image $1" >&2
  # The entrypoint prints the generated gateway token during startup.
  docker logs --tail 50 "$container" 2>&1 | grep -vi token >&2 || true
  exit 1
}

echo "Testing $image"
docker start "$container" >/dev/null
deadline=$((SECONDS + timeout))
while ((SECONDS < deadline)); do
  if [[ $(docker inspect --format '{{.State.Running}}' "$container") != true ]]; then
    fail "exited before it was ready"
  fi

  if docker exec "$container" sh -ec '
    for endpoint in healthz readyz; do
      status=$(curl -s -o /dev/null -w "%{http_code}" --max-time 3 "http://127.0.0.1:18789/$endpoint")
      [ "$status" = 200 ]
    done
  '; then
    echo "PASS $image /healthz and /readyz"
    exit 0
  fi
  sleep 2
done

fail "did not become ready within ${timeout}s"
