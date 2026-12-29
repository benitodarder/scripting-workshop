#!/bin/bash
set +x

if [ "$#" -lt 5 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Origin bucket name> <Origin key> <Destination bucket name> <Destination key> <Optional arguments as --recursive>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
BUCKET_ORIGIN=$1
shift
KEY_ORIGIN=$1
shift
BUCKET_DESTINATION=$1
shift
KEY_DESTINATION=$1
shift

aws s3 cp s3://$BUCKET_ORIGIN/$KEY_ORIGIN  s3://$BUCKET_DESTINATION/$KEY_DESTINATION $ARG_PROFILE "$@" && \
aws s3 rm s3://$BUCKET_ORIGIN/$KEY_ORIGIN $ARG_PROFILE "$@"
