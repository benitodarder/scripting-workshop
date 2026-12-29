#!/bin/bash
if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <Service account email>"
	exit 1
fi 
set -xeuo pipefail

SA_EMAIL=$1
shift

gcloud auth application-default login --impersonate-service-account="$SA_EMAIL"
