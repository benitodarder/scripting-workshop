#!/usr/bin/env bash

set -euo pipefail

if [ $# -ne 2 ]; then
    echo "Usage: $0 <namespace> <deployment"

    exit 1
fi

NAMESPACE="$1"
shift
DEPLOYMENT="$1"
shift

kubectl rollout restart deployment $DEPLOYMENT -n $NAMESPACE
