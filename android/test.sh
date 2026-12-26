#!/usr/bin/env bash
# Starts the app on an Android emulator, begins a new game and checks that it really runs.
set -euo pipefail
export ANDROID_AVD_HOME=$PWD/avd; mkdir -p "$ANDROID_AVD_HOME" # both tools must look in the same place
trap 'c=$?; [ $c = 0 ] || { echo --- emulator; tail -30 emu.log; }; exit $c' EXIT
S=$ANDROID_HOME; B=$S/cmdline-tools/latest/bin; IMG="system-images;android-34;google_apis;x86_64"
"$B/sdkmanager" --install emulator platform-tools "$IMG" > /dev/null
echo no | "$B/avdmanager" create avd -n t -k "$IMG" -d pixel_6 --force > /dev/null
"$S/emulator/emulator" -avd t -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -memory 4096 -cores 4 > emu.log 2>&1 &
EMU=$!; A=$S/platform-tools/adb; sleep 5
kill -0 $EMU || { echo 'the emulator did not start'; exit 1; }
timeout 120 "$A" wait-for-device
timeout 300 bash -c "until [ \"\$($A shell getprop sys.boot_completed | tr -d '\r')\" = 1 ]; do sleep 3; done"
try() { for _ in 1 2 3 4 5; do "$A" "$@" && return 0; sleep 6; "$A" wait-for-device; done; return 1; }
shot() { try exec-out screencap -p > "$1"; }
APP=io.github.shauryaisai.khaarapur
# same shape as a real phone with fewer pixels, because this emulator draws without a graphics card
try shell wm size 480x1067; try shell wm density 187
try shell svc wifi disable; try shell svc data disable
try shell settings put secure immersive_mode_confirmations confirmed
try install Khaarapur.apk
"$A" logcat -c || true
try shell am start -W -n $APP/.MainActivity
sleep 40
shot screen-title.png
# press New game until the game reports that it started; a slow emulator can turn a tap into a long press
begun() { "$A" logcat -d -s Khaarapur | grep -q 'game started'; }
for i in 1 2 3 4 5 6; do
  if [ $((i % 2)) = 1 ]; then try shell input tap 90 307; else try shell input keyevent 61; try shell input keyevent 66; fi
  for _ in 1 2 3 4 5; do sleep 3; begun && break 2; done
done
begun || { shot screen-game.png; echo 'the game never started'; exit 1; }
sleep 30
shot screen-game.png
try shell input swipe 150 370 150 260 6000 # walk with the left stick
shot screen-walk.png
"$A" shell dumpsys vibrator_manager | grep -m5 -i khaarapur || echo 'no vibration recorded'
"$A" logcat -d -s Khaarapur AndroidRuntime chromium | tee app.log | tail -40
if grep -E "ERROR |FATAL EXCEPTION|renderer gone" app.log; then echo "problems in the app log"; exit 1; fi
"$A" shell pidof $APP
"$A" emu kill || true
