#!/usr/bin/env bash
# 荣耀/华为把改包判定为「病毒应用」并冻结时的系统侧放行脚本
# 用法：bash allow_honor.sh
set -uo pipefail
ADB="${ADB:-/c/Tools/Android/Sdk/platform-tools/adb}"
PKG=com.fenbi.android.leo

echo "== 0. 设备 =="
$ADB devices -l

echo
echo "== 1. 解冻/启用应用（被「立即卸载」处理过的包通常处于 frozen 或 disabled） =="
$ADB shell pm enable "$PKG" 2>&1
$ADB shell cmd package install-existing "$PKG" 2>&1
$ADB shell dumpsys package "$PKG" 2>/dev/null | grep -E "enabled=|stopped=|frozen" | head -5

echo
echo "== 2. 关闭 install-time 校验（只影响安装，不影响运行） =="
$ADB shell settings put global package_verifier_enable 0 2>&1
$ADB shell settings put global verifier_verify_adb_installs 0 2>&1

echo
echo "== 3. 停用荣耀风险管控组件（关键） =="
for p in com.hihonor.trustspace com.huawei.trustspace com.hihonor.systemmanager; do
  printf "  %-32s " "$p"
  out=$($ADB shell pm disable-user --user 0 "$p" 2>&1)
  echo "$out"
done

echo
echo "== 4. 授予悬浮窗/后台运行所需权限（避免被省电策略连带清理） =="
$ADB shell cmd appops set "$PKG" SYSTEM_ALERT_WINDOW allow 2>&1
$ADB shell cmd appops set "$PKG" RUN_IN_BACKGROUND allow 2>&1
$ADB shell cmd appops set "$PKG" RUN_ANY_IN_BACKGROUND allow 2>&1
$ADB shell dumpsys deviceidle whitelist +"$PKG" 2>&1

echo
echo "== 5. 复核 =="
for p in com.hihonor.trustspace com.huawei.trustspace; do
  printf "  %-32s " "$p"
  $ADB shell pm list packages -d 2>/dev/null | grep -q "$p" && echo "已停用" || echo "仍启用"
done
$ADB shell dumpsys package "$PKG" 2>/dev/null | grep -E "enabled=" | head -3

echo
echo "完成。若第 3 步报 Permission denied，需要改为手机关闭：设置 > 安全 > 应用管控/纯净模式 > 关闭，"
echo "并在 手机管家 > 病毒查杀 > 设置 里关掉「自动清理」。"
