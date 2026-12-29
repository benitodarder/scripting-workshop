#!/bin/bash

if [ "$#" -ne 4 ]; then
	echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain> <Secret id.> <Tag key. Quoted> <Tag value. Quoted>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SECRET_ID="$1"
shift
TAG_KEY="$1"
shift
TAG_VALUE="$1"
shift 

aws  secretsmanager tag-resource  --secret-id $SECRET_ID --tags Key=$TAG_KEY,Value=$TAG_VALUE $ARG_PROFILE 

