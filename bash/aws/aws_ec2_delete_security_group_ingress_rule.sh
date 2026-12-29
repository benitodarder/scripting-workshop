#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Security group id.> <Rules as quote enclosed list>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SG_ID=$1
shift

aws ec2 revoke-security-group-ingress $ARG_PROFILE --group-id $SG_ID --security-group-rule-ids "$@"