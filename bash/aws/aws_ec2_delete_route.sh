#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <Route table id.> <Optional arguments: --destination-cidr-block, --destination-ipv6-cidr-block, --destination-prefix-list-id>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
ROUTE_TABLE_ID=$1
shift

aws ec2  delete-route $ARG_PROFILE --route-table-id "$ROUTE_TABLE_ID" "$@"