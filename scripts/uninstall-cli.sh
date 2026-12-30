#!/usr/bin/env sh
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

if [ -x "$DIR/magickernel" ]; then
  CLI="$DIR/magickernel"
elif command -v magickernel >/dev/null 2>&1; then
  CLI="$(command -v magickernel)"
else
  CLI=""
fi

if [ -n "$CLI" ]; then
  exec "$CLI" uninstall-cli "$@"
fi

TARGET="${HOME}/.local/bin/magickernel"
rm -f "$TARGET"
echo "removed: ~/.local/bin/magickernel"
