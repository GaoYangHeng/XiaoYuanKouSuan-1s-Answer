# REPORT2 —— 口算 PK 自动答题 高收益 5 项

## 问题 1 —— 默认设置下 startLoops 首帧即 return，HOOK_JS 永不注入且不再续期
- 级别：致命
- 位置：port/src/com/fenbi/android/leo/pk/PkHelper.java:825,849（配合 :818-857、:658、:1057-1099、PkSettings.java:20）
- 问题：两个循环体开头都是 `if (state == ST_IDLE) return;`，return 前没有任何 `postDelayed` 重新挂起。attach 只会被 patch_smali.py:76 注入到 `SimpleWebAppFireworkActivity.onCreate`，installHook→startLoops 只在 Activity 创建时跑一次；而 `PkSettings.DEF_AUTO_ARM = false`，进 PK 页时 `state` 仍是 `ST_IDLE`（PkHelper.java:972），于是 inject 循环在第一帧就退出、poll 循环在 1200ms 后第一次执行也退出，二者都不再续期。用户随后点悬浮球只把 `state` 改成 `ST_ARMED`（:1091），handleMainClick 全程没有重新调用 startLoops/installHook。
- 后果：默认配置下 `ZERO_WAIT_JS + EARLY_JS`、`HOOK_JS`、`__pkMatchData` 轮询这三段 JS 从未被注入；没有 HOOK_JS 就没有 XHR/fetch 劫持（只有它才会调 `PkHook.pkMatchCaptured`，:550-554），engine 永远拿不到 match 响应 → `onExamCaptured` 不触发 → 表现为"进对局点开启完全没反应，重启/重进才偶尔能中"（仅当用户在 pk.html 大厅先点开启、再新开 Activity 进对局时才碰巧可用）。
- 修复：把两处 `return` 改成"仅在 IDLE 时跳过注入但仍 `postDelayed` 续期"，并在 handleMainClick 置 `ST_ARMED` 后补一次 `startLoops(currentWebView)`。

## 问题 2 —— 主链路没有任何去重：一次匹配可并发启动多次自动答题，两个互斥标志只写在死代码里
- 级别：致命
- 位置：port/src/com/fenbi/android/leo/pk/PkHelper.java:1130-1142（onCaptured 的唯一守卫）、:1201-1210（submitNow 置 submitting=true）、:1234（autoSubmitted=true）；PkAnswerEngine.java:78-81
- 问题：`autoSubmitted`/`submitting` 是唯一的互斥标志，但 `submitNow()` 全工程无任何调用点（grep `submitNow` 只命中定义 :1201 和注释 :1083），因此 `submitting=true`（:1210）与 `autoSubmitted=true`（:1234）这两处"真正置位"永远不会执行。实际主路径 onCaptured→startFastWrite（:1139、:1148）自己既不置位也不检查任何计数，onCaptured 开头的 `autoSubmitted||submitting` 恒为 false，等于没有锁。parseCaptured 每次成功解析都会无条件触发 `onExamCaptured`（PkAnswerEngine.java:73-81），而 HOOK_JS 被 startLoops 每 150/600ms 重复注入、REQ 轮询每 900ms 一次，同一次 match 响应极易被多次捕获。
- 后果：同一局叠加 2~N 个 `__pkAutoStart` 循环并发在同一 canvas 上画笔迹/刷 recognize，题目区出现重影、重复提交、识别错乱，整局耗时从 2s 劣化且产生的请求序列（同一秒内同一接口多份提交）是明显的机器特征；也是"第二局后偶发卡死"的来源之一。
- 修复：在 startFastWrite 入口用 `submitting` 真正置位 + `lastSubmittedPkId`/capturedAt 去重（或删掉 submitNow 这套死逻辑改成统一开关）。

## 问题 3 —— 跨局 ST_DONE 不复位、currentWebView 只判空不判失效、静态容器强引用 Activity
- 级别：高
- 位置：port/src/com/fenbi/android/leo/pk/PkHelper.java:1236（state=ST_DONE）、:271-285（新对局只清 autoSubmitted/submitting，不改 state）、:1074-1080（只有点按钮才把 ST_DONE→IDLE）、:1154-1158（currentWebView 兜底条件）、:43-51（WeakHashMap + 静态 List）、PkFloatButton.java:19,38
- 问题：(1) 第一局提交成功后 `state=ST_DONE`；第二局进入 exercise.html/item-oral.html 时 attachInner 只把 `autoSubmitted/submitting` 清 false，state 仍是 ST_DONE，:286 的 `ST_ARMED` 分支和 :296 的 `ST_IDLE` 分支都不成立，`engine.onExamCaptured` 不会重挂，onCaptured 首行 `state != ST_ARMED` 直接 return——第二局必须手动点一次悬浮球（点 ST_DONE 只回 IDLE，还得再点一次才 ARMED）。(2) `startFastWrite` 的兜底写成 `if (wv == null || activity == null || activity.isFinishing())`，8 人/道具局换成新 WebView 容器时 currentWebView 是**非空但已失效**的旧实例，条件不成立，JS 全注入到旧实例，等于没注入（注释说要修，代码没修）。(3) `WeakHashMap<Activity,PkFloatButton>` 的 value（PkFloatButton）持有 `activity` 强引用，值强引用键使弱键永不回收；`buttons` 静态 List 同样长期持有按钮→Activity，多局/多页面后 Activity 泄漏。
- 后果：第二局起自动化大概率不工作（需人工点两次球），且旧 WebView 上的注入让日志看起来"已注入成功"，排查极易误判；Activity 泄漏叠加长时间连打会有内存与 View 失效异常（setText 到已销毁 View）。
- 修复：新对局入口统一 `state=ST_IDLE`（或直接回 ARM 并重挂回调），currentWebView 每次进对局强制重新 getX5WebView 覆盖，按钮改持 WeakReference<Activity>。

## 问题 4 —— build_pk.sh 是 repo_mod_apk → port/src 单向覆盖，port/src 的修改会被静默丢弃
- 级别：高（工程链，不是运行期）
- 位置：build_pk.sh:11（`rm -rf "$P/src"`）、:14（`cp "$SRC_REPO"/*.java "$P/src/..."`）、:47-49（nr.i4→lr.i4 重写）
- 问题：方向是 **repo_mod_apk → port**，且先 `rm -rf port/src` 再整目录拷贝；port/src 只是编译暂存目录，不是源。真源在 `repo_mod_apk/mod_apk/src/com/fenbi/android/leo/pk/`。diff 实测（`diff -rq port/src/.../pk repo_mod_apk/.../pk`）5 个文件里只有 `PkAnswerEngine.java` 不同，差异全在 `nr.i4` / `lr.i4` 的类名与注释（port 侧是 lr.i4，repo 侧是 nr.i4），而 build_pk.sh:47-49 在拷贝之后会把 `nr.i4`、`ds.i4` 统一改写成 `lr.i4`，所以当前两侧**编译产物等价，不会编译失败**。
- 后果：真正的风险是流程——只改 port/src（或按审计意见在 port/src 打补丁）后跑 build_pk.sh，第 11 行先把改动删掉、第 14 行拷回 repo 旧版，javac/d8 全程无报错，APK 里跑的还是旧代码，表现就是"改了没效果/静默返回空"，极易被误判为设备侧问题。
- 修复：补丁一律改 `repo_mod_apk/mod_apk/src/.../pk/*.java`，或在 build_pk.sh 开头加"port/src 比 repo 新则告警/中止"的校验。

## 问题 5 —— 提交接口 HTTP 方法与 h5 不一致（multi/final 为 POST，代码统一 PUT），且丢失 pkId 查询参数
- 级别：高（一旦恢复走 submitNow 就必然失败；当前 submitNow 无调用点，属"带病待激活"）
- 位置：port/src/com/fenbi/android/leo/pk/PkHelper.java:1290-1293（`.put(...)` 对所有模式）、:1268-1277（submitPathFor 只按 URL 分流，无 method 概念）、:1201（submitNow 无调用点）
- 问题：h5 实参（h5/js/exercise-legacy.CYo4CxMY.js:1）为：`PUT /leo-game-pk/{client}/math/pk/submit`（带 `params:t`）、`POST /leo-game-pk/{client}/math/pk/multi/submit`、`POST /leo-game-pk/{client}/final/pk/submit/math`、`POST /leo-game-pk/{client}/english/pk/submit`。PkHelper 的 `submit()` 对三条路径一律 `.put(octet-stream)`，且构造 URL 时没有拼 `?pkId=...`。匹配侧 `isMatchUrl`（:125-129）用 `/pk/match`、`/pk/multi/match`、`/final/pk/match` 三条 contains，已覆盖 1v1 `/math/pk/match/v2`、道具 `/math/pk/match/props/v2`、8 人 `/math/pk/multi/match/v2`、巅峰 `/final/pk/match/math/v2`，未覆盖的只有 english 系（本项目不需要），路径分流本身正确（道具/1v1 都落到 `/math/pk/submit` 与 h5 一致）。
- 后果：8 人竞速与巅峰对决的自动交卷在服务端是 405/400（方法不匹配），且 math 系缺 `pkId` 查询参数有被判无效的风险；由于 submitNow 当前是死代码，问题被"隐藏"，一旦按问题 2 接回提交逻辑就会立刻暴露为"提交失败·再点重试"。
- 修复：submitPathFor 同时返回 (path, method, needsPkId)，multi/final 用 POST 并补 `?pkId=` + pkId 签名参数。

结论：不可用
