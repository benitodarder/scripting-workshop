#!/usr/bin/env bash

set -euo pipefail

usage() {
  echo "Usage: $0 <AWS profile. Required.> <Instance identifier. Required>"
  echo "Do not forget to restart the SSM service from within the instance, or reboot it completely"
  exit 1
}

[[ $# -eq 2 ]] || usage

PROFILE="$1"
shift
INSTANCE_ID="$1"
shift

echo "[INFO] Retrieving current instance profile association..."

ASSOC_JSON=$(
  aws ec2 describe-iam-instance-profile-associations \
    --filters "Name=instance-id,Values=${INSTANCE_ID}" \
    --profile "$PROFILE"
)

ASSOC_ID=$(echo "$ASSOC_JSON" | jq -r '.IamInstanceProfileAssociations[0].AssociationId')
PROFILE_ARN=$(echo "$ASSOC_JSON" | jq -r '.IamInstanceProfileAssociations[0].IamInstanceProfile.Arn')

if [[ "$ASSOC_ID" == "null" || -z "$ASSOC_ID" ]]; then
  echo "[ERROR] No instance profile association found for $INSTANCE_ID"
  exit 1
fi

PROFILE_NAME="${PROFILE_ARN##*/}"

echo "[INFO] Association ID : $ASSOC_ID"
echo "[INFO] Profile Name   : $PROFILE_NAME"

echo "[INFO] Disassociating instance profile..."

aws ec2 disassociate-iam-instance-profile \
  --association-id "$ASSOC_ID" \
  --profile "$PROFILE" >/dev/null

echo "[INFO] Waiting for disassociation..."

while aws ec2 describe-iam-instance-profile-associations \
  --filters "Name=instance-id,Values=${INSTANCE_ID}" \
  --profile "$PROFILE" \
  --query 'IamInstanceProfileAssociations[0].State' \
  --output text 2>/dev/null | grep -qv "None"
do
  sleep 5
done

echo "[INFO] Reassociating instance profile..."

aws ec2 associate-iam-instance-profile \
  --instance-id "$INSTANCE_ID" \
  --iam-instance-profile "Name=${PROFILE_NAME}" \
  --profile "$PROFILE" >/dev/null

echo "[INFO] Waiting for association..."

until [[ "$(
  aws ec2 describe-iam-instance-profile-associations \
    --filters "Name=instance-id,Values=${INSTANCE_ID}" \
    --profile "$PROFILE" \
    --query 'IamInstanceProfileAssociations[0].State' \
    --output text 2>/dev/null
)" == "associated" ]]
do
  sleep 5
done

echo "[SUCCESS] Instance profile successfully reattached."

aws ec2 describe-iam-instance-profile-associations \
  --filters "Name=instance-id,Values=${INSTANCE_ID}" \
  --profile "$PROFILE" \
  --output table