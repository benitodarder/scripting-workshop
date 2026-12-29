#!/bin/bash

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Key Name> <Key id.> <Optional arguments>"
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
KEY_ID=$1
shift

aws ec2  delete-key-pair $ARG_PROFILE --key-name "$KEY_NAME" --key-pair-id "$KEY_ID"