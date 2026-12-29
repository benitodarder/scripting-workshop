#!/bin/bash

if [ "$#" -lt 4 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Resource ARN> <Tag name> <Tag value> <Optional arguments>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift 
RESOURCE_ARN="$1"
shift
TAG_NAME="$1"
shift
TAG_VALUE="$1"
shift

aws resourcegroupstaggingapi  tag-resources --resource-arn-list $RESOURCE_ARN --tags $TAG_NAME=$TAG_VALUE $ARG_PROFILE 