# 小猿口算 3.145.2 外挂移植报告

## 1. 输入与产物

| 项 | 值 |
|---|---|
| 原版输入 | `D:\微信文件\...\2026-11\base.apk` → 复制为 `F:\QODER\work\xyks-port\base.apk` |
| 版本 | `com.fenbi.android.leo` 3.145.2 / versionCode 31450299 |
| 输入 SHA256 | `ddb79be0ddd57d76c2bacd53e0bf7b8de8e2550209a12babf77e9776d563e947` |
| 成品 | `F:\QODER\work\xyks-port\release\xiaoyuan-kousuan-1s-answer-3.145.2.apk` |
| 成品大小 | 92,097,021 B |
| 成品 SHA256 | `7cad26fd7eea4013a3b84a2cf9969e64b354295c0b4ee441f5e31b7d44b8b250` |
| 签名 | `PKTEST`（pktest.jks，CN=Test），apksigner verify 通过 |

## 2. 版本差异（移植难点）

- 旧外挂基线为 3.141.1（v52~v68）/ 3.143.1（仓库 release），**只有 armeabi-v7a**。
- 新版 3.145.2 **只有 arm64-v8a**（8 个 dex，无 classes9）。
- 旧 SO 补丁（armv7，10 字节）**不能复用**，必须为 arm64 重新定位。

## 3. 补丁清单（已在成品中验证落地）

### 3.1 Native：`lib/arm64-v8a/libRequestEncoder.so`
- 文件偏移 `0x626ec`，虚拟地址同址（.text paddr=vaddr=0x607b0 起）。
- 原指令 `madd w21, w8, w9, w10`（字节 `1529091b`）→ `movn w21, #0`（字节 `15008012`），即污染增量恒为 `-1`。
- 依据：函数 `0x61be4` 为 JNI `zcvsd1wr2t(String,String,int)` 实现；`w9 = [var_ch] + w28`，正版路径下 `var_ch` 与 `w28` 一为 0 一为 -1，官方 delta = -1，与 `sign.py` 的 `DELTA=-1` 一致。
- 红线：`0x62774/0x62778` 的 `ldrb/add/strb` 为写回点，未改动。

### 3.2 DEX 补丁
| dex | 类/方法 | 改动 |
|---|---|---|
| classes3 | `lp/o.intercept(Chain)` | 2 处 `return-object p1` 前插入 `PkHelper.interceptResponse(response)` |
| classes6 | `cd0/f.q(Context)` | 方法体替换为 `return "tencent"`（渠道 vendor 固定） |
| classes7 | `com/yuanfudao/android/leo/webview/ui/activity/SimpleWebAppFireworkActivity.onCreate` | `invoke-super` 后插入 `PkHelper.attach(this)` |
| classes9（新增） | `com.fenbi.android.leo.pk.*` | PkHelper / PkAnswerEngine / PkFloatButton / PkSettings / PkSettingsDialog |

### 3.3 混淆名迁移
| 用途 | 旧版 | 3.145.2 |
|---|---|---|
| 内容解密/加密（`a([B)[B`、`c([B)[B`） | `ds/i4`（3.141.1）、`nr/i4`（3.143.1） | **`lr/i4`** |
| OkHttpClient 提供者（`a.s()`） | `qp/i` | **`zo/i`**（`s()` 实现与旧版逐指令同构） |
| 签名包装 | `p005ds/c5`、`lr/c5`（新版即 `lr/c5`） | `lr/c5` |
| 签名 native 入口 | `com/fenbi/android/leo/utils/e` | 同名 |

## 4. 静态验收证据

- zip 完整性：`testzip() == None`。
- 成品内 `classes3/6/7/9.dex` 与 `libRequestEncoder.so` 的 SHA256 与构建产物逐一一致。
- 成品内 SO 偏移 `0x626ec` 字节 = `15008012`。
- `apksigner verify --print-certs` 通过，证书 SHA-256 `330cbb51...`。
- `aapt dump badging`：versionName 3.145.2、versionCode 31450299 未变。
- 回读 dex 验证：`lp/o` 两处调用、`cd0/f` 返回 tencent、`onCreate` 调用 attach。
- classes9 类引用：`Llr/i4;`、`Lzo/i;` 存在；`Lnr/i4;`、`Lds/i4;`、`Lqp/i;` 均不存在。

## 5. 运行时验证（待执行）

当前 `adb devices` 无设备。需一台 **arm64 Android 手机**（APK 仅含 arm64-v8a）：

1. 手机开启开发者选项 + USB 调试，连接电脑并授权。
2. `adb uninstall com.fenbi.android.leo`（成品签名与官方不同，不能覆盖安装）。
3. `adb install -r release/xiaoyuan-kousuan-1s-answer-3.145.2.apk`。
4. 打开 App，**用短信验证码登录**（一键/QQ/微信会因改包签名被服务端拒绝）。
5. 进入口算 PK 页，点悬浮按钮「1秒答题」开启，再进对局。
6. 验收点：自动逐题作答、结果页正常；`adb logcat -s PkHelper` 应出现 `FLOW ... 200`、`captured examVO`、`SUBMIT code=200`。

失败判据与排查：
- 若 match/v2 返回 `417`/`401`：签名补丁未生效，复核 `0x626ec` 与调用路径。
- 若 `NoClassDefFoundError`：检查 `lr/i4`、`zo/i` 是否被新版再次改名。
- 若悬浮按钮不出现：确认进入的是 `leo-web-oral-pk/pk.html` 页面。

## 6. 构建脚本与中间产物

| 路径 | 说明 |
|---|---|
| `work/xyks-port/decode_new.sh` | baksmali 全量反汇编 |
| `work/xyks-port/patch_smali.py` | 三处 DEX 补丁 |
| `work/xyks-port/patch_so.py` | arm64 SO 单指令补丁 |
| `work/xyks-port/build_pk.sh` | javac + d8 生成 classes9.dex |
| `work/xyks-port/build_apk.py` | 替换 dex/so、zipalign、apksigner 出包 |
| `work/xyks-port/port/out/` | 全部补丁产物 |
| `work/xyks-port/verify/` | 补丁 dex 回读结果 |
