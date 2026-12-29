#!/bin/bash
set +x
if [ "$#" -lt 3 ]; then
	echo "usage: "$0" <GCloud project id. or ENVIROMENT for already defined GOOGLE_PROJECT variable> <Configuration: dev,stage, pro> <Output file extensionless>  <Other optional arguments>"
	exit 1
fi 

PROJECT=$1
if [ "ENVIRONMENT" != "$PROJECT" ]; then
  export GOOGLE_PROJECT=$PROJECT
fi
shift	
export CONFIG=$1
shift
export FILE_NAME=$1
shift 

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
terraform fmt
terraform plan --var-file=config/$CONFIG/main.tfvars  "$@" -out $FILE_NAME
terraform show -no-color -json $FILE_NAME | jq . > $FILE_NAME.json
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
