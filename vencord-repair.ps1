# Paths
$vencord = "C:\scripts\vencord-cli.exe"
$discordPath = "C:\Users\$env:USERNAME\AppData\Local\Discord"
$discordUpdater = "$discordPath\Update.exe"
$discordArgs = "--processStart Discord.exe"

# 1. Update Vencord
Write-Host "Updating Vencord..."
& $vencord -update-self

# 2. Kill Discord if running
$discordProcess = Get-Process -Name "Discord" -ErrorAction SilentlyContinue
if ($discordProcess) {
    Write-Host "Discord is running. Killing process..."
    Stop-Process -Name "Discord" -Force
    Start-Sleep -Seconds 2
}

# 3. Repair Vencord with auto-selected location
Write-Host "Repairing Vencord..."
& $vencord -repair -location "$discordPath"

# 4. Restart Discord
Write-Host "Reopening Discord..."
Start-Process $discordUpdater -ArgumentList $discordArgs
