param (
    [Parameter(Mandatory=$true)][string]$PROFILE,
    [Parameter(Mandatory=$true)][string]$BACKEND_FILE    
)

Set-PSDebug -Trace 1

if ( "ENVIRONMENT" -ne $PROFILE ) {
  $env:AWS_PROFILE=$PROFILE
}

terraform fmt
terraform init -backend-config="$BACKEND_FILE" -upgrade -reconfigure

if ( "ENVIRONMENT" -ne $PROFILE ) {
  Remove-Item env:AWS_PROFILE
}

Set-PSDebug -Trace 0