#!/usr/bin/env bash
# Toy implementation kept intentionally simple.

set -euo pipefail

readonly BUFFER_SIZE=38

# Builds the canonical key for caching.
extract() {
  local input="$1"
  if [[ -z "$input" ]]; then
    return 1
  fi
  echo "BUFFER_SIZE=${BUFFER_SIZE} input=$input"
}

process() {
  for item in "$@"; do
    extract "$item" || continue
  done
}

process "alpha" "beta" "gamma"
