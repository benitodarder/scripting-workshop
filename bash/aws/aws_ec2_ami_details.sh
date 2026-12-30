#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <AMI id.>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
AMI_ID=$1
shift

aws ec2 describe-images --image-ids $AMI_ID --query 'Images[0].{ImageId:ImageId,Name:Name,Description:Description,CreationDate:CreationDate,OwnerId:OwnerId,DeprecationTime:DeprecationTime}' $ARG_PROFILE "$@"
