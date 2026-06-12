#!/bin/sh
set -eu

need_dir() {
  if [ ! -d "$1" ]; then
    echo "missing required directory: $1" >&2
    exit 1
  fi
}

need_dir src
need_dir scripts
need_dir docs/assurance
need_dir docs/design
need_dir docs/project

if git ls-files | rg '^(build|alire|config|\.l3-state|\.l3-test-state)/' >/dev/null; then
  echo "generated or runtime artifacts are tracked" >&2
  exit 1
fi

if find . \( -path ./.git -o -path ./build -o -path ./alire -o -path ./config \) -prune -o \( -name '*.adb' -o -name '*.ads' \) -print | rg -v '^./src/' >/dev/null; then
  echo "Ada sources must stay under src/" >&2
  exit 1
fi

if find . \( -path ./.git -o -path ./build -o -path ./alire -o -path ./config \) -prune -o -name '*.sh' -print | rg -v '^./scripts/' >/dev/null; then
  echo "shell scripts must stay under scripts/" >&2
  exit 1
fi

if rg -n 'docs/(STANDARDS|LANGUAGE_POLICY|WAIVERS|ARCHITECTURE|ROADMAP|OPEN_QUESTIONS)\.md' . --glob '!build/**' --glob '!alire/**' --glob '!config/**' >/dev/null; then
  echo "stale documentation path found" >&2
  exit 1
fi

echo "l3 layout guard ok"
