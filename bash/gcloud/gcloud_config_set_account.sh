#!/bin/bash
set -xeuo pipefail

if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <GCloud account email>"
	exit 1
fi 
set -x  

ACCOUNT_EMAIL=$1
shift



gcloud config set account $ACCOUNT_EMAIL



