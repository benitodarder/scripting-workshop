#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Instance Id.>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
INSTANCE_ID=$1
shift

aws ec2 terminate-instances  --instance-ids $INSTANCE_ID $ARG_PROFILE 