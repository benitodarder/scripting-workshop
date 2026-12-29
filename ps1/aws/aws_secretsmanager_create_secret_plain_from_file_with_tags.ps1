param (
    [Parameter(Mandatory=$true)][string]$PROFILE,
    [Parameter(Mandatory=$true)][string]$SECRET_NAME,
    [Parameter(Mandatory=$true)][string]$SECRET_FILE,
    [Parameter(Mandatory=$true)][string]$TAGS_FILE,
    [Parameter(Mandatory=$true)][string]$DESCRIPTION
)

Set-PSDebug -Trace 1

if ( "ENVIRONMENT" -ne $PROFILE ) {
  $env:AWS_PROFILE=$PROFILE
}

aws  secretsmanager create-secret --tags file://$TAGS_FILE --name $SECRET_NAME --secret-string file://$SECRET_FILE --description "$DESCRIPTION"

if ( "ENVIRONMENT" -ne $PROFILE ) {
  Remove-Item env:AWS_PROFILE
}

Set-PSDebug -Trace 0
