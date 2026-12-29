#!/bin/bash

if [ "$#" -ne 4 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Bucket name> <Key> <Local path>"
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
KEY=$1
shift
LOCAL_PATH=$1
shift 

set +x

aws s3api get-object --bucket $BUCKET --key $KEY  $ARG_PROFILE $LOCAL_PATH