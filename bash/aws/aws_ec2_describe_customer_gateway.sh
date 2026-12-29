#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Customer gateays ids. list. Space separated between quotes> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
CGW_IDS="$1"
shift 

aws ec2  describe-customer-gateways $ARG_PROFILE --customer-gateway-ids $CGW_IDS --no-cli-pager "$@"