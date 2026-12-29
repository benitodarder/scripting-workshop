# create-secret.ps1
# PowerShell port of the bash script:
# usage: <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name> <Secret string file> <Tags file> <Description>

if ($args.Count -ne 5) {
    Write-Host ("usage: {0} <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name> <Secret string file> <Tags file> <Description, double quote enclosed>" -f $MyInvocation.MyCommand.Name)
    exit 1
}

# bash: set -x  (trace execution)
Set-PSDebug -Trace 1

$PROFILE     = $args[0]
$SECRET_NAME = $args[1]
$SECRET_FILE = $args[2]
$TAGS_FILE   = $args[3]
$DESCRIPTION = $args[4]

# Build AWS CLI arguments as an array (safe for spaces)
$awsArgs = @(
    "secretsmanager", "create-secret",
    "--tags", "file://$TAGS_FILE",
    "--name", $SECRET_NAME,
    "--secret-binary", "fileb://$SECRET_FILE",
    "--description", $DESCRIPTION
)

# Only include --profile if not using default credential chain
if ($PROFILE -ne "ENVIRONMENT") {
    $awsArgs += @("--profile", $PROFILE)
}

# Execute
& aws @awsArgs
$exit = $LASTEXITCODE

# turn off tracing
Set-PSDebug -Trace 0

exit $exit