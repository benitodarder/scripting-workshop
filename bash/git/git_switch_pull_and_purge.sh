#!/bin/bash

if [ "$#" -ne 1 ]; then
	echo "usage: "$0" <Branch>"
	exit 1		
fi 

set -x


BRANCH=$1
shift

git switch "$BRANCH"
git pull
git_purge_branches.sh