# Step 4 - run in PowerShell (Windows), not in Ubuntu.
# Restarts WSL so your new docker group membership takes effect, then reopens Ubuntu.
#
# Run: powershell -ExecutionPolicy Bypass -File .\04-windows-restart-ubuntu.ps1

wsl --shutdown
wsl -d Ubuntu-24.04 --cd ~
