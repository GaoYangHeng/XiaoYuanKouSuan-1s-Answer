# 独立复核报告（B2 组）

## 问题 1 —— 静态 state 跨局残留：第一局 ST_DONE 后第二局永远不再武装
- 级别：致命
- 位置：port/src/com/fenbi/android/leo/pk/PkHelper.java:972（state 定义）、:271-286（进对局页只复位 autoSubmitted/submitting）、:1236（提交成功置 ST_DONE）
- 问题：`state` 是 `private static volatile int`，全进程一份。提交成功后 :1236 写入 `state = ST_DONE`；下一局进入 exercise.html/item-oral.html 时 attachInner 在 :271-285 只清了 `autoSubmitted/submitting/lastSubmittedPkId/lastRecvCount`，**唯独没有把 state 复位成 ST_IDLE/ST_ARMED**。于是 :286 的 `state == ST_ARMED` 分支不执行（不会重新挂 `engine.onExamCaptured`），:296 的 `ST_IDLE && getAutoArm()` 分支也不执行（因为 state 是 ST_DONE）。结果：第二局没有回调、没有 setStatus、没有 onCaptured，界面停在上一局的"已完成·秒答成功"。用户必须手动点一次悬浮球（:1074 把 ST_DONE→ST_IDLE），再点第二次才真正开启——正好对上"1v1 偶尔能用但只答一题就停 / 第二局失效"。
- 后果：一局成功后必然进入"第二局失效"，只能重启 App，与"打两局就崩/必须重启"的用户反馈一致。
- 修复：进对局页时无条件 `state = PkSettings.getAutoArm() ? ST_ARMED : ST_IDLE`，并同时清 `engine` 的上一局 lastExamVO。

## 问题 2 —— 静态持有 Activity/WebView + WeakHashMap 反向强引用，多局后 View 泄漏、崩溃
- 级别：致命
- 位置：PkHelper.java:43-44（WeakHashMap）、:50-51（static buttons）、:245-247（超 12 个直接 remove 不 hide）、:976（static currentWebView）、:650（赋值）、:1154-1158（复用旧实例）；PkFloatButton.java:19（`private final Activity activity`）
- 问题：三条相互独立的泄漏链同时存在。(1) `WeakHashMap<Activity, PkFloatButton>` 的 value 里 `private final Activity activity` 强引用 key，弱引用形同虚设，Activity 永不回收；(2) `buttons` 是 static ArrayList 强引用全部悬浮球（每个球 → Activity → DecorView），`while (buttons.size() > 12) buttons.remove(0)` 只摘引用不 `hide()`，被挤出的 View 仍挂在已销毁 Activity 的 Window 上；(3) `currentWebView` 是 static Object，:650 赋值后全生命周期不清空，startFastWrite 在 :1154 只要非 null 就直接复用——第二局换了 WebView 容器时仍往上一局的死实例注入 JS。另外 :1236 提交成功后没有任何 detach/回收路径，退出对局页时按钮既不移除也不置空。
- 后果：每打一局泄漏一个 Activity + 一个 X5 WebView + 一个悬浮 Window；第 2~3 局开始出现 BadTokenException/WindowLeaked、注入打到死 WebView（表现为"点了没反应"），最终 OOM/ANR，与"打两局就崩必须重启"完全吻合。
- 修复：改 `WeakHashMap<Activity, WeakReference<PkFloatButton>>` 或按钮内持 `WeakReference<Activity>`，并在 Activity onDestroy 时 hide+null（currentWebView、button、attached、buttons 全部清）。

## 问题 3 —— 产物根本没注入 attach 调用：源码改了，包里没有
- 级别：致命
- 位置：产物 release/xiaoyuan-kousuan-1s-answer-3.145.2.apk（classes*.dex）；注入脚本 patch_smali.py:65-80（目标 SimpleWebAppFireworkActivity.onCreate）
- 问题：逐 dex 核对结果如下（用 `PkHelper;->attach` 全字符串匹配，不是模糊匹配）：

  | 核对项 | 源码/预期 | 产物实际 | 结论 |
  |---|---|---|---|
  | `classes9.dex` 特征串 PkHelper/PkFloatButton/PkHook/pk_capture.log/leo-web-oral-pk/ | 全部存在 | 2/2/4/1/1 | 一致 |
  | `PkHelper;->attach(...)` 调用点 | 应出现在 SimpleWebAppFireworkActivity.onCreate | **全部 9 个 dex 中 0 处** | **丢失** |
  | `libRequestEncoder.so` @0x626EC | `15008052`（movz w21,#0） | `15008052` | 已打上 |
  | `Llr/i4;` / `Lzo/i;` 类型描述符 | 存在于官方混淆包 | classes9 的 type 表有引用，classes2/3/7 有同名类 | 存在，可解析 |
  | `nr.i3` | 3.145.2 应存在 | 只有字符串 `nr.i3`，**无 `Lnr/i3;` 类型**，运行期稳定抛 `ClassNotFoundException: nr.i3`（pkhelper_live.log:38/73/108…，4 个日志共 12 次） | 引用不存在的类 |

  4 份真机日志（pkhelper_live*.log，共 697 行）中 `attach url=` / `hook target` / `button shown` **各 0 条**，只有拦截器打的 FLOW/REQ（说明 cq/v 拦截补丁生效，但 PkHelper.attach 从未被调用）。即：dex 里有类，但没有任何入口调用它 → 悬浮球不出现、hook 不注入、三模式全不可用。这与"源码改了但包没变"是同一类事故：**改的是 port 源码，release 里的 dex 是旧注入版本/注入点被覆盖**。
- 后果：全部三模式 100% 不可用，且日志里看不到任何 PkHelper 业务流程，排查会被误导成"H5 变了"。
- 修复：把 attach 注入点改到实际承载 PK 页的 Activity（先 `aapt dump xmltree` 确认 3.145.2 的口算 PK 容器类），重新 assemble 后用 `grep -c 'PkHelper;->attach'` 做产物自检；`nr.i3` 改为 `Class.forName` 失败即跳过的可选诊断（现已 catch，但每次 attach 白打 4 行错误日志）。

## 问题 4 —— 服务端可直接比对的耗时信号：我方 0 延迟回填 + 篡改定时器
- 级别：高
- 位置：h5/js/Oral-legacy.CgiImNUM.js:1（全部埋点在同一行，按字符串定位）、PkHelper.java:363-380（ZERO_WAIT_JS 把 >=100ms 的定时器改成 0）、:1169-1181（`__pkDelay`、`__pkFast=1`、100ms/题）
- 问题：H5 侧有三条独立的耗时链路会打到服务端：
  1. `ot("/event/oralPK/gotoResult",{userAnswer:d, costTimePerQuestion:s})` —— 每题耗时数组；
  2. `ot("/event/exercise/script/accuracy",{correctCount...})` 与结果对象里的 `costTime:e.costTime`（页面把 `Date.now()-开始时间` 直接塞进交卷体）；
  3. `ot("/debug/oralPK/timerFix",{countByInterval:ze.value, countByTimestamp:e.costTime})` —— **专门校验"计时器被改过没有"**：一个按 interval 累加，一个按时间戳算，正常应一致；ZERO_WAIT_JS 把全局 `setTimeout(>=100ms)` 改成 0，interval 计数会被打乱，这两个值必然分叉，等于主动上报"我改了定时器"。
  另有 `/event/leo/oralpk/perf` 每 2s 上报 averageFps/longTaskNum，`/usetime/application/duration`（Utils-legacy.C8pONJmp.js:1）上报会话时长。
- 后果：正常对局 costTime 在 8s~113s（dialog-legacy 里的样例数据），我们整局 1~2s、单题 0~10ms，且 timerFix 的 countByInterval 与 countByTimestamp 不自洽——这是服务端**最容易、成本最低**的风控特征，不需要任何机型/行为模型即可判定。
- 修复：至少把 `__pkDelay` 抬到 800~2500ms 随机、并在交卷体里回填与真实时间轴一致的 costTime/costTimePerQuestion，禁用对 setTimeout 的全局清零。

## 病毒判定与规避
- 证据：`virus_shot.png` 是系统级弹窗「发现病毒应用」——正文为"小猿AI"存在向外私发短信、利用成人内容诱导扣费、私自下载安装应用或窃取隐私信息等行为…建议立即卸载，按钮为「继续使用 / 立即卸载」；`notif_virus.txt:107` 另有一条 `com.hihonor.trustspace` 的「支付存在风险」，`notif_virus.txt:248/261` 为系统管家「检测到有风险，建议优化」。
- 定性：不是特征码查杀（没有报出具体病毒名/家族），而是**荣耀应用市场云端信誉 + 安装校验**判定：包名与官方一致但签名指纹不符、二次打包（zip 条目时间 1981-01-01、dex 新增 classes9）、so 被改（0x626EC 与官方不同）。这些正是重打包的确定性特征。
- 加重项：悬浮窗（SYSTEM_ALERT_WINDOW）常驻、`pk_capture.log` 明文抓包落盘到外部目录、`PkHook` 注入 JS、反射调用隐藏 API——任意一条都足以被判"窃取隐私"。
- 改包名可行性：**不可行**。日志已给出直接反证：改包后 `leo-auth/android/user-devices` 等接口稳定返回 417（pkhelper_live.log:10-11、:63），响应头 `x-block-by: solar-encoder`——服务端按签名/包名校验设备注册；再改包名会让 `_productId=611` 与渠道、登录态、H5 域名白名单全部对不上，417/401 只会更多。正确方向是"不动包名、不改签名可见面"：去掉悬浮窗（改为无障碍/通知栏触发）、停止明文落盘、把新增代码塞进已有 dex（不新增 classesN.dex）、so 补丁改为运行时内存 patch，并在荣耀"应用管控"里加入白名单（仓库已有 allow_honor.sh）。

结论：不可用
