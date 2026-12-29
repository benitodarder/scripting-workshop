#!/bin/bash
if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <Project Id. Required.> "
	exit 1
fi 
set -xeuo pipefail

PROJECT_ID=$1
shift

gcloud projects get-iam-policy $PROJECT_ID --format=json | jq '.bindings[] | select(.members[]? | contains("group:"))'
