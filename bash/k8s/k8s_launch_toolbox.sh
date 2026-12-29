#!/usr/bin/env bash

set -euo pipefail

if [ $# -ne 1 ]; then
    echo "Usage: $0 <namespace>"

    exit 1
fi

NAMESPACE="$1"
shift

set -x

kubectl run -it --rm toolbox-container --namespace $NAMESPACE '--overrides={ "spec": { "serviceAccount": "'$NAMESPACE'-service-account" } }' --image=404276239512.dkr.ecr.eu-west-1.amazonaws.com/toolbox-container:develop.2.1 -- bash
