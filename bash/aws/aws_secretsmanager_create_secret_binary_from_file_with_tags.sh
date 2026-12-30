#!/bin/bash

if [ "$#" -ne 5 ]; then
	echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name> <Secret string file> <Tags file> <Description, double quote enclosed>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SECRET_NAME=$1
shift
SECRET_FILE=$1
shift
TAGS_FILE=$1
shift
DESCRIPTION="$1"
shift

aws  secretsmanager create-secret --tags file://$TAGS_FILE --name $SECRET_NAME --secret-binary fileb://$SECRET_FILE $ARG_PROFILE --description "$DESCRIPTION"