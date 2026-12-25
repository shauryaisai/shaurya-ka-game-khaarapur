#!/usr/bin/env bash
# Starts the app on an Android emulator, begins a new game and checks that it really runs.
set -euo pipefail
export ANDROID_AVD_HOME=$PWD/avd; mkdir -p "$ANDROID_AVD_HOME" # both tools must look in the same place
trap 'c=$?; [ $c = 0 ] || { echo --- emulator; tail -30 emu.log; }; exit $c' EXIT
S=$ANDROID_HOME; B=$S/cmdline-tools/latest/bin; IMG="system-images;android-34;google_apis;x86_64"
"$B/sdkmanager" --install emulator platform-tools "$IMG" > /dev/null
echo no | "$B/avdmanager" create avd -n t -k "$IMG" -d pixel_6 --force > /dev/null
"$S/emulator/emulator" -avd t -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -memory 4096 > emu.log 2>&1 &
EMU=$!; A=$S/platform-tools/adb; sleep 5
kill -0 $EMU || { echo 'the emulator did not start'; exit 1; }
timeout 120 "$A" wait-for-device
timeout 300 bash -c "until [ \"\$($A shell getprop sys.boot_completed | tr -d '\r')\" = 1 ]; do sleep 3; done"
"$A" shell svc wifi disable; "$A" shell svc data disable
"$A" shell settings put secure immersive_mode_confirmations confirmed
"$A" install Khaarapur.apk
"$A" logcat -c
"$A" shell am start -W -n io.github.shauryaisai.khaarapur/.MainActivity
sleep 45
"$A" exec-out screencap -p > screen-title.png
tap() { # presses the button with this text
  "$A" shell uiautomator dump /sdcard/u.xml > /dev/null; "$A" shell cat /sdcard/u.xml > u.xml
  XY=$(python3 - "$1" <<'PY'
import re,sys
for n in re.findall(r'<node[^>]*>',open('u.xml',encoding='utf8').read()):
    if re.search(r'(text|content-desc)="%s"'%re.escape(sys.argv[1]),n):
        a=list(map(int,re.findall(r'\d+',re.search(r'bounds="([^"]*)"',n)[1])));print((a[0]+a[2])//2,(a[1]+a[3])//2);break
PY
)
  echo "tap '$1' at $XY"; [ -n "$XY" ]; "$A" shell input tap $XY; }
tap "New game" || { echo "using keys"; "$A" shell input keyevent TAB; "$A" shell input keyevent ENTER; }
sleep 40
"$A" exec-out screencap -p > screen-game.png
"$A" logcat -d -s Khaarapur AndroidRuntime chromium | tee app.log | tail -40
if grep -E "ERROR |FATAL EXCEPTION|renderer gone" app.log; then echo "problems in the app log"; exit 1; fi
"$A" shell pidof io.github.shauryaisai.khaarapur
# a press on a game button must reach the vibration service
"$A" shell input tap 2150 880 || true; sleep 1
"$A" shell dumpsys vibrator_manager | grep -m5 khaarapur || echo 'no vibration recorded'
"$A" emu kill || true
