#!/usr/bin/env sh
set -eu

DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

if [ -x "$DIR/magickernel" ]; then
  CLI="$DIR/magickernel"
elif command -v magickernel >/dev/null 2>&1; then
  CLI="$(command -v magickernel)"
else
  echo "magickernel binary not found next to install-cli.sh" >&2
  exit 1
fi

exec "$CLI" install-cli --update-shell --force "$@"
