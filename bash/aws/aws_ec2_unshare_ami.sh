#!/bin/bash

if [ "$#" -ne 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <AMI id.> <Account id.>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
AMI_ID=$1
shift
ACCOUNT_ID=$1
shift

aws ec2 modify-image-attribute --image-id $AMI_ID --launch-permission "Remove=[{UserId=$ACCOUNT_ID}]" $ARG_PROFILE 