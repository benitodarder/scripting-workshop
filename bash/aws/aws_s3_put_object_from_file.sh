#!/bin/bash

if [ "$#" -ne 4 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Bucket name> <Key> <File to upload>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
BUCKET=$1
shift
KEY_PREFIX=$1
shift
SOURCE=$1
shift

aws s3api put-object --bucket $BUCKET --key $KEY_PREFIX --body $SOURCE $ARG_PROFILE