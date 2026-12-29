#!/bin/bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
	echo "usage: "$0".sh <Configuration name> <Project ID.> <Account email>"
	exit 1
fi 
set -x

CONFIGURATION_NAME=$1
shift
PROJECT_ID=$1
shift
ACCOUNT_EMAIL=$1
shift

gcloud_config_configurations_create.sh $CONFIGURATION_NAME
gcloud_config_set_project.sh $PROJECT_ID
gcloud_config_set_account.sh $ACCOUNT_EMAIL


