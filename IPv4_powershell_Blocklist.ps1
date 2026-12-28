#Belligerent Countries IPblocklist Powershell installer
$Path = ".\split"
$targetParts=Get-ChildItem -Path $Path -Name
foreach ($part in $targetParts)
{
    Start-Sleep -Milliseconds 250
    Write-Host $part
    $partArray = Get-Content .\split\$part
    Start-Sleep -Milliseconds 250
    New-NetFirewallRule -DisplayName "Block $part" -Direction Inbound -Action Block -RemoteAddress $partArray
    Write-Host "Block $part rule created for Inbound traffic prevention"
    Start-Sleep -Milliseconds 250
    New-NetFirewallRule -DisplayName "Block $part" -Direction Outbound -Action Block -RemoteAddress $partArray
    Write-Host "Block $part rule created for Outbound traffic prevention"
}
exit 0
