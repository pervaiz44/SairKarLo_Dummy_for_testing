#!/bin/bash
set -e
APP=$(cd "$(dirname "$0")" && pwd)
TC=$HOME/workspace/android-toolchain
export JAVA_HOME=$TC/jdk
export PATH=$JAVA_HOME/bin:$PATH
BT=$TC/sdk/build-tools/34.0.0
AJAR=$TC/sdk/platforms/android-34/android.jar
cd "$APP"
rm -rf build && mkdir -p build/compiled build/classes build/dex
# compile resources
find res -type f | while read f; do $BT/aapt2 compile -o build/compiled "$f"; done
$BT/aapt2 link -o build/unsigned.apk -I "$AJAR" --manifest AndroidManifest.xml build/compiled/*.flat
# compile java
$JAVA_HOME/bin/javac -encoding UTF-8 -source 8 -target 8 -cp "$AJAR" -d build/classes $(find src -name '*.java')
# dex
$BT/d8 --lib "$AJAR" --min-api 24 --output build/dex $(find build/classes -name '*.class')
# classes.dex must be at root
cd "$APP/build"
mv dex/classes.dex classes.dex
zip -q unsigned.apk classes.dex
# keystore
if [ ! -f "$APP/debug.keystore" ]; then
  $JAVA_HOME/bin/keytool -genkeypair -keystore "$APP/debug.keystore" -alias androiddebugkey \
    -keyalg RSA -keysize 2048 -validity 10000 -storepass android -keypass android \
    -dname "CN=SairKarLo Debug,O=SairKarLo,C=PK"
fi
$BT/zipalign -f 4 unsigned.apk aligned.apk
$BT/apksigner sign --ks "$APP/debug.keystore" --ks-pass pass:android --key-pass pass:android \
  --out "$HOME/workspace/your_files/SairKarLo.apk" aligned.apk
echo BUILD_OK
