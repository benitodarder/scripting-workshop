#!/bin/bash

if [ "$#" -lt 1 ]; then
	echo "usage: "$0" <Commit message between quotes>"
	exit 1
fi 

set -x

MESSAGE=$1
shift

git add .
git commit -m "$MESSAGE"
git push