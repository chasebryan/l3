#!/bin/sh
set -eu

need_file() {
  if [ ! -f "$1" ]; then
    echo "missing required file: $1" >&2
    exit 1
  fi
}

need_file README.md
need_file LICENSE
need_file SECURITY.md
need_file CONTRIBUTING.md
need_file docs/README.md
need_file docs/assurance/STANDARDS.md
need_file docs/assurance/LANGUAGE_POLICY.md
need_file docs/assurance/QUALITY_GATES.md
need_file docs/assurance/INVARIANTS.md
need_file docs/assurance/ASSURANCE_CASE.md
need_file src/l3.ads
need_file src/l3-names.ads
need_file src/l3-names.adb
need_file src/l3-state.ads
need_file src/l3-state.adb
need_file src/l3_cli.adb

rg -n "SPDX-License-Identifier: GPL-2.0-only" src LICENSE >/dev/null
rg -n "chasebryan" CONTRIBUTING.md .github/CODEOWNERS >/dev/null
rg -n "CISA|FBI|NSA|NIST" docs/assurance/STANDARDS.md >/dev/null
rg -n "Ada/SPARK first" docs/assurance/LANGUAGE_POLICY.md >/dev/null

if find src docs -type f \( -name '*.c' -o -name '*.cc' -o -name '*.cpp' -o -name '*.h' \) | rg . >/dev/null; then
  echo "C/C++ files require an explicit language-policy waiver before entering l3." >&2
  exit 1
fi

if rg -n "\b(strcpy|strcat|sprintf|gets|memcpy)\b" src docs README.md SECURITY.md CONTRIBUTING.md >/dev/null; then
  echo "unsafe C-family primitive found in tree" >&2
  exit 1
fi

echo "l3 static guard ok"
