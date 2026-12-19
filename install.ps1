
$ErrorActionPreference = "Stop"

$FileId = "1zfXLsNYh9_zvZSH_-PHYpf_x-xwWBH8j"
$DownloadUrl = "https://drive.google.com/uc?export=download&id=$FileId"

$InstallPath = "$env:USERPROFILE\ENG7144"
$ZipPath = "$env:TEMP\ENG7144.zip"

Write-Host "=== ENG7144 Materials Downloader ===" -ForegroundColor Cyan

try {
    Write-Host "Downloading ENG7144 materials..."

    Invoke-WebRequest -Uri $DownloadUrl -OutFile $ZipPath

    if (-not (Test-Path $ZipPath) -or (Get-Item $ZipPath).Length -eq 0) {
        throw "Download failed or the ZIP file is empty."
    }

    Write-Host "Extracting materials..."

    New-Item -ItemType Directory -Path $InstallPath -Force | Out-Null

    Expand-Archive -LiteralPath $ZipPath -DestinationPath $InstallPath -Force

    Write-Host ""
    Write-Host "Download completed successfully!" -ForegroundColor Green
    Write-Host "Saved to: $InstallPath"
}
finally {
    if (Test-Path $ZipPath) {
        Remove-Item $ZipPath -Force
    }
}
