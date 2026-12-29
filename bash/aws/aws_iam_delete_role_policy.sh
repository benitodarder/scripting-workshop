#!/bin/bash

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Role name> <Policy ARN>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
ROLE="$1"
shift
POLICY="$1"
shift

aws iam  detach-role-policy --role-name $ROLE --policy-arn $POLICY $ARG_PROFILE 
