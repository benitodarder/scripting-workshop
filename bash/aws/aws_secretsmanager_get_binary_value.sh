#!/bin/bash
set +x

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name/arn> <Output file> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SECRET_ID="$1"
shift
OUTPUT_FILE="$1"
shift 

aws secretsmanager get-secret-value --secret-id "$SECRET_ID"  --query SecretBinary --output text $ARG_PROFILE "$@" | base64 --decode -i > "$OUTPUT_FILE"