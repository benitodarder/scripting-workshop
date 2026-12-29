echo off

set ARGS_COUNT=0
for %%x in (%*) do Set /A ARGS_COUNT+=1

if %ARGS_COUNT% NEQ 2 (
  echo %0.bat "<AWS profile required. Use ENVIRONMENT for default credentials provider chain.> <Secret name required>"
  exit /b 1
)



set PROFILE=%1
if "ENVIRONMENT" NEQ %PROFILE% (
  set ARG_PROFILE=--profile %PROFILE%
)
shift
set SECRET_ID=%1
shift 

echo on
aws  secretsmanager get-secret-value --secret-id %SECRET_ID% %ARG_PROFILE% | jq -r ".SecretString"

