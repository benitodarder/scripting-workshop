#!/bin/bash

if [ "$#" -ne 3 ]; then
	echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain.> <ARNs list between quotes.> <Comma separated list, use quotes for values including spaces: tag_key=tag_value.>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
ARN_LIST=$1
shift
TAG_LIST="$1"
shift

aws resourcegroupstaggingapi tag-resources --resource-arn-list $ARN_LIST --tags "$TAG_LIST" $ARG_PROFILE