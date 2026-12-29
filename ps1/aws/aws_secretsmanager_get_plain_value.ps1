param (
    [Parameter(Mandatory=$true)][string]$PROFILE,
    [Parameter(Mandatory=$true)][string]$SECRET_ID
)

Set-PSDebug -Trace 1

if ( "ENVIRONMENT" -ne $PROFILE ) {
  $env:AWS_PROFILE=$PROFILE
}

aws  secretsmanager get-secret-value --secret-id $SECRET_ID | cmd /c 'jq -r ".SecretString"'

if ( "ENVIRONMENT" -ne $PROFILE ) {
  Remove-Item env:AWS_PROFILE
}


Set-PSDebug -Trace 0
