# Step 1 - run in PowerShell (Windows).
# Checks that the NVIDIA GPU and driver can run GeoNeMo's pipeline image.
# The image is built on CUDA 13, which needs a Turing or newer GPU
# (compute capability 7.5 or higher) and an NVIDIA driver 580 or newer.
#
# Run: powershell -ExecutionPolicy Bypass -File .\01-windows-check-gpu-driver.ps1

if (-not (Get-Command nvidia-smi -ErrorAction SilentlyContinue)) {
    Write-Host "nvidia-smi was not found. Install the NVIDIA driver from https://www.nvidia.com/drivers" -ForegroundColor Red
    exit 1
}

$line = nvidia-smi "--query-gpu=name,compute_cap,driver_version" "--format=csv,noheader" | Select-Object -First 1
$name, $cc, $driver = $line.Split(',') | ForEach-Object { $_.Trim() }

Write-Host "GPU:                $name"
Write-Host "Compute capability: $cc  (needs 7.5 or higher)"
Write-Host "Driver version:     $driver  (needs 580 or newer)"

$ok = $true
if ([double]$cc -lt 7.5) {
    Write-Host "FAIL: this GPU is older than Turing, and CUDA 13 does not support it." -ForegroundColor Red
    $ok = $false
}
if ([version]$driver -lt [version]"580.0") {
    Write-Host "FAIL: update the driver from https://www.nvidia.com/drivers (Production Branch), then run this again." -ForegroundColor Red
    $ok = $false
}
if ($ok) {
    Write-Host "PASS: this GPU and driver can run the GeoNeMo pipeline image." -ForegroundColor Green
}
