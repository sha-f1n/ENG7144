
$ErrorActionPreference = "Stop"

$FolderUrl = "https://drive.google.com/drive/folders/1Jlc_6XBY_Q3X3-eelFwAW9uL-BIoXsqs"
$InstallPath = "$env:USERPROFILE\ENG7144"
$TempPath = "$env:TEMP\ENG7144_Download"

Write-Host "=== ENG7144 Materials Downloader ===" -ForegroundColor Cyan

# Check Python
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw "Python is not installed or not available in PATH."
}

# Check and install gdown
Write-Host "Checking gdown..."

python -m pip install --user gdown

if ($LASTEXITCODE -ne 0) {
    throw "Could not install gdown."
}

# Create temporary directory
New-Item -ItemType Directory -Path $TempPath -Force | Out-Null
New-Item -ItemType Directory -Path $InstallPath -Force | Out-Null

# Download Google Drive folder
Write-Host "Downloading ENG7144 materials..." -ForegroundColor Cyan

python -m gdown --folder $FolderUrl -O $TempPath

if ($LASTEXITCODE -ne 0) {
    throw "Download failed. Check Google Drive permissions."
}

# Copy downloaded materials without deleting existing files
Write-Host "Installing materials..."

Copy-Item "$TempPath\*" $InstallPath -Recurse -Force

# Cleanup
Remove-Item $TempPath -Recurse -Force

Write-Host ""
Write-Host "Download completed successfully!" -ForegroundColor Green
Write-Host "Saved to: $InstallPath"
