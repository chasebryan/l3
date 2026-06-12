#!/bin/sh
set -eu

need_file() {
  if [ ! -f "$1" ]; then
    echo "missing assurance file: $1" >&2
    exit 1
  fi
}

need_file docs/README.md
need_file docs/assurance/STANDARDS.md
need_file docs/assurance/LANGUAGE_POLICY.md
need_file docs/assurance/QUALITY_GATES.md
need_file docs/assurance/INVARIANTS.md
need_file docs/assurance/ASSURANCE_CASE.md
need_file docs/assurance/WAIVERS.md
need_file docs/design/ARCHITECTURE.md
need_file docs/project/ROADMAP.md
need_file docs/project/OPEN_QUESTIONS.md

rg -n "not a compliance|not a certification|not certified|not yet a certified" README.md SECURITY.md docs/assurance >/dev/null
rg -n "CISA|FBI|NSA|NIST|Known Exploited Vulnerabilities|SP 800-218" docs/assurance/STANDARDS.md >/dev/null
rg -n "Ada/SPARK first" docs/assurance/LANGUAGE_POLICY.md docs/assurance/INVARIANTS.md >/dev/null
rg -n "execution backend is intentionally disabled" src/l3_cli.adb scripts/l3-smoke.sh >/dev/null
rg -n "Objects_Path|Max_Systems|Max_Object_Bytes" src/l3-state.adb src/l3.ads >/dev/null
rg -n "No language or assurance waivers are active" docs/assurance/WAIVERS.md >/dev/null

if rg -n "\bcertified high assurance\b|\bATO\b|\bAuthority to Operate readiness\b" README.md SECURITY.md STATUS.md docs --glob '!docs/assurance/ASSURANCE_CASE.md' >/dev/null; then
  echo "positive certification or ATO-adjacent claim found outside unsupported-claims record" >&2
  exit 1
fi

if rg -n "password *=|secret *=|token *=|api[_-]?key *=" . --glob '!build/**' --glob '!alire/**' --glob '!config/**' >/dev/null; then
  echo "possible hardcoded credential found" >&2
  exit 1
fi

echo "l3 assurance guard ok"
