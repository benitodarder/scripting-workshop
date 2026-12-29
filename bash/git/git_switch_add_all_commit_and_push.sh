#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0" <Branch> <Commit message between quotes>"
	exit 1		
fi 

set -x


BRANCH=$1
shift
MESSAGE=$1
shift

git switch -c "$BRANCH"
git_add_all_commit_and_push.sh "$MESSAGE"	
git push --set-upstream origin "$BRANCH"
