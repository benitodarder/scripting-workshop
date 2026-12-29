#!/usr/bin/env bash

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <Profile. Use ENVIRONMENT for default credential provider chain> <AWS S3 bucket>" >&2
    exit 1
fi

PROFILE=$1
ARG_PROFILE=()
if [ "$PROFILE" != "ENVIRONMENT" ]; then
    ARG_PROFILE=(--profile "$PROFILE")
fi
shift
BUCKET_ORIGIN=$1
shift

TEST_FILE=$(mktemp /tmp/s3-speed-test.XXXXXX)
TEST_KEY_CP="speed-test-cp"
TEST_KEY_PUT="speed-test-put"

cleanup() {
    aws s3 rm "s3://$BUCKET_ORIGIN/$TEST_KEY_CP" "${ARG_PROFILE[@]}" >/dev/null 2>&1 || true
    aws s3 rm "s3://$BUCKET_ORIGIN/$TEST_KEY_PUT" "${ARG_PROFILE[@]}" >/dev/null 2>&1 || true
    rm -f "$TEST_FILE"
}
trap cleanup EXIT

set -x

# Generate a 100 MiB test file
dd if=/dev/urandom of="$TEST_FILE" bs=1M count=100 status=progress

# Test 1: aws s3 cp
echo "=== Testing aws s3 cp ==="
time aws s3 cp "$TEST_FILE" "s3://$BUCKET_ORIGIN/$TEST_KEY_CP" "${ARG_PROFILE[@]}"

# Test 2: aws s3api put-object
echo "=== Testing aws s3api put-object ==="
time aws s3api put-object \
    --bucket "$BUCKET_ORIGIN" \
    --key "$TEST_KEY_PUT" \
    --body "$TEST_FILE" \
    "${ARG_PROFILE[@]}"

set +x
