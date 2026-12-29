#!/bin/bash
set +x

if [ "$#" -lt 5 ]; then
    echo "usage: $0 <Profile or ENVIRONMENT> <Parameter name quoted> <Parameter content file> <Tags JSON file> <Description quoted>"
    exit 1
fi
set +x

PROFILE=$1
if [ "$PROFILE" != "ENVIRONMENT" ]; then
  ARG_PROFILE="--profile $PROFILE"
else
  ARG_PROFILE=""
fi
shift

PARAMETER_NAME=$1
shift
PARAMETER_CONTENT=$1
shift
TAGS_FILE=$1
shift
DESCRIPTION=$1
shift

# Convert JSON array into AWS CLI tag format
TAGS_ARGS=$(jq -r '.[] | "Key=\(.Key),Value=\(.Value)"' "$TAGS_FILE")

aws ssm put-parameter --name "$PARAMETER_NAME" --type "SecureString" --value file://"$PARAMETER_CONTENT" --description "$DESCRIPTION" --tags $TAGS_ARGS $ARG_PROFILE "$@"