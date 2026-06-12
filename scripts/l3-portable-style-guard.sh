#!/bin/sh
set -eu

tracked_text_files() {
  git ls-files --cached --others --exclude-standard \
    '*.adb' '*.ads' '*.gpr' '*.md' '*.sh' '*.toml' '*.yml' \
    '.editorconfig' '.gitignore' 'Makefile' 'LICENSE' 'SECURITY.md' 'STATUS.md' 'README.md' 'CONTRIBUTING.md' \
    | while IFS= read -r file; do
        if [ -f "$file" ]; then
          printf '%s\n' "$file"
        fi
      done
}

if tracked_text_files | xargs grep -n '[[:blank:]]$' >/dev/null; then
  echo "trailing whitespace found" >&2
  exit 1
fi

if tracked_text_files | grep -v '^Makefile$' | xargs grep -n "$(printf '\t')" >/dev/null; then
  echo "tab found outside Makefile" >&2
  exit 1
fi

if tracked_text_files | grep -v '^Makefile$' | LC_ALL=C xargs grep -n '[^ -~]' >/dev/null; then
  echo "non-ASCII text found" >&2
  exit 1
fi

for script in scripts/*.sh; do
  head -n 1 "$script" | rg '^#!/bin/sh$' >/dev/null || {
    echo "script must use /bin/sh shebang: $script" >&2
    exit 1
  }
  if [ ! -x "$script" ]; then
    echo "script is not executable: $script" >&2
    exit 1
  fi
done

echo "l3 portable style guard ok"
