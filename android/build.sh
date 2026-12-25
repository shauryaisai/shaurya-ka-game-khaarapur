#!/usr/bin/env bash
# Builds Khaarapur.apk from ../game and this folder with the plain Android command line tools.
set -euo pipefail
cd "$(dirname "$0")"
BT=$(ls -d "$ANDROID_HOME"/build-tools/*.*.* | grep -v rc | sort -V | tail -1)
JAR=$(ls "$ANDROID_HOME"/platforms/android-*/android.jar | sort -V | tail -1)
echo "tools $BT, platform $JAR"
rm -rf out; mkdir -p out/res/mipmap-anydpi out/res/drawable out/res/values out/assets/www out/classes out/gen

cp ../game/* out/assets/www/
# fonts (SIL Open Font License) go inside the app, so nothing is loaded from the internet
F=https://raw.githubusercontent.com/google/fonts/main/ofl
curl -fsSL "$F/modak/Modak-Regular.ttf" -o out/assets/www/modak.ttf
curl -fsSL "$F/modak/OFL.txt" -o out/assets/www/modak-OFL.txt
curl -fsSL "$F/mukta/OFL.txt" -o out/assets/www/mukta-OFL.txt
{
  echo "@font-face{font-family:Modak;src:url(modak.ttf)}"
  for w in Medium:500 Bold:700 ExtraBold:800; do
    curl -fsSL "$F/mukta/Mukta-${w%:*}.ttf" -o "out/assets/www/mukta-${w#*:}.ttf"
    echo "@font-face{font-family:Mukta;font-weight:${w#*:};src:url(mukta-${w#*:}.ttf)}"
  done
} > out/assets/www/fonts.css
sed -i 's#<link rel="stylesheet" href="https://fonts.googleapis.com[^>]*>#<link rel="stylesheet" href="fonts.css">#' out/assets/www/index.html
grep -q 'href="fonts.css"' out/assets/www/index.html

cp icon.xml out/res/mipmap-anydpi/icon.xml
cp icon_front.xml out/res/drawable/icon_front.xml
echo '<resources><color name="sky">#ffd27a</color></resources>' > out/res/values/colors.xml

"$BT/aapt2" compile --dir out/res -o out/res.zip
"$BT/aapt2" link -o out/base.apk -I "$JAR" --manifest AndroidManifest.xml -A out/assets --java out/gen \
  --min-sdk-version 26 --target-sdk-version 34 --version-code "${VERSION_CODE:-1}" --version-name "${VERSION_NAME:-1.0}" out/res.zip
javac -source 8 -target 8 -Xlint:-options -bootclasspath "$JAR" -d out/classes MainActivity.java
"$BT/d8" --release --min-api 26 --lib "$JAR" --output out $(find out/classes -name '*.class')
(cd out && zip -q base.apk classes.dex)
"$BT/zipalign" -f 4 out/base.apk out/aligned.apk

# a new throwaway signing key for every build, never stored
P=$(openssl rand -hex 16)
keytool -genkeypair -keystore out/key.jks -storepass "$P" -keypass "$P" -alias k -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Khaarapur" 2>/dev/null
"$BT/apksigner" sign --ks out/key.jks --ks-pass "pass:$P" --out ../Khaarapur.apk out/aligned.apk
rm out/key.jks
"$BT/apksigner" verify --verbose ../Khaarapur.apk | head -5
"$BT/aapt2" dump badging ../Khaarapur.apk | head -4
ls -l ../Khaarapur.apk
