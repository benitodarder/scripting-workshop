param (
    [Parameter(Mandatory=$true)][string]$PROFILE
)

Set-PSDebug -Trace 1

if ( "ENVIRONMENT" -ne $PROFILE ) {
  $env:AWS_PROFILE=$PROFILE
}

aws ec2 describe-instances --query 'Reservations[].Instances[].[LaunchTime,ImageId, InstanceId,InstanceType,Tags[?Key==`Name`]| [0].Value,State.Name]' --output table --no-cli-pager

if ( "ENVIRONMENT" -ne $PROFILE ) {
  Remove-Item env:AWS_PROFILE
}

Set-PSDebug -Trace 0
