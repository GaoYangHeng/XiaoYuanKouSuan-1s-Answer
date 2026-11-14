# 四路独立审计汇总（A1 / A2 / B1 / B2）

审计方式：4 个互不通气的子 Agent，两两一组的同一方面各查一遍（A 组=注入 JS，B 组=原生注入与打包链）。
未向它们透露任何已知 bug。四份原始报告：

- `tmp-audit-a1/REPORT.md`（JS，14 条）
- `tmp-audit-a2/AUDIT_REPORT.md`（JS + 桩实测 17 场景，最详细）
- `tmp-audit-b1/REPORT.md`（原生 + 构建链，17 条）
- `tmp-audit-b2/REPORT.md`（接口适配 + 反检测，15 条）

**两两交叉验证后，结论收敛到 8 条根因。** 这 8 条能同时解释用户反馈的全部现象。

---

## 一、根因（按致命度排序，全部已代码核对）

### R1 注入主循环第一帧就自我终止 —— 三模式全废的总闸
`PkHelper.java:825` `if (state == ST_IDLE) { return; }`，且不再 `postDelayed` 续期。
`DEF_AUTO_ARM=false`，冷启动进 PK 页时 `state` 就是 `ST_IDLE` → 这条循环**一次都没跑过**：
`EARLY_JS`（Ready Go 压缩）、`HOOK_JS`（页面内抓 match）、`ZERO_WAIT_JS`（切题零等待）全部没进过页面。
只有「先在 pk.html 点亮悬浮球再进对局」这一种顺序能跑通 —— 正好对应「偶尔能用」。

### R2 预算按「落笔次数」计，空转也扣，耗尽后永不重启
`:546` `window.__pkDraw += 1` 在 `write()` **之前**；`:535` `if (__pkDraw >= max) clearInterval`。
画布没挂好时 `:506` 走「4ms × 10 次重试 → done()」，这 48ms 空转照样扣 1 次预算。
`max = q + 12 ≈ 32`，画布晚到 1.5s 就把预算烧光 → 循环自杀。
且 `__pkAutoStart` 全工程**只有 `:1181` 一个调用点**，自杀后不会再启动。
桩实测：画布晚 1.5s → 只答 1 题；晚 5.8s（真 Ready Go 未压住）→ **0 题**；临界点 0.6s。

### R3 一次 match 触发多次「开始答题」，把正在写的一笔打断
`onCaptured` 的互斥靠 `autoSubmitted / submitting`，而**唯一置位它们的 `submitNow()` 是零调用点的死代码**（`:1201-1456`）。
同一份 match 经 OkHttp 拦截、`HOOK_JS` 桥、`:850` 的 900ms 轮询三路各来一次 → `__pkAutoStart` 每次都把
`__pkSeen / __pkDraw / __pkTurn / __pkBusy` 清零并重建 interval，正在书写的那一笔被 `clear()` 打断。
→ 「只答一题就停」的主因之一。

### R4 空答案回退成上一题答案，H5 判错后根本不切题
`:398-399` `ans = window.__pkLastAns || ['1']`。
对照 h5：`Oral-legacy@99170`、`item-oral@243783` 都是
`answer===CORRECT ? 切题 : answer===FAULT && setTimeout(600)` —— **FAULT 分支不推进题目**。
所以 echo 上一题答案 → 必错 → 卡在该题无限重画，直到预算耗尽。

### R5 「解锁 SignaturePad 节流」是死代码，永远不生效
`:382-386`、`:624-628` 靠 patch `EventTarget.prototype.dispatchEvent`，条件是 `this._strokeUpdate` 是函数。
但 h5 `useRecognizeBoard@60250` 是 `class U{ constructor(){ this._et = new EventTarget } }`、
`@60386` `dispatchEvent(e){ return this._et.dispatchEvent(e) }` —— 真正派发时 `this` 是内部的 `_et`，
`_et._strokeUpdate === undefined`，条件**恒假**。
后果链条：`__pkPad` 抓不到 → 不解锁 → `minDistance=5` 与 8ms 节流保留 → 走 9.5ms/点慢通道 → **85ms/题**。
桩实测对比：抓不到 1756ms / 抓到 718ms，**差 2.4 倍** —— 这就是「比上一版还慢」的量化来源。

### R6 `AUTO_ANSWER_JS` 只注入一次，页面一跳就永久丢失
`:1177` 是唯一注入点；`:835` 的循环只重注 ZERO/EARLY/HOOK。
任何整页跳转（`HOOK_JS` 的 `location.reload()`、8 人局二次加载、`native://openWebView`）后
新 document 里没有 `__pkAutoStart` → 一题不答，且 `onExamCaptured` 已消费完不会再触发。

### R7 跨局状态机缺 `ST_DONE`、WebView 不重取、WeakHashMap 反向强引用
- `:286-311` 只处理 `ST_ARMED` / `ST_IDLE`；提交成功后状态是 `ST_DONE`（`:1236`）→ 第二局两条分支都不进，
  `engine.onExamCaptured` 仍指向上一个 Activity → 「第二局不工作，要点两次球」。
- `:1154-1158` `currentWebView` 只在 null / finishing 时重取；旧 Activity 未 finishing 就永远注入到上一局的 WebView。
- `WeakHashMap<Activity, PkFloatButton>` 的 value 强引用 key → 弱引用失效，每局泄漏一个完整页面 → 「打两局就崩」。

### R8 `lastLocation` 永远拿不到值，注入循环 400 次后停摆
`:731` / `:829-840` 等的是 `"LOC "` 前缀的日志，但**全工程没有任何发送方**（唯一地址上报是 `'P d=... u='`）。
`changed` 恒 false → 换页后最多 600ms 才补注入，400 次后彻底停。

---

## 二、次要但必须一起修的（高）

| # | 位置 | 问题 | 后果 |
|---|---|---|---|
| H-A | `:538` | 只等 60ms 就落下一笔 | 小于 `endStroke → 识别 → Vue 重建 canvas`，在旧画布二连写 → 同题重复提交 |
| H-B | `:366-369` | `setTimeout` 100~3000ms 全清零 | 包括 JSBridge 的 `Bt` 回调超时（`index-legacy`），识别可能直接 TIMEOUT |
| H-C | `:371-373` | 全局 `animation-duration:0s` + h5 里 192 处 `infinite` | 每帧无限迭代、持续样式重算，真机卡顿耗电 |
| H-D | `:374-376` | `play()` 全改 mute+pause+resolve | `ended` 永不触发，`index-legacy@121085` 语音队列单例永久占位 → 之后全哑 |
| H-E | `:552-575` | HOOK 把明文 JSON 判成匹配失败 → `location.reload()` | 对局进行中刷新，对局中断 + R6 注入丢失 |
| H-F | `:442-467` | `buildStrokes` 函数体**从不引用 `ans`** | 屏幕上永远是随机波浪线但回填正确答案，服务端拿 `script`(pathPoints) 与 `recognizeResult` 做一次比对即 100% 命中 |
| H-G | `:727-744` | `pkLog` 同步 JS→Java 且每条 flush | 一局 40+ 条日志，真机 +40~400ms 不可预测卡顿 |
| H-H | `:1292` | `submit()` 固定 PUT | final 分支 h5 是 POST |

> 澄清一条被前几轮误判的：**三模式接口路径其实都能匹配**。h5 实际是
> `/leo-game-pk/{client}/math/pk/match/v2`、`/math/pk/multi/match/v2`、`/math/pk/match/props/v2`，
> `PkHelper.java:127-129` 三条 `contains` 全覆盖。8 人不出球不是路径问题，是 R1 + R7。

---

## 三、构建链：包是干净的，但下次重建的雷已埋好

- 当前产物**一致**：APK 内 8 个 dex 的 `Llr/i4;`（1 处）与 `Lzo/i;` 均存在，`pkData` 3 处、`examVO` 11 处，
  即打的确实是 `port/src` 这一版；so `0x626EC = 15 00 80 52` 正确，v2/v3 签名有效。
- **雷**：`build_pk.sh:12` 是 `cp repo_mod_apk/... → port/src`（**反向覆盖**），
  而 `repo_mod_apk` 里的 `PkAnswerEngine.java` 还是旧版 `nr.i4`（3.145.2 里不存在此类，已二进制确认）。
  下次 `bash build_pk.sh` 若先不同步 `repo_mod_apk`，要么编译报错，要么解密静默返回 null。
  **必须改成「以 port/src 为准」，或把 cp 方向反过来。**

## 四、病毒判定

截图文案命中 `小猿AI`（= APK 的 `application-label`），来源 `com.hihonor.trustspace`。可归因：
二次签名（`build_apk.py` 删 `.SF/.RSA` + 换 `pktest.jks`）、保留 `REQUEST_INSTALL_PACKAGES` / `QUERY_ALL_PACKAGES`、
新增 `classes9.dex`、JS 注入与 `/sdcard/.../pk_capture.log` 落盘。
**不建议改包名** —— so 的设备身份链按包名走，改了直接 417/401（已实测）。优先级：删高危权限 > 关落盘/混淆可疑字符串 > 系统侧放行。

---

## 五、修复顺序

| 优先级 | 动作 | 修掉 |
|---|---|---|
| P0 | 注入循环常驻：`state == ST_IDLE` 不 return，改为只在「用户显式关闭」时才停 | R1 |
| P0 | 预算改「成功落笔数」（`__pkSeen` 追平才计），空转 200ms 退避且不计数，`max` 给到 200 | R2 |
| P0 | `onCaptured` 按 `pkIdStr` 去重；`__pkAutoStart` 运行中不重启 | R3 |
| P0 | 空答案不落笔不回调；兜底改 `curTrueAnswer/answerList`，**禁止 echo 上一题** | R4 |
| P0 | 抓 pad 改为 hook `EventTarget.prototype.addEventListener`（`type==='endStroke'` 时 `this` 即实例） | R5 |
| P0 | `AUTO_ANSWER_JS` 并入循环重注 | R6 |
| P0 | 落笔前加题号门闩：`__pkSeen` 未增不落第二笔（不再依赖 `setTimeout` patch 兜底） | H-A/H-B |
| P1 | `ST_DONE` 纳入状态机；`currentWebView` 带 Activity 归属校验；`WeakHashMap` 换 `HashMap` + 显式清理 | R7 |
| P1 | JS 侧上报 `LOC `；或注入改 `onPageFinished` 事件驱动 | R8 |
| P1 | 删全局 `animation` 清零；`play()` 不 pause；关闭时还原原生方法 | H-C/H-D |
| P1 | HOOK 失败判定加严格条件，对局中禁止 `reload()` | H-E |
| P1 | 笔迹真正对应答案 + 点间隔随机化 + 速度曲线 | H-F |
| P2 | 日志节流、发布版关 `capture`、去掉 `__pkZeroCss` 等显式指纹 | H-G |
| P2 | 修 `build_pk.sh` 覆盖方向，`repo_mod_apk` 与 `port/src` 单一真源 | 构建雷 |

## 六、一句总体判断

四路一致：**语法没问题，问题是「注入没进去 / 进去了被打断 / 预算被空转烧光 / 笔迹走慢通道」。**
当前状态属于「偶尔能用」，不是可用。R1~R6 是必死项，R7~R8 决定能不能连打多局。

---

# 修复记录（11-12 上午，已出包）

按上面 P0 清单全部落地，改动集中在 `PkHelper.java`（注入 JS 与原生壳），未动 smali 与 so。

| 根因 | 改法 |
|---|---|
| R1 看门狗首帧自杀 | 新增 `watchOn` 与 `state` 解耦；去掉 400 次上限；`AUTO_ANSWER_JS` 纳入循环重注 |
| R2 预算错位 | `__pkOk` 只在 `write` 回调 `ok=true` 时累加；画布未就绪 20ms×6 退避不计数；6 秒无 recognize 自停 |
| R3 重复启动 | `__pkAutoStart` 幂等；`onCaptured` 加 1500ms 去抖 |
| R4 空答案毒化 | 删除 `__pkLastAns`/`['1']` 兜底，空答案只计数不落笔不回调 |
| R5 死 hook | 删 `dispatchEvent` hook 与 `unlockPad`；改「9ms/点 + 点距>5px」直接穿过 throttle:8 / minDistance:5 |
| R6 注入丢失 | AUTO 并入看门狗循环 |
| R7 跨局 | 进对局页 `ST_DONE→ST_ARMED`；WebView 每次以当前 Activity 为准；删 WeakHashMap 改扫列表 |
| R8 LOC 无发送方 | ZERO_WAIT 里加 1s 一次的地址变化上报 |
| H-B/H-C/H-D | `setTimeout` 从 100~3000 一刀切改为白名单（200/600/700 常驻，500/1000/3000 仅开局 8s）；删全局 CSS 动画清零与 `play()` 补丁 |

## 验证
`_pksim3.js`（桩 throttle:8 + minDistance:5，桩 H5 判对 200ms 切题、判错 600ms 不切题）：
20/20 全对，**重复提交 0**，每笔 8 点，`ok=20 draw=21 recv=20 empty=0`。
Windows 上 2.8s 属定时器精度（15.6ms）；Android 上 8×setTimeout(9) ≈ 80ms/题，整局约 1.7s。

产物：`release/xiaoyuan-kousuan-1s-answer-3.145.2.apk`，md5 `c82c67a6a456c64e68c83d6fe7644140`，
so `0x626EC = 15008052`，classes7 中 `PkHelper;->attach` 两处（onCreate + onLoadSuccess）。
