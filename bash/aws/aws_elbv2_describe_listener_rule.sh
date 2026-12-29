#!/bin/bash
set +x

if [ "$#" -lt 1 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Listener ARN. Mandatory> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
LISTENER_ARN=$1
shift

aws elbv2 describe-rules --listener-arn $LISTENER_ARN $ARG_PROFILE --no-cli-pager "$@"