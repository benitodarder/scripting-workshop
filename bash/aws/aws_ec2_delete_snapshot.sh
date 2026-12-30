#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Route table id.> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
SNAPSHOT_ID=$1
shift

aws ec2  delete-snapshot $ARG_PROFILE --snapshot-id "$SNAPSHOT_ID" "$@"