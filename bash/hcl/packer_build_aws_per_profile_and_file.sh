#!/bin/bash
set +x
if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <AWS profile>  <Variables file> <Optional arguments>"
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  export AWS_PROFILE=$PROFILE
fi
shift
VARIABLES_FILE=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
packer fmt .
packer build -var-file="$VARIABLES_FILE" "$@" .
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)