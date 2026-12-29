#!/bin/bash
set +x
if [ "$#" -lt 3 ]; then
	echo "usage: "$0" <AWS profile, madatory> <Workspace> <Output file extensionless> <Other optional arguments>"
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  export AWS_PROFILE=$PROFILE
fi
shift	
export WORKSPACE=$1
shift
export FILE_NAME=$1
shift 

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
terraform workspace select $WORKSPACE
terraform fmt
terraform plan "$@" -out $FILE_NAME
terraform show -no-color -json $FILE_NAME | jq . > $FILE_NAME.json
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)