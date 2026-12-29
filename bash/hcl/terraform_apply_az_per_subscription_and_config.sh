#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
    echo "usage: $0 <Azure Subscription ID or ENVIRONMENT> <Config Path> <Other optional arguments>"
    exit 1
fi

SUBSCRIPTION=$1
if [ "ENVIRONMENT" != "$SUBSCRIPTION" ]; then
    export ARM_SUBSCRIPTION_ID=$SUBSCRIPTION
fi

shift
export CONFIG=$1
shift

T0=$(date +%s%3N)

echo "Starting at: $(date)"
echo "Please check script is called within IAC project folder..."

set +x
terraform fmt
terraform apply --var="environment=$CONFIG"  --var-file=config/$CONFIG/main.tfvars "$@"
set +x

echo "Script took: "$(($(date +%s%3N) - $T0))"ms."
echo "Finished at: "$(date)
