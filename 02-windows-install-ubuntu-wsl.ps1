# Step 2 - run in PowerShell as Administrator (Windows).
# Installs Ubuntu 24.04 under WSL2. Restart Windows if it asks.
#
# Run: powershell -ExecutionPolicy Bypass -File .\02-windows-install-ubuntu-wsl.ps1

$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$isAdmin = (New-Object Security.Principal.WindowsPrincipal($identity)).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "Open PowerShell as Administrator and run this again." -ForegroundColor Red
    exit 1
}

$env:WSL_UTF8 = "1"   # plain text output from wsl.exe
$installed = ((wsl -l -q 2>$null) -join "`n") -match "Ubuntu-24\.04"

if ($installed) {
    Write-Host "Ubuntu-24.04 is already installed."
} else {
    # Leave the window alone until the download reaches 100%.
    wsl --install -d Ubuntu-24.04
    if ($LASTEXITCODE -ne 0) {
        Write-Host "The install did not finish. Trying again with --web-download." -ForegroundColor Yellow
        wsl --install -d Ubuntu-24.04 --web-download
    }
}

wsl -l -v
Write-Host ""
Write-Host "Next: restart Windows if it asked you to. Then open Ubuntu with:"
Write-Host "    wsl -d Ubuntu-24.04 --cd ~"
Write-Host "and create your Linux username and password on first start."
