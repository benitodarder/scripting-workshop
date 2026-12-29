#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
  echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain> <Max. results>" 
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
MAX_RESULTS=$1
shift

set +x
aws cloudtrail lookup-events --lookup-attributes AttributeKey=EventName,AttributeValue=AssumeRole --max-results $MAX_RESULTS --query 'Events[].CloudTrailEvent' --output json $ARG_PROFILE "$@"
