#!/usr/bin/env bash
# Fail if a legacy product name or CLI prefix remains in tracked text files or paths.
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
cd "$root"

# Split the legacy token so this script does not match its own source.
legacy_prefix="$(printf '%s%s' 'alias' 'mode')"
found=0

# Product names followed by whitespace, and retired CLI/file prefixes.
if git grep -n -I -i -E "${legacy_prefix}([-_]|[[:space:]])" -- .; then
  found=1
fi

if git ls-files | grep -i -E "${legacy_prefix}([-_]|$)"; then
  found=1
fi

if [ "$found" -ne 0 ]; then
  echo "Legacy product name or prefix remains in the repository." >&2
  exit 1
fi

echo "Brand audit passed: no legacy product name or CLI/file prefix remains."
