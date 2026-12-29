#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Transit gateays attachment list. Space separated between quotes> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
TGW_ATTACH_IDS="$1"
shift 

aws ec2  describe-transit-gateway-attachments $ARG_PROFILE --transit-gateway-attachment-ids $TGW_ATTACH_IDS --no-cli-pager "$@"