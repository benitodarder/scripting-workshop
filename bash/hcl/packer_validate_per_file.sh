#!/bin/bash
set +x
if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <Variables file> <Optional arguments>"
	exit 1
fi 

VARIABLES_FILE=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set +x
packer fmt .
packer validate -var-file="$VARIABLES_FILE" "$@" .
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)