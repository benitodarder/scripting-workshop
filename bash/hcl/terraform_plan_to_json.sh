#!/bin/bash
if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <Input plan> <Output JSON. Extension added by script.>"
	exit 1
fi 

export INPUT=$1
shift	
export OUTPUT=$1
shift

T0=$(date +%s%3N)
echo "Starting at: "$(date)
echo "Please check script is called within IAC project folder..."

set -x
terraform show -no-color -json $INPUT | jq . > $OUTPUT.json
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)