#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Mount target id.>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
MOUNT_TARGET_ID=$1
shift

aws efs delete-mount-target --mount-target-id $MOUNT_TARGET_ID $ARG_PROFILE 