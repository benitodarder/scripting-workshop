#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <File system id.>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
FILE_SYSTEM_ID=$1
shift

aws efs describe-mount-targets --file-system-id $FILE_SYSTEM_ID $ARG_PROFILE 