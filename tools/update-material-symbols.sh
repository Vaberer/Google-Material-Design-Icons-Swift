#!/usr/bin/env bash
# Download Material Symbols from google/material-design-icons and regenerate the icons and fonts.
# Usage: tools/update-material-symbols.sh [commit]   (default: the latest commit that changed variablefont/)
# Needs curl and python3. Installs the pinned fontTools into tools/.venv.
set -euo pipefail
cd "$(dirname "$0")/.."
repo=google/material-design-icons
commit="${1:-$(curl -fsSL "https://api.github.com/repos/$repo/commits?path=variablefont&per_page=1" \
  | python3 -c 'import json,sys; print(json.load(sys.stdin)[0]["sha"])')}"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
for style in Outlined Rounded Sharp; do
  for ext in ttf codepoints; do
    file="MaterialSymbols$style[FILL,GRAD,opsz,wght].$ext"
    curl -fsSL -o "$work/$file" "https://raw.githubusercontent.com/$repo/$commit/variablefont/MaterialSymbols$style%5BFILL,GRAD,opsz,wght%5D.$ext"
  done
done
curl -fsSL -o "$work/LICENSE" "https://raw.githubusercontent.com/$repo/$commit/LICENSE"
if [ ! -x tools/.venv/bin/python ]; then
  python3 -m venv tools/.venv
fi
tools/.venv/bin/pip install -q -r tools/requirements.txt
tools/.venv/bin/python -I tools/generate.py "$work" "$commit"
