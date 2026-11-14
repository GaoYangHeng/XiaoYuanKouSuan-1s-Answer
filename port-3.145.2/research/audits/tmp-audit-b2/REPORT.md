# 小猿口算 3.145.2 重打包 —— 独立复核报告（B2）

审计时间：2026-11-11 23:2x　审计人：独立复核（未修改任何源码/smali/脚本/产物）
审计对象：`release/xiaoyuan-kousuan-1s-answer-3.145.2.apk`（89,840,125 B，23:11）
只读结论，所有临时产物在 `tmp-audit-b2/`。

---

## 结论摘要（先看这里）

1. **产物与构建物一致，但源码与产物之间的"可信源"链条是断的**：`port/src/` 只是 `build_pk.sh` 每次从 `repo_mod_apk/` 拷贝出来的副本，真正的源码在 `repo_mod_apk/mod_apk/src/...`。审计 `port/src/` 等于审计"上次构建快照"，不是"当前开发源码"。
2. **现有真机日志里没有任何一条 `MATCH hit` / `SUBMIT` / `Q0=` 记录**（4 份 log 全量 grep 为空），只有 417/401。也就是说"三模式可用 + 2 秒内 + 连续多局"在这批证据上**从未被验证过**，属于未验证声明。
3. **登录被 so 补丁与签名改动同时影响，当前证据是"全站 417/401"**：`pkhelper_live*.log` 里 `leo-auth/android/sms` 401、`leo-auth/android/user-devices` 417、`leo-reward` / `leo-mis` / `leo-profile` 全部 417。
4. **病毒判定来源可定位到重打包特征**：荣耀 `com.hihonor.trustspace` 弹窗点名应用名 `小猿AI`（与 APK 的 `application-label` 完全一致），文案是"私发短信 / 诱导扣费 / 私自下载安装 / 窃取隐私"。这是签名不一致 + 保留 `REQUEST_INSTALL_PACKAGES` 等高危权限 + 未知签名安装 的组合启发式命中。

---

## 问题 1 —— 源码真源在 repo_mod_apk，port/src 只是构建副本，审计/改错地方就会"改了不生效"
**级别：致命**
**文件/行号**：`build_pk.sh:8-9`
```
SRC_REPO="$W/repo_mod_apk/mod_apk/src/com/fenbi/android/leo/pk"
rm -rf "$P/src" ... ; cp "$SRC_REPO"/*.java "$P/src/..."
```
**问题**：每次构建都会 `rm -rf port/src` 再从 `repo_mod_apk` 覆盖。`port/src/*.java` 的 mtime（23:10~23:11）是"被拷贝时间"，不是"编辑时间"。两份内容 `diff` 只差 `nr.i4→lr.i4`、`qp.i→zo.i` 的文本替换（构建脚本 37-50 行做的），逻辑一致，但**只要有人改了 `port/src` 而没改 `repo_mod_apk`，下一次 `build_pk.sh` 会静默丢弃**。
**后果**：典型的"源码改了但包没变"。也是本套流程最容易复发的坑。
**修复建议**：把 `repo_mod_apk/mod_apk/src/.../pk/` 定为唯一真源（或反过来，让 `port/src` 成为真源并删掉 `rm -rf` 拷贝），CI 里加一步 `diff` 校验；构建后打印 `md5` 与源文件 `sha1` 对照。

---

## 问题 2 —— 现有"真机证据"里没有任何一次成功的 match 抓取或提交
**级别：致命（证据缺失）**
**文件/行号**：`pkhelper_live.log`、`pkhelper_live2.log`、`pkhelper_live3.log`、`pkhelper_live4.log` 全量 grep `MATCH hit|SUBMIT|Q0=|CARD_HEAD|captured` 结果为空；`verify_live.log` 大小 **0 字节**（`ls -la verify_live.log` → `0 Nov 11 12:28`）。
**问题**：四份日志里只有 `FLOW/ERROR 417/401` 与设备信息打印。`PkHelper.java:926` 的 `MATCH hit`、`PkHelper.java:1307` 的 `SUBMIT code=` 一次都没出现。
**后果**：`H5_PK_ANALYSIS.md` / `PORT_REPORT.md` 里"三模式已通"的结论**没有任何运行时证据**。当前包在真机上处于"进得去、答不了"的状态。
**修复建议**：以 `MATCH hit` + `captured examVO OK questions=N` + `SUBMIT code=200` + 结果页 `history/detail` 返回 `correctCnt=N` 作为验收唯一标准，四条日志缺一不可。

---

## 问题 3 —— 提交请求没有带任何业务头，靠全局 client 兜底；一旦 client 不是带签名的那个就是 401
**级别：高**
**文件/行号**：`PkHelper.java:1290-1295`
```java
Request request = new Request.Builder()
        .url(url)
        .put(RequestBody.create(MediaType.parse("application/octet-stream"), body))
        .build();
OkHttpClient client = zo.i.a.s();
```
**问题**：`submit()` 自建 `Request`，只设 URL 与 body。对比日志里正常请求都带 `X-XYKS-REQ-TIMESTAMP`、`X-XYKS-REQ-NETWORK-ENV`、`x-shepherd-did`、`sign=`（见 `pkhelper_live.log:6-11`）。这些头由 app 的 OkHttp 拦截器链注入；`zo.i.a.s()` 若返回的是**未装业务拦截器的裸 client**，请求就会缺 Cookie/签名 → 401/417。
**后果**：即使答案与密文都对，提交也会被网关拒绝，UI 只显示 `HTTP 401`，用户看到"提交失败"，且不会有任何说明。
**修复建议**：不要自建 `Request`；改为复用网页同一路径的请求构造（或显式 `addInterceptor` 复用 app 的 sign/cookie interceptor）。提交后把 `SUBMIT code=` 与响应体打印出来做断言（已打印，但日志里没有，说明这条路径根本没跑到）。

---

## 问题 4 —— 跨局不重置 `engine.lastExamVO`：第二局抓不到题时会拿上一局的题重复提交
**级别：致命（对应"第二局失效"）**
**文件/行号**：`PkHelper.java:271-282`（重置了 `autoSubmitted/submitting/lastSubmittedPkId/lastRecvCount`，**没有重置 engine**）；`PkAnswerEngine.java:13-18`（`lastExamVO` 是进程级 volatile 字段，只在 `parseCaptured/handleEncryptedResponse` 成功时才被覆盖）。
**问题**：进入新对局只清了提交标志，`lastExamVO` 与 `capturedAt` 仍是上一局的值。若第二局 match 响应因 hook 丢失/页面复用没抓到（`PkHelper.java:581` 注释自己承认 match 走 JS 层 hook，容易丢），`buildAnswerCard()` 会拿**上一局的 examVO** 生成答题卡；而 `lastSubmittedPkId` 已被清空，`submitNow()` 的 `pk.equals(lastSubmittedPkId)` 去重（`PkHelper.java:1206`）失效 → 用旧 pkId 再提交一次。
**后果**：典型表现"第二局点了没反应 / 提交报错 / 被判异常"，与用户描述的"连续两局崩"一致。
**修复建议**：进入 battle 页时 `engine.reset()`（清 `lastExamVO/lastRoot/capturedAt`），并在 `submitNow()` 里校验 `capturedAt` 必须晚于本局进入时间，否则报 E01 而不是拿旧数据交卷。

---

## 问题 5 —— `costTime` 被夹到 2000~9000ms，与"整局 2 秒"目标直接冲突，且是风控明文特征
**级别：高**
**文件/行号**：`PkAnswerEngine.java:243-251`
```java
long cost = capturedAt > 0 ? (now - capturedAt) : 8000;
if (cost < 2000) cost = 2000;
if (cost > 9000) cost = 9000;
```
**问题**：① 真实耗时 < 2s 时会被伪造成 2000ms；② 上限 9000ms 会把长局（8 人凑人慢、道具局）真实时间改小；③ 注释写"实测成功样本 8134~8898ms"，说明服务端确实看这个字段。
**后果**：目标"整局 2 秒内"与提交里的 `costTime>=2000` 自相矛盾——要么达不到 2 秒，要么提交字段撒谎。多局连续出现 `costTime` 恒为 2000/9000 的整数值，是很强的机器特征。
**修复建议**：上报真实耗时；要"2 秒内"应该压缩 Ready-Go 与作画耗时，而不是改上报字段。若必须夹，至少加抖动（±150ms 随机）并保持与 `updatedTime-capturedAt` 自洽。

---

## 问题 6 —— `buttons` 静态列表强引用 Activity，且只在 attachInner 清理，Activity 泄漏
**级别：中**
**文件/行号**：`PkHelper.java:43-51`（`buttons` 为 `ArrayList<PkFloatButton>` 静态强引用）、`245-248`（超过 12 个才 remove(0)）、`137-152`（`dropButtonsOfOtherActivity` 只在 `attachInner` 调）。
**问题**：`PkFloatButton` 持有 host Activity（构造入参 `activity`），静态 list 强引用 → 页面销毁后 Activity 与整棵 View 树无法回收。上限 12 只是"延缓"，不是"修复"；且 `while (buttons.size() > 12) remove(0)` 会**静默丢掉最旧页面的按钮**，该页面再点状态就不刷新。
**后果**：多局后内存上涨、WebView 实例堆积 → 卡顿/被系统杀；与"连续多局不重启"目标冲突。
**修复建议**：`buttons` 改 `WeakHashMap<Activity, PkFloatButton>` 的 values，或在 `onDestroy` 里显式 `detach(activity)`；`PkFloatButton.hide()` 时置空 activity 引用。

---

## 问题 7 —— 全量抓包落盘：每个请求都写外部存储，文件无上限、无开关
**级别：中**
**文件/行号**：`PkHelper.java:72-90`（`capture()` 追加写 `getExternalFilesDir/pk_capture.log`，每行 `flush()`）、`890/896/905`（每个响应都写请求行+全部请求头+全部响应头）。
**问题**：`interceptResponse` 对**所有**域名请求都落盘（不只 PK），包括 Cookie 与 `X-XYKS-*`。`flush()` 每行一次同步 I/O 跑在 OkHttp 网络线程上。
**后果**：① 长期使用文件无限增长；② 每请求一次 fsync 级 flush，首屏几十个请求会明显拖慢；③ 明文落盘 Cookie/token，是安全组件与隐私检测的加分项（见病毒判定一节）。
**修复建议**：只在 `BuildConfig.DEBUG`/设置项开启时落盘；改为有界队列 + 异步批量写；对 `Cookie/Authorization/x-shepherd-*` 做掩码。

---

## 问题 8 —— `interceptResponse` 对 match 响应先 `body.bytes()` 再重建，且异常只记不抛
**级别：低**
**文件/行号**：`PkHelper.java:929-941`
**问题**：读完 body 后用 `response.newBuilder().body(ResponseBody.create(...))` 重建，contentLength 会丢失；`catch (Throwable)` 只写 `lastError`，若解密抛错调用方拿不到。
**后果**：个别场景下 H5 侧读到 `-1` 长度或分块异常；问题被吞掉难定位。
**修复建议**：`peekBody` 前先 `response.peekBody(limit)`，或用 `newBuilder().body(...)` 时补 `contentLength`。

---

## 三模式链路对照表（依据 `h5/js/exercise-legacy.CYo4CxMY.js`）

H5 里的路径都是模板串 `/leo-game-pk/{client}/...`，运行时 `{client}` = `android`（日志中实际 URL 均为 `/leo-game-pk/android/...`，见 `pkhelper_live.log:3`）。

| 模式 | match 接口（H5 原文） | 实际路径 | 提交接口（H5 原文） | 实际路径 | PkHelper 匹配 | PkHelper 提交 |
|---|---|---|---|---|---|---|
| 1v1 | `/leo-game-pk/{client}/math/pk/match/v2?${n}` | `/leo-game-pk/android/math/pk/match/v2` | `PUT /leo-game-pk/{client}/math/pk/submit` | `.../math/pk/submit` | ✅ `contains("/pk/match")`（PkHelper:127） | ✅ 默认 `SUBMIT_PATH`（:36） |
| 8 人竞速 | `/leo-game-pk/{client}/math/pk/multi/match/v2?pointId=${e}` | `.../math/pk/multi/match/v2` | `PUT /leo-game-pk/{client}/math/pk/multi/submit` | `.../math/pk/multi/submit` | ✅ `contains("/pk/multi/match")`（:128） | ✅ `submitPathFor` 命中 `:1273` |
| 道具乱斗 | `/leo-game-pk/{client}/math/pk/match/props/v2?${a}` | `.../math/pk/match/props/v2` | `PUT /leo-game-pk/{client}/math/pk/submit`（与 1v1 同） | `.../math/pk/submit` | ✅ `contains("/pk/match")` | ✅ 走默认分支（:1276） |
| （巅峰，非本次目标） | `/leo-game-pk/{client}/final/pk/match/math/v2?${t}` | `.../final/pk/match/math/v2` | `POST .../final/pk/submit/math` | `.../final/pk/submit/math` | ✅ `contains("/final/pk/match")`（:129） | ⚠️ 方法为 **POST**，代码统一用 `put`（:1292） |

结论：**三条目标模式的 match/submit 路径字符串在 PkHelper 里都能匹配**（含中间段 `/pk/multi/match`、`/final/pk/match`，不存在"只匹配 `/pk/match` 漏掉"的问题）。真正没被覆盖的是**HTTP 方法**：`submit()` 固定 `put`，而 H5 的 final 分支是 `g.post(...)`；道具/1v1/8 人的提交 H5 分别是 `put /math/pk/submit`、`put /math/pk/multi/submit`（`postPkExerciseResult` 用的是 `g.put`），与代码一致。

JS 层 hook 的匹配串在 `PkHelper.java:558` 与 `:565`：`x.__u.indexOf('/pk/match')>=0 || x.__u.indexOf('/multi/match')>=0`，同样能覆盖三条目标路径（`/final/pk/match` 也含 `/pk/match`）；但 **`/word/eliminate/match/v2`、`/english/pk/match/v2` 不含 `/pk/match`，会被漏掉**——目前不算缺陷，因为只做数学 PK。

### 返回体层级核对

| 模式 | 返回结构 | 代码覆盖位置 | 结论 |
|---|---|---|---|
| 1v1 | 明文/密文 → `{examVO:{questions:[...]}}` | `PkAnswerEngine.java:121-125`、`:166-176` | ✅ |
| 8 人 | 同上（`exercise.html` 复用） | 同上 | ✅ |
| 道具 | `{pkData:{examVO:{...}}}` | `PkAnswerEngine.java:127-135`（tryExtract）、`:169-175`（handleEncryptedResponse） | ✅ 但 `lastRoot=pkData`（:131），导致 `buildAnswerCard` 里的 `root.optJSONArray("opponents")`（:264）拿不到对手，`userInfos` 恒为空 |
| 异常输入 | `plain==null` / JSON 解析失败 | `:114-116`、`:151-153`、`:206-209` 均 try/catch 返回 null | ✅ 安全退出 |

---

## 构建链一致性核对表

| 项 | 构建物 | APK 内 | 结论 |
|---|---|---|---|
| `classes3.dex` | 13,027,508 / md5 `d6af3029ef478655b07f4e9395385339`（22:56:24） | 同长度 / 同 md5 | ✅ 一致 |
| `classes6.dex` | 13,544,048 / `b7b9707a2d810b3932c158cd4b255aa9`（22:56:54） | 同 | ✅ |
| `classes7.dex` | 10,733,680 / `bf2dd94929647ef67b2b1a659429fde6`（22:57:17） | 同 | ✅ |
| `classes9.dex` | 93,484 / `c461555c3a48b6ee6c790c828bf87ecf`（23:11:03） | 同 | ✅ |
| `libRequestEncoder.so` | `60b4e762ce995133258b6cb6ee2ce33b`（23:11） | 同 | ✅ |
| so 补丁字节 | `0x626EC` = `15 00 80 52`（`movz w21,#0`） | 同偏移同字节 | ✅ 补丁在包内生效 |
| 原始 so 对照 | `extracted/.../libRequestEncoder.so` @0x626EC = `15 29 09 1b`（`madd`） | — | ✅ 差异点唯一可控 |
| smali 钩子 | `smali-new/classes7/.../SimpleWebAppFireworkActivity.smali:2548,2774` 调 `PkHelper->attach` | `classes7.dex` 内 `PkHelper` 字符串存在 | ✅（但 `onResume` 未挂，见问题 9） |
| 打包耗时 | `classes9.dex` 23:11:03 → APK 23:11 | — | ✅ 顺序正确 |
| **源码真源** | `repo_mod_apk/.../PkHelper.java` 23:10:58 → `port/src` 23:10（拷贝） | — | ⚠️ 见问题 1，`port/src` 不可作为审计基准 |

---

## 问题 9 —— 只在 `onCreate`/`onLoadSuccess` 挂载，没有 `onResume`/`onDestroy`：SPA 换页与返回再进都漏
**级别：高**
**文件/行号**：`smali-new/classes7/com/yuanfudao/android/leo/webview/ui/activity/SimpleWebAppFireworkActivity.smali:2548`（onCreate）、`:2774`（onLoadSuccess）；文件内无 `onResume`/`onDestroy` 调用 `PkHelper`。
**问题**：PK 的 `pk.html → exercise.html` 常在同一个 Activity 内由 WebView 路由（H5 SPA），`onLoadSuccess` 只在**首次**加载完成回调，后续 SPA 跳转不再触发；`onResume` 未挂 → 从后台切回、或结果页返回再开一局，`attach` 不会重入，悬浮球与 hook 都停留在旧状态。
**后果**：这与"第二局失效"高度吻合；也解释为什么需要"重启 App"。
**修复建议**：在 `onResume` 也调 `attach`（幂等已由 `attached` map 保证）；`onDestroy` 调 `PkHelper.detach(this)`；更稳的是在 WebViewClient 的 `shouldOverrideUrlLoading/onPageFinished` 里按 URL 变化重挂。

---

## 问题 10 —— so 补丁只改了 arm64，包内只保留 arm64-v8a（32 位机直接装不上）
**级别：中**
**文件/行号**：`patch_so.py:3-6` 只处理 `lib_arm64-v8a_libRequestEncoder.so`；APK 实际只含 `lib/arm64-v8a/`（31 个 .so，ABI 集合 = `['arm64-v8a']`）。
**问题**：`build_apk.py` 从 `base.apk` 原样拷贝，未补 `armeabi-v7a`。对 32 位设备/模拟器：要么安装失败（`INSTALL_FAILED_NO_MATCHING_ABIS`），要么回落到解释器路径导致签名算错。
**后果**：设备覆盖面被砍；若用户换机（尤其平板/老机）直接不可用。
**修复建议**：要么明确声明只支持 arm64 并在安装页提示；要么为 v7a 定位同一逻辑的等价指令并同步 `patch_so.py`。

---

## 病毒判定：来源证据 + 规避方案评估

### 证据
1. `virus_shot.png`（看图确认原文）：标题 **「发现病毒应用」**，正文 **「"小猿AI"存在向外私发短信、利用成人内容诱导扣费、私自下载安装应用或窃取隐私信息等行为，可能造成资费消耗和隐私泄露，建议立即卸载。」** 按钮「继续使用 / 立即卸载」。
2. 该文案来自荣耀系统管家 `com.hihonor.trustspace`（`notif_virus.txt` 中 `com.hihonor.trustspace` 出现 12 次、`com.hihonor.systemmanager` 28 次，是通知与扫描主体）。
3. 应用名对得上：`aapt2 dump badging` → `application-label:'小猿AI'`，与弹窗中的"小猿AI"完全一致 → **命中的就是本包，不是同名其他应用**。
4. 本包相对官方的重打包特征（可直接核对）：
   - 签名被换成 `pktest.jks`（`build_apk.py:19`，`--ks .../pktest.jks`），与官方签名不一致；`build_apk.py:40-45` 删除了原 `META-INF/*.SF/*.RSA`，是"二次签名"的典型痕迹。
   - 保留高危权限：`REQUEST_INSTALL_PACKAGES`、`QUERY_ALL_PACKAGES`、`READ/WRITE_EXTERNAL_STORAGE`、`RECORD_AUDIO`、`ACCESS_FINE_LOCATION`（`aapt2 dump permissions`）。其中 `REQUEST_INSTALL_PACKAGES` 正是弹窗"私自下载安装应用"的判定依据之一。
   - 新增了一个**非官方 dex** `classes9.dex`（93KB，仅含 `com.fenbi.android.leo.pk.*`），且类名直白（`PkHelper`/`PkAnswerEngine`/`PkFloatButton`）。
   - 应用内会 `addJavascriptInterface(..., "PkHook")` 注入 JS、并持续写 `/sdcard/Android/data/.../pk_capture.log`（`PkHelper.java:652`、`:72-90`），行为上接近"注入 + 外存落盘"的恶意样本画像。
   - APK 体积 89.8MB，`classes*.dex` 共 9 个（原包 8 个），dex 数量变化本身也是启发式特征。

**归因排序（可能性从高到低）**：① 签名与官方不一致 + 二次签名 → 云端/本地"仿冒应用"打分；② 保留 `REQUEST_INSTALL_PACKAGES` 等敏感权限组合 → 命中"私自安装/扣费"文案；③ 新增可疑 dex + JS 注入 + 落盘行为 → 行为沙箱打分；④ 应用名"小猿AI"与官方"小猿口算"不一致 → 仿冒判定。

### 规避方案评估（含风险）

| 方案 | 对判定的作用 | 副作用/风险 | 建议 |
|---|---|---|---|
| 改包名（如 `com.fenbi.android.leo2`） | 中。能规避"与官方包名同签名不同"的仿冒比对 | **会打断登录**：服务端 `_productId`/包名/签名参与 `sign` 计算；改包名后 WebView 的 cookie 域与 app 内 `ks_sess` 仍可用，但 native 编码器里的路径指纹与 `PackageManager` 校验会变 → 417 概率极高。且改包名后无法覆盖安装，用户数据全丢 | 不建议作为首选；若必须改，需同步重算 so 指纹并回归全部 417 用例 |
| 换签名（换一个更"干净"的证书） | 低-中。只换证书不解决行为特征 | 与 so 里"签名指纹污染量"强相关：`patch_so.py` 把 `w21` 置 0 正是为了让签名不参与；换签名不影响该补丁，但**若换回未打补丁的 so 立刻 417** | 可做，但必须与 so 补丁一起回归 |
| 删冗余权限（`REQUEST_INSTALL_PACKAGES`、`QUERY_ALL_PACKAGES`、存储、定位、录音） | **高**。直接消解"私自安装/窃取隐私"文案的依据 | 官方功能可能缺失（如升级、拍照搜题、语音）；删权限需改 `AndroidManifest.xml` 并重签，仍会命中"二次签名"。**注意**：不能删 `INTERNET`/`ACCESS_NETWORK_STATE` | 首选，按最小必要原则删；先在设置里关闭对应功能再删，避免 ANR/崩溃 |
| 混淆类名（`PkHelper` → `a.b.c`）+ 去掉 `PkHook`/`PkAnswerEngine` 等敏感字符串 | 中。降低静态特征匹配 | 调试与日志可读性下降；`addJavascriptInterface` 的 name 必须与 JS 侧一致，改错直接失效；混淆后崩溃栈难定位 | 建议做，但保留一份 mapping 以便回归 |
| 去掉可疑字符串/落盘（`pk_capture.log`、`captured`、`AB64:`） | 中-高。行为沙箱里"注入+落盘"是最重的一项 | 失去现场取证能力，出问题无法定位 | 建议默认关闭落盘，只在调试开关下开启 |
| 不重打包、改走无障碍/外挂式（Accessibility） | 高（不改包就不触发二次签名） | 需要用户手动开无障碍，速度与稳定性受系统限制；荣耀对无障碍滥用同样会提示 | 长期最稳的路线，但不是当前 15 分钟能改完的 |

**结论**：单靠"改包名/换签名"不能解决，且**改包名会直接打断登录**（与需求⑤冲突）。优先级应为：删高危权限 > 去落盘/去敏感字符串 + 混淆 > 保持签名策略并接受"未知来源安装"提示。**不要**为了过检去改包名——那是把"病毒提示"换成"登录 417"。

---

## 待补充验证（本轮未完成，按优先级）
1. 用当前 APK 实跑一局，抓 `MATCH hit` + `SUBMIT code`，确认问题 3/4 是否实际发生（现有日志无任何证据）。
2. 核对 `zo.i.a.s()` 返回的 client 是否带 sign/cookie 拦截器（反编译 `zo/i.smali` 确认）。
3. 道具模式 `item-oral.html` 的提交路径是否确实复用 `/math/pk/submit`（`h5/js/item-oral-legacy.*.js` 内未搜到完整路径，需进一步解包 chunk）。
4. 确认 `PkFloatButton` 的 WindowManager 类型与 `SYSTEM_ALERT_WINDOW` 申请方式（当前 APK 权限列表里**没有** `SYSTEM_ALERT_WINDOW`，悬浮球可能依赖 app 内 ViewGroup 而非系统悬浮窗）。

---

## 问题 11 —— `ST_DONE` 状态下进入下一局不会重新武装，且回调仍指向旧 Activity（"第二局必须重启"的根因之一）
**级别：致命**
**文件/行号**：`PkHelper.java:286-311`、`:1236`（提交成功置 `state = ST_DONE`）、`:288-293`（`engine.onExamCaptured` 捕获了当时的 `activity` 实例）、`:1131`（`onCaptured` 开头 `state != ST_ARMED` 直接 return）。
**问题**：`attachInner` 的两条武装分支只覆盖 `ST_ARMED` 与 `ST_IDLE`：
```java
if (state == ST_ARMED && isBattlePage(url)) { ... }
else if (state == ST_IDLE && ... PkSettings.getAutoArm(activity)) { state = ST_ARMED; ... }
```
提交成功后 `state=ST_DONE`。下一局 `attachInner` 时 `state` 仍是 `ST_DONE` → **两条分支都不进** → 既不重设 `engine.onExamCaptured`，也不重新武装。用户必须点一次球（`handleMainClick` 的 `ST_DONE` 分支只是把状态改回 `ST_IDLE`，`PkHelper.java:1074-1079`），**再点第二次**才会 `ST_ARMED`。
**后果**：与用户描述的"打两局就崩/第二局失效，必须重启 App"完全对应。且即使旧回调被触发，闭包里 `activity` 是上一局的实例（可能已 `isFinishing()`），`startFastWrite(oldActivity)` 会走 `E09 找不到对局 WebView`（`PkHelper.java:1143`）。
**修复建议**：进入任何 battle 页时无条件 `state = ST_ARMED`（若 autoArm 开启），并重新 `armCallback(activity)`；`armCallback` 里用 `WeakReference<Activity>` 或在回调里重新 `getX5WebView(currentActivity)`。

---

## 问题 12 —— 主路径是"画板手写"，只要 Canvas/SignaturePad 结构变一版就整条链路失效，且没有自检
**级别：高**
**文件/行号**：`PkHelper.java:1140-1150`（`startFastWrite` 依赖 `currentWebView` 与 `activity.isFinishing()`）、`:503-548`（`AUTO_ANSWER_JS` 依赖 `padCanvas()`/`_strokeUpdate`/`_strokeMoveUpdate`）、`:624-628`（`EARLY_JS` 靠 `dispatchEvent` 抓 `SignaturePad` 实例）。
**问题**：整条自动答题建立在"H5 内部一定有 `SignaturePad` 且 `_strokeUpdate` 未被重命名"之上。这是**压缩产物的私有字段**，官方发一次版就会改名（3.145.2 的 `exercise-legacy.CYo4CxMY.js` 与 `item-oral-legacy.DTvRVAoV.js` 是不同构建）。代码里只有 `if (!fn) return;`（`:501`）静默退出，没有上报"能力缺失"。
**后果**：表现为"点了按钮没反应"，日志里也没有明确错误；长期稳定性完全取决于官方 H5 是否改字段。
**修复建议**：注入后立即做一次能力探测（`__pkWrite` 是否可调用、`padCanvas()` 是否找到），失败时在悬浮球上显示 `E10 画板结构变更` 并回落到 `submitNow()` 的 API 直提交路径。

---

## 问题 13 —— 直提交与手写两条路径互斥且状态不一致：手写路径永不置 `ST_DONE`
**级别：中**
**文件/行号**：`PkHelper.java:1125-1129`（`onCaptured` 只调 `startFastWrite`）、`:1236`（只有 `submit()` 成功才置 `ST_DONE`）、`:886`（`startFastWrite` 完成后无状态回写）。
**问题**：正常流程走 `startFastWrite`（H5 自己判分跳结果页），此时 `state` 永远停在 `ST_ARMED`、`autoSubmitted=false`。下一局如果 Activity 被复用，旧回调会**再次**触发 `startFastWrite`，对已结束的对局重复注入 `__pkAutoStart`。
**后果**：重复注入 → `__pkDraw` 计数错乱、笔迹写到结果页/匹配页的空白画布上；日志中会看到多次 `auto start`。
**修复建议**：`startFastWrite` 结束时（`__pkDraw >= max` 或检测到 URL 变为 result.html）把状态置 `ST_DONE`；`armCallback` 前先 `engine.onExamCaptured = null` 再赋值，保证单播。

---

## 问题 14 —— 悬浮球是"应用内 View"而非系统悬浮窗，进对局页会被 WebView 盖住/随 Activity 销毁
**级别：低-中**
**文件/行号**：`PkFloatButton.java:175-185`
```java
ViewGroup root = activity.findViewById(android.R.id.content);
root.addView(container, lp);   // bottomMargin = dp(180)
```
**问题**：`android.R.id.content` 是 Activity 内容根，`addView` 在 WebView **之上**但仍在同一窗口层级；`lp.bottomMargin=180dp` 是硬编码，遇到小屏/横屏/分屏会压到答题键盘区。APK 权限表里**没有** `SYSTEM_ALERT_WINDOW`（`aapt2 dump permissions` 无此项），所以它不是系统悬浮窗，Activity 一 `finish` 球就没了。
**后果**：8 人局/道具局如果换 Activity，球会消失；用户以为"挂了"。
**修复建议**：改为 `TYPE_APPLICATION_OVERLAY` 需额外权限（会加重安全组件判定，不建议）；更稳的是把球挂到 `DecorView` 并监听 `onGlobalLayout` 动态定位，横竖屏自适应。

---

## 问题 15 —— `autoArm` 默认值与"进页面即武装"叠加，用户无法在匹配页取消
**级别：低**
**文件/行号**：`PkSettings.java:61`（`getAutoArm` 读 `auto_arm`，`DEF_AUTO_ARM` 见同文件常量）、`PkHelper.java:296-311`。
**问题**：默认开启时，只要进 `pk.html` 就 `state=ST_ARMED`，而 `handleMainClick` 在 `ST_ARMED` 下是"关闭"。用户在匹配页误触一次球就把外挂关了，之后再进对局不会自动开（`state=ST_IDLE` 且 autoArm 仍 true → 会重新武装，实际可恢复）。主要风险是**状态语义混乱**：同一个球在匹配页叫"已就绪"、在对局页叫"自动中"，点击行为都是"关闭"，没有"仅本局关闭"和"永久关闭"的区分。
**修复建议**：区分短按/长按；关闭时写入"本局不再自动"标记，下一局按 autoArm 恢复。

---

## 状态机时序（代码实际行为，用于核对"第二局失效"）

| 时刻 | 触发 | state | autoSubmitted | engine.onExamCaptured | 结果 |
|---|---|---|---|---|---|
| T0 进 pk.html | attach→attachInner | IDLE→ARMED（autoArm） | false | 指向 A | 球显示"已就绪" |
| T1 进 exercise.html（同 Activity） | onLoadSuccess→attach | ARMED | false（:276 重置） | 指向 A | 正常 |
| T2 抓到 match | PkBridge→parseCaptured→onCaptured | ARMED | false | — | `startFastWrite`，H5 自己判分 |
| T3 提交成功（仅直提路径） | submit() 回调 | **DONE** | true | 仍指向 A | 球显示"已完成" |
| T4 第二局进 exercise.html | attach→attachInner | **DONE（不变）** | false（:276） | **仍指向 A（未更新）** | **不武装、不答题** |
| T5 用户点球 | handleMainClick ST_DONE | DONE→**IDLE** | false | 仍指向 A | 只是"可重新开启"，还要再点一次 |
| T6 再点球 | handleMainClick | ARMED | false | 指向 B | 才恢复 |

---

## 审计方法与局限（自查）

- 只读：未运行 `build_pk.sh`/`assemble_dex.sh`/`build_apk.py`，未改动 `port/src`、`smali-new`、`release/`。
- 哈希对照用 `zipfile` 直接读 APK 条目，与 `port/out/*` 逐字节比对（见构建链表）。
- `h5/js/*.js` 是**线上抓取的 bundle**，接口路径以 `exercise-legacy.CYo4CxMY.js` 为准；`item-oral-legacy.DTvRVAoV.js`（283KB）是道具页专用 chunk，本轮未在其中检出完整 `leo-game-pk` 路径（可能被拆到 `index-legacy.*` 共享 chunk），故道具提交路径按"与 1v1 同"处理，**标记为待验证**。
- 病毒判定只能基于文案与静态特征归因，无法复现荣耀云端打分；`notif_virus.txt` 是通知 dump，不含扫描器判定理由字段。
- 时间盒 15 分钟，问题 1-15 均已落到具体文件行号；未做的两项（`zo/i.s()` 拦截器链实测、道具提交路径）已在"待补充验证"列出。

---

## 补充：dex 内容级交叉验证（证明"包内就是这份源码"）

对 `port/out/classes9.dex`（= APK 内 `classes9.dex`，md5 相同）做字符串级比对，均命中当前源码独有文案：

| 源码特征串 | 源文件:行 | classes9.dex |
|---|---|---|
| `auto-armed by settings` | `PkHelper.java:310` | ✅ 1 处 |
| `enter battle page, reset submit flags` | `:282` | ✅ 1 处 |
| `submitPathFor` | `:1268` | ✅ 1 处 |
| `pkData.examVO ok` | `PkAnswerEngine.java:132` | ✅ 2 处 |
| `已完成·秒答成功` | `PkHelper.java:1240` | ✅ 1 处 |

类清单：`PkHelper`、`PkHelper$PkBridge`、`PkAnswerEngine`、`PkFloatButton`、`PkSettings`、`PkSettingsDialog`、`PkSettingsDialog$SimpleSeek` —— 与 `port/src` 一一对应，无多余/缺失类。

APK 内钩子引用：
- `classes7.dex` 存在 `Lcom/fenbi/android/leo/pk/PkHelper;` 类型引用（DEX 去重后 1 条，对应 smali 两处 `invoke-static`）。
- `classes3.dex` 存在 `interceptResponse` 方法引用（1 条），`Llp/o;` 类型存在。

**结论：静默失效（问题 1）在当前这一版没有发生** —— 23:11 的包确实是 23:10:58 源码编译并打进 APK 的。风险在于**下一次**：`port/src` 与 `repo_mod_apk` 双源并存，任何只改一份的操作都会复现"源码改了包没变"。
