#!/bin/bash
if [ "$#" -ne 2 ]; then
	echo "usage: "$0" <AWS profile, madatory> <File path>"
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

set -x
terraform_init_new_workspace_aws_per_profile_and_workspace.sh $AWS_PROFILE $WORKSPACE && \
terraform_apply_aws_per_profile_and_workspace.sh $AWS_PROFILE $WORKSPACE
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)