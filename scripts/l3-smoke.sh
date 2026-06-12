#!/bin/sh
set -eu

bin="./build/bin/l3"

if [ ! -x "$bin" ]; then
  echo "l3 smoke skipped: build/bin/l3 is not present"
  exit 0
fi

rm -rf .l3-test-state
L3_STATE_DIR=.l3-test-state "$bin" self-test
L3_STATE_DIR=.l3-test-state "$bin" create smoke
L3_STATE_DIR=.l3-test-state "$bin" create smoke >/tmp/l3-duplicate.stdout 2>/tmp/l3-duplicate.stderr && {
  echo "duplicate create unexpectedly succeeded" >&2
  exit 1
}
L3_STATE_DIR=.l3-test-state "$bin" put smoke note --content "hello"
L3_STATE_DIR=.l3-test-state "$bin" get smoke note | rg '^hello$' >/dev/null
L3_STATE_DIR=.l3-test-state "$bin" list smoke | rg '^note$' >/dev/null
L3_STATE_DIR=.l3-test-state "$bin" list smoke | rg '^manifest$' >/dev/null && {
  echo "system manifest leaked into object listing" >&2
  exit 1
}
L3_STATE_DIR=.l3-test-state "$bin" create '../bad' >/tmp/l3-invalid.stdout 2>/tmp/l3-invalid.stderr && {
  echo "invalid system name unexpectedly succeeded" >&2
  exit 1
}
L3_STATE_DIR=.l3-test-state "$bin" exec smoke true >/tmp/l3-exec.stdout 2>/tmp/l3-exec.stderr && {
  echo "exec unexpectedly succeeded" >&2
  exit 1
}
rg "execution backend is intentionally disabled" /tmp/l3-exec.stderr >/dev/null
L3_STATE_DIR=.l3-test-state "$bin" destroy smoke
if [ -d .l3-test-state/systems/smoke ]; then
  echo "destroy left system state behind" >&2
  exit 1
fi
rm -rf .l3-test-state

echo "l3 smoke ok"
