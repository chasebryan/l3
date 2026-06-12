#!/bin/sh
set -eu

./scripts/l3-layout-guard.sh
./scripts/l3-portable-style-guard.sh
./scripts/l3-static-guard.sh
./scripts/l3-assurance-guard.sh

if command -v shellcheck >/dev/null 2>&1; then
  shellcheck scripts/*.sh
else
  echo "shellcheck unavailable; portable shell guards ran"
fi

if command -v gnatcheck >/dev/null 2>&1; then
  gnatcheck -P l3.gpr
else
  echo "gnatcheck unavailable; compiler warning gate remains in l3.gpr"
fi

if command -v gnatprove >/dev/null 2>&1; then
  echo "gnatprove available; SPARK proof lane not configured yet"
else
  echo "gnatprove unavailable; proof lane pending"
fi

echo "l3 quality gate ok"
