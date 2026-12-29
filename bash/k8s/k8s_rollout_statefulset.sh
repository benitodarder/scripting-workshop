#!/usr/bin/env bash

set -euo pipefail

if [ $# -ne 2 ]; then
    echo "Usage: $0 <namespace> <statefulset"

    exit 1
fi

NAMESPACE="$1"
shift
STATEFULL_SET="$1"
shift

set -x

kubectl rollout restart statefulset/$STATEFULL_SET -n $NAMESPACE
