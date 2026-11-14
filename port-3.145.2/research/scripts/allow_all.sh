#!/usr/bin/env bash
# 五家国产 ROM 的系统侧放行：目标是「不让安全管家把改包当病毒删掉」。
#
# 先说清楚界限，避免误判脚本效果：
#   改包必然重签名。华为《终端质量检测和安全审查标准》2.4.6/2.4.7 把
#   「签名与官方不一致」「被第三方重新打包后未经安全检测」直接列为安全不达标项，
#   这一条没有任何代码手段可以消除。所以本脚本做不到「让系统认为它是官方应用」，
#   只能做到「不让它因为非官方来源被判成病毒并删除」—— 也就是从
#   「病毒/恶意 → 删除」降级到「未经验证 → 提示后仍可使用」。
#
# 用法：bash allow_all.sh          （自动识别厂商）
#      ADB=... bash allow_all.sh
set -uo pipefail
ADB="${ADB:-adb}"
PKG=com.fenbi.android.leo

echo "== 0. 设备 =="
$ADB devices -l
BRAND=$($ADB shell getprop ro.product.brand 2>/dev/null | tr -d '\r')
MODEL=$($ADB shell getprop ro.product.model 2>/dev/null | tr -d '\r')
SDK=$($ADB shell getprop ro.build.version.sdk 2>/dev/null | tr -d '\r')
echo "  brand=$BRAND model=$MODEL sdk=$SDK"

echo
echo "== 1. 解冻 / 恢复应用（已被判风险冻结或卸载过的情况） =="
$ADB shell pm enable "$PKG" 2>&1 | head -2
$ADB shell cmd package install-existing "$PKG" 2>&1 | head -2
$ADB shell dumpsys package "$PKG" 2>/dev/null | grep -E "enabled=|stopped=|suspended=" | head -3

echo
echo "== 2. 关闭安装期校验（只影响安装，不影响运行） =="
for k in package_verifier_enable:0 verifier_verify_adb_installs:0 package_verifier_user_consent:-1; do
  key=${k%%:*}; val=${k##*:}
  printf "  %-34s " "$key=$val"
  $ADB shell settings put global "$key" "$val" >/dev/null 2>&1 && echo ok || echo "跳过"
done
printf "  %-34s " "install_non_market_apps=1"
$ADB shell settings put secure install_non_market_apps 1 >/dev/null 2>&1 && echo ok || echo "跳过"

echo
echo "== 3. 风险管控组件：只检测，不自动停用 =="
# 这里原来是直接 pm disable-user 停掉 trustspace / abe。
# 已改成默认只报告状态：这些组件停掉之后，被削弱的是**整机**的风险管控
# （其他应用的风险提示、后台弹窗拦截、隐私权限管控一起消失），
# 代价远大于「这一个包能不能装」。需要人工确认的话自己加 --allow-disable。
ALLOW_DISABLE=0
for a in "$@"; do [ "$a" = "--allow-disable" ] && ALLOW_DISABLE=1; done
report() {
  printf "  %-38s " "$1"
  if $ADB shell pm list packages -d 2>/dev/null | grep -q "$1"; then
    echo "已停用"
  elif $ADB shell pm list packages 2>/dev/null | grep -q "$1"; then
    echo "运行中（未停用）"
  else
    echo "本机无此包"
  fi
}
case "$BRAND" in
  HONOR) report com.hihonor.trustspace ;;
  HUAWEI) report com.huawei.trustspace ;;
  vivo|iQOO) report com.vivo.abe ;;
  Xiaomi|Redmi|POCO) echo "  （小米安全中心为系统核心组件，不走停用路径）" ;;
  OPPO|OnePlus|realme) echo "  （ColorOS safecenter 为系统核心组件，不走停用路径）" ;;
  *) echo "  未识别厂商：$BRAND" ;;
esac
if [ "$ALLOW_DISABLE" = "1" ]; then
  echo "  --allow-disable 已指定，按厂商停用："
  case "$BRAND" in
    HONOR) $ADB shell pm disable-user --user 0 com.hihonor.trustspace 2>&1 | head -1 ;;
    HUAWEI) $ADB shell pm disable-user --user 0 com.huawei.trustspace 2>&1 | head -1 ;;
    vivo|iQOO) $ADB shell pm disable-user --user 0 com.vivo.abe 2>&1 | head -1 ;;
    *) echo "    本厂商无安全可停用组件" ;;
  esac
fi

echo
echo "== 4. 给足运行所需权限，避免被省电策略连带清理 =="
for p in \
  android.permission.POST_NOTIFICATIONS \
  android.permission.FOREGROUND_SERVICE \
  android.permission.WAKE_LOCK ; do
  printf "  %-46s " "$p"
  $ADB shell pm grant "$PKG" "$p" >/dev/null 2>&1 && echo ok || echo "跳过"
done
printf "  %-46s " "后台运行白名单"
$ADB shell cmd deviceidle whitelist +$PKG >/dev/null 2>&1 && echo ok || echo "跳过"

echo
echo "== 5. 复核 =="
$ADB shell dumpsys package "$PKG" 2>/dev/null | grep -E "User 0:" | head -1
for p in com.hihonor.trustspace com.huawei.trustspace com.vivo.abe; do
  st=$($ADB shell pm list packages -d 2>/dev/null | grep -c "$p")
  [ "$st" != "0" ] && echo "  $p 已停用"
done

cat <<'TXT'

────────────────────────────────────────────────────────────
脚本管不到的部分（各家必须在手机上点一次，一次即可长期有效）
────────────────────────────────────────────────────────────
华为 / 荣耀
  1) 设置 > 系统和更新 > 纯净模式 > 关闭「增强防护」（纯净模式本身不支持关闭）
  2) 系统管家/手机管家 > 病毒查杀 > 右上角设置 > 关闭「联网病毒查杀」
  3) 若已被管控：系统管家 > 病毒查杀 > 已管控风险应用 > 点该应用 >
     打开「连接网络 / 隐私权限 / 后台弹窗 / 通知」四个开关
  4) 应用被管控后再弹框时选「不再提示」+「继续使用」
  注意：每次覆盖安装（签名变化）后系统会重新管控一次，需重做第 3 步。

小米 / Redmi / POCO
  1) 安全中心 > 设置 > 关闭「安装应用时检测」（或安装时点「继续安装」）
  2) 手机管家 > 病毒扫描 > 设置 > 关闭「自动扫描」
  3) 设置 > 应用设置 > 应用管理 > 该应用 > 省电策略 > 无限制

vivo / iQOO
  1) i管家 > 安全检测 > 右上角设置 > 关闭「自动检测」
  2) 若被放入隔离箱：i管家 > 隔离箱 > 移出并加入白名单
  3) 设置 > 电池 > 后台高耗电 > 允许该应用后台运行

OPPO / OnePlus / realme
  1) 手机管家 > 病毒扫描 > 设置 > 关闭「自动扫描」
  2) 设置 > 应用管理 > 该应用 > 允许「自启动 / 关联启动 / 后台运行」
  3) 安装时若提示高风险，选择「仍要安装」

以上都是「一次设置、长期有效」，只有覆盖安装后可能需重复第 3 步（华为/荣耀）。
TXT
