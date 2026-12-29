#!/bin/bash
set +x

if [ "$#" -lt 4 ]; then
  echo "usage: "$0" <Profile. Use ENVIRONMENT for default credential provider chain> <From> <Destination JSON> <Email JSON>" 
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
FROM=$1
shift
DESTINATIONS=$1
shift
BODY=$1
shift

set +x

aws ses send-email $ARG_PROFILE --from $FROM --destination file://$DESTINATIONS --message file://$BODY "$@"

