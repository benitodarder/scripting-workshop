#!/bin/bash
set +x

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Queue URL> <Path to body> <Optional arguments>"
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

 aws sqs send-message --queue-url $QUEUE_URL --message-body file://$BODY $ARG_PROFILE "$@"