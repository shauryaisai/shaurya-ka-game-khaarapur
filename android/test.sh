#!/usr/bin/env bash
# Starts the app on an Android emulator, begins a new game and checks that it really runs.
set -euo pipefail
# The emulator's software drawing can crash by itself. Only then (code 9) the test starts again with another one;
# any problem in the app still fails the test.
if [ -z "${MODE:-}" ]; then
  for m in swiftshader_indirect swangle_indirect lavapipe; do
    echo "=== drawing with $m"; c=0; MODE=$m bash "$0" || c=$?
    [ $c = 9 ] || exit $c
    rm -rf avd; sleep 3
  done
  echo 'the emulator crashed with every kind of drawing'; exit 1
fi
EMU=
export ANDROID_AVD_HOME=$PWD/avd; mkdir -p "$ANDROID_AVD_HOME" # both tools must look in the same place
trap 'c=$?; [ $c = 0 ] || { echo --- emulator; tail -12 emu.log; echo --- app; tail -25 live.log || true; }; [ -z "$EMU" ] || kill -9 $EMU 2>/dev/null || true; exit $c' EXIT
S=$ANDROID_HOME; B=$S/cmdline-tools/latest/bin; IMG="system-images;android-34;google_apis;x86_64"
"$B/sdkmanager" --install emulator platform-tools "$IMG" > /dev/null
echo no | "$B/avdmanager" create avd -n t -k "$IMG" -d pixel_6 --force > /dev/null
"$S/emulator/emulator" -avd t -no-window -no-audio -no-boot-anim -no-snapshot -gpu "$MODE" -memory 4096 -cores 4 > emu.log 2>&1 &
EMU=$!; A=$S/platform-tools/adb; sleep 5
kill -0 $EMU || { echo 'the emulator did not start'; exit 9; }
timeout 120 "$A" wait-for-device
timeout 300 bash -c "until [ \"\$($A shell getprop sys.boot_completed | tr -d '\r')\" = 1 ]; do sleep 3; done" || { kill -0 $EMU || exit 9; exit 1; }
# every call has a time limit: a lost emulator must end the test with its log, not hang until the job is stopped
adb() { timeout "${LIMIT:-60}" "$A" "$@"; }
alive() { kill -0 $EMU 2>/dev/null || { echo "the emulator has stopped"; free -m; exit 9; }; }
try() { for _ in 1 2 3 4 5; do adb "$@" && return 0; alive; sleep 6; adb wait-for-device || adb reconnect offline || true; done; echo "no answer to: $*"; return 1; }
shot() { try exec-out screencap -p > "$1"; }
APP=io.github.shauryaisai.khaarapur
# same shape as a real phone with fewer pixels, because this emulator draws without a graphics card
try shell wm size 480x1067; try shell wm density 187
try shell svc wifi disable; try shell svc data disable
try shell settings put secure immersive_mode_confirmations confirmed
LIMIT=180 try install Khaarapur.apk
adb logcat -c || true
"$A" logcat -s Khaarapur AndroidRuntime chromium > live.log 2>&1 &
try shell am start -W -n $APP/.MainActivity
sleep 40; alive; free -m | head -2
shot screen-title.png
# press New game until the game reports that it started; a slow emulator can turn a tap into a long press
begun() { [ "$(adb logcat -d -s Khaarapur | grep -c 'game started')" -gt 0 ]; }
for i in 1 2 3 4 5 6; do
  if [ $((i % 2)) = 1 ]; then try shell input tap 90 307; else try shell input keyevent 61; try shell input keyevent 66; fi
  for _ in 1 2 3 4 5; do sleep 3; begun && break 2; done
done
begun || { shot screen-game.png; echo 'the game never started'; exit 1; }
sleep 30
shot screen-game.png
try shell input swipe 150 370 150 260 6000 # walk with the left stick
shot screen-walk.png
adb shell dumpsys vibrator_manager | grep -m5 -i khaarapur || echo 'no vibration recorded'
adb logcat -d -s Khaarapur AndroidRuntime chromium | tee app.log | tail -40
if grep -E "ERROR |FATAL EXCEPTION|renderer gone" app.log; then echo "problems in the app log"; exit 1; fi
adb shell pidof $APP
adb emu kill || true
