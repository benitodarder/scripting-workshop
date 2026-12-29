#!/bin/bash
set +x
if [ "$#" -lt 3 ]; then
	echo "usage: "$0" <AWS profile>  <Variables file> <Target: linux, windows> <Optional arguments>"
	exit 1
fi 

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  export AWS_PROFILE=$PROFILE
fi
shift
WORKSPACE=$1
shift
TARGET=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
packer fmt .
packer build -var-file=config/"$WORKSPACE"/configuration.pkvars.hcl -only=$TARGET.amazon-ebs.ami "$@" .
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
