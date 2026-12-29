#!/bin/bash

if [ "$#" -ne 2 ]; then
        echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <ARN/Name substring>"
        exit 1
fi
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift

aws secretsmanager list-secrets $ARG_PROFILE --query 'SecretList[].ARN' | jq .[] | tr -d '"' | grep $2