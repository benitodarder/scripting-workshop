#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0".sh <Configuration name>"
	exit 1
fi 
set -x

CONFIGURATION_NAME=$1
shift

gcloud config configurations activate $CONFIGURATION_NAME


