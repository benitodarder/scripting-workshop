#!/bin/bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Checks Microsoft AD credentials. Install using: sudo yum install -y openldap-clients"
  echo "usage: "$0".sh <Username> <Password> <Domain>"
  exit 1
fi
set +x 

USER_NAME="$1"
shift
PASSWORD="$1"
shift
DOMAIN="$1"
shift

ldapwhoami -x -D $USER_NAME -w $PASSWORD -H ldap://$DOMAIN