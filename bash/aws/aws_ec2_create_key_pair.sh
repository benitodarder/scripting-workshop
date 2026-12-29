#!/bin/bash

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Key Name> <Path, including file name, to public key file> <Optional arguments>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
KEY_NAME=$1
shift
PATH_TO_KEY=$1
shift

aws ec2 create-key-pair $ARG_PROFILE --key-name "$KEY_NAME" --query "KeyMaterial"  --output text > "$PATH_TO_KEY".pem