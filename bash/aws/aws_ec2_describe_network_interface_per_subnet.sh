#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Subnet id.>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
SUBNET_ID="$1"
shift 


aws ec2 describe-network-interfaces --filters Name=subnet-id,Values=$SUBNET_ID $ARG_PROFILE  --query "NetworkInterfaces[].Attachment[].[AttachmentId,InstanceId, Status]" --output table --no-cli-pager