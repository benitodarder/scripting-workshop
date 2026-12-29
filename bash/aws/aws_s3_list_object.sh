#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Bucket, required> <Optional arguments>"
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

set +x

aws s3api list-objects-v2 --bucket=$BUCKET $ARG_PROFILE "$@"