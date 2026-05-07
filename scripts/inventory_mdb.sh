#!/usr/bin/env bash
set -euo pipefail
MDB_PATH="${1:-}"
if [[ -z "$MDB_PATH" ]]; then
  echo "Usage: $0 path/to/file.mdb" >&2
  exit 1
fi
OUT_DIR="${2:-output}"
mkdir -p "$OUT_DIR"
BASE="$(basename "$MDB_PATH")"
STRINGS_OUT="$OUT_DIR/${BASE}.strings.txt"
OBJECTS_OUT="$OUT_DIR/${BASE}.objects.txt"

strings -n 4 "$MDB_PATH" > "$STRINGS_OUT"

grep -aE '^(MSys|[A-Za-z][A-Za-z0-9_ /&()-]{2,})$' "$STRINGS_OUT" \
  | sort -u > "$OBJECTS_OUT" || true

echo "Wrote:"
echo "  $STRINGS_OUT"
echo "  $OBJECTS_OUT"
