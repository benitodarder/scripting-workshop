#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <Project ID or ENVIRONMENT to get from current config>"
	exit 1
fi 
set -x

PROJECT_ID=$1
if [ "ENVIRONMENT" == "$PROJECT_ID" ]; then
  PROJECT_ID="$(gcloud config get-value project)"
fi
shift

gcloud iam workload-identity-pools list  --project="$PROJECT_ID" --location="global"