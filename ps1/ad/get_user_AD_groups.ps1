# Discover current domain

$Domain = $env:USERDNSDOMAIN
$DC = (nltest /dsgetdc:$Domain | Select-String 'DC:').ToString().Split('\')[-1].Trim()

$DN = ($Domain.Split('.') | ForEach-Object { "DC=$_" }) -join ','

$Root = [ADSI]"LDAP://$DC/$DN"

$Searcher = New-Object System.DirectoryServices.DirectorySearcher($Root)
$Searcher.Filter = "(sAMAccountName=$env:USERNAME)"

$Result = $Searcher.FindOne()

$Result.Properties.memberof |
    ForEach-Object {
        ($_ -split ',')[0] -replace '^CN='
    } |
    Sort-Object