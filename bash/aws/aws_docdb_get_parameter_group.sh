#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <DocumentDB cluster>"
	exit 1
fi 
set -x  

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
DOCDB_CLUSTER=$1
shift

aws docdb describe-db-clusters --db-cluster-identifier $DOCDB_CLUSTER --query 'DBClusters[*].[DBClusterIdentifier,DBClusterParameterGroup]' $ARG_PROFILE 