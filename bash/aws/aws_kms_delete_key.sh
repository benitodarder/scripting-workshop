#!/bin/bash

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <KMS Identifier. Required> <Waiting period in days, defaults to 7. Optional>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
KMS_ID=$1
shift
WAITING_DAYS=7
if [ "$#" -ne 0 ]; then 
  WAITING_DAYS=$1
  shift
fi

aws kms schedule-key-deletion --key-id $KMS_ID $ARG_PROFILE --pending-window-in-days $WAITING_DAYS
