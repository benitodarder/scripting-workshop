#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <input file>" >&2
    exit 1
fi

INPUT_FILE=$1

LINE_COUNTER=0
IN_QUOTES=0
COLUMN_COUNT=1

while IFS= read -r LINE || [[ -n "$LINE" ]]; do
    for ((i=0; i<${#LINE}; i++)); do
        CHAR=${LINE:i:1}

        case "$CHAR" in
            '"')
                IN_QUOTES=$((1 - IN_QUOTES))
                ;;
            ',')
                if (( IN_QUOTES == 0 )); then
                    COLUMN_COUNT=$((COLUMN_COUNT + 1))
                fi
                ;;
        esac
    done

    if (( IN_QUOTES == 0 )); then
        echo "$LINE_COUNTER - $COLUMN_COUNT"
        LINE_COUNTER=$((LINE_COUNTER + 1))
        COLUMN_COUNT=1
    fi
done < "$INPUT_FILE"

if (( IN_QUOTES != 0 )); then
    echo "Error: unterminated quoted CSV field" >&2
    exit 1
fi
