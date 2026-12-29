#!/bin/bash
set +x

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Key Name> <Path to public key> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
KEY_NAME=$1
shift
PATH_TO_KEY=$1
shift

aws ec2  import-key-pair $ARG_PROFILE --key-name "$KEY_NAME" --public-key-material fileb://"$PATH_TO_KEY" "$@"