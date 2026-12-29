#!/bin/bash

if [ "$#" -ne 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Bucket name> <Key>"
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
KEY_ORIGIN=$1
shift

aws s3 rm s3://$BUCKET_ORIGIN/$KEY_ORIGIN --recursive $ARG_PROFILE 
