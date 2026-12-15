#!/bin/bash
set -euo pipefail

CONFIG="${1:-Release}"

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

echo "==> Building AirCard17 ($CONFIG)..."
rm -rf build/DerivedData build/Payload build/*.app build/*.ipa
mkdir -p build

xcodebuild -project AirCard-iOS.xcodeproj \
    -scheme AirCard-iOS \
    -configuration "$CONFIG" \
    -derivedDataPath build/DerivedData \
    -destination 'generic/platform=iOS' \
    clean build \
    CODE_SIGN_IDENTITY="" CODE_SIGNING_REQUIRED=NO CODE_SIGN_ENTITLEMENTS="" CODE_SIGNING_ALLOWED="NO"

APP_PATH="$(find build/DerivedData/Build/Products -maxdepth 3 -name "*.app" -type d ! -name "*Tests.app" | head -n 1)"
if [ -z "$APP_PATH" ] || [ ! -d "$APP_PATH" ]; then
    echo "Error: application bundle not found in DerivedData"
    exit 1
fi

echo "==> Packaging IPA..."
cp -R "$APP_PATH" build/AirCard17.app

# Clean any existing signature
rm -rf build/AirCard17.app/_CodeSignature
rm -rf build/AirCard17.app/embedded.mobileprovision

mkdir -p build/Payload
cp -R build/AirCard17.app build/Payload/AirCard17.app

cd build
zip -qr "AirCard17.ipa" Payload
rm -rf Payload AirCard17.app

echo "==> Done! IPA generated at: $ROOT/build/AirCard17.ipa"
ls -lh "$ROOT/build/AirCard17.ipa"
