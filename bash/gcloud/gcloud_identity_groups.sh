#!/bin/bash
set +x
if [ "$#" -ne 1 ]; then
	echo "usage: "$0".sh <User email. Required.> <Optional arguments>"
	exit 1
fi 
set -euo pipefail

EMAIL=$1
shift

gcloud identity groups memberships search-transitive-groups --labels=cloudidentity.googleapis.com/groups.discussion_forum --member-email="$EMAIL" "$@"
