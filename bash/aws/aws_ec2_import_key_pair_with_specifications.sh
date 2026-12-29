#!/bin/bash
set +x

if [ "$#" -lt 5 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Key Name> <Path to public key> <Resource type> <Tag specificaitons file> <Optional arguments>"
  echo "Tag specifications format: ResourceType=@RESOURCE_TYPE@,Tags=[{Key=key_1,Value=value_1},...,{Key=key_2,Value=value_2}]"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
KEY_NAME=$1
shift
PATH_TO_KEY=$1
shift
RESOURCE_TYPE=$1
shift
SPECIFICATIONS=$1
shift

TAG_SPECIFICATIONS=$(cat $SPECIFICATIONS | sed 's#@RESOURCE_TYPE@#'$RESOURCE_TYPE'#g')

aws ec2  import-key-pair $ARG_PROFILE --key-name "$KEY_NAME" --public-key-material fileb://"$PATH_TO_KEY" --tag-specifications $TAG_SCPECIFICATIONS "$@"