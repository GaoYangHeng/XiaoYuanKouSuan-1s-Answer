# 小猿口算 3.145.2 重打包 APK —— 原生注入与构建链审计报告

- 审计对象：`release/xiaoyuan-kousuan-1s-answer-3.145.2.apk`（89,840,125 B，2026-11-11 23:11）
- 方法：只读静态审计 + 产物解包核对 + 历史真机日志比对；临时文件均在 `tmp-audit-b1/`
- 说明：`port/src` 与 `smali-new` 未做任何修改

---

## 问题 1 —— 每次 match 响应都会重启答题循环，把已答进度清零

- **级别：致命**
- **文件:行号**：`port/src/com/fenbi/android/leo/pk/PkHelper.java:1130-1142`（`onCaptured` 无“本局已启动”闸门）、`:1169-1182`（无条件重注入并 `__pkAutoStart`）、`PkAnswerEngine.java:73-81`（每抓到一次 examVO 就回调一次）
- **问题**：`engine.parseCaptured()` 每成功解析一次 match 响应就触发 `onExamCaptured`；`onCaptured` 只看 `autoSubmitted || submitting`，而这两个标志只有已废弃的 `submitNow()` 会置位（见问题 4），常驻 `false`。于是 `startFastWrite()` 被反复调用，`startFastWrite` 里又无条件执行 `window.__pkAutoStart(8, times)`，而该函数（`PkHelper.java:526-530`）开头就把 `__pkRecv/__pkSeen/__pkDraw/__pkTurn` 全部清零并 `clearInterval` 重建。
- **后果**：只要 8 人局/道具局在局中再拉一次 `/pk/match*`（对手信息刷新、断线重连、props 轮询、第二页 match），JS 计数被清零、循环从头开始 → 重复在已翻页的画布上落笔、`__pkDraw` 永远到不了 `max` → **“只答一题就停”/“答到一半卡住”** 完全可复现。连续多局时更明显。
- **修复建议**：以 `pkIdStr` 做幂等键，`onCaptured` 中 `if (pkId.equals(lastStartedPkId)) return;`；`__pkAutoStart` 在 `window.__pkTimer` 非空时直接返回；`__pkDraw/__pkSeen` 只在真正新开一局时清零。

## 问题 2 —— 静态持有 Activity/WebView，且注入循环随每次 attach 叠加

- **级别：致命**
- **文件:行号**：`PkHelper.java:43-51`（`WeakHashMap<Activity,PkFloatButton>` + `List<PkFloatButton>`）、`:976`（`static Object currentWebView`）、`PkAnswerEngine.java:18`（`static Runnable onExamCaptured` 捕获 Activity）、`:154-171` + `:632-665`（每次 attach 都 `installHook` → 新开一条 400 次注入循环）、`:838-840`（4 分钟长驻循环）
- **问题**：
  1. `WeakHashMap` 的 key 是 Activity，但 value 的 `PkFloatButton` 持有 `activity` 强引用（`PkFloatButton.java:19,195`），value 又存在 map 里 → key 永远不可能被回收，**WeakHashMap 实际退化为强引用表**；
  2. `buttons` 列表最多保留 12 个按钮，每个都强引用一个 Activity（及其整棵 View 树、X5 WebView）；
  3. `currentWebView` 是 static 强引用旧 X5 WebView；
  4. `attach()` 在 `onCreate` 与 `onLoadSuccess` 各调一次，每次 `installHook()` 都新建 `main.post` 注入链（400 次 × 600ms）与 `installReqCap`（16 次 × 300ms），旧链**没有取消机制**。
- **后果**：一局泄漏一个完整 Activity + X5 WebView（数十 MB）与一条后台注入链；第 2~3 局后堆内存持续上涨、主线程被多条链轮番 `evaluateJavascript` 拖慢 → **“打两局就崩 / 第二局卡死不工作”**。这正是用户现象的机械解释。
- **修复建议**：按钮只持有 `WeakReference<Activity>`；`onDestroy` 里移除 `attached`/`buttons`；`installHook` 用 `Map<Activity,Runnable>` 记录并先 `removeCallbacks` 旧链；`currentWebView` 改 `WeakReference`；`onExamCaptured` 用完即清。

## 问题 3 —— 第二局仍向上一局的 WebView 注入（跨局失效的直接原因）

- **级别：致命**
- **文件:行号**：`PkHelper.java:1148-1162`
- **问题**：`startFastWrite()` 取 `Object wv = currentWebView;`，只有在 `wv == null || activity == null || activity.isFinishing()` 时才重新 `getX5WebView(activity)`。第二局往往会新建 Activity/WebView，而旧 Activity 并未 `isFinishing()`（只是被压栈或已 stop），于是 `currentWebView` 仍是上一局的实例。
- **后果**：所有 `evalJs`（设置、ZERO_WAIT、AUTO_ANSWER、`__pkAutoStart`）全部打到上一局已销毁的 window 上，当前局面**没有任何注入** → “第一局能用，第二局怎么点都没反应，必须重启 App”。
- **修复建议**：`startFastWrite` 一律以传入 `activity` 重新 `getX5WebView(activity)` 为准，或校验 `wvUrl(currentWebView)` 与当前页面 URL 前缀一致，不一致则重建。

## 问题 4 —— 「原生提交」整条链路是死代码，重复提交保护形同虚设

- **级别：高**
- **文件:行号**：`PkHelper.java:1201-1258`（`submitNow`）、`:1279-1324`（`submit`）、`:1311`（`Thread.sleep(3000)`）、`:1367-1398`（`storeResultForH5`）、`:1422-1456`（`gotoResultPage`）、`:973-975`（`autoSubmitted/lastSubmittedPkId`）
- **问题**：`submitNow()` 与 `gotoResultPage()` **零调用点**（grep 仅命中定义与自身日志）；`storeResultForH5()` 只在 `submit()` 内被调用，而 `submit()` 只由 `submitNow()` 调用 → 整条原生提交/落结果链全部不可达。真正交卷完全依赖 H5 自己 `finishExercise`。`autoSubmitted`、`lastSubmittedPkId` 因此永远为 `false/null`，问题 1 的闸门失效也源于此。
- **后果**：① 一旦 H5 自提交失败（限流、断网、页面提前跳走），**没有任何兜底**，“答完没交卷”无感知；② 若日后有人把 `submitNow` 接回去，`submit()` 内 `Thread.sleep(3000)` 会卡住整个提交线程，且与 H5 自提交叠加 → **重复提交**；③ `storeResultForH5` 不执行时结果页读不到 `__local_exerciseResult`，会显示“一道题没答”。
- **修复建议**：二选一——要么彻底删除死代码（避免误接），要么以 `pkIdStr` 为幂等键接回，并删除 3s sleep；提交成功后必须调用 `storeResultForH5`。

## 问题 5 —— 8 人/道具模式的挂载覆盖只有两处生命周期，且没有 onNewIntent

- **级别：高**
- **文件:行号**：`smali-new/classes7/.../SimpleWebAppFireworkActivity.smali:2548`（onCreate）、`:2774`（onLoadSuccess）；全文件无 `onNewIntent`/`onResume` 覆写（`grep -n "onNewIntent|onResume"` 无命中）
- **问题**：只有 `SimpleWebAppFireworkActivity` 被挂钩，且只挂 `onCreate` + `onLoadSuccess`。清单里还存在 `GeneralShareWebAppActivity`、`LeoStudyExerciseWebViewActivity`、`OdinGeneralShareWebAppActivity` 等多个 Web 容器（`manifest_tree.txt:958/1819/2348`）；若 8 人/道具入口经 `native://openWebView` 路由到别的容器，或复用同一 Activity 只走 `onNewIntent`（H5 分析文档自己写了“8 人复用容器只走 onNewIntent/onLoadSuccess”），则**根本不会 attach**。
- **后果**：**“8 人连悬浮球都不出”**。历史 4 份真机日志中 `grep "multi\|props\|item-oral\|isMultiPk"` **零命中**，说明 8 人/道具从未在真机被验证过，此路径是纯推断的“已修复”。
- **修复建议**：在 `AbsLeoWebAppFireworkActivity` 基类统一挂 `onCreate/onNewIntent/onResume/onLoadSuccess`（一处覆盖全部子类）；`attach` 从 `getWebApp().getWebView().getUrl()` 实时取 URL；对全量 WebView 容器做 URL 白名单判断而不是按 Activity 类名。

## 问题 6 —— 全局拦截器在 OkHttp 线程上同步写盘 + 打印 Cookie

- **级别：高**
- **文件:行号**：`smali-new/classes3/lp/o.smali:402,420`（两条返回路径都过 `interceptResponse`）；`PkHelper.java:885-956`（每个响应都 `capture`，含逐条 header 循环 `:892-907`）、`:909-917`（把完整 Cookie 打进 logcat）、`:72-90`（每行 `flush()`）
- **问题**：`interceptResponse` 被挂在**所有**请求的返回路径上（不限 leo 域名、不限 PK），每个响应同步遍历全部请求头/响应头并逐行 `write+flush` 到 `/sdcard/Android/data/.../pk_capture.log`；同时对 `auth/login/gateway/user-devices` 的请求 dump 完整 body（base64）与 Cookie。
- **后果**：① 每次网络请求都多一次磁盘 fsync，PK 页并发请求多，直接拖慢整局（与“2 秒内完成”目标冲突）；② 日志文件无上限增长；③ **登录态 Cookie、设备指纹被明文落盘并打进 logcat**，既是隐私泄漏，也是最容易被安全组件命中的特征（见问题 13）。
- **修复建议**：只在 `isMatchUrl(url)` 且 `BuildConfig.DEBUG` 时抓包；去掉全量 header 循环；Cookie 只记录长度/哈希；`capture` 改异步队列 + 单次 flush。

## 问题 7 —— 首题必然是空答案，且笔迹与答案完全无关

- **级别：中**
- **文件:行号**：`PkHelper.java:545`（`var ans = (n === 1 && !window.__pkCurAns) ? '' : ...`）、`:398-399`（空答案兜底 `['1']`）、`:442-467`（`buildStrokes(ans, r)` 内部根本没用到 `ans`）
- **问题**：第一笔一定在 `__pkCurAns` 为空时落下，`recognize` 收到空 `expectedResult` 后用 `['1']` 兜底；而 `buildStrokes` 生成的波浪/圆弧与真实答案数字无关，只有 `recognize` 回填的字符串决定判分。
- **后果**：① 首题如果 H5 用 `expectedResult` 做判题，返回 `1` 可能判错（取决于题型），在 8 人竞速里一次错题就可能直接结束；② 笔迹与答案不符，人工回放/录屏一眼可见，风控回放命中率高。
- **修复建议**：等 `__pkCurAns` 就绪再落笔（最多等 300ms）；首题先用 match 里的 `questions[0].answer` 预置；`buildStrokes` 至少按答案字符数决定笔画数/长度。

## 问题 8 —— ZERO_WAIT 全局把 100~3000ms 的 setTimeout 改成 0，会误伤业务定时器

- **级别：中**
- **文件:行号**：`PkHelper.java:363-378`（`window.setTimeout` 全量改写，`d >= 100 && d <= 3000 → 0`）
- **问题**：这是对 `window.setTimeout` 的**全局**替换，不区分 H5 内部模块。匹配超时、心跳、埋点重试、WebView 与原生桥的延迟回调（100~3000ms 区间）全部变成立即执行。
- **后果**：① 匹配阶段可能瞬间打出多次重试（正是 `startRetryLoop` 想避免的“请求过于频繁”限流）；② 部分依赖“延时后状态已就绪”的逻辑会读到中间态；③ 表现为“偶发 417/匹配失败/一进局就异常”，且难以复现。
- **修复建议**：只压缩已知的等待点（`ready_go` 的 3000/500/1000、判题 700、切题动画），用白名单 + 调用栈/延时值精确匹配；或提供 `__pkZeroOff` 在匹配阶段临时关闭。

## 问题 9 —— 构建脚本互相矛盾，下次构建会静默回退到不存在的类

- **级别：高（构建链）**
- **文件:行号**：`build_pk.sh:5,11,14,47-49`（`rm -rf port/src` 后从 `repo_mod_apk` 拷贝，再做 `nr.i4→lr.i4`、`qp.i→zo.i` 文本替换）；`assemble_dex.sh:7`（只汇编 classes3/6/7，**不含 classes9**）；`build_apk.py:15-26`（只搬运，不编译）
- **问题**：
  1. `repo_mod_apk/mod_apk/src/.../PkAnswerEngine.java` 仍是 `nr.i4`（`diff` 确认，行 9/39/53/… 共 8 处），而产物里实际存在的类是 `lr.i4`；`nr.i4` 在 8 个 dex 中**完全不存在**（已用二进制扫描确认）。`build_pk.sh` 靠**字符串替换**把 `nr.i4` 改成 `lr.i4` 才勉强能跑。
  2. `port/src/PkAnswerEngine.java`（23:11）比 `repo_mod_apk` 版本（14:49）新且内容不同，说明当前 classes9.dex **不是**按 `build_pk.sh` 流程产出的（否则 `rm -rf port/src` 会把它覆盖回 `nr.i4` 版本）。
  3. `assemble_dex.sh` 不产出 classes9，`build_apk.py` 不调用任何编译步骤 → 三个脚本没有一个能独立复现当前产物。
- **后果**：任何人重跑 `build_pk.sh`，都会得到一个引用**不存在类 `nr.i4`** 的 classes9.dex：轻则 `NoClassDefFoundError` 被 `catch(Throwable)` 吞掉、**解密永远返回 null → 一道题都抓不到**，重则 `attach` 里崩溃。这是最典型的“源码改了、产物没变/变了但坏了”的静默失效。
- **修复建议**：`repo_mod_apk` 与 `port/src` 二选一作为唯一真源并同步（建议直接把 `lr.i4/zo.i` 修正写回 repo）；`build_apk.py` 开头强制调用 `assemble_dex.sh` + classes9 编译；构建结束校验 dex 内类引用是否存在（脚本化 `Class.forName` 等价检查）。

## 问题 10 —— 产物一致性：dex/so 与 `port/out` 完全一致，但 v1 签名缺失

- **级别：中（签名）/ 低（一致性）
- **文件:行号**：`build_apk.py:43-51`（替换 dex 与 so）、`:60-68`（zipalign + apksigner）
- **证据**：
  - `classes3/6/7/9.dex` 与 `port/out/*.dex` SHA-256 前 16 位逐一相同（`5ed617c6… / a47266f1… / 87a22950… / ebd75a53…`），so 也一致 → **本次产物确实是当前 out 打的，没有“改了没打进去”**。
  - `libRequestEncoder.so` 在 `0x626EC` 处为 `15 00 80 52`（`movz w21,#0`），与原 so 相比**仅 3 字节不同**，与 `patch_so.py` 的 `PATCH` 完全吻合。
  - `apksigner verify`：**v1 = false**，v2 = true，v3 = true；证书 `CN=Test, OU=v53`，与官方签名不同。
- **后果**：v2/v3 在 Android 7+ 可正常覆盖安装；但 **v1 缺失**会让 Android 6 及以下、部分厂商安装器/安全组件报“包损坏/未签名”，也更容易被判定为非官方重签包。
- **修复建议**：`apksigner sign --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true`；并把 minSdk 对应的 v1 一起产出。

## 问题 11 —— `dumpDeviceInfo()` 每次 attach 都在主线程做反射 + 打全量设备指纹

- **级别：中**
- **文件:行号**：`PkHelper.java:156-158`（attach 第一行就调用）、`:1506-1547`（`Class.forName`、`Settings.Secure`、so JNI、`dg.p.H0`）
- **问题**：每次 `onCreate`/`onLoadSuccess` 都执行一遍，且 `Class.forName("nr.i3")` 每次都抛 `ClassNotFoundException`（真机日志 4 份共 18 次命中，已是确凿证据），异常栈构造在主线程。
- **后果**：进页面卡顿；日志被大量无意义指纹刷屏，真正的 match 日志被淹没；`nr.i3` 已不存在（3.145.2 迁移到 `lr.i3`？），诊断为“永远失败”。
- **修复建议**：改为一次性、debug 开关控制、放后台线程；修正类名为实际存在的类或直接删除该段。

## 问题 12 —— `isMathPkPage` / `isMatchUrl` 用子串匹配，且依赖固定 bundle 名

- **级别：中**
- **文件:行号**：`PkHelper.java:102-110`（要求含 `leo-web-oral-pk/`）、`:125-130`（`/pk/match`、`/pk/multi/match`、`/final/pk/match`）
- **问题**：
  1. 页面判定依赖 `leo-web-oral-pk/` 这个目录名；3.145.2 的 H5 已出现 `pk-2026-legacy.js`、`pk-config-legacy.js` 等新模块，若服务端把入口切到 `leo-web-oral-pk-2026/` 或 `.../pk2026/`，`contains("leo-web-oral-pk/")` 立刻为 false（`-` 不匹配 `/`）→ **悬浮球整模式消失**，且没有任何日志告警。
  2. `isMatchUrl` 用 `/pk/match` 子串，会把 `/pk/match/status`、`/pk/match/xxx` 等**非题目响应**也当作题目响应并送进解密（`handleEncryptedResponse`），`lastMatchUrl` 也会被这些 URL 覆盖。
- **后果**：一次服务端灰度/AB 就把三模式打回“无按钮”；非题目响应被解密失败后 `lastMatchUrl` 漂移，`submitPathFor()` 可能推断出错误提交路径。
- **修复建议**：改为“域名 + 路径后缀白名单”精确匹配（`endsWith("/math/pk/match/v2")` 等），并对页面判定增加 `data-pk-mode`/`location.hash` 兜底；未命中时打一条 `PkHelper` 警告日志便于线上定位。

## 问题 13 —— 可检测性：注入物几乎没有任何隐藏

- **级别：高（风控/被删风险）**
- **文件:行号**：`PkHelper.java:32`（类名 `com.fenbi.android.leo.pk.PkHelper`）、`:65-90`（`pk_capture.log` 明文落盘）、`:918-923`（dump 登录请求）、`PkFloatButton.java:47-49`（中文按钮“1秒答题/复制报错/⚙ 设置”）、`build_pk.sh:5`（新增包路径 `com/fenbi/android/leo/pk/`）
- **问题**：新增 9 个类全部在 `com.fenbi.android.leo.pk.*` 下（`classes9.dex` 93KB，独立 dex 本身就可疑）；JS 全局变量 `__pk*`、`PkHook` 桥名、`window.MathExerciseWebView` 被整体替换；悬浮球直接 `addView` 到 `android.R.id.content`；so 被改 3 字节（整体哈希改变）。
- **后果**：① 应用商店/手机管家按“包名=官方 + 签名≠官方”直接判仿冒（荣耀已实测冻结，见 `allow_honor.sh`）；② 任意静态扫描都能命中 `PkHelper`、`1秒答题`、`__pk` 字符串；③ 服务端若校验 so 完整性或 H5 桥对象指纹，会直接 417。
- **修复建议**：类名/资源名去特征化（随机化包名、字符串加密、dex 内联到原 classes）；日志与抓包在生产构建彻底关闭；`MathExerciseWebView` 用 `Proxy` 包装只劫持 `recognize` 而不是整体替换；so 补丁尽量做等长指令替换并同步修正 `.text` 校验（当前 3 字节改动已使整文件哈希变化）。

## 问题 14 —— `attach` 幂等只对“同一个 Activity 实例”成立

- **级别：中**
- **文件:行号**：`PkHelper.java:217-270`
- **问题**：`attached` 以 Activity 为 key，`exist != null` 才复用。新 Activity 每次都会 `new PkFloatButton` 并 `buttons.add`，`dropButtonsOfOtherActivity` 又只清理 `host != null && host != keep` 的项（`:142-144` 对 `host == null` 直接 `continue`）。
- **后果**：一局一个新 Activity 的机型上，按钮实例与 Activity 数线性增长；`host == null` 的项永远不会被清理 → 与问题 2 叠加，第 3 局开始明显卡顿。
- **修复建议**：`dropButtonsOfOtherActivity` 里 `host == null` 也应 `remove`；按钮销毁时主动 `hide()` 并从 `buttons` 移除；用 `ActivityLifecycleCallbacks.onActivityDestroyed` 统一回收。

## 问题 15 —— `PkFloatButton` 在非 UI 线程被操作的风险

- **级别：低**
- **文件:行号**：`PkHelper.java:978-992`（`setStatus` 直接 `b.setAnswerLabel`）、`PkHelper.java:694-699`（`PkBridge.pkMatchCaptured` 在新线程解析）、`PkAnswerEngine.java:78`（回调在解析线程触发）、`PkHelper.java:1134`（`onCaptured` 有 `main.post`，但 `pkMatchOk/pkMatchFailed` 也有）
- **问题**：`setStatus` 本身没有线程约束，多处调用者来自 `main.post`（安全），但 `startFastWrite` 里的 `setStatus` 在 `onCaptured` 的 `main.post` 内（安全）；真正的问题在 `pkLog`（`:728-744`）直接被 JS 线程调用并操作静态字段，`showRetryBar` 在 `main.post` 内（安全）。整体看**大部分已 post 到主线程**，但缺少统一约束，后续改动极易踩坑。
- **后果**：当前版本大概率不崩，但一旦有人在 `engine` 回调里直接调 `setStatus`/`button.show()`，就会 `CalledFromWrongThreadException`。
- **修复建议**：`setStatus`/`showRetryBar` 内部第一行统一 `if (Looper.myLooper() != Looper.getMainLooper()) { main.post(...); return; }`。

## 问题 16 —— 注入主循环在“未提前点亮”时第一次 tick 就自我终止，之后永不恢复

- **级别：致命**
- **文件:行号**：`PkHelper.java:822-843`（`inject[0].run()` 第一行 `if (state == ST_IDLE) { return; }`，**return 前没有重新 postDelayed**）、`:846-855`（poll 循环同样写法）、`:60`+`:972`（`state` 默认 `ST_IDLE`）、`PkSettings.java:19`（`DEF_AUTO_ARM = false`，默认不自动武装）
- **问题**：`startLoops()` 只会被 `installHook()` 调用一次。默认设置下 `attach()` 发生在页面刚创建、`state == ST_IDLE`，第一次 `main.post(inject)` 执行到 `if (state == ST_IDLE) return;` 就**直接退出且不再排队**。而 `HOOK_JS`（XHR/fetch 响应抓取）与 `ZERO_WAIT_JS + EARLY_JS` 只在这条循环里注入（`:835-836`）。用户随后点悬浮球把 `state` 改成 `ST_ARMED` 时，循环已经死了。
- **后果**：① **在 PK 页面里点按钮开启**（最常见的用法）永远抓不到题目：`HOOK_JS` 没进去，H5 的 XHR 不经过 OkHttp，原生 `interceptResponse` 也看不到 → `engine.getLastExamVO()` 永远是 null → 点按钮只弹“已开启”，之后毫无反应；② `EARLY_JS` 从未执行，Ready Go 的 3000ms 计时链完全没被压缩 → 整局反而比上一版更慢；③ 只有“先在 `pk.html` 点亮按钮、再进入对局页”这一条路径能跑通（attach 时 state 已是 ARMED），完美对应“偶尔能用”。
- **修复建议**：`if (state == ST_IDLE) { main.postDelayed(this, 500); return; }`（保持循环存活而不是退出）；或把 `HOOK_JS/ZERO_WAIT/EARLY_JS` 的注入从 `state` 解耦（只要是对局页就注入，注入本身不影响用户是否答题）。

## 问题 17 —— `startFastWrite` 漏注入 `EARLY_JS`，手动开启路径永远压不掉 Ready Go

- **级别：高**
- **文件:行号**：`PkHelper.java:1169-1182`（只注入 `ZERO_WAIT_JS + AUTO_ANSWER_JS`，没有 `EARLY_JS`）、`:615-630`（`EARLY_JS` 定义，唯一注入点在 `startLoops:835`）
- **问题**：`EARLY_JS` 里做的 `EventTarget.prototype.dispatchEvent` 劫持（抓 SignaturePad 实例）与 `__pkEarlyUntil` 90s 窗口，只在 `startLoops` 注入。结合问题 16，手动开启路径下 `startLoops` 已死，`EARLY_JS` 等于从未执行；`ZERO_WAIT` 也是等到用户点按钮那刻才注入，此时 match 已返回、Ready Go 的 3000ms 早已启动（`setTimeout` 已被 H5 排入队列，改原型也追不回来）。
- **后果**：即使答题能跑，也要先等满 3s + 0.5s + 1s + 1s ≈ 5.5s 的开场，**“整局 2 秒内”根本无法达成**；并且 `window.__pkPad` 抓不到，`unlockPad` 失效 → 退化为 9.5ms/点的慢速派发，一局 20 题要 3~5s。
- **修复建议**：进对局页（`isBattlePage`）就无条件注入 `ZERO_WAIT + EARLY`，与 `state` 无关；`startFastWrite` 里补上 `EARLY_JS`；更彻底的做法是在 `onPageStarted`（`WebViewClient`）注入，保证早于任何 H5 脚本。

---

## 三模式链路对照表

| 模式 | 页面 URL（H5 实测） | 匹配接口 | 提交接口 | 现有逻辑是否覆盖 |
|---|---|---|---|---|
| 1v1 PK | `leo-web-oral-pk/exercise.html?pointId=X` | `/leo-game-pk/android/math/pk/match/v2` | `/leo-game-pk/android/math/pk/submit` | 页面 ✅（`isMathPkPage`）、拦截 ✅（`/pk/match`）、提交 ⚠️ 仅 H5 自提交（原生 `submitNow` 未接线） |
| 8 人竞速 | `leo-web-oral-pk/exercise.html?pointId=X&isMultiPk=true` | `/leo-game-pk/android/math/pk/multi/match/v2` | `/leo-game-pk/android/math/pk/multi/submit` | 页面 ✅、拦截 ✅（`/pk/multi/match`）、提交 ❌（`submitPathFor` 正确但 `submit` 未被调用）；**生命周期覆盖不全**（无 `onNewIntent`，可能无悬浮球） |
| 道具乱斗 | `leo-web-oral-pk/item-oral.html?pointId=X&propsList=...` | `/leo-game-pk/android/math/pk/match/props/v2` | `/leo-game-pk/android/math/pk/submit` | 页面 ✅（已加 `item-oral.html`）、解析 ✅（`pkData.examVO`，dex 内 `pkData` 命中 3 次）、拦截 ✅（`/pk/match` 子串命中 `props`）；提交同上 ❌ |
| 巅峰（附带） | `exercise.html?exerciseType=final` | `/leo-game-pk/android/final/pk/match/math/v2` | `/leo-game-pk/android/final/pk/submit/math` | 页面 ✅、拦截 ✅、提交 ❌（未接线） |

> 结论：**“三模式都能挂上”只在代码层面成立，真机上 8 人/道具从未被日志证实**（4 份 `pkhelper_live*.log` 中 `multi/props/item-oral` 零命中）。

## 构建链一致性核对表

| 项目 | 源码/期望 | 产物实际 | 结论 |
|---|---|---|---|
| classes3.dex | `smali-new/classes3`（`lp/o.smali` 11-10 19:16） | out 13,027,508 B，SHA `5ed617c6…`，APK 内一致 | ✅ 一致，但**汇编时间早于后续 smali 改动**时无校验 |
| classes6.dex | `smali-new/classes6` | 13,544,048 B，`a47266f1…` | ✅ |
| classes7.dex | `smali-new/classes7/...SimpleWebAppFireworkActivity.smali`（22:52） | out 22:57，`87a22950…`，dex 内含 `PkHelper` 引用 | ✅ |
| classes9.dex | `port/src/*.java`（PkHelper 23:10，PkAnswerEngine 23:11） | 93,484 B，`ebd75a53…`，含 `pkData/__pkSeen/armCallback` | ⚠️ 内容对，但**无法由现有脚本复现**（`build_pk.sh` 会用 repo 的 `nr.i4` 版本覆盖） |
| `repo_mod_apk` vs `port/src` | 应同步 | `PkAnswerEngine.java` **不同**（repo 用 `nr.i4`，port 用 `lr.i4`） | ❌ 不同步，重建即坏 |
| `assemble_dex.sh` | 覆盖所有改过的 smali | 只汇编 classes3/6/7，**不含 classes9** | ❌ 覆盖不全 |
| `build_apk.py` | 打入最新 dex/so | 打的是 `port/out/*`，不触发编译 | ⚠️ 依赖人工先跑汇编，无时间戳校验 |
| libRequestEncoder.so | `0x626EC = 15 00 80 52` | APK 内正是 `15008052`，与原 so 仅 3 字节差异 | ✅ 补丁正确落盘 |
| 签名 | v1+v2+v3 | **v1=false**，v2/v3=true，证书 `CN=Test` | ⚠️ Android 7+ 可装，旧系统/部分安全组件不接受 |
| 包内 dex 数 | 原包 8 个 + 新增 classes9 | 9 个，`PkHelper` 在 classes3/7（引用）与 classes9（实现） | ✅ 类可被加载 |

## 最可能导致「8 人连悬浮球都不出 / 只答一题就停 / 打两局就崩」的原因

### A. 8 人连悬浮球都不出
1. **问题 5**：只挂了 `SimpleWebAppFireworkActivity` 的 `onCreate`/`onLoadSuccess`，**没有 `onNewIntent`**；8 人若复用容器或走 `GeneralShareWebAppActivity` 等其它 Web 容器，`attach` 根本不执行。
2. **问题 12**：`isMathPkPage` 依赖 `leo-web-oral-pk/` 子串；8 人若由新 bundle（`pk-2026`/`leo-web-oral-pk-2026/`）承载，判定直接 false，且失败是静默的（没有 “not pk page” 日志）。
3. **问题 2/14**：`buttons` 只保留 12 个、`host == null` 不清理，多局后旧按钮可能吃掉新按钮的更新，表现为“看不见/点了没反应”。
4. 佐证：真机日志从未出现 `multi` 请求，说明该路径**从未真正跑通并记录**，“已修复”只是注释。

### B. 只答一题就停 / 点了没反应
1. **问题 16（最致命、最确定）**：默认 `auto_arm=false`，`attach` 时 `state=IDLE`，`startLoops` 第一次 tick 直接 `return` 且不再排队 → `HOOK_JS` 从未注入 → 在 PK 页点亮按钮后**一道题都抓不到**，只弹“已开启”后干等。真机日志里 `match` 抓取只在“先点亮再进对局”的顺序下成立。
2. **问题 1**：局中再来一次 match 响应 → `onCaptured` → `__pkAutoStart` 把 `__pkSeen/__pkDraw/__pkTurn` 清零并重建定时器，第一题之后计数永远追不上。
3. **问题 3**：`currentWebView` 指向上一局实例，第二局注入落空，第一题靠“上一局残留状态”偶然答对一题后停止。
4. **问题 7**：首题空答案，`recognize` 返回 `1`；8 人竞速错一题即结束，看起来就是“只答一题”。
5. **问题 17**：`EARLY_JS` 从未执行 → Ready Go 满 5.5s、SignaturePad 抓不到 → 每题退化为 9.5ms/点慢速派发，看起来“答一题就卡住”。
6. **问题 8**：ZERO_WAIT 把 100~3000ms 定时器清零，H5 的 match 重试/心跳可能提前触发限流，第二题拿不到。

### C. 打两局就崩
1. **问题 2（主因）**：`WeakHashMap` 因 value 强引用 key 而失效 + `buttons` 强引用 Activity + `currentWebView` 强引用 X5 WebView + `onExamCaptured` 捕获 Activity → 每局泄漏一个完整页面；2~3 局后 OOM/被系统 LMK 杀掉。
2. **问题 2 的第二层**：每次 `attach` 新开 400 次注入链（约 4 分钟）且旧链不取消，多局后主线程上同时有 N 条链在 `evaluateJavascript`，ANR 风险陡增。
3. **问题 6**：全局拦截器同步写盘，局内请求越多越卡，放大了上面的内存/CPU 压力。
4. **问题 13**：荣耀/华为安全组件按“官方包名 + 非官方签名”判定仿冒并冻结进程（`notif_virus.txt` 已记录），表现为“用两下 App 就没了”，与代码崩溃难以区分。

---

## 附：本次核对用到的可复现证据

```bash
# 1) 产物 dex/so 与 out 完全一致
sha256sum port/out/classes{3,6,7,9}.dex   # 5ed617c6… a47266f1… 87a22950… ebd75a53…
python - <<'PY'  # 从 APK 内取同名文件比对，结果相同
import zipfile,hashlib
z=zipfile.ZipFile('release/xiaoyuan-kousuan-1s-answer-3.145.2.apk')
print(hashlib.sha256(z.read('classes9.dex')).hexdigest())
PY

# 2) so 补丁字节
# APK 内 lib/arm64-v8a/libRequestEncoder.so @0x626EC = 15008052，与原 so 仅 3 字节不同

# 3) 签名方案
apksigner verify --print-certs --verbose release/xiaoyuan-kousuan-1s-answer-3.145.2.apk
# v1=false, v2=true, v3=true, CN=Test

# 4) 类引用真实性
# base.apk 中 Lnr/i4; 不存在，Llr/i4; / Lzo/i; 存在；repo 版 PkAnswerEngine 仍写 nr.i4

# 5) 8 人/道具从未上真机
grep -c "multi\|props\|item-oral" pkhelper_live*.log   # 0
```
