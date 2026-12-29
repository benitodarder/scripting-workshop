#!/bin/bash
set -xeuo pipefail

gcloud config get-value auth/impersonate_service_account
