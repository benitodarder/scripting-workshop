#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="${1:-.}"

find "$ROOT_DIR" -type d -name ".git" | while read -r gitdir; do
    repo="$(dirname "$gitdir")"

    if ! git -C "$repo" rev-parse --git-dir >/dev/null 2>&1; then
        continue
    fi

    if [[ -n "$(git -C "$repo" status --porcelain)" ]]; then
        echo "DIRTY: $repo"
    fi
done
