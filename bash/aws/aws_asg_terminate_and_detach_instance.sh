#!/bin/bash

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Autoscaling group name>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
ASG=$1
shift

INSTANCE_IDS=$(aws ec2 describe-instances  --filters "Name=tag:aws:autoscaling:groupName,Values=$ASG" --query "Reservations[].Instances[].InstanceId" --output text $ARG_PROFILE )
for INSTANCE_ID in $INSTANCE_IDS
do
  aws ec2 terminate-instances  --instance-ids $INSTANCE_ID $ARG_PROFILE 
  aws autoscaling  detach-instances --no-should-decrement-desired-capacity --instance-ids $INSTANCE_ID --auto-scaling-group-name $ASG $ARG_PROFILE 
done