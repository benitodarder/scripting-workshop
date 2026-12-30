#!/bin/bash
set -euo pipefail

if [ "$#" -ne 0 ]; then
  echo "Logout on Azure without subscriptions."
  echo "usage: "$0".sh"
  exit 1
fi
set -x 

az logout
az account clear
az account show

