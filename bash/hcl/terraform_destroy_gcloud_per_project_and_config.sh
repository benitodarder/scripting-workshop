#!/bin/bash
set +x
if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <GCloud project id. or ENVIROMENT for already defined GOOGLE_PROJECT variable> <Configuration: dev,stage, pro> <Other optional arguments>"
	exit 1
fi 

PROJECT=$1
if [ "ENVIRONMENT" != "$PROJECT" ]; then
  set +x
  export GOOGLE_PROJECT=$PROJECT
  set +x
fi
shift	
export CONFIG=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
terraform fmt
terraform destroy --var-file=config/$CONFIG/main.tfvars "$@"
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
