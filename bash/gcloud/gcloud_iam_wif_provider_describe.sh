#!/bin/bash

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Provider name> <Workload identity pool name> <Project ID>"
	exit 1
fi 
set -x

PROVIDER_NAME=$1
shift
WORKLOAD_IDENTITY_POOL_NAME=$1
shift
PROJECT_ID=$1	

gcloud iam workload-identity-pools providers describe $PROVIDER_NAME --location=global --workload-identity-pool=$WORKLOAD_IDENTITY_POOL_NAME --project=$PROJECT_ID 


