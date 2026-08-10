#!/usr/bin/env bash
set -euo pipefail

flutter test --coverage test

kinetic_driver_pid=''
if ! curl --silent --fail http://localhost:4444/status >/dev/null; then
  if ! command -v chromedriver >/dev/null; then
    echo 'ChromeDriver is required. See https://docs.flutter.dev/testing/integration-tests#test-in-a-web-browser' >&2
    exit 1
  fi
  chromedriver --port=4444 >/tmp/kinetic-chromedriver.log 2>&1 &
  kinetic_driver_pid=$!
  trap 'kill "$kinetic_driver_pid" 2>/dev/null || true' EXIT
  kinetic_driver_ready=false
  for _ in {1..50}; do
    if curl --silent --fail http://localhost:4444/status >/dev/null; then
      kinetic_driver_ready=true
      break
    fi
    sleep 0.1
  done
  if [[ "$kinetic_driver_ready" != true ]]; then
    cat /tmp/kinetic-chromedriver.log >&2
    exit 1
  fi
fi

flutter drive \
  --release \
  --driver=test_driver/integration_test.dart \
  --target=integration_test/contesting_charges_flow_test.dart \
  -d chrome \
  --browser-dimension=390x900@1 \
  --timeout=180
