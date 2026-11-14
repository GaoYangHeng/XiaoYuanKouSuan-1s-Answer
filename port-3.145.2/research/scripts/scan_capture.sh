#!/usr/bin/env bash
ADB="C:/tools/Android/Sdk/platform-tools/adb.exe"
APK="F:/QODER/work/xyks-port/release/xiaoyuan-kousuan-1s-answer-3.145.2.apk"
LOG="F:/QODER/work/xyks-port/scan_log.txt"
SHOT="F:/QODER/work/xyks-port/scan_shot.png"

# 关掉当前弹窗
"$ADB" shell input keyevent 4 >/dev/null 2>&1 || true
sleep 1
"$ADB" uninstall com.fenbi.android.leo >/dev/null 2>&1 || true

"$ADB" logcat -b all -v time > "$LOG" 2>&1 &
LPID=$!
sleep 1
"$ADB" install -r "$APK" 2>&1 | tail -2
sleep 14
kill "$LPID" 2>/dev/null || true
"$ADB" exec-out screencap -p > "$SHOT" 2>/dev/null || true

echo "=== 引擎/判定日志 ==="
grep -iE "securitypluginbase|antivirus|virus|malware|risk|threat|detect|scan|fenbi" "$LOG" | tail -150
