#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Virtual inteface id.> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
VIRTUAL_INTERFACE_ID="$1"
shift 

aws directconnect  describe-virtual-interfaces $ARG_PROFILE --virtual-interface-id $VIRTUAL_INTERFACE_ID --no-cli-pager "$@"