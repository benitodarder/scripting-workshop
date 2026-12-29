#!/bin/bash
if [ "$#" -ne 3 ]; then
	echo "usage: "$0" <AWS profile, madatory> <Workspace> <Output secret key>"
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  export AWS_PROFILE=$PROFILE
fi
shift	
export WORKSPACE=$1
shift
export SECRET=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

terraform workspace select $WORKSPACE
terraform output --raw $SECRET  | tr -d '"' | base64 --decode | gpg --decrypt --pinentry-mode=loopback

echo
echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)