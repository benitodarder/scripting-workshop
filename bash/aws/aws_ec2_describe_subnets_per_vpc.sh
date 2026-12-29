#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <VPC id.>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
VPC_ID="$1"
shift 


aws ec2 describe-subnets $ARG_PROFILE --filters Name=vpc-id,Values=$VPC_ID --query "Subnets[].[VpcId, SubnetId, CidrBlock, Tags[?Key=='Name']| [0].Value]" --output table --no-cli-pager