#!/bin/sh
# Fake docker CLI used by the tests: records every invocation (one line per
# call, args space-joined) so tests can assert on the exact command the action
# builds, without pulling the real Renovate image or contacting GitHub.
LOG_DIR=/tmp/fake-docker
mkdir -p "$LOG_DIR"
echo "$*" >> "$LOG_DIR/calls.log"
i=0
for arg in "$@"; do
  i=$((i + 1))
  printf '%s\n' "$arg" >> "$LOG_DIR/args-$(wc -l < "$LOG_DIR/calls.log" | tr -d ' ').log"
done
case " $* " in
  *" --version "*)
    echo "41.0.0"
    exit 0
    ;;
esac
exit "${FAKE_DOCKER_EXIT:-0}"
