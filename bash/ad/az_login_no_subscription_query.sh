#!/bin/bash
set -euo pipefail

if [ "$#" -ne 0 ]; then
  echo "Login on Azure without subscriptions querying the tenant id."
  echo "usage: "$0".sh"
  exit 1
fi
set -x 

az login --allow-no-subscriptions --query "[].tenantId"  --output tsv
