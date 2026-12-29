#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Transit gateays list. Space separated between quotes> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
TGW_IDS="$1"
shift 

aws ec2  describe-transit-gateways $ARG_PROFILE --transit-gateway-ids $TGW_IDS --no-cli-pager "$@"