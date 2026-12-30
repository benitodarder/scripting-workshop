#!/bin/bash

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Table name> <Key> <Optional arguments>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
TABLE_NAME=$1
shift
KEY=$1
shift

aws dynamodb   delete-item $ARG_PROFILE --table-name "$TABLE_NAME" --key "$KEY"