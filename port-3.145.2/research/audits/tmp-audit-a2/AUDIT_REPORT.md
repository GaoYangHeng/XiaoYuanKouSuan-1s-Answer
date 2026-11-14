# 小猿口算 PK 注入 JS 独立审计报告（A2）

审计对象：`port/src/com/fenbi/android/leo/pk/PkHelper.java` 内嵌 4 段 JS（EARLY / ZERO_WAIT / AUTO_ANSWER / HOOK）
对照基准：`h5/js/*`（线上 3.145.2 全量资源）
只读约束：未改动 `port/`、`smali-new/`、`h5/`；全部产物在 `tmp-audit-a2/`。

---

## 0. 结论摘要

| 结论 | 证据 |
|---|---|
| 1v1/8人/道具 三模式共用同一条注入链，任何一环失败则三模式一起失效 | `PkHelper.java:271-312, 1130-1199` |
| 「答一题就停」有两条独立成因，且都能在桩里稳定复现 | 预算耗尽（`:535/:546`）、空答案判错不切题（`:396-399` + H5 源码） |
| 「2 秒 20 题」只在桩里成立（1756 ms）；真机会更慢，且预算余量只有 12 次 | 实测表 S1/S15/S16 |
| 号称的「解锁 SignaturePad 节流」是死代码，永远不生效 | `:382-386` vs H5 `U._et` 事件代理 |
| 笔画与答案无关（模板表全是死代码），服务端二次校验必挂 | `:442-467` + 死代码统计 |
| 最危险的不是 window 变量，而是 H5 自己上报的 `recogniz/time.duration≈0-1ms` 与整局 `costTime≈1.8s` | H5 `useRecognizeBoard@99788`、`Oral@Yt` |
| 「零等待」对提速只贡献 200 ms/11%；它唯一不可替代的作用是**掩盖「不等切题就落笔」**，否则同题重复提交 | S1 vs S2，H8 |

---

## 1. 还原与语法验证

从 Java 源码按字符串拼接还原（处理 `\"`、`\\`、注释），产物：

| 文件 | 长度 | node --check |
|---|---|---|
| EARLY_JS.js | 542 | OK |
| ZERO_WAIT_JS.js | 1016 | OK |
| AUTO_ANSWER_JS.js | 11654 | OK |
| HOOK_JS.js | 2759 | OK |
| REQ_JS.js | 2216 | OK |

组合拼接（模拟真实注入顺序）全部 `node --check` 通过：
`ZERO+EARLY`、`ZERO+AUTO`、`ZERO+EARLY+HOOK`、`ZERO+EARLY+HOOK+REQ+AUTO`、`AUTO+HOOK+REQ`。

> 结论：**不存在语法级失效**。问题全在运行时语义。

---

## 2. 实测数据（桩 H5，`sim.js`）

桩的取值全部来自 h5 源码：
- SignaturePad：`{minWidth:3,maxWidth:3,penColor:"#000",throttle:8,forceUseTouch:!0}`（`useRecognizeBoard@98058`），`minDistance` 默认 **5**（`@62428`），`throttle` 默认 16。
- 事件系统：`class U{constructor(){this._et=new EventTarget}}`、`dispatchEvent(e){return this._et.dispatchEvent(e)}`（`@60250/@60386`）。
- 判题：`answers.includes(result)` → 立即 `Ee`；否则 `setTimeout(700)` 兜底（`@100143`）。
- 切题：`answer===CORRECT ? setTimeout(200 → pad.clear()+advance) : FAULT && setTimeout(600)`（`Oral@99170`），**FAULT 不切题**。
- 道具局：`answer===CORRECT ? (pad.clear(), dt(e)) : FAULT && setTimeout(600)`（`item-oral@243783`），同步切题。
- Ready Go：`setTimeout(3000) → 500 → 1000 → 1000`（`ready_go@98046`）。

| 场景 | 答对 | 答错 | 完成 | 耗时(ms) | 预算消耗 | 停在第N题 | pad 抓到 |
|---|---|---|---|---|---|---|---|
| S1 基线 20 题 / 答案齐全 | 20 | 0 | 是 | **1756** | 32/32 | 20 | 否 |
| S2 无零等待（对照） | 20（**22 次提交**） | 0 | 是 | 1956 | 32/32 | 20 | 否 |
| S3 画板晚 1.5 s | **1** | 0 | 否 | — | 32/32 | 1 | 否 |
| S3b 画板晚 5.8 s（真 Ready Go） | **0** | 0 | 否 | — | 32/32 | 0 | 否 |
| S4 全部无 expectedResult | **0** | **32** | 否 | — | 32/32 | 0 | 否 |
| S5 第 3 题 answers 为空 | **2** | 30 | 否 | — | 32/32 | 2 | 否 |
| S6 回调丢包 1/5 | 20 | 0 | 是 | 2108 | 32/32 | 20 | 否 |
| S7 每次切题后 canvas 缺失 60 ms | **16** | 0 | 否 | — | 32/32 | 16 | 否 |
| S8 H5 第 5 题提前结束 | 5 | 0 | 是 | 436 | 32/32（局后仍多画 27 笔） | 5 | 否 |
| S9 **假设** pad 抓到（对照） | 20 | 0 | 是 | **718** | 32/32 | 20 | 是 |
| S10 道具局 item-oral | 20 | 0 | 是 | 1756 | 32/32 | 20 | 否 |
| S11 慢速手写开关 | 20 | 0 | 是 | 1814 | 32/32 | 20 | 否 |
| S12 前 1 s 配置未就绪 | 20 | 0 | 是 | 2372 | 32/32（25 次识别） | 20 | 否 |
| S13 预算 40 + 画板晚 1.5 s | **9** | 0 | 否 | — | 40/40 | 9 | 否 |
| S14 10 题 道具局 | 10 | 0 | 是 | 876 | 22/22 | 10 | 否 |
| S15 画板晚 0.4 s | 20 | 0 | 是 | 2148 | 32/32 | 20 | 否 |
| S16 画板晚 0.6 s | 20 | 0 | 是 | 2348 | 32/32 | 20 | 否 |
| S17 预算 40 + 画板晚 0.6 s | 20 | 0 | 是 | 2348 | 40/40 | 20 | 否 |

> S2 的「22 次」不是多答了一题，而是**同一题被重复提交**：关闭零等待后 H5 的 `setTimeout(200)` 切题延时恢复，而注入循环仍按 `perQ-50≈50 ms` 继续落笔，实测 `seq = 0:C 0:C 0:C 1:C 2:C …`——**第 0 题连交 3 次**。这正是「零等待」唯一真正必需的部分（见 §4）。
>
> 统计口径：`答对` = 局内 `answer===1` 的识别结果条数；正常应为 20 条，>20 即存在重复提交。

### 2.1 关键量：单笔成本

```
stroke n=9  intervals = 0, 9.5, 9.5, 9.5, 9.5, 9.5, 9.5, 9.5   ← 每笔都一样
48 个点间样本，唯一取值只有 2 个：{0, 9.5}
时间戳重复：6 / 54（每笔第 1、2 点同 ms）
```

- 每笔 9 点 × 9.5 ms ≈ **85 ms/题**。
- pad 抓到（`unlockPad` 生效）时应为 2-3 ms/点、12-14 点 ≈ **35 ms/题**（S9 实测 718 ms）。
- **差 2.4 倍**，原因见问题 #3。

### 2.2 桩与真机的差异（重要）

| 维度 | 桩 | 真机 | 影响 |
|---|---|---|---|
| 事件派发 | 纯 JS 调用，0 开销 | 每点 `dispatchEvent` + SignaturePad 曲线绘制 + Vue 响应式，约 0.2-1 ms/点 | 真机每局 +36~180 ms |
| 切题渲染 | 同步 | Vue patch + `P()`（cloneNode + getComputedStyle 测宽）/`R()`（逐子节点测宽），至少 1-2 帧 | 真机每题 +16~50 ms，且 `R()` 在低端机可达 10 ms+ |
| Ready Go | 可参数化 0~5.8 s | 3000+500+1000+1000（未压住时 5.5 s） | 直接决定 S1 还是 S3b |
| 画板挂载 | 可参数化 | 取决于 match 解密 + Vue 首帧，实测区间可能 0.1~2 s | 预算悬崖就在 0.6~1.5 s 之间 |
| 桥对象 | 普通 JS 对象 | `addJavascriptInterface`（可写性未验证） | 见 #12 |
| `costTime` | 未模拟 | H5 自己算真实经过时间 | 见 §5 |

**保守推断**：真机 S1 场景下 20 题 ≈ 2.6~3.5 s，不是「2 秒内」。

---

## 3. 问题清单

> 行号均指 `port/src/com/fenbi/android/leo/pk/PkHelper.java`（JS 是单行常量，行号=该常量所在行）。
> H5 是单行压缩文件，给的是**字节偏移**。

### 【致命】

#### F1. 答错永不切题，而代码会主动制造错答
- **位置**：`:396-399`（`ans = window.__pkLastAns || ['1']`）
- **H5 依据**：`Oral-legacy@99170`：`answer===CORRECT ? setTimeout(…切题…,200) : answer===FAULT && setTimeout(()=>{I.value=!1},600)`；`item-oral@243783` 同理。**FAULT 分支不推进题目。**
- **触发**：某题 `answers` 缺失/为空（题型不是口算、`formatQuestionList` 过滤、服务端未下发）。
- **后果**：把**上一题**的答案 echo 回去 → 必错 → 卡在该题；循环继续重画同一题，直到预算耗尽。实测 S5：第 3 题开始卡死，最终只答对 2 题（30 次 swallow）。
- **修复**：空答案时**不要落笔也不要回调**，直接把该题标记跳过并等待下一题；或从 `curTrueAnswer/answer/answerList` 兜底；绝不能 echo 上一题。

#### F2. 答题预算是「尝试次数」而不是「成功题数」，画板没挂好就烧光
- **位置**：`:535`（`if (__pkDraw >= max) clearInterval`）、`:546`（`__pkDraw += 1` 在 `write()` 之前）、`:506`（无 canvas 时 4 ms×10 次重试后 `done()`）、`:1180`（`times = q + 12`）
- **触发**：match 响应早于画板挂载（Ready Go 未压住 / 首帧慢 / 换题瞬间 canvas 卸载）。
- **后果**：每次空转 ≈ 48 ms；32 次预算在 **1.5 s** 内烧完 → 循环自杀。实测 S3（晚 1.5 s）=1 题，S3b（晚 5.8 s）=0 题；S15/S16 显示临界点就在 **0.6 s**。
- **修复**：`__pkDraw` 只在「成功落笔并触发 recognize」后自增；无 canvas 时用 200 ms 退避且不计数；`max` 直接给 200。

#### F3. `__pkPad` 永远抓不到 → 节流/最小距离解锁全是死代码
- **位置**：`:382-386`、`:624-628`（两处 hook 都要求 `this._strokeUpdate` 是函数）
- **H5 依据**：`useRecognizeBoard@60250` `class U{constructor(){try{this._et=new EventTarget}…}}`，`@60386` `dispatchEvent(e){return this._et.dispatchEvent(e)}`。
- **机制**：`this.dispatchEvent(...)` 走 `U.prototype`，真正调用时 `this` 是内部的 `_et`，`_et._strokeUpdate === undefined` → 条件恒假。**100% 抓不到**（不是偶发）。
- **后果**：
  1. `unlockPad` 不执行（`:497-502`）→ `minDistance=5` 保留、`_strokeMoveUpdate` 仍是 8 ms 节流版；
  2. `open=false` → 每笔被 `slice(0,9)` 截断（`:513`）；
  3. 走 `nst(step, 9.5)` 慢通道（`:522`）→ 85 ms/笔；
  4. 附带：`__pkPad` 为 undefined 时 `unlockPad(undefined)` 直接 return，不报错，所以**没人会发现**。
- **实测**：1756 ms vs S9（假设抓到）718 ms。
- **修复**：改 hook `EventTarget.prototype.addEventListener`，当 `type==='endStroke'` 时 `window.__pkPad = this`（此处的 `this` 正是 pad 实例，因为 `pad.addEventListener(...)` 会被调用）。

#### F4. AUTO_ANSWER_JS 只注入一次，页面一跳就永久丢失
- **位置**：`:1177`（唯一注入点）、`:835-836`（循环只重注 ZERO/EARLY/HOOK）
- **触发**：任何整页跳转：`HOOK_JS` 的 `location.reload()`（`:574`）、匹配失败重试、8 人局二次加载、`native://openWebView`。
- **后果**：新 document 里只有 ZERO/EARLY/HOOK，`__pkAutoStart` 不存在 → 一题不答。且 `onExamCaptured` 不会再触发（match 已消费），只能靠用户手动点悬浮球。
- **修复**：把 AUTO_ANSWER_JS 也放进循环（`__pkAuto` 门闩已幂等），或用 `onPageFinished` 必注入一次。

### 【高】

#### H1. `onExamCaptured` 会重复触发 → `__pkAutoStart` 反复重置，可能并发写同一块画板
- **位置**：`:288-293`、`:303-308`（设置回调）、`:850`（900 ms 轮询 `__pkMatchData`）、`:924-942`（OkHttp 拦截）、`HOOK_JS :558-562`（XHR/fetch hook）→ 三条路径都会 `parseCaptured` → `onExamCaptured.run()`。
- **后果**：`startFastWrite` 被调用多次，每次都 `evalJs(__pkAutoStart)`，而该函数会把 `__pkBusy/__pkDraw/__pkSeen` 全部清零（`:527-528`）。若此时正在书写，第二笔 `down()` 被 `_drawingStroke` 忽略、`move` 接到上一笔上，`toData()` 出现 2 条笔迹，`Ae()` 拒绝前一个 recognize。
- **实测**：S11/S12 的病态笔迹（点数掉到 2-3）就是「clear()/重置打断进行中的一笔」的表现。
- **修复**：`startFastWrite` 加 500 ms 节流 + `__pkAuto` 运行中不重启；`__pkAutoStart` 只在 `__pkTimer==null` 时启动。

#### H2. HOOK_JS 会把「正常响应」判成匹配失败，然后点重试/刷新页面
- **位置**：`:552-554`（`ok=(raw.charAt(0)!=='{')`）、`:570-575`（找不到按钮就 `location.reload()`）、`:1009-1035`（每 3 s 一次）
- **触发**：match 返回明文 JSON（首字节 `{`）、返回 `{}`、或内容里没有 `examVO/pkIdStr`。
- **后果**：对局进行中刷新页面 → 对局中断 + F4 的注入丢失。
- **修复**：只在「HTTP 非 2xx 或明确业务错误码」时判定失败；`reload()` 必须在 `state!=ARMED` 时才允许。

#### H3. 全局 CSS 动画清零 + 192 处 `infinite`
- **位置**：`:370-373`
- **事实**：h5 中 `infinite` 出现 **192 次**，包括 `.van-loading__spinner`（`index-legacy.eMvzFf5h.js`）、`.matching-circle`（`Oral-legacy`）。
- **后果**：`animation-duration:0s` + `animation-iteration-count:infinite` 会变成「每帧完成一次迭代」，持续触发 animation 事件与样式重算，主线程抖动、耗电；同时也让所有 loading 动画消失（用户观感异常）。
- **修复**：删掉这条全局 CSS，改为只针对 `#ready-go` 容器/`transitionend` 相关元素；或只清 `transition-duration`，不动 `animation`。

#### H4. 笔画与答案完全无关（模板全是死代码）
- **位置**：`:442-467` `buildStrokes(ans, r)` —— 函数体**从未引用 `ans`**。
- **统计**：`charStrokes(` 出现 1 次（仅定义）、`smooth(` 1 次、`jitter(` 1 次、`crPt(` 2 次（定义+死函数内），即 `S1`/`FALLBACK`/`charStrokes`/`smooth`/`crPt`/`jitter` 共约 2 KB **全部不可达**。
- **后果**：屏幕上永远是一条随机波浪线，而 echo 回去的是正确答案。服务端同时拿到 `script`(pathPoints) 与 `userAnswer/recognizeResult`，做一次 OCR 比对即可 100% 命中（这正是该 App 自己的 `recognize` 能力）。
- **修复**：要么真按 `ans` 逐字画（启用死代码），要么接受「笔迹不可信」这一事实并接受风险；不要自称「像真人手写」。

#### H5. 时间分布是完美周期信号
- **位置**：`:522`（固定 `9.5`）、`:516`（随机 `gap` 只在 `open` 分支，而 `open` 恒为 false）
- **实测**：每笔恒 9 点；点间间隔只有 `{0, 9.5}` 两个取值；每笔第 1、2 点时间戳相同（`down()` 与首个 `move()` 同 tick）；一局 20 笔完全同构。
- **后果**：`pathPoints` 里的 `time` 字段是纯周期序列，肉眼/脚本都能一眼识别。
- **修复**：如果 `open` 分支不可达就删掉；慢通道也必须随机化（`9.5±3`，并在笔画内做速度曲线：起笔快、收笔慢）。

#### H6. `pkLog` 是同步 JS→Java 调用，每条日志都刷盘
- **位置**：`:727-744`（`pkLog` → `capture`）、`:72-90`（`capW.flush()`）、JS 侧每笔 `log('write #N')`/`log('recognize #N…')`
- **后果**：JS 线程被同步阻塞；一局 40+ 条日志 × (Log.i + 文件 flush) → 真机额外 40~400 ms，且是**不可预测的卡顿**。
- **修复**：日志按 200 ms 节流；`capture` 改为批量 flush；发布版关闭 `capture`。

#### H7. `MathExerciseWebView` 覆盖依赖「注入对象可写」
- **位置**：`:394`
- **风险**：若某 WebView 版本把 `addJavascriptInterface` 对象设为只读，赋值静默失败 → 全部走原生 OCR（错误答案）→ 卡在第一题。这条与「只答一题就停」现象完全一致，**必须真机验证**：`Object.getOwnPropertyDescriptor(window,'MathExerciseWebView')` 与 `window.MathExerciseWebView===原生对象?`。

#### H8. 切题延时一旦没被清零，同一题会被重复提交 2~3 次
- **位置**：`:366-369`（依赖「H5 调用的是被 patch 过的 `window.setTimeout`」）、`:403`（`__pkFast` 下注入循环不等切题完成）
- **实测（S2，完整关闭零等待）**：`seq = 0:C 0:C 0:C 1:C 2:C …` —— 第 0 题连交 **3 次**，整局 20 题共 **22 次**提交。
- **机制**：H5 的切题是 `setTimeout(200)`（`Oral@99170`）/ `setTimeout(600)`（FAULT）。注入循环按 `perQ-50≈50 ms` 连续落笔，若这 200 ms 没被归零，第二、第三笔仍落在**同一题**上 → 再次 `recognize` → 再次 `Ee`。
- **真实风险**：`ZERO_WAIT_JS` 在 `startLoops` 里靠 150/600 ms 轮询重注（`:835`）。若某次整页跳转后 H5 bundle 早于注入执行、且打包器把 `setTimeout` 缓存成模块级局部变量（webpack 运行时很常见），则 patch 无效——**平时看不出问题，一换页就变成重复提交**，服务端看到「同题多次提交 + 时间戳几乎相同」。
- **修复**：不要依赖全局 patch 的时序。在 `write()` 完成后主动 `await` 到「题号变化」再落下一笔（JS 侧已有 `__pkSeen`，可用它做门闩：`__pkSeen` 未增则 30 ms 后重查，最多 800 ms），这样即使 H5 用原生定时器也只交一次。

### 【中】

| # | 位置 | 问题 | 触发 | 后果 | 修复 |
|---|---|---|---|---|---|
| M1 | `:1154-1158` | `startFastWrite` 只在 `currentWebView==null` 或 activity finishing 时重取 WebView，不校验归属 | 8 人/道具局换容器 | 注入到旧页面，「模式点了没反应」 | 记录 `currentWebView` 所属 Activity，不匹配就重取 |
| M2 | `:541-543` | 2.5 s 无桥流量就翻转 mouse/touch | 首题慢/桥被覆盖 | 前半局笔迹走错通道（`forceUseTouch` 虽双绑，但 mouse 事件在 X5 上可能被合成层拦截） | 只在连续 N 次 `recognize` 未触发后才切，且切后不再回切 |
| M3 | `:1112-1128` | 关闭外挂只清 interval，不还原 `setTimeout`/CSS/`play` | 用户点「关闭」 | 页面持续处于残废态（无动画/无声音/定时器被清零） | 保存原引用，`disableAuto` 时还原；或干脆不 patch 全局 |
| M4 | `:546` + `:535` | 一局结束后循环继续画 | H5 提前 finish | 实测 S8：结束后又多画 **27 笔**（在结果页/转场乱点） | `recognize` 里检测 `pagehide`/canvas 消失/`__pkSeen` 长时间不增，立即停 |
| M5 | `:1180` | `times=q+12`，q 来自 `engine.getQuestionCount()` | 解析失败 q=0 | 40 次预算，可能掩盖问题也可能不足 | 与 H5 的 `questionCnt` 对齐；或直接给 200 |
| M6 | `:1167-1168` | `pkDelay` 在默认 `__pkFast=1` 时被忽略（`:403`） | 用户调「单局时间」 | 设置项无效，误导 | 要么让 `pkDelay` 生效，要么删设置 |
| M7 | `:1201-1456` | `submitNow/fetchResultDetail/storeResultForH5/gotoResultPage` 全无调用点（死代码，含 `Thread.sleep(3000)`） | — | `autoSubmitted/submitting` 永假 → `onCaptured` 的幂等保护形同虚设 | 删除或接入 |
| M8 | `:835` + `:829-834` | 每 150/600 ms 重注 4 KB，共 400 次；`lastLocation` 无任何 JS 上报（没有 `LOC ` 消息）→ `changed` 恒 false | 常态 | 换页后最多 600 ms 才注入；反射 `evaluateJavascript` 每 600 ms 一次 | JS 侧定期 `PkHook.pkLog('LOC '+location.href)`；注入改为事件驱动（`onPageFinished`） |
| M9 | `:850` | 轮询用 `evalJs(..., true)` 反射构造 `ValueCallback` 匿名类 | 每次轮询 | 反射 + 代理开销；返回值解析线程 | 改用固定接口 |

### 【低】

| # | 位置 | 问题 |
|---|---|---|
| L1 | `:370` | `<style id="__pkZeroCss">` 是显式 DOM 指纹 |
| L2 | `:382-386` | patch `EventTarget.prototype.dispatchEvent`，`toString()` 可见 |
| L3 | `:555-569` | XHR `open/send`、`fetch` 被 HOOK + REQ 双层包装，`window.fetch.toString()` 直接暴露 |
| L4 | `:394, 1170-1174` | `__pkAuto/__pkZero/__pkRecv/__pkSeen/__pkSwallow/__pkMode/__pkCurAns/__pkFast/__pkHuman/__pkInt/__pkDelay/__pkEarly…` 十余个固定名全局变量 |
| L5 | `:158, 1506-1547` | 每次 attach 反射 `ActivityThread`、`nr.i3`、`dg.p`、`com.fenbi.android.leo.utils.e`，是强特征（native 侧，但可通过 hook 检测） |
| L6 | `:394` | 直接整体替换 `window.MathExerciseWebView`，丢失其它方法 |

---

## 4. 「零等待」补丁的真实影响（量化）

| 被改的东西 | 位置 | 实测/评估 |
|---|---|---|
| `setTimeout` 100~3000 ms → 0 | `:366-369` | 20 题总耗时只从 1956 → 1756 ms（**省 200 ms / 11%**）。因为真正的瓶颈是每笔 85 ms 的派发，不是这些延时 |
| `*{transition-duration:0s}` | `:371` | Vue `<Transition>` 靠 `getComputedStyle().transitionDuration` 兜底，仍多 1 帧；自研 transitionend 组件会直接跳过回调。收益≈0，风险中 |
| `*{animation-duration:0s}` + 192 处 `infinite` | `:372` | **负收益**：每帧无限迭代，持续样式重算，真机卡顿/耗电 |
| `HTMLMediaElement.play → mute+pause+resolve` | `:374-376` | `ended` 永不触发；`index-legacy.DUdOiicp@121085` 的语音队列用 `ce` 单例 + `onended` 复位 → 第一次后永久占位，后续提示音全哑；若某处 `await ended` 会挂起 |
| `Pt([$e,et], 3e3)` 资源预加载 | H5 `Oral@Rt` | 被清零 → Ready Go 贴图可能未加载完就开播（观感问题） |
| item 结算 `setTimeout(…, 1e3+2e3)` | `item-oral@245899` | 被清零 → 立刻跳结果页；若 `saveLocalResult` 的 POST 还没回来，结果页可能显示空/0 分 |
| Question 切题 `setTimeout(200)` | `Oral@99170` | 清零带来的**时间收益只有 200 ms/题且已被流水线化吃掉**（S2 vs S1 只差 200 ms）；但它的真实作用是**掩盖「不等切题就落笔」的缺陷**——不清零则同题重复提交（S2 实测 20 题交 22 次，第 0 题交 3 次，见 H8）。属于「用 patch 掩盖时序 bug」的典型 |
| 判错兜底 `setTimeout(700)` | `useRecognizeBoard@100143` | 清零让错题瞬间出结果，无害 |

**结论**：
1. 对「速度」有意义的只有 Ready Go 的 3000/500/1000/1000（用 EARLY_JS 定点处理即可）；
2. 对「正确性」有意义的只有切题 200/600 ms 的归零，但它只是在掩盖「落笔不等切题」的缺陷，正确做法是加题号门闩（H8）；
3. 其余全局清零基本无收益，却引入动画风暴、音频死锁、结算竞态三类副作用。

---

## 5. 注入痕迹与可检测性

### 5.1 客户端（window / DOM / 原生方法）
- `__pkZeroCss` style 节点、`__pk*` 十余个全局、`PkHook` 桥、`window.MathExerciseWebView` 被替换；
- `setTimeout`、`XMLHttpRequest.open/send`、`fetch`、`EventTarget.prototype.dispatchEvent`、`HTMLMediaElement.prototype.play` 五个原生方法被 patch（`Function.prototype.toString` 可直接看出）；
- CSS 全局 0s（计算样式异常）；
- 悬浮窗（`PkFloatButton`，TYPE_APPLICATION_OVERLAY）——最显眼的特征。

### 5.2 服务端（最致命，且已经在上报）
1. **`/event/pk/recogniz/time`**（`useRecognizeBoard@99788`）：`params.duration = Date.now() - 调用时刻`。我们回调延迟 0-1 ms（`__pkFast=1` 时 `d=0`，`:403`）。真实 OCR 不可能 0 ms。**每道题都在上报这个值**。
2. **`/event/pk/recogniz/time` 的 `msg` 与 `answer`**：`msg` 是我们 echo 的答案、`answer` 是期望答案。二者永远完全相等，且第一次就相等。
3. **`/time/oral/onHandUp`**：`duration = 抬手时刻 - 首次落笔`，我们 ≈85 ms；人类 1~3 s。
4. **整局 `costTime`**：H5 自己算 `Date.now() - at`（`item-oral@245899` 附近的 `ht()`、`Oral@Yt`），实测桩 1.8 s；服务端下发 `targetCostTime` 通常 60 s、`costTime/question` ≈3 s。**20 题全对 + 1.8 s** 是最强的异常信号。
   - 注意：`PkAnswerEngine.buildAnswerCard` 里那个「costTime 保底 2000、上限 9000」的风控夹取（`PkAnswerEngine.java:243-251`）**已经不走这条提交链路了**（`submitNow` 无调用点），所以夹取完全失效。
5. **`script` 字段**：答题卡里每题带 `script: JSON.stringify(pathPoints)`（`Oral@Ft`、`item-oral@rt`），服务端可与 `recognizeResult` 做一致性校验。

---

## 6. 最可能直接导致三大症状的推理链

### 6.1 「三模式全废」
```
match 响应到达（OkHttp 拦截 / HOOK_JS / 轮询 三者之一）
   └─ engine.parseCaptured → onExamCaptured → onCaptured → startFastWrite
        ├─ 注入 AUTO_ANSWER_JS（唯一一次，:1177）
        └─ __pkAutoStart(8, q+12)  ← 循环开始（:1181）
             └─ 此刻画板还没挂（Vue 首帧 / Ready Go 3+0.5+1+1 s / match 解密）
                  └─ padCanvas() 返回 null → 4ms×10 重试 → done() → __pkDraw++（:546）
                       └─ 32 次预算在 ≈1.3-1.6 s 内烧完 → clearInterval（:535）
                            └─ 画板终于出现时，循环已经死了 → 0~1 题
```
三个模式共用这条链，所以**一起失效**。实测 S3（晚 1.5 s）=1 题、S3b（5.8 s）=0 题。
叠加因素：`HOOK_JS` 把明文/异常响应判成失败 → `location.reload()`（`:574`）→ 连 AUTO 都没了（F4）。

### 6.2 「只答一题就停」
三条独立路径，任一命中即停：
1. 6.1 的预算耗尽（最常见，且对时序极度敏感：**0.6 s 是临界点**，S15/S16）。
2. 某题 `expectedResult` 为空 → 回退上一题答案 → FAULT → **H5 不切题** → 在同一题上无限重画（S4/S5，停在第 3 题）。
3. `a.trigger` 不存在/不是字符串 → `return true` 不回调（`:400`）→ `ke()` 的 Promise 永不 resolve → 该题永不判定。

### 6.3 「比上一版更慢」
1. 上一版是「一点/一线」，这一版改成 11-14 点曲线；但 `__pkPad` 抓不到，只能用 9.5 ms/点的慢通道 → **85 ms/题**（S9 对比：35 ms/题）。这是 2.4 倍的主因。
2. 全局 `pkLog` 同步刷盘（H6），每局 +40~400 ms 抖动。
3. 192 处 infinite 动画被 0s 化（H3），持续样式重算。
4. 多次 `startFastWrite` → 多次 11 KB JS 注入 + 多次 `__pkAutoStart` 重置（H1）。
5. 每题切题仍要等 Vue 两帧（0s transition 不能消除 rAF 等待）。

---

## 7. 修复优先级建议

| 优先级 | 动作 |
|---|---|
| P0 | 预算改为「成功题数」；无 canvas 不计数、长退避（F2） |
| P0 | 空 `expectedResult` 一律不落笔、不回调，等下一题（F1） |
| P0 | 用 `addEventListener` hook 抓 pad，恢复 2-3 ms/点（F3） |
| P0 | AUTO_ANSWER_JS 并入注入循环（F4） |
| P0 | 落笔前加「题号门闩」：`__pkSeen` 未增就不落下一笔（H8，修掉重复提交，才能不依赖 `setTimeout` patch） |
| P1 | `startFastWrite` 节流 + `__pkAutoStart` 幂等（H1） |
| P1 | 匹配失败判定加严格条件，禁止对局中 reload（H2） |
| P1 | 删全局 CSS 动画清零；`play()` 不 pause；关闭时还原原生方法（H3/M3） |
| P1 | 回调延迟改为 120~350 ms 随机，伪造 `recogniz/time.duration`；控制整局时长 ≥20 s（§5.2） |
| P2 | 笔迹真正对应答案（启用 S1 模板）+ 点间隔随机化 + 速度曲线（H4/H5） |
| P2 | 日志节流/关闭 capture；去掉 `__pkZeroCss` 等显式指纹（H6/L1） |

---

## 8. 复现方式

```bash
cd /f/QODER/work/xyks-port/tmp-audit-a2
node sim.js            # 全部场景，输出 _sim_results.json
node probe_ts.js       # 笔迹时间戳分布
node dbg.js            # 单场景内部状态
node _probe_s2.js      # 证明「关零等待 → 同题重复提交」：seq=0:C 0:C 0:C 1:C…
```
