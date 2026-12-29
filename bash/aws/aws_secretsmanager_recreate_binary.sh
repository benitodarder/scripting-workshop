#!/bin/bash

SLEEP_DELAY=30

if [ "$#" -ne 4 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name> <Secret string file> <Tags file>"
	exit 1
fi 
set -x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift

aws secretsmanager delete-secret --secret-id $2 --force-delete-without-recovery  $ARG_PROFILE

echo "Sleeping for $SLEEP_DELAY secons..."
sleep $SLEEP_DELAY
echo "Sleep is over..."

aws  secretsmanager create-secret --tags file://$4 --name $2 --secret-binary fileb://$3 $ARG_PROFILE

