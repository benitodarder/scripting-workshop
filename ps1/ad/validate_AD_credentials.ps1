param (
    [string]$DOMAIN,
    [string]$USERNAME,
    [Parameter(Mandatory=$false)][string]$PASSWORD,
    [Parameter(Mandatory=$false)][SecureString]$SECUREPASSWORD
)


if (-not $DOMAIN -or -not $USERNAME) {
    Write-Host ''
    Write-Host 'Usage:'
    Write-Host '  .\validate_AD_credentials.ps1 -DOMAIN <domain> -USERNAME <user> [-PASSWORD <pass> | -SECUREPASSWORD <secure>]'
    Write-Host ''
    Write-Host 'If no -PASSWORD or -SECUREPASSWORD are provided, you will be prompted to introduce it.'
    Write-Host ''
    Write-Host 'Examples:'
    Write-Host '  .\validate_AD_credentials.ps1 -DOMAIN example.com -USERNAME jane.doe'
    Write-Host '  .\validate_AD_credentials.ps1 -DOMAIN example.com -USERNAME jane.doe -PASSWORD MyPass123'
    Write-Host ''
    Write-Host 'To convert your password to a secure string you can use:'
    Write-Host '  .\$sec=ConvertTo-SecureString "sssshhh...Secret" -AsPlainText -Force'
    Write-Host '  .\validate_AD_credentials.ps1 -DOMAIN example.com -USERNAME jane.doe -SECUREPASSWORD $sec'
    exit
}


if (-not $PASSWORD -and -not $SECUREPASSWORD) {
    $SECUREPASSWORD = Read-Host "Enter password" -AsSecureString
}

if ($SECUREPASSWORD) {
    $BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($SECUREPASSWORD)
    $PASSWORD = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)
}

Add-Type -AssemblyName System.DirectoryServices.AccountManagement

$context = New-Object System.DirectoryServices.AccountManagement.PrincipalContext(
    [System.DirectoryServices.AccountManagement.ContextType]::Domain,
    $DOMAIN
)

if ($context -eq $null) {
  Write-Host ("Could not contact domain {0}." -f $DOMAIN)
} else {
  $isValid = $context.ValidateCredentials($USERNAME, $PASSWORD)
  Write-Host ("Are provided credentials for {0} valid? {1}" -f $DOMAIN, $isValid)
}