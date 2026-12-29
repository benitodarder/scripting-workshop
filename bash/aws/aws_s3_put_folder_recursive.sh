#!/bin/bash
set +x

if [ "$#" -lt 4 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Bucket name> <Key prefix> <Folder> <Optional arguments>"
	exit 1
fi 
set +x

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

aws s3 cp $SOURCE s3://$BUCKET/$KEY_PREFIX --recursive $ARG_PROFILE $@