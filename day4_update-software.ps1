# Update-Software.ps1
# Updates installed software using winget

Write-Host "=== Software Update Script ===" -ForegroundColor Cyan
Write-Host "Checking for available updates...`n"

# Update winget sources first
Write-Host "[1/3] Updating winget sources..." -ForegroundColor Yellow
winget source update

# List available upgrades
Write-Host "`n[2/3] Available upgrades:" -ForegroundColor Yellow
winget upgrade

# Perform the upgrades
Write-Host "`n[3/3] Installing updates..." -ForegroundColor Yellow
$confirm = Read-Host "Proceed with all updates? (Y/N)"

if ($confirm -eq 'Y' -or $confirm -eq 'y') {
    winget upgrade --all --accept-package-agreements --accept-source-agreements --disable-interactivity
    Write-Host "`nUpdates completed!" -ForegroundColor Green
} else {
    Write-Host "Update cancelled." -ForegroundColor Red
}

# Optional: Also check Windows Update
Write-Host "`n=== Checking Windows Updates ===" -ForegroundColor Cyan
if (Get-Module -ListAvailable -Name PSWindowsUpdate) {
    Get-WindowsUpdate -AcceptAll -Install -AutoReboot
} else {
    Write-Host "PSWindowsUpdate module not installed. Skipping Windows Update." -ForegroundColor DarkGray
    Write-Host "To enable: Install-Module PSWindowsUpdate -Force"
}
