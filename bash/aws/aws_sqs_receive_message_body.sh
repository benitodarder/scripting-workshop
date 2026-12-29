#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Queue URL> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
QUEUE_URL=$1
shift
BODY=$1
shift

 aws sqs receive-message --queue-url $QUEUE_URL  $ARG_PROFILE "$@" | jq -r '.Messages[].Body'