## 问题 1 —— 预算按「尝试次数」而不是「成功题数」扣，空转会瞬间烧光并永久停摆
- 级别：致命
- 位置：port/src/com/fenbi/android/leo/pk/PkHelper.java:526（循环定义）、:535（结束判定）、:544（n+=1）、:546（__pkDraw+=1）、:1181（启动）
- 问题：结束条件用的是 `__pkDraw`，而 `__pkDraw` 在**每次派发前**无条件 +1（:546），与「是否拿到答案/是否判题成功」无关。`__pkCurAns` 还没到时 `ans=''`，照样 `__pkDraw+=1` 并调 write；write 内部 `pts<2` 直接 finish，等于空跑。轮询间隔 8ms，`times=q+12`，答案晚到 300ms 就会在 32 次空转（约 256ms）内把预算耗尽，:535 执行 `clearInterval` 且把 `__pkTimer` 置 null，之后没有任何自恢复。
- 后果：冷启动/网络慢时第一题还没识别到，循环就自杀了，整局只画一两笔；`autoSubmitted` 已是 true，`onCaptured` 不会再触发，只能用户手动再点按钮（而按钮此时显示「自动中」）。
- 修复：把计数改成只在 write 真正成功（done 且 pad 存在、pts≥2、`__pkSeen` 增长）时 +1，并给 clearInterval 后留一条 `nst` 自检重启路径。

## 问题 2 —— 预算耗尽/异常后无自动重启，`__pkBusy` 可能永久为 1
- 级别：高
- 位置：PkHelper.java:541（`if (__pkBusy) return`）、该回调无 try、:549-552（busy=1 后调 write）、:1116（disableAuto 把 busy 置 1）
- 问题：interval 回调整体没有 try/catch。`write()` 里 `attempt()` 的第一句 `padCanvas()`（:505）在 `try` 之外，一旦 `querySelectorAll`/`getBoundingClientRect` 抛错，异常穿出 setInterval 回调，`__pkBusy` 永远停在 1，:541 之后每次轮询都直接 return，循环变成死循环空转且永不结束。异常分支只在 `try` 内 `finish()`，覆盖不到 padCanvas 和 `window.__pkPad` 取值。
- 后果：连打多局时偶发一次 DOM 异常，整局静默不动，不报错也不重启（用户看到「已开启」但一笔不画）。
- 修复：interval 回调整体包 try/finally，finally 里 `__pkBusy=0`；write 入口对 padCanvas 也包 try。

## 问题 3 —— AUTO_ANSWER_JS 全工程只注入一次，整页刷新后永久丢失且被 `autoSubmitted` 锁死
- 级别：致命
- 位置：PkHelper.java:1177（唯一注入点）、:1131（`onCaptured` 的前置 return）、:799-840（startLoops 只补 ZERO_WAIT/EARLY/HOOK）、:574（HOOK_JS 里 `location.reload()`）
- 问题：`startLoops` 的 4 分钟看门狗每 600ms 补注入的只有 `ZERO_WAIT_JS+EARLY_JS` 和 `HOOK_JS`，**AUTO_ANSWER_JS 不在补注入列表**。它只在 `startFastWrite`（:1177）里执行一次，而 `startFastWrite` 只由 `onCaptured` 触发，`onCaptured` 开头 `state != ST_ARMED || autoSubmitted` 就直接 return，`autoSubmitted` 只有新对局/用户重新点按钮才清零。更讽刺的是 `__pkRetryMatch` 匹配失败时会自己 `location.reload()`，等于代码主动制造「丢失」。
- 后果：8 人局二次加载、匹配失败重载、或 H5 自身跳转后：`window.MathExerciseWebView` 的 recognize 劫持、`__pkCurAns/__pkSeen/__pkTimer`、`__pkPadHooked` 全部消失，识别桥回到官方实现，自动答题彻底失效且不会自愈。
- 修复：把 AUTO_ANSWER_JS 也放进 startLoops 的补注入（保留 `__pkAuto` 门闩），并在 `__pkAuto` 重建后自动 `__pkAutoStart`。

## 问题 4 —— 抓 SignaturePad 的 hook 恒不成立（this 是内部 EventTarget 代理），快速通道永远走不到
- 级别：致命
- 位置：PkHelper.java:382-386 与 626-628（两处 `dispatchEvent` hook）；h5/js/useRecognizeBoard-legacy.CcFtZgX1.js:63390（`class U{this._et=new EventTarget}`）、:63419（`dispatchEvent(e){return this._et.dispatchEvent(e)}`）、:66789（`_strokeUpdate`）
- 问题：该库的 `I extends U`，`U.dispatchEvent` 并不在实例上派发，而是转手给内部成员 `this._et`（一个裸 `new EventTarget`）。因此 `_strokeBegin` 里 `this.dispatchEvent(new CustomEvent('beginStroke'))` 走到原生 `EventTarget.prototype.dispatchEvent` 时，`this === this._et`，`_et` 上没有 `_strokeUpdate`，hook 条件 `typeof this._strokeUpdate === 'function'` **恒为 false**，`window.__pkPad` 永远是 undefined。另外我们派发的 touchstart 是在 canvas 上，`this` 是 canvas，也没有 `_strokeUpdate`。
- 后果：`unlockPad` 全部空转，`__pkOpen` 永不置位 → 每次都进 `!open` 的慢分支（:513 `pts.slice(0,9)`），8ms 节流 + `minDistance:5`（h5:62433/62457）原样生效：9 个点里被 5px 过滤掉大半，画出来是 2~3 段的折线甚至一个点——既慢又是最典型的机器笔迹特征，注释里「已解除节流」全部不成立。
- 修复：改在 `_strokeBegin/_strokeUpdate` 首次被调用的位置抓实例（如 hook `U.prototype.dispatchEvent` 用 `this._et` 反查，或 hook `I.prototype._strokeBegin` 取 `this`），抓到后再改 `_strokeMoveUpdate/minDistance`。

## 问题 5 —— 拿不到答案时回退成 `['1']`，而 H5 的 FAULT 分支根本不切题，等于判错即死锁
- 级别：致命
- 位置：PkHelper.java:391-393（`ans = __pkLastAns || ['1']`）；h5/js/Oral-legacy.CgiImNUM.js:99162-99380（`answerPaperResult` 监听）；h5/js/item-oral-legacy.DTvRVAoV.js:243936（`pt` 函数）
- 问题：Oral-legacy 里这段是
  `if(a.answerPaperResult.pathPoints){ ... CORRECT ? setTimeout(()=>{clear(); 最后一题?emit('finishExercise'):emit('canSlideToNextQuestion')},200) : FAULT && setTimeout(()=>{I.value=!1},600) }`
  —— **只有 CORRECT 才 emit 切题**，FAULT 分支 600ms 后只是把回显关掉，题目原地不动（item-oral 版同样只有 `setTimeout(()=>{ze.pop()},600)`，不做 `dt(e)` 切题）。更前面还有 `if(pathPoints)` 门禁：笔迹没被识别出 path 时连判都不判。
- 后果：回退答案一旦错（或笔迹被判成空/无效），H5 不前进，我们的循环在**同一题**上反复画、反复 recognize，直到 `__pkDraw` 预算耗光并永久停表（见问题 1）。表现为「答两三题后卡死」，且每题重复同一笔迹，风控上极其显眼。
- 修复：兜底不要瞎写 `'1'`；拿不到 expectedResult 时先 `return true` 不回调、等下一题，或在同一题上换成真正的近似答案（如从 examVO 里取），且识别失败超过 N 次就主动走 `finishExercise` 而不是空转。

## 问题 6 —— 每笔 9 点 × 9.5ms 的慢通道 + 2.5 秒后自动切成鼠标模式，整局必然超 2 秒且中途彻底失效
- 级别：高
- 位置：PkHelper.java:522（`!open` 分支 `nst(step, 9.5)`）、:513（`pts.slice(0,9)`）、:541-543（`__pkSeen===0` 超过 2500ms 翻转 `__pkMode`）、:1143（`__pkFast` 条件）
- 问题：① 快速通道的触发条件只有 `window.__pkFast`（:1143，等于「关闭人类化笔迹」），它只把 **recognize 回调延迟**置 0，跟笔迹派发速度无关；派发节奏取决于 `open`，而 `open` 因问题 4 恒为 false，所以永远走 `nst(step, 9.5)`：8 个 move 约 76ms + 3ms finish + 8ms 轮询 ≈ 90ms/题，20 题 ≥1.8s，再加上每题的 recognize 过桥往返（JS→native→JS）与 H5 渲染，实测必定 3s 以上。② 该库 `forceUseTouch:!0`（h5:98015），只监听 touch；而 :541 的看门狗在 `__pkSeen===0` 持续 2.5s 时把 `__pkMode` 翻成 0=鼠标，此后所有 `mousedown/mousemove` 全被忽略，等于自己把笔关掉。③ `padCanvas` 只按尺寸挑 canvas，切题瞬间旧 canvas 还没卸载时会画在旧板上。
- 后果：20 题 2 秒的目标达不到（约 2~4s），且在首题稍慢/被判空时 2.5s 后自动切鼠标模式，整局再也画不上，只能重进。
- 修复：删掉 mode 自动翻转（固定 touch，或按 `forceUseTouch` 探测）；抓不到 pad 时不要靠 9.5ms 硬凑，直接用 pointer 事件一次性注入完整 `_data`，并按题号/绑定对象校验 canvas。

结论：不可用
