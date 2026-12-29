#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <DocumentDB parameter group>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
DOCDB_PARAMETER_GROUP=$1
shift

aws docdb describe-db-cluster-parameters --db-cluster-parameter-group-name  $DOCDB_PARAMETER_GROUP  $ARG_PROFILE --no-cli-pager