# aws_secretsmanager_get_binary_value.ps1
#
# usage: <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name/arn> <Output file> <Optional arguments>
#
# Examples:
#   .\aws_secretsmanager_get_binary_value.ps1 ENVIRONMENT mysecret .\out.bin --region eu-west-1
#   .\aws_secretsmanager_get_binary_value.ps1 myprofile arn:aws:secretsmanager:...:secret:xyz C:\temp\out.bin
#
# Notes:
# - Retrieves SecretBinary (Base64) and writes decoded bytes to the output file.
# - Prints only safe confirmation (path/bytes/hash). Does NOT print secret contents.

if ($args.Count -lt 3) {
    Write-Host ("usage: {0} <Profile. Use ENVIRONMENT for default credential provider chain> <Secret name/arn> <Output file> <Optional arguments>" -f $MyInvocation.MyCommand.Name)
    exit 1
}

# bash: set -x (trace execution)
Set-PSDebug -Trace 1

$PROFILE     = $args[0]
$SECRET_ID   = $args[1]
$OUTPUT_FILE = $args[2]

# Remaining args (bash: "$@")
$EXTRA_ARGS = @()
if ($args.Count -gt 3) {
    $EXTRA_ARGS = $args[3..($args.Count - 1)]
}

# Resolve output path deterministically:
# - If OUTPUT_FILE is absolute, keep it
# - If relative (including .\file), resolve relative to the current PowerShell location ($PWD)
$cwd = (Get-Location).ProviderPath
if ([System.IO.Path]::IsPathRooted($OUTPUT_FILE)) {
    $OutFull = $OUTPUT_FILE
} else {
    $normalized = $OUTPUT_FILE -replace '^[.][\\/]', ''   # strip leading .\ or ./
    $OutFull = Join-Path $cwd $normalized
}

# Build AWS CLI args safely as an array (handles spaces properly)
$awsArgs = @(
    "secretsmanager", "get-secret-value",
    "--secret-id", $SECRET_ID,
    "--query", "SecretBinary",
    "--output", "text"
)

# Only include --profile if not using default credential chain
if ($PROFILE -ne "ENVIRONMENT") {
    $awsArgs += @("--profile", $PROFILE)
}

# Append optional passthrough args (e.g. --region, --endpoint-url, etc.)
if ($EXTRA_ARGS.Count -gt 0) {
    $awsArgs += $EXTRA_ARGS
}

# Call AWS CLI and capture output.
# Normalize to a single string in case PowerShell captures multiple lines.
$b64 = ((& aws @awsArgs) 2>&1) -join ""
$exitCode = $LASTEXITCODE

if ($exitCode -ne 0) {
    Set-PSDebug -Trace 0
    Write-Error ("aws cli failed with exit code {0}. Output: {1}" -f $exitCode, $b64)
    exit $exitCode
}

# AWS can return "None"/"null"/empty if SecretBinary is not set (secret stored as SecretString)
if ([string]::IsNullOrWhiteSpace($b64) -or $b64 -eq "None" -or $b64 -eq "null") {
    Set-PSDebug -Trace 0
    throw "SecretBinary is empty. This secret may be stored as SecretString instead of SecretBinary."
}

# Decode Base64 -> bytes using built-in .NET
try {
    $bytes = [System.Convert]::FromBase64String($b64)
} catch {
    Set-PSDebug -Trace 0
    throw ("Failed to decode SecretBinary as Base64. Error: {0}" -f $_.Exception.Message)
}

# Ensure output directory exists
$outDir = Split-Path -Parent $OutFull
if ($outDir -and -not (Test-Path -LiteralPath $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}

# Write bytes
[System.IO.File]::WriteAllBytes($OutFull, $bytes)

# Safe confirmation output (no secret revealed)
$len  = (Get-Item -LiteralPath $OutFull).Length
$hash = (Get-FileHash -LiteralPath $OutFull -Algorithm SHA256).Hash

Set-PSDebug -Trace 0

Write-Host "Wrote file : $OutFull"
Write-Host "Bytes      : $len"
Write-Host "SHA256     : $hash"

exit 0
