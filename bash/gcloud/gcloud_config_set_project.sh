#!/bin/bash
if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <GCloud project id.>"
	exit 1
fi 
set -x  

PROJECT_ID=$1
shift

set -xeuo pipefail

gcloud config set project $PROJECT_ID



