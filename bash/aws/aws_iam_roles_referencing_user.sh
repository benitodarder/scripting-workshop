#!/bin/bash

if [ "$#" -lt 2 ]; then
    echo "usage: $0 <Profile. Use ENVIRONMENT for default credential provider chain> <IAM user name>"
    exit 1
fi

set +x

PROFILE="$1"
if [ "$PROFILE" != "ENVIRONMENT" ]; then
    ARG_PROFILE=(--profile "$PROFILE")
else
    ARG_PROFILE=()
fi

shift
IAM_USER="$1"
shift

ACCOUNT_ID="$(
    aws sts get-caller-identity \
        "${ARG_PROFILE[@]}" \
        --query Account \
        --output text
)"

USER_ARN="arn:aws:iam::${ACCOUNT_ID}:user/${IAM_USER}"

mapfile -t ROLES < <(
    aws iam list-roles \
        "${ARG_PROFILE[@]}" \
        --query 'Roles[].RoleName' \
        --output text |
    tr '\t' '\n'
)

TOTAL_ROLES="${#ROLES[@]}"
CURRENT_ROLE=0

echo "Checking ${TOTAL_ROLES} IAM roles..."

for ROLE_NAME in "${ROLES[@]}"; do
    CURRENT_ROLE=$((CURRENT_ROLE + 1))

    echo "${CURRENT_ROLE} of ${TOTAL_ROLES}: checking ${ROLE_NAME}"

    TRUST_POLICY="$(
        aws iam get-role \
            "${ARG_PROFILE[@]}" \
            --role-name "$ROLE_NAME" \
            --query 'Role.AssumeRolePolicyDocument' \
            --output json
    )"

    if echo "$TRUST_POLICY" | jq -e \
        --arg user "$USER_ARN" \
        --arg account "arn:aws:iam::${ACCOUNT_ID}:root" \
        '.. | strings | select(. == $user or . == $account)' \
        >/dev/null; then
        echo "MATCH: ${ROLE_NAME}"
    fi
done

set -x
