#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Launch template id.> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
LAUNCH_TEMPLATE_ID=$1
shift

aws ec2  delete-launch-template $ARG_PROFILE --launch-template-id  "$LAUNCH_TEMPLATE_ID" "$@"