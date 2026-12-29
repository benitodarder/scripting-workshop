param (
    [Parameter(Mandatory=$true)][string]$PROFILE,
    [Parameter(Mandatory=$true)][string]$WORKSPACE
)

Set-PSDebug -Trace 1

if ( "ENVIRONMENT" -ne $PROFILE ) {
  $env:AWS_PROFILE=$PROFILE
}

terraform workspace select $WORKSPACE
terraform fmt
terraform destroy

if ( "ENVIRONMENT" -ne $PROFILE ) {
  Remove-Item env:AWS_PROFILE
}

Set-PSDebug -Trace 0