#!/bin/bash

if [ "$#" -ne 2 ]; then
	echo "usage: "$0".sh <Project ID or ENVIRONMENT to get from current config> <Pool id.>"
	exit 1
fi 
set -x

PROJECT_ID=$1
if [ "ENVIRONMENT" == "$PROJECT_ID" ]; then
  PROJECT_ID="$(gcloud config get-value project)"
fi
shift
POOL_ID=$1
shift	

gcloud iam workload-identity-pools providers list \
--project="$PROJECT_ID" \
--location="global" \
--workload-identity-pool="$POOL_ID" \
--format="table(
name.basename():label=PROVIDER,
state,
disabled,
aws.accountId:label=AWS_ACCOUNT,
oidc.issuerUri:label=OIDC_ISSUER,
saml.idpMetadataXml.yesno(yes=SAML,no=''):label=SAML,
x509.trustStore.yesno(yes=X509,no=''):label=X509
)"