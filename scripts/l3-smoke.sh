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
L3_STATE_DIR=.l3-test-state "$bin" put smoke note --content "hello"
L3_STATE_DIR=.l3-test-state "$bin" get smoke note | rg '^hello$' >/dev/null
L3_STATE_DIR=.l3-test-state "$bin" exec smoke true >/tmp/l3-exec.stdout 2>/tmp/l3-exec.stderr && {
  echo "exec unexpectedly succeeded" >&2
  exit 1
}
L3_STATE_DIR=.l3-test-state "$bin" destroy smoke
rm -rf .l3-test-state

echo "l3 smoke ok"
