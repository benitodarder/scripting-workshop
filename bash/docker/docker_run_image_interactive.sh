#!/bin/bash
set +x

if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <Image name>"
	exit 1
fi 

set +x
IMAGE="$1"
shift

docker run -i -t "$@" "$IMAGE" 