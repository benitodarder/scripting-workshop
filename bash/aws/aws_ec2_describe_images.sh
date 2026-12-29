#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Optional arguments>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 

aws ec2 describe-images $ARG_PROFILE --owners $(aws sts get-caller-identity --query "Account" --output text $ARG_PROFILE ) --no-cli-pager --query 'Images[].[Architecture, ImageId, PlatformDetails, Name, State]' --output table 