#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift

aws secretsmanager list-secrets --query 'SecretList[].[ARN]'  --output text --no-cli-pager $ARG_PROFILE 