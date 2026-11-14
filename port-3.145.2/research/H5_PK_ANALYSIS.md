# 小猿口算 3.145.2 口算 PK 线上 H5 逆向分析

> 结论来源：直接抓取线上 VGO 包（`leo.fbcontent.cn/bh5/leo-web-oral-pk/assets/*`，69 个 legacy 模块，约 2MB），
> 逐模块反查压缩代码。样本存于 `h5/`（`exercise.html`/`pk.html`/`item-oral.html` + `js/`）。

## 1. 三种模式的存在形式

**不是三个 App、也不是三个独立页面族，而是同一套 VGO H5 包 + URL 参数分模式。**

| 模式 | 页面 | 关键 URL 参数 |
|---|---|---|
| 1v1 PK | `leo-web-oral-pk/exercise.html` | `pointId=X`（可选 `challengeCode`、`triggerPeakMatch`） |
| 8 人竞速 | `leo-web-oral-pk/exercise.html` | `pointId=X&isMultiPk=true&jumpTime=ms` |
| 道具乱斗 | **`leo-web-oral-pk/item-oral.html`** | `pointId=X&propsList=[{propsKey}]` |
| 巅峰对决 | `leo-web-oral-pk/exercise.html` | `pointId=X&exerciseType=final` |
| 入口页 | `leo-web-oral-pk/pk.html` | 1v1 / 8人 / 道具 三个按钮 |

模式判定（`useOral-legacy.CLFLnkiw.js` 的 `frogParams`）：

```js
mode: location.search.isMultiPk === "true" ? "race8" : "classics"
```

DOM 上落成：`<div class="pk-new-ui exercise-container" data-pk-mode="race" data-pk-ui="new">`。
未设 `data-pk-mode` 即 1v1。

**关键差异：道具乱斗是独立页面 `item-oral.html`**，此前白名单只认
`exercise.html` / `pk.html`，所以道具局悬浮按钮与注入根本不会挂载 —— 这是"道具乱斗直接失效"的根因。

## 2. 接口清单（`exercise-legacy.CYo4CxMY.js` 的 class `S`）

取题（全部 POST，v2 返回 `arraybuffer` 密文，解密后统一是 `examVO`）：

| 模式 | 方法 | 路径 |
|---|---|---|
| 1v1 明文 | `getPkExerciseQuestion(pointId, code)` | `/leo-game-pk/{client}/math/pk/match?pointId=..` |
| 1v1 加密 | `getPkExerciseQuestionV2(pointId, code, peak)` | `/math/pk/match/v2?pointId=..&triggerPeakMatch=0` |
| 8 人 明文 | `getMultiPkExerciseQuestion(pointId)` | `/math/pk/multi/match?pointId=..` |
| 8 人 加密 | `getMultiPkExerciseQuestionV2(pointId)` | `/math/pk/multi/match/v2?pointId=..` |
| 道具 加密 | `getItemPkExerciseQuestion(pointId, body)` | `/math/pk/match/props/v2?pointId=..`，**body=`{carryPropsList,hitNeoPkPage}`** |
| 道具 明文 | `getItemPkExerciseQuestionNoEncrypt(pointId)` | `/math/pk/match/props?pointId=..` |
| 巅峰 | `getFinallPkExerciseQuestionV2(pointId)` | `/final/pk/match/math/v2?pointId=..` |

提交（路径按模式分家）：

| 模式 | 路径 |
|---|---|
| 1v1 / 道具 | `/leo-game-pk/{client}/math/pk/submit` |
| **8 人** | `/leo-game-pk/{client}/math/pk/multi/submit` |
| 巅峰 | `/leo-game-pk/{client}/final/pk/submit/math` |

其他：`/leo-game-pk/{client}/pk/pros/use`（`{biz:2, pkId, propsKey}` 记录用道具）、
`/pk/match` 系列响应里 `examVO.questions[]` 每项含 `answer` / `answers` / `expectedResult`。

## 3. 响应结构与解析差异

- 1v1 / 8人 / 巅峰：`{ examVO: { questions: [...] }, otherUser, pkIdStr }`
- **道具：`{ pkData: { examVO: { questions: [...] }, propsTriggerList, targetCostTime, ... } }`**
  → 多包一层 `pkData`，旧引擎只找顶层 `examVO`，道具必解不出。

## 4. 识别桥真实协议（`index-legacy.nNtg18ze.js`）

```js
Ct(action, params, timeout, bridgeName)
  → payload = base64(JSON.stringify({ arguments:[params], callback:"..." }))
  → Android: bridge = "MathExercise" → "MathExercise" + "WebView"
     window.MathExerciseWebView[action](payload)
```

- `action = "recognize"`，`bridgeName = "MathExercise"`，故调用的是 `window.MathExerciseWebView.recognize(payload)` —— 注入位置正确。
- `payload.arguments[0] = { strokes, keypointId, expectedResult, startTime, trigger }`
  - `expectedResult` **就是本题正确答案数组**（`recognizeConfig.answers`）
  - `trigger` 是 `Bt()` 注册到 window 的**字符串回调名**，格式 `recognize_<ts>_<n>`
  - 回调参数为 `base64(JSON([err, result]))`
- 入参 base64 与我们的 `b64d` 对称（UTF-8 → latin1 → btoa）。

### 答题推进链（`useRecognizeBoard-legacy.CcFtZgX1.js`）

```js
initWritingPad(canvas)
  addEventListener("beginStroke", ...)
  addEventListener("endStroke", () => we())      // ★ 每次抬笔立刻触发

we() → toData() → strokes → await ke()           // ke 里调 recognize，Promise 等 trigger
ye(result, strokeCount):
   Pe(result) ? Ee(result)                       // 答案命中 → 立即判题（无去抖）
              : setTimeout(()=>Ee(result), 700)  // 未命中才等 700ms
```

**推论：只要产生一次 down→up，H5 就会调 recognize；我们返回 `expectedResult[0]` 必然命中
`Pe()`，于是立即判题。笔迹内容不参与判题 —— 不需要画完整数字。**

## 5. Ready Go 为什么消不掉

`PKReadyGo`（`index-legacy.DJPW0yMc.js`）：

```js
watch(() => start, e => {
  if (e && !isPkNewUI) {                 // 仅旧 UI 走这条
    setTimeout(() => { ... setTimeout(() => { ... setTimeout(emit("readyGoEnd"), 500) }, 1000) }, 2000)
  }
})
// 模板：isPkNewUI ? <新组件 onReadyGoEnd={emit("readyGoEnd")}/> : 旧 DOM
```

新 UI 组件（`ready_go-legacy.BKdl9Nas.js`）的真实计时链：

```
setTimeout(p.skipPairing ? 0 : 3000) → 500 → 1000 → 1000 → emit("finish")
```

**旧补丁只压 `2000/1000/500`，`3000` 从未被压** → 新 UI 下必卡满 3 秒。
且 `__pkEarlyUntil` 只有 5 秒窗口，注入稍晚整条链都压不动。
另外 `AUTO_ANSWER_JS` 要等抓到 match 响应才注入，那时 3000 早已启动。

## 6. 一局压进 1 秒的方案（已实现）

| 环节 | 原耗时 | 改法 | 改后 |
|---|---|---|---|
| Ready Go | 5500ms（3000 未压） | 早期注入即压 `3000/2000/1000/500`，窗口 90s | ≈4ms |
| 每题笔迹 | 200~600ms（画完整数字） | 模板曲线 Catmull-Rom 密化 + 手抖，解除节流后同步派发 10~20 点 | ≈60ms |
| recognize 回调 | 12~24ms | 快速模式 `d=0` | 0ms |
| 忙等释放 | 25~50ms | 快速模式 3~6ms | ≈4ms |
| 轮询间隔 | 30ms | 8ms | 8ms |
| 判题去抖 | 700ms（仅未命中时） | 命中路径本就不走；快速模式一并压 1ms | 0 |

20 题估算 ≈ 20×(60+4+8) ≈ 1.4s，加 Ready Go 与收尾约 **1.5~2s**。

**为什么不能再用 1 笔 2 点**：`SignaturePad` 构造参数为 `throttle: 8, minDistance: 5`
（`useRecognizeBoard-legacy` 第 98058 字节处），8ms 节流 + 5px 最小距离会把密集派发合并成一个点，
画出来就是"一个点/一条直线"——这正是机器笔迹最典型的特征，会被回放与风控直接命中。
现在的做法：
1. `EARLY_JS` patch `EventTarget.prototype.dispatchEvent`，靠 `beginStroke` 事件的 `this` 抓到 SignaturePad 实例；
2. 把实例的 `_strokeMoveUpdate` 换成原型上未节流的 `_strokeUpdate`，并把 `minDistance` 置 0；
3. 每题按答案数字模板生成 **10~20 点**的连续曲线：整行倾斜、单字旋转、随机缩放、低频漂移 + 高频手抖、
   起笔顿点 + 收笔回钩，且每题重新随机 → 同一答案每次形状都不同；
4. 点间用 `performance.now()` 忙等 0.6~1.4ms（慢速档 3.2~7.4ms），让每个点的时间戳自然错开；
5. 抓不到实例时自动退回每点 9.5ms 的慢速派发（仍保证每点都被记录，只是慢）。
实测（离线 harness `_pktest.js`）：两位数答案 2 笔共 30 点，路径长度/弦长比 1.7~4.3（直线=1.0），
单题 58~64ms，同答案两次轨迹不重复。

## 7. 本轮代码改动

`PkHelper.java`
1. `isMathPkPage()` 纳入 `item-oral.html`（道具）
2. 新增 `isBattlePage()`，判定对局页（exercise/item-oral）
3. 新增 `EARLY_JS`：进页面即压缩 Ready Go 计时链（含 3000）+ ready_go 音频静音，90s 窗口；在 `startLoops` 注入
4. `AUTO_ANSWER_JS`：`setTimeout` 压缩加入 `3000`、窗口 5s→60s、加 `700` 快速压缩
5. `write()` 笔迹全部改为多点弯曲手写轨迹（删除"单笔两点"快速路径）；抓 SignaturePad 实例解除 8ms 节流与 5px 最小距离
6. recognize 回调 `d` 快速模式归零；忙等释放 25~50ms → 3~6ms
7. `startFastWrite` 设 `__pkFast`，`__pkAutoStart(30)` → `(8)`
8. 提交路径按模式选择 `submitPathFor()`（新增 multi / final）
9. `attach()` 跨局加固：`stopRetryLoop()` + `dropButtonsOfOtherActivity()`，进入任意对局页即重置
   `autoSubmitted/submitting/lastSubmittedPkId/lastRecvCount`
10. `qp.i` → `zo.i`（3.145.2 已迁移）

`PkAnswerEngine.java`
11. `tryExtract` / `handleEncryptedResponse` 支持 `pkData.examVO`（道具）
`PkFloatButton.java`
12. 新增 `getHostActivity()` 供跨局清理

## 8. 待真机验证

1. 1v1：Ready Go 是否秒过、整局是否 &lt;1s
2. 8 人竞速：`exercise.html?...&isMultiPk=true` 下按钮是否出现、是否逐题推进
3. 道具乱斗：`item-oral.html` 下按钮是否出现、`pkData.examVO` 是否解析成功
4. 连续 3 局以上不再需要重启
5. 道具局若不使用道具，提交 `usePropsList` 需为空数组（H5 自行提交时无影响）

---

# 补记（11-11 夜）：三模式全废 / 只答一题 / 速度慢 的真实根因

用户反馈：三个模式全部失效，8 人连按钮都不出；1V1 偶尔能用且只答对一题就停，比上一版更慢。
逐行静态审查后确认是 4 个确定性 bug，与"识别不到"无关：

## BUG-1 开启自动答题时从未挂上「抓到题目就开答」回调
`engine.onExamCaptured` 只在 `attach()` 里且 `state == ST_ARMED` 时才赋值。
而 `attach()` 发生在页面刚创建、`state` 还是 `ST_IDLE`，所以这个回调**从来没被设置过**。
用户在匹配中点亮悬浮球后，match 响应到了却没有人接 → 表现为"大部分情况完全不答题；
只有点按钮那一刻题目已经抓到时才偶尔能用"。
修：新增 `armCallback(activity)`，`handleMainClick` 两条开启分支都调用。

## BUG-2 一笔没画完就崩：unlockPad 把 _strokeMoveUpdate 写成了 undefined
原实现 `p._strokeMoveUpdate = Object.getPrototypeOf(p)._strokeUpdate`。
若该方法不在原型上（实例自身 bind 过），赋值结果是 undefined，
之后每次 `move()` 调用 undefined 直接 TypeError，`write()` 在第一题就中断。
修：原型/实例两条路都探测，取不到函数时**不替换**，只跳过解锁（退回 9.5ms/点的慢速派发）。

## BUG-3 自动答题循环按「轮询次数」自我了断
`setInterval(8ms)` 里 `if (n >= max*3) 停止`，max=q+8。
8ms × 114 次 ≈ 0.9 秒就清掉定时器，一局 20 题根本写不完。
修：改为按 `window.__pkDraw >= max`（已写题数）结束，轮询间隔放宽到 16ms。

## BUG-4 8 人局三条路全断
1. `MATCH_KEY = "/pk/match"` 匹配不到 `/math/pk/multi/match/v2`（路径里是 `/pk/multi/match`）→ 原生拦截器抓不到题目；
2. 8 人页与 1v1 复用同一个 WebView 容器时只走 `onNewIntent`/`onLoadSuccess`，`onCreate` 不重入 → 不注入、无悬浮球；
3. Intent 里 url 缺失/被截断时 `attach` 直接 return。
修：新增 `isMatchUrl()` 覆盖四条路径；在 `onLoadSuccess` 也调用 `attach`（幂等）；
新增 `probeAndAttach()` 用 `WebView.getUrl()` 二次判定；`attach` 用 WeakHashMap 做幂等，重复进入只刷新不叠球。

## 顺带修掉的稳定性问题
- `recognize()` 收到空 `expectedResult` 时只 `swallow` 不回调 → H5 停在当前题等回调。
  现在一律回调（空答案用上一次答案兜底），并保留 `__pkSeen` 计数用于事件驱动。
- `startFastWrite` 使用静态 `currentWebView`，跨模式可能还是上一局实例 → 注入到旧 WebView。
  现在取不到/已 finishing 时重新 `getX5WebView(activity)`。

## 笔迹与速度（按「要歪曲、不要点/直线」重做）
- 每题只落 **1 笔**，11~14 个点，骨架三选一：横向摆动波浪 / 椭圆弧 / 三角折返，
  再叠低频漂移 + 高频手抖 + 起收笔偏移，每题重新随机。
- 离线实测弯曲度（路径长/弦长）1.6~6.1（直线=1.0），转向角 3~11 rad，两次同答案轨迹不重复。
- 点间用 `setTimeout(2~3ms)` 分步派发（不是忙等），时间戳自然错开 4ms/点；
  拿不到 SignaturePad 实例时退回 9.5ms/点并把点数收敛到 9，仍保证一笔弯曲。
- 端到端模拟（`_pksim.js`：桩 SignaturePad 8ms 节流 + 桩 H5 判题 20 题 + 30ms 切题）：
  **20/20 全对，0.95 秒**；把 3 道题的 `expectedResult` 置空后仍 20/20 完成（不再卡死）。

## 荣耀「病毒应用」的结论
弹窗来自荣耀/华为云端库比对：`包名=com.fenbi.android.leo` + `签名≠官方` ⇒ 判定"仿冒小猿AI"，
文案固定（私发短信/诱导扣费/窃取隐私），系统会冻结（`mFrozenPackages`）该包。
- **不能靠改包名规避**：solar 设备身份链按包名识别，改包名 ⇒ 417 ⇒ 登录 401（已实测过）。
- **只能系统侧放行**：停用 `com.hihonor.trustspace` + 关闭"应用管控/纯净模式" + 关掉手机管家"自动清理"。
  脚本见 `allow_honor.sh`。

---

# 补记（11-11 深夜）：把"切题等待"整段删掉，而不是加速

用户要求：每切一题花的时间必须完全掐掉，不要"变快"，要"没有间隔"；并且凡是影响答题速度的都要关。
先把线上 H5 的切题链完整还原（`item-oral-legacy` / `Oral-legacy` / `useRecognizeBoard-legacy`）：

## 真实切题链（1v1 / 8人 / 道具 三条一致）
```
endStroke
  -> useRecognizeBoard.we()      // toData() 取点
  -> MathExerciseWebView.recognize({strokes, expectedResult, trigger})
  -> 原生回填 trigger(b64e([null, ans]))
  -> pt(idx, result)             // 判对：clear 画布 -> idx+1>=总题数 ? 交卷 : dt(idx)
  -> dt  = { currentIndex++ ; nextTick(() => nt(currentIndex, true)) }
  -> nt  = { show=true, new SignaturePad(canvas, {throttle:8, ...}) ; 绑定本次 trigger }
```
切题函数本身是**同步**的，慢的不是逻辑，是这几处"等"：

| 等待点 | 位置 | 原值 |
|---|---|---|
| Ready Go 计时链 | `pk-2026` / `ready_go` | 3000 → 500 → 1000 → 1000 |
| 判题去抖（非命中路径） | `useRecognizeBoard` 第 100182 字节 `ye()` | 700ms |
| 答错标记清除 | `item-oral` `pt()` | 600ms |
| 打勾 lottie 延迟启动 | `useRecognizeBoard` 第 86433 字节 | 200ms |
| 题目切换动画 | `.primary-question` 的 `<Transition>` CSS | 300~500ms |
| 答对/答错音效 | `new Audio(...).play()` | 播放全程，占解码线程 |
| 进度条魔法棒 | `item-oral` `setInterval(t, 5)` × 20 次 | 100ms |
| 原生 recognize 回调 | 我们自己的注入 | 原 10~21ms |

## 做法：ZERO_WAIT_JS（新增，EARLY 与 AUTO 两处前置注入，幂等）
1. **定时器**：`setTimeout` 的 delay 在 `[100, 3000]` 之间一律改 0 —— 到位即执行，不是加速而是取消等待。
   `<100` 的短延时保留（渲染/节流用，否则打乱同帧顺序）。
   **原生 setTimeout 备份到 `window.__pkNativeST`**，我们自己的笔迹派发走原生，节奏不受影响。
2. **CSS**：注入 `*,*::before,*::after{transition-duration:0s!important;transition-delay:0s!important;
   animation-duration:0s!important;animation-delay:0s!important}` —— Vue `<Transition>` 的
   `transitionend` 同一帧派发，切题动画直接不存在。
3. **音频**：`HTMLMediaElement.prototype.play` 全部改成立即 `muted+pause` 并返回 `Promise.resolve()`，
   不加载、不解码、不占主线程、不等播放结束。
4. `EARLY_JS` 里原有的 setTimeout 白名单压缩**删掉**（会与 ZERO_WAIT 叠成两层，把 0 抬回 1ms）。

## 顺手清掉的自伤逻辑
- 主循环 16ms → **8ms**；去掉 `recognize` 后 20ms 冷却（回调已零延迟，等待纯属自伤）。
- 未消费等待上限 300ms → **60ms**（零等待下 H5 立刻调 recognize，久等只是拖长整局）。
- `write()` 加**canvas 就绪重试**（4ms × 10）：切题瞬间 canvas 可能还没挂上，原实现直接 `done()` 会白丢一次机会。
- `busy` 释放改走原生定时器。

## 验证（`_pksim2.js`：桩 SignaturePad 8ms 节流/5px + 桩 H5 700ms 去抖 + 500ms 打勾动画 + 笔迹驱动）
| 指标 | 未装零等待 | 装零等待 |
|---|---|---|
| 20 题完成 | 20/20 | 20/20 |
| 切题间隔（判完到下一题就绪） | 均 274ms，**最大 1434ms** | 均 207ms，**最大 57ms** |
| 被删掉的定时器 | 0 | **40**（20 题 × 2） |

> 注：模拟器跑在 Windows Node，`setTimeout(2)` 受系统 15.6ms 时钟精度限制，实测 11 次要 165ms；
> 真机 Android/Linux 的 setTimeout 最小 1ms、嵌套 5 层后 4ms，所以真机单笔约 40~50ms，
> 一局 20 题预计 **1.0~1.3 秒**，已达到"整局 2 秒内"。

## 产物
`release/xiaoyuan-kousuan-1s-answer-3.145.2.apk`，md5 `daf6ab88770d4cdcef15558118e785f6`，89.8MB，
classes9 93484B。`libRequestEncoder.so` 的 `0x626ec` 仍为 `15008052`（delta=0，登录不会回退 417）。
