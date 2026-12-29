#!/bin/bash

if [ "$#" -lt 2 ]; then
	echo "usage: "$0" <User name> <User email>"
	exit 1
fi 

set -x

git config core.bare false
git config core.filemode false
git config core.autocrlf false
git config --global user.name $1
git config --global user.email $2
git config --global credential.helper store
git config pull.rebase false
git config core.hooksPath .githooks
