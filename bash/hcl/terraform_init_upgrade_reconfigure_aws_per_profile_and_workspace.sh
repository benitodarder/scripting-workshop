#!/bin/bash
set +x
if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <AWS profile, madatory> <File path> <Other optional arguments>"
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  export AWS_PROFILE=$PROFILE
fi
shift	
export WORKSPACE=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
terraform fmt
terraform init  -backend-config=workspaces/$WORKSPACE/backend.tfvars -upgrade -reconfigure "$@"
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
