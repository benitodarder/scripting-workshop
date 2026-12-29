#!/bin/bash

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Role name> <Instance profile>"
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
INSTANCE_PROFILE=$1
shift

aws iam remove-role-from-instance-profile --instance-profile-name $INSTANCE_PROFILE  --role-name $ROLE $ARG_PROFILE --no-cli-pager
