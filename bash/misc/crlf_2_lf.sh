#!/bin/bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Removes CRLF from all non binary files through all subfolders given a root folder."
  echo "usage: $0 <Root folder>"
fi
set +x

ROOT_FOLDER=$1
shift
T0=$(date +%s%N)

SCRIPT="$(realpath "$0")"
find "$ROOT_FOLDER" -type f -print0 |
while IFS= read -r -d '' file; do
  [ "$(realpath "$file")" = "$SCRIPT" ] && continue
  echo "About to proces $file ..."  
  if grep -Iq . "$file"; then
      sed -i 's/\r$//' "$file"
  fi
  echo "Done."
done

echo "$0 took $(( ($(date +%s%N) - T0) / 1000000 )) ms."
