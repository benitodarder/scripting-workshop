#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name/arn> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SECRET_ID=$1
shift

aws  secretsmanager get-secret-value --secret-id "$SECRET_ID" $ARG_PROFILE "$@" | jq -r ".SecretString"