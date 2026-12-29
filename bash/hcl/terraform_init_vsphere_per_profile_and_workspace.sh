#!/bin/bash
set +x
if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <AWS profile, madatory> <Workspace> <VSphere password: Optional, can be informed by environment variable 'VSPHERE_PASSWORD'> <Other optional arguments>"
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  export AWS_PROFILE=$PROFILE
fi
shift	
export WORKSPACE=$1
shift
if [ "$#" -ge 2 ]; then
  export VSPHERE_USER=$1
  shift	
  export VSPHERE_PASSWORD=$1
  shift
else
  echo "Using VSphere credentials from environment variables"
fi 	
	
T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
terraform fmt
terraform init  -backend-config=config/$WORKSPACE/backend.tfvars -upgrade -reconfigure "$@"
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
