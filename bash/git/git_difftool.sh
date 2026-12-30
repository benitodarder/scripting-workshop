#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <Commit hash or branch. Mandatory> <Commit hash 2. Optional, only valid when first argument is a commit hash.> <File name. Mandatory.>"
	exit 1
fi 

set +x

git difftool $@