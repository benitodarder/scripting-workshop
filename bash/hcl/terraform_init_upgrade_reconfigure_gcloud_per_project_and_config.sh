#!/bin/bash
set +x
if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <GCloud project id. or ENVIROMENT for already defined GOOGLE_PROJECT variable> <File path> <Other optional arguments>"
	exit 1
fi 

PROJECT=$1
if [ "ENVIRONMENT" != "$PROJECT" ]; then
  export GOOGLE_PROJECT=$PROJECT
fi
shift	
export CONFIG=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
terraform fmt
terraform init  -backend-config=config/$CONFIG/backend.tfvars  -upgrade  -reconfigure "$@"
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
