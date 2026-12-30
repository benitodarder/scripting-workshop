#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Cloudfront distribution id., mandatory> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
DISTRIBUTION_ID=$1
shift

aws cloudfront get-distribution --id $DISTRIBUTION_ID $ARG_PROFILE  --no-cli-pager "$@"