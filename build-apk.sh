#!/usr/bin/env bash
# Builds app-debug.apk for the Truck Manager app (Linux / macOS / GitHub Actions)
set -e
cd "$(dirname "$0")"
npm install
[ -d android ] || npx cap add android
cp signing.gradle android/app/signing.gradle
grep -q "signing.gradle" android/app/build.gradle || printf "\napply from: 'signing.gradle'\n" >> android/app/build.gradle
if [ ! -f android/local.properties ] && [ -z "$ANDROID_HOME" ] && [ -z "$ANDROID_SDK_ROOT" ]; then
  for d in "$HOME/Android/Sdk" "$HOME/Library/Android/sdk"; do [ -d "$d" ] && echo "sdk.dir=$d" > android/local.properties; done
fi
npx cap sync android
cd android
chmod +x gradlew
./gradlew assembleDebug
echo
echo "DONE. APK: $(pwd)/app/build/outputs/apk/debug/app-debug.apk"
