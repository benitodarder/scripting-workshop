param (
    [Parameter(Mandatory=$true)][string]$PROFILE
)

Set-PSDebug -Trace 1

$env:AWS_PROFILE=$PROFILE
aws sso login --profile $PROFILE

Set-PSDebug -Trace 0
