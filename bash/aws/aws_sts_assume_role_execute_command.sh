#!/bin/bash
set +x

if [ "$#" -lt 4 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Account id.> <Role name> <Command and parameters to execute>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
ACCOUNT=$1
shift
ROLE=$1
shift

set +x

SESSION_NAME=$(date +"%Z%z_%s%3N")

aws_credentials=$(aws sts assume-role --role-arn arn:aws:iam::$ACCOUNT:role/$ROLE --role-session-name $SESSION_NAME --output json $ARG_PROFILE )

export AWS_ACCESS_KEY_ID=$(echo $aws_credentials|jq '.Credentials.AccessKeyId'|tr -d '"') &&
export AWS_SECRET_ACCESS_KEY=$(echo $aws_credentials|jq '.Credentials.SecretAccessKey'|tr -d '"') &&
export AWS_SESSION_TOKEN=$(echo $aws_credentials|jq '.Credentials.SessionToken'|tr -d '"') && aws $@