#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Transit gateway id.> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
TGW_ID=$1
shift

aws ec2  delete-transit-gateway $ARG_PROFILE --transit-gateway-id "$TGW_ID" "$@" --no-cli-pager