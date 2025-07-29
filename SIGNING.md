# Code Signing Guide

This document explains how to code sign the FizzBuzz binaries for distribution.

## Why Code Signing?

- **macOS**: Prevents "unidentified developer" warnings and Gatekeeper blocking
- **Windows**: Avoids SmartScreen warnings and builds user trust
- **Linux**: Optional but provides authenticity verification

## Prerequisites

### macOS Signing

1. **Apple Developer Account** ($99/year)
2. **Developer ID Application Certificate** in Keychain
3. **Xcode Command Line Tools**

```bash
# Install Xcode Command Line Tools
xcode-select --install

# Check available signing identities
security find-identity -v -p codesigning
```

### Windows Signing

1. **Code Signing Certificate** (from CA like DigiCert, Sectigo)
2. **Windows SDK** (includes signtool.exe)

```powershell
# Check if signtool is available
Get-Command signtool.exe

# If not found, install Windows SDK
# Download from: https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/
```

## Usage

### Sign macOS Binaries

```bash
# Set your signing identity (optional, defaults to "Developer ID Application")
export MACOS_SIGNING_IDENTITY="Developer ID Application: Your Name (TEAM_ID)"

# Sign binaries
./scripts/sign-macos.sh
```

### Sign Windows Binaries

```powershell
# Set certificate path and password
$env:WINDOWS_CERT_PATH = "C:\path\to\your\certificate.pfx"
$env:WINDOWS_CERT_PASSWORD = "your_certificate_password"

# Sign binaries
.\scripts\sign-windows.ps1
```

### Complete Build and Sign

```bash
# Build all platforms
./build.sh

# Sign macOS binaries (on macOS)
./scripts/sign-macos.sh

# Sign Windows binaries (on Windows)
# .\scripts\sign-windows.ps1
```

## Notarization (macOS)

For distribution outside the Mac App Store, you may need notarization:

```bash
# Create a ZIP for notarization
zip -r fizzbuzz-macos.zip dist/fizzbuzz-macos-*

# Submit for notarization
xcrun notarytool submit fizzbuzz-macos.zip \
  --apple-id your-apple-id@example.com \
  --team-id YOUR_TEAM_ID \
  --password app-specific-password \
  --wait

# Staple the notarization
xcrun stapler staple dist/fizzbuzz-macos-arm64
xcrun stapler staple dist/fizzbuzz-macos-x64
```

## Certificate Management

### Getting Certificates

**macOS**: 
- Enroll in Apple Developer Program
- Create Developer ID Application certificate in Apple Developer Portal
- Download and install in Keychain Access

**Windows**:
- Purchase from Certificate Authority (DigiCert, Sectigo, etc.)
- Follow CA's validation process
- Receive .pfx/.p12 certificate file

### Security Best Practices

- Store certificates securely
- Use environment variables for passwords
- Consider using CI/CD secret management
- Rotate certificates before expiration
- Keep private keys secure and backed up

## CI/CD Integration

For automated signing in CI/CD:

```yaml
# GitHub Actions example
- name: Sign macOS binaries
  if: runner.os == 'macOS'
  env:
    MACOS_SIGNING_IDENTITY: ${{ secrets.MACOS_SIGNING_IDENTITY }}
  run: ./scripts/sign-macos.sh

- name: Sign Windows binaries  
  if: runner.os == 'Windows'
  env:
    WINDOWS_CERT_PATH: ${{ secrets.WINDOWS_CERT_PATH }}
    WINDOWS_CERT_PASSWORD: ${{ secrets.WINDOWS_CERT_PASSWORD }}
  run: .\scripts\sign-windows.ps1
```
