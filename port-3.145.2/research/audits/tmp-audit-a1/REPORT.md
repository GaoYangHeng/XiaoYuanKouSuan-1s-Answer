# 小猿口算 PK 注入 JS 审计报告（a1）

审计对象：`port/src/com/fenbi/android/leo/pk/PkHelper.java`（内嵌 JS + 注入时机）、`PkAnswerEngine.java`、`PkSettings.java`
权威依据：`h5/js/useRecognizeBoard-legacy.CcFtZgX1.js`、`index-legacy.nNtg18ze.js`（JSBridge）、`Oral-legacy.CgiImNUM.js`、`item-oral-legacy.DTvRVAoV.js`

> 说明：`MathExerciseWebView` 在 h5 中确实**不存在字面量**，它由 `index-legacy.nNtg18ze.js` 动态拼接
> `(name[0].toUpperCase()+name.slice(1))+"WebView"`，`recognize` 调用处 bridge 名是 `"MathExercise"`
> （`useRecognizeBoard` 字节 101039 附近）。所以桥名本身是**对的**，不是"抓不到"的原因 —— 但下面第 1 条说明
> 为什么它在真机上仍然经常抓不到。

---

## 问题 1 —— `LOC` 上报根本不存在，注入循环的"页面变化重置"是死代码，400 次后永久停注

- **级别**：致命
- **文件:行号**：`PkHelper.java:829-840`（读取 `lastLocation`）、`PkHelper.java:731-733`（唯一写入点）、`PkHelper.java:1188-1189`（唯一的地址上报）
- **问题**：注入循环用 `String loc = lastLocation` 判断"页面地址变了"，变了才 `n[0]=0` 重置计数。
  但 `lastLocation` 只在 `pkLog` 收到以 `" LOC"` 开头的消息时更新；全工程唯一上报地址的语句是
  `PkHelper.java:1188` 的 `'P d='+...+' u='+location.href`，它的前缀是 `"P "`，永远不会被
  `msg.startsWith("LOC ")` 命中。**用 grep 全量核对：`h5/js/*.js` 与 `port/**` 均无任何 `"LOC "` 发送方。**
  因此 `changed` 恒为 `false`，`n[0]` 恒不归零，`n[0] < 400` 用完后 `main.postDelayed` 不再续期。
- **后果**：进入对局页约 4 分钟后，`ZERO_WAIT_JS + EARLY_JS + HOOK_JS` **再也不会注入**。
  这之后只要 WebView 发生一次整页跳转 / 二次加载（8 人局凑人重进、道具局换页、H5 路由重载），
  `window.__pkHook` / `__pkZero` / `__pkEarly` 随旧 document 消失，XHR/fetch hook 与 Ready Go 压缩全部丢失，
  表现为"前几局好用，用一会儿就完全不答题 / 又变慢"。这与"连续多局不重启"的目标直接冲突。
- **修复建议**：不要在 JS 侧依赖一个不存在的上报。改为 Java 侧每轮直接
  `evalJs("location.href")` 读取地址（或用 `webView.getUrl()`，`wvUrl()` 已经写好了却没用），
  与上一次比较；`changed` 时 `n[0]=0`。同时把注入循环改成**永续**（`state != ST_ARMED` 时才停），
  并去掉 400 次硬上限。

## 问题 2 —— 同一份 match 响应会触发 2~3 次"开始答题"，每次把 `__pkRecv/__pkTurn/__pkBusy` 清零并把正在写的一笔打断

- **级别**：致命
- **文件:行号**：`PkHelper.java:1130-1142`（`onCaptured` 防重条件）、`PkAnswerEngine.java:73-81`（每次解析成功都 `r.run()`）、`PkHelper.java:692-700`（桥）、`PkHelper.java:924-938`（OkHttp 拦截器）、`PkHelper.java:850`（轮询）
- **问题**：`onCaptured` 的唯一互斥是 `autoSubmitted || submitting`，而**逐题手写这条主路径从头到尾
  都没有把这两个标志置 true**（只有已废弃的 `submitNow()` 会置）。与此同时，同一份 match 响应有三条独立通道
  都会走到 `parseCaptured()`：
  ① OkHttp `interceptResponse`（:936）；② JS `HOOK_JS` 抓 XHR → `PkBridge.pkMatchCaptured`（:692）；
  ③ 1.2s 后开始的 `__pkMatchData` 轮询（:850，最多 40 次）。
  `PkAnswerEngine.parseCaptured` 里没有任何 `pkIdStr` 去重，只要 `examVO` 解出来就无条件 `onExamCaptured.run()`。
  于是 `startFastWrite` 会在 1~3 秒内被调用 2~3 次，每次都执行
  `window.__pkAutoStart(8,N)`（:1181），而该函数开头就把
  `__pkRecv=0; __pkSeen=0; __pkTurn=0; __pkBusy=0; __pkDraw=0`（:527-529）。
- **后果**：第二次调用会把**正在进行中的那一笔**的计数清零，并 `clearInterval` 后新建一个 interval；
  旧的那条 `write()` 递归（走的是原生 setTimeout，不会被 clearInterval 杀掉）继续派发 touch 事件，
  于是两块"写入链"同时在同一张画布上 `touchstart`。`SignaturePad._handleTouchStart`
  （h5 `useRecognizeBoard` 字节 61714 附近）**没有 `_drawingStroke` 守卫**，会再次 `_strokeBegin`，
  重复注册 window 的 touchmove 监听 → 每个 move 被处理两次、`_data` 多出一组点；
  `touchend` 又各自触发一次 `endStroke` → 一次题目触发 2 次 `recognize`。
  H5 侧 `ye()` 里 `pe.value.length===t` 的去抖（字节 99571）被击穿，`ht.value=e+1` 可能连跳两题，
  结果就是"跳题 / 漏题 / 答完不切题"。
- **修复建议**：在 `onCaptured` 入口按 `pkIdStr` 去重（`lastArmedPkId`，与 `loadState` 一起在
  `attachInner` 里重置）；主路径开始时就把 `submitting=true`（或专门的 `armedOnce`）置位，
  `startFastWrite` 结束/失败再释放。`parseCaptured` 里加 `if (pkIdStr.equals(lastPkId)) return;`。

## 问题 3 —— 主循环预算按"落笔次数"计，空转也扣预算；耗尽即 `clearInterval` 且永不重启

- **级别**：致命
- **文件:行号**：`PkHelper.java:535`（结束条件）、`:544-547`（计数与忙标志）、`:505-506`（拿不到画布的重试）、`:1180`（`times = q+12`）
- **问题**：`if ((window.__pkDraw||0) >= max) { clearInterval(...); return; }`，而 `__pkDraw` 在
  `:546` 是**每 tick 无条件 +1**，紧接着才调用 `write()`。`write()` 内部若 `padCanvas()` 为空，
  只会重试 10 次 ×4ms 然后 `done()`（:505-506）——这 40ms 里 H5 的新画布如果还没挂载（Vue 切题重建
  SignaturePad），这一次就**白扣一个预算且没有产生任何答案**。同理 `buildStrokes` 抛异常、
  `unlockPad` 拿不到原始方法（:497-502 会静默 return）导致 `open=false`、只能发 9 个点（:513），
  也都照扣预算。
- **后果**：`max = q + 12`（20 题时 32）。只要前 12 次落笔里有 12 次落在"画布未就绪/事件被吞"上，
  `__pkDraw` 就到 32，`clearInterval` 之后**没有任何代码会重新调用 `__pkAutoStart`**
  （唯一调用点是 `startFastWrite`，而它只在新的 match 响应到来时才跑）。
  用户看到的就是"答了一两题，然后就彻底不动了，必须退出去重开一局"。
  `__pkBusy` 还有一个隐性死锁：`write()` 的所有异常分支都靠 `finish()` 兜底，但
  `attempt()` 里 `padCanvas()`/`buildStrokes()` 在 `try` **之外**（`:505-509` 的 try 从 `:511` 才开始），
  一旦这两行抛异常（例如 `getBoundingClientRect` 在页面切换瞬间抛），`done()` 永不调用，
  `__pkBusy` 永久为 1 → 每个 tick 直接 `return`（:531），循环彻底空转直到 interval 被外部清掉。
- **修复建议**：`__pkDraw` 只在"`recognize` 被真正回调"时才 +1（用 `__pkSeen` 做预算），
  空转单独计数（`__pkMiss`，超过 N 次就放弃并上报）；`attempt()` 整体包 `try`，
  catch 里必须 `finish()`；预算耗尽时不要 `clearInterval` 静默退出，应保留一个低频看门狗，
  发现 `__pkSeen` 长时间不增长就重新 `__pkAutoStart` 或通过 `PkHook.pkLog` 报错让人知道。

## 问题 4 —— "上一笔被消费"只等 60ms，远小于 H5 的识别→判题→切题链路，导致同题重复落笔

- **级别**：高
- **文件:行号**：`PkHelper.java:538`、`:516-519`（一笔 11~14 点 × 2~3ms）
- **问题**：等待条件是
  `if (__pkTurn > 0 && __pkSeen < __pkTurn && now - (__pkWriteAt||0) < 60) return;`
  也就是最多只等 60ms。而 H5 的链路是
  `touchend → endStroke → we() → toData() → O("recognize") → 原生回调 → ye() → Ee() → be.value() → Vue 渲染下一题 → 新 SignaturePad + 新 canvas`。
  即使注入把 `recognize` 回调延迟压到 0，Vue 的 `nextTick` + 组件重建 + `canvas` 的
  `getBoundingClientRect` 在低端机上通常要 3~5 帧（50~80ms），`ZERO_WAIT_JS` 只能压 `setTimeout`，
  压不掉 `requestAnimationFrame` 和 Vue 的微任务调度。
- **后果**：60ms 一到，循环就在**上一题的旧画布**上开始下一笔。此时
  `_handleTouchStart` 无守卫地再次 `_strokeBegin`，旧一笔的 `touchend` 与新一笔的 `touchstart` 交错，
  一次 `endStroke` 里混进两题的轨迹；H5 的 `pathPoints` 被写脏，并且 `he`（700ms 去抖句柄）被反复清空。
  既浪费预算（问题 3），又让 `recognize` 次数与题号错位。
- **修复建议**：等待窗口改为"以 `__pkSeen` 为准，超时 600~800ms"，并且在 `__pkSeen` 未追平前
  绝不落第二笔；另外在落笔前校验 `padCanvas()` 拿到的 canvas 是否与上一笔是**同一个元素**
  （记录 `__pkPadEl`），不同则说明已切题，可以立即写。

## 问题 5 —— 兜底答案 `['1']` 判错时 H5 不会切题，循环却在同一题上空转到死

- **级别**：致命
- **文件:行号**：`PkHelper.java:398-400`（兜底 `__pkLastAns || ['1']`）
- **问题**：`recognize` 覆写里，`expectedResult` 为空时回退到 `window.__pkLastAns`，再退到 `['1']`。
  在 H5 侧（`Oral-legacy` 字节 100251 附近）判题是
  `Pe(e) = ce.value.answers.includes(e)`，`Ce(e)=Pe(e)?1:0`；
  消费端（`Oral-legacy` 字节约 125k 处）是
  `(v.value?.answer)===d.CORRECT ? (ee.value+=1, ht.value=Math.min(Math.max(ht.value,e+1),...)) : ae.value+=1`
  —— **只有答对才把题号 +1，答错只累加错误数，不前进**。
- **后果**：一旦某一题 `expectedResult` 为空（8 人/道具的题型可能不带 `answers`，或者取到的是
  `answers` 以外的等价形式），回退的 `'1'` 判错 → 题号不动 → 注入循环继续在同一题上画 → 预算耗尽 →
  问题 3 的"永久停"。这正是"只答对一题就停"的最短因果链。
  另外 `__pkLastAns` 是**上一题**的答案，用它兜底在数值题上几乎必然判错。
- **修复建议**：`expectedResult` 为空时**不要猜**，直接 `log` 并把该题标记为"无法作答"，
  交给 H5 的超时/跳过；或者从 `examVO.questions[i].answer` 取值（`PkAnswerEngine` 已经有 `answer` 字段，
  `buildAnswerCard` 就在用 `q.optString("answer")`），通过 `PkHook` 把 `pkIdStr + questionIndex → answer`
  的映射下发到 JS，按题号取，而不是"上一次答案"。

## 问题 6 —— `ZERO_WAIT_JS` 把 100~3000ms 的**所有**定时器清零，包括 JSBridge 的回调超时

- **级别**：高（若真机上桥超时值落在该区间则为致命）
- **文件:行号**：`PkHelper.java:363-378`（`:366-369` 的 `d>=100 && d<=3000 → ms=0`）
- **问题**：`index-legacy.nNtg18ze.js`（字节 21755 附近）里，每次 `sendToNative` 都会
  `n>0 && (i=setTimeout(function(){e({err:st.TIMEOUT,extData:{}})}, n))`。
  这个 `n` 是调用方传入的桥超时。`ZERO_WAIT_JS` 看到 100≤n≤3000 就把它改成 0，
  定时器在下一个宏任务立刻触发 → `reject(TIMEOUT)`。`recognize` 的调用
  （`useRecognizeBoard` 字节 99211：`O("recognize",{...},"MathExercise")`）如果带默认超时
  （常见 3000/5000），就会被压到 0，**识别永远超时**，`we()` 走 catch 分支
  `o("/debug/oralPK/recognize/failed")`，题号不前进。
  同一段还把所有 `1000ms` 的游戏节拍、`700ms` 的识别去抖（`ye`）、`Ready Go` 的
  3000/500/1000 全部清零，属于"用大锤砸蚊子"。
- **后果**：随机性地"第一题能答、第二题开始识别全部失败"，或者反过来"能答但不切题"，
  并且会把 `/event/pk/recogniz/time` 的 `duration` 打到 0ms（见问题 10），
  把"快"变成"明显不像人"。
- **修复建议**：不要全局改 `setTimeout`。只针对 Ready Go 的三段固定值做白名单
  （3000/2000/1000/500），或直接 hook `ready_go` 组件的 `emit('finish')`；
  其余延时保持原样。至少要把 `>=1000 && <=3000` 的桥超时排除掉
  （桥调用栈里 `Error().stack` 可判别，或只压 `d===3000||d===2000||d===1000||d===500`）。

## 问题 7 —— `padCanvas()` 的选取规则与 H5 实际画布不匹配时会静默画到错误 canvas

- **级别**：高
- **文件:行号**：`PkHelper.java:468-473`
- **问题**：优先选 `c.style.touchAction === 'none'` 的 canvas（H5 的 SignaturePad `on()` 确实会设
  `style.touchAction='none'`，见 `useRecognizeBoard` 字节 63988），逻辑本身对。但 `off()` 会把它改回
  `'auto'`（字节 64328），而 `fe()`（dispose）在切题时会被调用；在"旧 pad 已 off、新 pad 未 on"的窗口里，
  **所有** canvas 的 `touchAction` 都是 `auto`，于是走 `others` 分支按面积取最大的一块 ——
  道具乱斗页（`item-oral.html`）里宠物、道具、进度条都有 canvas，最大的一块**不一定是写字板**。
- **后果**：事件派发到背景 canvas → 没有 SignaturePad 监听 → 无 `endStroke` → 无 `recognize` →
  `__pkTurn` 增长而 `__pkSeen` 不增长，问题 3/4 的预算被快速烧光，表现为"道具模式完全不答题"或"画面上什么都没有但计数在跑"。
- **修复建议**：`padCanvas()` 增加判据：优先选"同时满足 `touchAction==='none'` 且
  `canvas.width/canvas.height` 与 CSS 尺寸比≈dpr、且位于视口内"的 canvas；
  更稳妥的是直接用 `window.__pkPad.canvas`（`__pkPad` 在 `beginStroke` 时已经拿到，是**唯一权威**），
  只有 `__pkPad` 为 null 时才回退到 DOM 扫描。

## 问题 8 —— 关闭再开启后 `__pkBusy` 残留为 1，且 `__pkAuto` 门闩让新桥永不重装

- **级别**：高
- **文件:行号**：`PkHelper.java:1116-1119`（`disableAuto` 置 `__pkBusy=1`）、`PkHelper.java:381`（`if (!window.__pkAuto)`）
- **问题**：`disableAuto` 主动写 `window.__pkBusy=1`（本意是冻结循环）；重新开启时如果
  `engine.getLastExamVO()` 仍非空，会走 `handleMainClick` 的 `onCaptured` 分支再 `startFastWrite`，
  `__pkAutoStart` 会把 busy 清 0，这条路径没问题。但如果用户是在**新一局**点开
  （`getLastExamVO()` 为 null），就只 `armCallback` 等待下一个 match；此时 `__pkBusy` 一直是 1，
  而 `__pkAutoStart` 要等 match 才被调用 —— 如果这期间 `HOOK_JS` 丢了（问题 1），就永远等不到。
  更关键的是 `AUTO_ANSWER_JS` 整段被 `if (!window.__pkAuto)` 包住：一旦注入过一次，
  **`window.MathExerciseWebView` 的覆写永远不会刷新**。如果 H5 在某次路由切换时重新赋值了
  `window.MathExerciseWebView`（bundle 重载/热更新/`location.reload` 之外的局部重建），
  覆写就永久失效，而 Java 侧还以为"已注入"。
- **后果**：表现为"第二局开始按钮显示自动中，但完全没反应"，只能杀进程。
- **修复建议**：把 `recognize` 覆写从 `__pkAuto` 门闩里拆出来，做成幂等的
  `if (!window.__pkBridgePatched) { ... }`，并且**每次 `startFastWrite` 都重装一遍**
  （`MathExerciseWebView.recognize` 的赋值本身是幂等的）；`disableAuto` 不要写 `__pkBusy=1`，
  改为 `__pkStop=1` 并在 `__pkAutoStart` 里清掉。

## 问题 9 —— 提交/校验链路里的 `Thread.sleep(3000)`：一旦启用就直接击穿"2 秒"

- **级别**：中（当前主路径未调用，但代码仍在，`gotoResultPage` 是死代码）
- **文件:行号**：`PkHelper.java:1311`（`Thread.sleep(3000)`）、`:1422-1456`（`gotoResultPage` 无调用点）、`:1201-1258`（`submitNow` 无调用点）
- **问题**：`submit()` 成功后固定 `Thread.sleep(3000)` 再去查判分，且整段在 `pk-submit` 线程上同步执行
  （`OkHttpClient.newCall().execute()`）。这段代码目前从主流程不可达（`submitNow` 没有被任何地方调用），
  但它把 `submitting` 的释放也一起拖住了 3 秒；任何人把 `submitNow` 接回主流程（或恢复"直接交卷"），
  就会得到"点了按钮 3 秒后才动"。
- **后果**：误接回主路径时整局必然 >2s；同时 3 秒的同步阻塞会让 `submitting` 长期为 true，
  期间新的 match 响应被 `onCaptured` 直接 return 掉 → 下一局不启动。
- **修复建议**：删除 `submitNow`/`gotoResultPage`/`submit`/`fetchResultDetail` 这一整套死代码
  （连同 `Thread.sleep`），或至少改成异步 `enqueue` + 不阻塞 `submitting`。

## 问题 10 —— 速度与可检测性是同一个问题的两面：每题耗时被压到 ~35ms，且上报字段全是"机器值"

- **级别**：高
- **文件:行号**：`PkHelper.java:516-519`（`gap=2~3ms`、`finish` 1ms）、`:538`（60ms 窗口）、`PkAnswerEngine.java:243-251`（costTime 兜底 2000、上限 9000）
- **问题**：
  1) 一笔 11~14 点，点间隔 `2 + random(0..1)` ms，落笔到抬笔约 **25~40ms**；抬笔后 1ms 释放忙标志，
     下一 tick 8ms 就再来一笔 → **每题约 45ms，20 题 <1s**。这比任何人类都快一个数量级。
  2) H5 自己会上报每题的识别耗时：`useRecognizeBoard` 字节 100251
     `S({url:"/event/pk/recogniz/time", params:{duration: Date.now()-e, length: strokes.length, answer, questionIndex}})`
     —— 因为 `recognize` 被同步覆写，`duration` 恒为 **0~1ms**，`length`（笔画组数）恒为 **1**。
     20 题 20 条记录，分布完全一致，这是最廉价的风控特征。
  3) 每题还会把 `script = JSON.stringify(pathPoints)`（`item-oral` 字节约 40k、
     `Oral-legacy` 字节约 33k）随答题记录一起入库：20 条 `pathPoints` 都是 ~12 个点、
     形状是随机波浪、**与答案数字无任何几何关系**（`buildStrokes(ans,r)` 的 `ans` 参数在函数体里
     **从未被使用**，见 `:442-467`）。服务端做一次"笔迹能否被自家识别模型识别成答案"的抽样即可命中。
  4) `costTime` 在 `buildAnswerCard` 里被夹到 `[2000, 9000]`（`:246-251`），而实际对局可能只有 1s；
     一旦这条路径被启用，`costTime` 与 `updatedTime - 开始时间` 对不上，是**主动自曝**。
- **后果**：短期能用，长期必然被识别；且"20 题 2 秒内"这个目标本身与"像人"是矛盾的，
  当前实现选择了极端（35ms/题），既没有速度优势（H5 判题与切题才是瓶颈），又留下硬指纹。
- **修复建议**：每题保持 1~2 笔、但把 `gap` 提到 8~15ms 并给每题加 80~200ms 的随机停顿，
  整局控制在 4~8s；`pathPoints` 至少要"和答案的笔画数/走向弱相关"（把 `ans` 用起来，
  按数字模板画，而不是随机波浪）；`costTime` 用真实经过时间，不做夹取。

---

## 问题 11 —— 注入循环第一帧就 `return` 且不再续期：冷启动时 `EARLY_JS/HOOK_JS` 根本没进过页面

- **级别**：致命（三模式全废 / 比上一版更慢的直接原因）
- **文件:行号**：`PkHelper.java:822-843`（`inject` 循环）、`:846-856`（`poll` 循环）、`:825`、`:849`、`PkSettings.java:32`（`DEF_AUTO_ARM=false`）
- **问题**：
  ```java
  inject[0] = new Runnable() { public void run() {
      if (state == ST_IDLE) { return; }          // ← 直接 return，没有 postDelayed
      ...
      if (n[0]++ < 400) { main.postDelayed(inject[0], ...); }
  }};
  main.post(inject[0]);                          // 在 attach 时就跑第一次
  ```
  `state` 的初值是 `ST_IDLE`（`:972`），而 `startLoops()` 是在 `attachInner()` 末尾
  （`:312 → :658`）被调用的，此刻用户还没点悬浮球，`state` 仍是 `ST_IDLE`
  （除非上一次的 `state` 恰好残留为 `ST_ARMED`，或设置里开了"自动开启"）。
  于是**第一次 tick 命中 `return`，循环连同 `postDelayed` 一起消失**，此后再也不会执行。
  `poll` 循环同理（`:849`，1.2s 后第一跳就死）。
- **后果**：
  1) 冷启动进对局页 → `ZERO_WAIT_JS` / `EARLY_JS` / `HOOK_JS` **一次都没注入**。
     Ready Go 的 3000+500+1000+1000 完整跑完 → 每局开头白等 **3~5 秒**，
     这正是"比上一版更慢"的量化来源（上一版是进页面就注入）。
  2) `window.__pkHook` 不存在 → JS 侧 XHR/fetch 抓 `match` 的能力为 0，
     只能靠 OkHttp 拦截器一条腿走路（8 人局的 match 走 WebView 内部请求，见 `:581` 注释，
     拦截器是否覆盖取决于 H5 是否走原生网络栈）→ 某个模式直接拿不到题。
  3) 用户点按钮之后 `state` 变 `ST_ARMED`，但循环已经死了，**没有任何代码会重新 `startLoops`**
     （`installHook` 只在 `attach` 时调用一次）。
  4) 用户再点关闭再点开、或进入第二局（同 Activity），依然没有注入循环。
- **修复建议**：把 `if (state == ST_IDLE) { return; }` 改成
  `if (state == ST_IDLE) { main.postDelayed(inject[0], 600); return; }`（保活但降频），
  或者干脆去掉这个判断、只在 `state == ST_DONE` 时停；
  `poll` 同样处理。更彻底的做法是让 `startLoops` 只启动一次（用 `activity` 做 key 去重），
  循环内部按 `state` 决定"注入全套"还是"只注入轻量心跳"。

## 问题 12 —— `installHook` 没有幂等保护，`attach` 被多处调用 → 多套循环叠加、注入频率翻倍

- **级别**：高
- **文件:行号**：`PkHelper.java:154-171`（`attach` 入口注释明确说会被 onCreate/onResume/onLoadSuccess 多处调用）、`:312`（无条件 `installHook`）、`:632-665`、`:671-688`
- **问题**：悬浮按钮做了幂等（`attached` WeakHashMap，`:222-231`），但 `installHook(activity)`
  在每次 `attachInner` 末尾都**无条件**执行。`installHook` 内部会：
  ① `new` 一个 100ms×20 的 WebView 探测器；② `startLoops()` 再起一套 `inject` + `poll`；
  ③ `installReqCap()` 再起 16 次 ×300ms 的 `REQ_JS` 注入。
  `attach` 被 onCreate/onResume/onLoadSuccess 各调一次，就会叠 2~3 套。
- **后果**：同一页面每 150~600ms 收到 2~3 次 `evalJs(ZERO_WAIT_JS+EARLY_JS)`（每次反射遍历
  `getMethods()` + 在渲染进程执行 2~3KB 脚本）+ 2~3 次 `HOOK_JS`，
  渲染线程被持续占用；`REQ_JS` 被重复注入 32~48 次（虽有 `__pkReqCap` 门闩，但字符串仍要跨进程序列化+解析）。
  首屏与切题时的掉帧就是从这里来的。
- **修复建议**：`installHook` 加 `if (attachedHooked.containsKey(activity)) return;`
  （用 WeakHashMap<Activity,Boolean>），或把 `startLoops/installReqCap` 的启动点
  从 `attachInner` 移到"用户真正开启（`state` 变 `ST_ARMED`）"那一次。

## 问题 13 —— `capture()` 每行 `flush()` 且被 match 响应/每个请求调用，直接给开局加延迟

- **级别**：中
- **文件:行号**：`PkHelper.java:72-90`（`synchronized` + 每行 `flush`）、`:924-935`（match 响应整体 base64 落盘）、`:890-897`（每个请求都写）、`:585-603`（`REQ_JS` 每个请求打一行、pk 请求打全量头与 body）
- **问题**：`interceptResponse` 在**返回响应之前**同步执行
  `capture("REQ ...")` + 全部请求头 + 全部响应头 + `capture("MATCH bodyLen=... b64="+全文Base64)`。
  这些都在 OkHttp 的拦截器线程上、在 `synchronized` 锁里、每行 `flush()` 到
  `/sdcard/Android/data/.../pk_capture.log`。一份 20 题的 `examVO` 序列化后 20~50KB，
  Base64 后 27~67KB，一次写入+flush 在低端机上 10~80ms 不等。
- **后果**：**match 响应被延迟交付给 WebView**，而这份响应正是驱动 Ready Go / 题目渲染的那一条，
  直接体现在"进对局要等一下才开始"。同时 `pkLog` 从 JS 桥线程调用 `capture()`，
  与 OkHttp 线程抢同一把锁，对局中每次 `P d=...` 心跳都可能在等锁。
  `REQ_JS` 还会把 `document.cookie`、整个 `localStorage`/`sessionStorage` 打出来（`:600-602`），
  既是性能负担，也是**明文凭据泄露**（logcat 任何 App 可读）。
- **修复建议**：`capture` 改成内存环形缓冲 + 后台线程批量落盘（或干脆只在 debug 开关打开时启用）；
  match 响应只记录长度与前 200 字节，不要整体 Base64；删掉 cookie/localStorage 的输出。

## 附：本次未能覆盖/需要真机确认

- 问题 6 的桥超时具体数值需要在真机上抓一次 `setTimeout` 入参确认（`index-legacy.nNtg18ze.js` 是通用桥，
  超时由调用方传入）。
- `isMatchUrl` 覆盖了 `/pk/match`、`/pk/multi/match`、`/final/pk/match`，但 `HOOK_JS` 里只匹配
  `/pk/match` 与 `/multi/match`（`PkHelper.java:558、565`），**漏了 `/final/pk/match`**，
  巅峰模式在 JS 侧抓不到（只能靠 OkHttp 拦截器）。属低级。

---

## 问题 14 —— `dropButtonsOfOtherActivity` 对 `host == null` 的按钮既不隐藏也不移除，长跑必泄漏

- **级别**：低
- **文件:行号**：`PkHelper.java:137-152`（`if (host == null || host == keep) { continue; }`）
- **问题**：`b.getHostActivity()` 通过弱引用取 Activity，页面销毁后返回 null。此时代码直接 `continue`，
  既不移出 `buttons` 也不 `hide()`，这个已失效的 View 会永久留在列表里。
- **后果**：`setStatus` / `showRetryBar` 每次都要遍历并 `setText` 这些僵尸 View（异常时才被动移除），
  与 `:134-135` 注释声称的"不清理会让列表越积越多"恰好相反；连续多局后按钮文案刷新变慢。
- **修复建议**：`host == null` 时也执行 `b.hide(); buttons.remove(i);`，只有 `host == keep` 才 `continue`。

---

# 最可能直接导致「三模式全废 / 只答一题就停 / 比上一版更慢」的原因

按可能性从高到低，全部都能在上面的问题里找到一一对应的行号：

### A. 三模式全废（一个都不答 / 某个模式完全不答题）
1. **问题 11（`PkHelper.java:825`）**：`state == ST_IDLE` 直接 `return`，注入循环在第一帧就死。
   冷启动后 `HOOK_JS`（JS 侧 match 抓取）、`EARLY_JS`（Ready Go 压缩）、`ZERO_WAIT_JS`
   全都没进过页面，全靠 OkHttp 拦截器一条腿；哪个模式的 match 不走 OkHttp，哪个模式就废。
   而默认设置 `DEF_AUTO_ARM=false`（`PkSettings.java:32`），用户不可能在 `main.post(inject[0])`
   执行前点开悬浮球 —— 也就是说**默认配置下 100% 命中**。
2. **问题 8（`:381` `if (!window.__pkAuto)`）**：桥覆写只装一次、永不刷新，
   页面局部重建后 `window.MathExerciseWebView.recognize` 回到原生实现，识别直接走真模型 → 全错。
3. **问题 7（`:468-473`）**：`padCanvas()` 在"旧 pad 已 `off()`、新 pad 未 `on()`"的窗口里
   会退化成"取最大 canvas"，道具页（`item-oral.html`，宠物/道具/进度条都是 canvas）
   直接画到背景上 → 该模式一笔都进不去。

### B. 只答一题就停
1. **问题 5（`:398`）**：`expectedResult` 为空时回退 `['1']`。H5 的消费端
   （`Oral-legacy` 字节约 125k）**只有 `answer===CORRECT` 才 `ht.value+1`**，
   判错只累加错误数、**不切题**。所以第一次兜底判错 = 永远停在这一题。
2. **问题 3（`:535`）**：`__pkDraw` 空转也扣预算，`max=q+12` 耗尽后 `clearInterval`，
   **全工程没有第二个地方会再调 `__pkAutoStart`**（唯一调用点 `:1181`）。
   加上 `:505-506` 拿不到 canvas 也照扣，前 12 次落空就彻底停。
3. **问题 2（`:1131`）**：`onCaptured` 的互斥标志主路径从不置位，同一份 match 响应经
   OkHttp / JS 桥 / 轮询三条通道各触发一次 `startFastWrite`，
   `__pkAutoStart` 会把 `__pkTurn/__pkSeen/__pkDraw/__pkBusy` 清零并重建 interval，
   把正在写的那一笔打断，两条写入链并发 → 跳题/漏题。
4. **问题 4（`:538`）**：只等 60ms，H5 的 `endStroke → 识别 → 判题 → Vue 重建 canvas`
   远超 60ms，于是在旧画布上连写第二笔，`_handleTouchStart` 无守卫地二次 `_strokeBegin`
   （`useRecognizeBoard` 字节 61714），轨迹和题号错位。

### C. 比上一版更慢
1. **问题 11**：`EARLY_JS`/`ZERO_WAIT_JS` 没在页面加载时注入，Ready Go 的
   `3000 + 500 + 1000 + 1000` 完整跑完，**每局白等 3~5 秒**。这是最大的单项延迟。
2. **问题 13（`:924-935`）**：match 响应在交付 WebView 之前被整体 Base64 落盘并 `flush()`，
   开局握手被推后 10~80ms；`REQ_JS` 每个请求打一行、pk 请求打全量头与 body，同样落盘 `flush()`。
3. **问题 12（`:312`）**：`installHook` 不幂等，`attach` 被 onCreate/onResume/onLoadSuccess 调多次，
   注入循环与 `REQ_JS` 注入叠加 2~3 倍，渲染进程持续被 2~3KB 的 `evaluateJavascript` 打断。
4. **问题 9（`:1311`）**：`submit()` 里的 `Thread.sleep(3000)` 目前虽在主路径外，
   但只要有人把"直接交卷"接回来，整局立刻 +3 秒。
5. 设置项误导：`PkSettings.java:11` 的 `DEF_ROUND_TIME=2` 被换算成 `perQ = 2000/q`（`:1167`），
   再 `-50` 得到 `__pkDelay`（`:1168`）。开到"慢速手写"时 `__pkFast=0`，
   每题回调延迟 `min(perQ-50,60)+random(0..12)`，20 题额外 +1.2~1.4 秒 ——
   用户以为在调"真实度"，实际是把 2 秒目标直接顶穿。

---

## 一句话结论

这套实现的核心机制（`MathExerciseWebView.recognize` 覆写 + `expectedResult[0]` 回传）在 H5 上是**成立**的，
真正把它拖垮的是**注入存活期**（问题 11：循环第一帧自杀）和**主循环预算/去重**（问题 2、3、4），
再叠加**判错不切题**（问题 5）构成"只答一题就停"的完整闭环。
修这四条（改 `inject` 循环常驻、`onCaptured` 按 `pkIdStr` 去重、预算改按 `__pkSeen` 计、
`__pkSeen` 追平前不落第二笔），比继续调笔迹形状收益大一个数量级。
