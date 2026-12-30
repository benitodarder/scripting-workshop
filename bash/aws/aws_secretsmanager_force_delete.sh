#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name/arn>"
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

aws secretsmanager delete-secret --secret-id $SECRET_ID --force-delete-without-recovery  $ARG_PROFILE