#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Bucket name>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
BUCKET_ORIGIN=$1
shift

aws s3api delete-objects \
--bucket $BUCKET_ORIGIN $ARG_PROFILE --no-cli-pager \
--delete "$(aws s3api list-object-versions --bucket $BUCKET_ORIGIN $ARG_PROFILE --query '{Objects: DeleteMarkers[].{Key:Key,VersionId:VersionId}}' --no-cli-pager)"