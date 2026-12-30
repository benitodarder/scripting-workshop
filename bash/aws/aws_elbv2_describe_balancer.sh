#!/bin/bash
set +x

if [ "$#" -lt 2 ]; then
	echo "usage: "$0".sh <Profile. Use ENVIRONMENT for default credential provider chain> <ALB ARN, mandatory> <Optional arguments>"
	exit 1
fi 
set +x

PROFILE=$1
if [ "ENVIRONMENT" != "$PROFILE" ]; then
  ARG_PROFILE="--profile "$PROFILE
fi
shift
ALB_ARN=$1
shift

 aws elbv2 describe-load-balancers --load-balancer-arns "$ALB_ARN" $ARG_PROFILE --no-cli-pager "$@"