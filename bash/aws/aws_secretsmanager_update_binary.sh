#!/bin/bash

SLEEP_DELAY=30

if [ "$#" -ne 3 ]; then
	echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain> <Secret id.> <Secret string file>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SECRET_ID=$1
shift
SECRET_FILE=$1
shift

aws  secretsmanager update-secret --secret-id $SECRET_ID --secret-binary fileb://$SECRET_FILE $ARG_PROFILE 

