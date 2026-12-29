param (
    [Parameter(Mandatory=$true)][string]$PROFILE,
    [Parameter(Mandatory=$true)][string]$BUCKET_NAME,
    [Parameter(Mandatory=$true)][string]$KEY,
    [Parameter(Mandatory=$true)][string]$LOCAL_PATH
)

Set-PSDebug -Trace 1

if ( "ENVIRONMENT" -ne $PROFILE ) {
  $env:AWS_PROFILE=$PROFILE
}

aws s3 cp $LOCAL_PATH s3://$BUCKET_NAME/$KEY --recursive 

if ( "ENVIRONMENT" -ne $PROFILE ) {
  Remove-Item env:AWS_PROFILE
}

Set-PSDebug -Trace 0
