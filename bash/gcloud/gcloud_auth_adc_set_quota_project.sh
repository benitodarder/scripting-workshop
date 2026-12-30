#!/bin/bash
if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <Project ID.>"
	exit 1
fi 
set -xeuo pipefail

PROJECT_ID=$1
shift

gcloud auth application-default set-quota-project $PROJECT_ID
