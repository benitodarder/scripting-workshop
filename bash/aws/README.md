# Infrastructure / scripting / solution / shell / utils / bash / aws

Questionable utility scripts to speed up AWS operations.

It assumes the system has already installed and configured:

* AWS CLI
* AWS System Manager Plugin
* AWS credentials file for not SSO authentication.
* Scripts accept *ENVIRONMENT* as first argument, so the script will use the credentials obtained using the default provider credentials chain, *https://docs.aws.amazon.com/sdkref/latest/guide/standardized-credentials.html#credentialProviderChain*.
* **jq**: Command must be available in the path.
