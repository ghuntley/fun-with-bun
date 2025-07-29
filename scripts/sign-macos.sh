#!/bin/bash

# Code signing script for macOS binaries
# Requires Apple Developer Certificate

set -e

# Configuration
IDENTITY="${MACOS_SIGNING_IDENTITY:-Developer ID Application}"
ENTITLEMENTS_FILE="scripts/entitlements.plist"

echo "🔐 Code signing macOS binaries..."

# Check if signing identity is available
if ! security find-identity -v -p codesigning | grep "$IDENTITY" > /dev/null; then
    echo "❌ Code signing identity '$IDENTITY' not found"
    echo "Available identities:"
    security find-identity -v -p codesigning
    exit 1
fi

# Create entitlements file if it doesn't exist
if [ ! -f "$ENTITLEMENTS_FILE" ]; then
    mkdir -p scripts
    cat > "$ENTITLEMENTS_FILE" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>com.apple.security.cs.allow-jit</key>
    <true/>
    <key>com.apple.security.cs.allow-unsigned-executable-memory</key>
    <true/>
    <key>com.apple.security.cs.disable-executable-page-protection</key>
    <true/>
</dict>
</plist>
EOF
    echo "📝 Created entitlements file: $ENTITLEMENTS_FILE"
fi

# Sign macOS binaries
for binary in dist/fizzbuzz-macos-*; do
    if [ -f "$binary" ]; then
        echo "✍️  Signing $binary..."
        codesign --force \
                 --options runtime \
                 --entitlements "$ENTITLEMENTS_FILE" \
                 --sign "$IDENTITY" \
                 --timestamp \
                 "$binary"
        
        # Verify signature
        echo "✅ Verifying signature for $binary..."
        codesign --verify --verbose "$binary"
        spctl --assess --verbose "$binary"
    fi
done

echo "🎉 macOS code signing complete!"
