#!/bin/bash
set -e

SDK_NAME="FifthSDK"
ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT="$ROOT_DIR/FifthSDK.xcodeproj"

BUILD="$ROOT_DIR/build"
IOS="$BUILD/ios"
SIM="$BUILD/sim"
OUT="$ROOT_DIR/Release"

rm -rf "$BUILD" "$OUT"
mkdir -p "$IOS" "$SIM" "$OUT"

echo "📱 Building iOS device archive..."
xcodebuild archive \
-project "$PROJECT" \
-scheme "$SDK_NAME" \
-configuration Release \
-destination "generic/platform=iOS" \
-archivePath "$IOS" \
SKIP_INSTALL=NO \
BUILD_LIBRARY_FOR_DISTRIBUTION=YES

echo "🖥 Building Simulator archive..."
xcodebuild archive \
-project "$PROJECT" \
-scheme "$SDK_NAME" \
-configuration Release \
-destination "generic/platform=iOS Simulator" \
-archivePath "$SIM" \
SKIP_INSTALL=NO \
BUILD_LIBRARY_FOR_DISTRIBUTION=YES

echo "📦 Creating XCFramework..."
xcodebuild -create-xcframework \
-framework "$IOS.xcarchive/Products/Library/Frameworks/$SDK_NAME.framework" \
-framework "$SIM.xcarchive/Products/Library/Frameworks/$SDK_NAME.framework" \
-output "$OUT/$SDK_NAME.xcframework"

echo "✅ DONE → $OUT/$SDK_NAME.xcframework"
