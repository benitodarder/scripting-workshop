#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0".sh <Project id., use ENVIRONMENT for default credential provider chain>"
	exit 1
fi 
set -x

PROJECT_ID=$1
if [ "ENVIRONMENT" != "$PROJECT_ID" ]; then
  set -x
  export GOOGLE_PROJECT=$PROJECT_ID
  set +x
fi
shift

gcloud projects describe $GOOGLE_PROJECT


