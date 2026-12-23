#!/usr/bin/env bash
# Fail if a legacy product identifier remains in any tracked text file or path.
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
cd "$root"

# Split the token so this audit does not match itself.
legacy="$(printf '%s%s' 'alias' 'mode')"
found=0

if git grep -n -I -i -F "$legacy" -- .; then
  found=1
fi

if git ls-files | grep -i -F "$legacy"; then
  found=1
fi

if [ "$found" -ne 0 ]; then
  echo "Legacy product identifier remains in the repository." >&2
  exit 1
fi

echo "Brand audit passed: no legacy product identifier in tracked text files or paths."
