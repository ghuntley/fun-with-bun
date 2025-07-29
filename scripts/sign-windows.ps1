# PowerShell script for signing Windows binaries
# Requires Windows SDK and code signing certificate

param(
    [string]$CertificatePath = $env:WINDOWS_CERT_PATH,
    [string]$CertificatePassword = $env:WINDOWS_CERT_PASSWORD,
    [string]$TimestampUrl = "http://timestamp.digicert.com"
)

Write-Host "🔐 Code signing Windows binaries..." -ForegroundColor Green

# Check if signtool is available
$signtool = Get-Command signtool.exe -ErrorAction SilentlyContinue
if (-not $signtool) {
    Write-Host "❌ signtool.exe not found. Install Windows SDK." -ForegroundColor Red
    Write-Host "Download from: https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/"
    exit 1
}

# Check certificate
if (-not $CertificatePath -or -not (Test-Path $CertificatePath)) {
    Write-Host "❌ Certificate not found. Set WINDOWS_CERT_PATH environment variable." -ForegroundColor Red
    Write-Host "Example: `$env:WINDOWS_CERT_PATH = 'C:\path\to\certificate.pfx'"
    exit 1
}

# Sign Windows binaries
Get-ChildItem -Path "dist\fizzbuzz-windows-*.exe" | ForEach-Object {
    Write-Host "✍️  Signing $($_.Name)..." -ForegroundColor Yellow
    
    $signArgs = @(
        "sign"
        "/f", $CertificatePath
        "/fd", "SHA256"
        "/tr", $TimestampUrl
        "/td", "SHA256"
        "/v"
        $_.FullName
    )
    
    if ($CertificatePassword) {
        $signArgs += "/p", $CertificatePassword
    }
    
    & signtool.exe @signArgs
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Successfully signed $($_.Name)" -ForegroundColor Green
        
        # Verify signature
        Write-Host "🔍 Verifying signature..." -ForegroundColor Cyan
        & signtool.exe verify /pa /v $_.FullName
    } else {
        Write-Host "❌ Failed to sign $($_.Name)" -ForegroundColor Red
        exit 1
    }
}

Write-Host "🎉 Windows code signing complete!" -ForegroundColor Green
