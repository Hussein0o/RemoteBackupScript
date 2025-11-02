# PowerShell script to perform system image backup from remote machines
$computers = @(
    "10.10.11.230",
    "10.10.11.227",
    "10.10.11.224",
    "10.10.11.222",
    "10.10.11.228",
    "10.10.11.221",
    "10.10.11.220",
    "10.10.11.229",
    "10.10.11.225"
)

$backupShare = "\\biscod019\img"

# Prompt for credentials to access remote machines
$cred = Get-Credential

foreach ($ip in $computers) {
    $remotePath = "$backupShare\$ip"
    $scriptBlock = {
        param($remotePath)
        wbadmin start backup -backupTarget:$remotePath -include:C: -allCritical -quiet
    }

    Write-Host "Starting backup for $ip..." -ForegroundColor Cyan
    Invoke-Command -ComputerName $ip -Credential $cred -ScriptBlock $scriptBlock -ArgumentList $remotePath
}
