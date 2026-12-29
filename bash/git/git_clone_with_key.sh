#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <URL> <Path to key>"
	exit 1
fi 

URL="$1"
shift
PRIVATE_KEY="$1"
shift

git clone "$URL" --config core.sshCommand="ssh -i $PRIVATE_KEY"