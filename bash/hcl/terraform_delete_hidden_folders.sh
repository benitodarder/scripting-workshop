#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <Root folder>"
	exit 1
fi 

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set -x
find $1 -type d -iname .terraform  -exec rm -rf {} \;
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
