#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <Container id.>"
	exit 1
fi 

set -x
CONTAINER="$1"
shift

docker exec -it "$CONTAINER" /bin/bash