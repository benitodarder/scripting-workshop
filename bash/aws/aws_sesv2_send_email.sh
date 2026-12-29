#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
  echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain> <Raw email file.>" 
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
BODY=$1
shift

set +x

aws sesv2 send-email $ARG_PROFILE --cli-input-json file://$BODY "$@"

