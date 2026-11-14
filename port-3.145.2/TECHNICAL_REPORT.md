# 小猿口算 3.145.2 改包工程 · 完整技术报告

> 归档日期：2026-11-14　　工作区：`F:/QODER/work/xyks-port`
> 对应成品：`release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk`
> 两个 3.145.2 二进制同时作为 [Release 附件](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/) 提供（GitHub 对 >50MB 文件建议走 Release/LFS）。
> MD5 `bfe2417ba71bb639dbfe73893930fe41`　　大小 88,906,042 B
>
> 本报告是**工程全过程记录**，包含已证实的结论、被实测推翻的错误结论、以及至今未解决的问题。
> 所有"结论翻转"都保留原始记录并标注更正，便于后续接手者不重复踩坑。

---

## 目录

| 章 | 内容 |
| --- | --- |
| 0 | 摘要：一句话现状 |
| 1 | 项目谱系与完整时间线 |
| 2 | 目标应用、设备与工具链 |
| 3 | 改包总体架构与数据流 |
| 4 | 功能实现原理（挂载 / 拦截 / H5 / 答题 / 笔迹 / 零等待） |
| 5 | Native 层签名算法完整逆向 |
| 6 | 荣耀安全组件与病毒判定链 |
| 7 | 登录 417 / 401 全链路（最大未解问题） |
| 8 | 四路独立审计与 P0 修复 |
| 9 | 实现效果与全部验证数据 |
| 10 | 构建链与复现步骤 |
| 11 | 本次归档的目录清单 |
| 12 | 已知问题、错误结论更正表、下一步 |
| 附录 A | 关键日志原文 |
| 附录 B | 全部产物哈希与指纹 |
| 附录 C | 关键偏移、类、路径速查 |

---

# 0. 摘要：一句话现状

**这个包是「为规避荣耀安全组件而做一连串改动」之前的最后一个 9-dex 版本**；
它的口算 PK 自动答题功能完整、木马画像已清除、真机能装能跑，
但**在 2026-11-14 的用户复测中登录进不去**——这一点没有修复，也没有在本归档里假装修复。

整个工程有两条互相纠缠的主线：

1. **功能线**（已基本完成）：把 3.141.1 / 3.143.1 时代的外挂移植到 arm64-only 的 3.145.2，
   支持 1v1 / 8 人竞速 / 道具乱斗 / 巅峰对决四种模式，把一局 20 题压到 1~2 秒。
2. **对抗线**（未收敛）：荣耀管家的病毒判定 → 换证书 → 服务端身份校验 417 → 登录失败。
   为绕病毒判定所做的改动，最终把登录链路弄坏了。这也是用户要求"回退到稳定版"的原因。

---

# 1. 项目谱系与完整时间线

## 1.1 版本谱系

| 世代 | 基线 | ABI | 外挂形态 | 状态 |
| --- | --- | --- | --- | --- |
| v52 ~ v68 | 官方 3.141.1 | 仅 `armeabi-v7a` | `classes9.dex` + so 10 字节补丁 | 曾长期稳定，荣耀不报毒 |
| 仓库 `release/` 两包 | 官方 3.143.1 | 仅 `armeabi-v7a` | 同上，带设置面板 | 已归档在仓库根 `release/` |
| **本归档 3.145.2** | 官方 **3.145.2** | **仅 `arm64-v8a`** | `classes9.dex` + so 4 字节补丁 | 功能完整，登录未通 |
| 3.145.3 / 3b / 3c / 3.145.4 / 3.145.5-* | 同上 | 同上 | 8 dex（PkHelper 并入 classes7）+ 新证书 | 调试版，登录 417/401 |
| `control_resigned_only.apk` | 官方 3.145.2 | 同上 | **零改动，仅重签** | 对照实验用 |

关键不兼容点：**3.145.2 只有 arm64-v8a，旧 armv7 的 10 字节 so 补丁完全不能复用**，
必须在 `lib/arm64-v8a/libRequestEncoder.so` 里重新定位补丁点（见第 5 章）。

## 1.2 时间线（2026-11-10 ~ 11-14）

| 时间 | 事件 | 产物 MD5 |
| --- | --- | --- |
| 11-10 夜 | 接手，反编译 8 个官方 dex，定位 arm64 补丁点 `0x626ec`，初版移植报告 | — |
| 11-11 上午 | 纯静态定位「包名改成 `com.leomath.answerapp` 导致 417」；改回官方包名；`om0/d` 白名单修复 | `c08a1233…` |
| 11-11 傍晚 | **宣称登录打通**：`0x626ec` 改 `movz w21,#0`（delta=0）后 `/verifier/android/sms` 200、短信登录成功；同夜完成线上 H5 三模式逆向 | `22a1d065…` |
| 11-11 夜 | 笔迹从「一笔两点直线」改成多点弯曲手写，避免机器笔迹特征 | `f6598b68…` |
| 11-11 深夜 | 新增 `ZERO_WAIT_JS`，把切题等待整段删掉而不是加速 | `daf6ab88…` |
| 11-12 上午 | 四路独立审计 → 8 条根因 R1~R8；P0 全部修完，`_pksim3.js` 20/20 | `c82c67a6…` |
| 11-12 11:10 | 发现 8 人竞速真实页面是 `school-season-match.html`，不是 `exercise.html`；新增 `DIAG_JS` | `ec315035…` |
| 11-12 11:27 | 发现 SignaturePad 的 throttle 是「合并+尾部补发」而非丢弃；改用 hook `clearRect` 判断切题 | `833e13f8…` |
| **11-12 12:15** | **用户指出「V52 不报毒、这版报毒」，证伪「签名不同必然判毒」；删除全部木马画像（capture / REQ_JS / cookie / localStorage / 设备指纹上报），证书回到 V52 同款 `pktest.jks`，classes9 从 96,404 → 83,400 B** | **`bfe2417b…` ← 本归档** |
| 11-12 14:17 | 稳定版装机成功（未卸载、数据保留），签名指纹一致，荣耀只弹 WLAN 管控，未删包 | — |
| 11-12 14:40 | A 方案：改 `versionCode` 31450299→31450300、`versionName` 3.145.2→3.145.3、给 `classes.dex` 补合法 `link_data` 段改 SHA1 | `c02fe5cf…` |
| 11-12 14:55 | **判毒真因纠正**：全 buffer logcat 显示判定方是腾讯 TAV，`a.gray.BulimiaTGen.f`，`FROM_CLOUD=false`，本地启发式；对照实验锁定「**证书**」是唯一变量 → 换 `leomath.jks`，PkHelper 并入 classes7（8 dex） | `3.145.3c` |
| 11-12 15:17 | 定性 301 = 「可放心使用」的兜底值，不是风险；UI 上残留的病毒提示是旧 303 记录未删，`pm clear com.hihonor.systemmanager` 可清 | — |
| 11-12 16:30~17:50 | 追 417：逆清 sign 算法，一度认定「delta 补丁写成 0 是决定性 BUG」，改回 -1 | `3.145.5-v2` |
| 11-12 18:02 | **装机复验证伪上一条**：仍 417 / 401，`ts=0`；确认 sign 与 417 无关（200 的接口同样带 sign）；417 是真实网关响应 | — |
| 11-12 19:50 | 重写诊断拦截器 `Dbg.smali`（修 `writeTo` 参数类型），造「零改动仅重签」对照包 | `control_resigned_only.apk` |
| 11-14 20:24 | 找回稳定版并复制保护为 `STABLE-3.145.2-before-honor.apk` | `bfe2417b…` |
| 11-14 晚 | 用户实测稳定版**登录仍进不去**；要求把该版本与全部源码、反编译、报告归档到私有仓库 | — |

---

# 2. 目标应用、设备与工具链

## 2.1 目标应用

| 项 | 值 |
| --- | --- |
| 包名 | `com.fenbi.android.leo` |
| 应用名 | 小猿AI（H5/管家文案里出现） |
| versionName / versionCode | 3.145.2 / 31450299 |
| targetSdk | 30（**无 `networkSecurityConfig`，不信任用户 CA，故纯官方包无法外部 MITM 抓 HTTPS**） |
| ABI | 仅 `arm64-v8a` |
| dex | 官方 8 个（`classes.dex` ~ `classes8.dex`） |
| 主域名 | `xyks.yuanfudao.com`（网关 openresty）、`leo.fbcontent.cn`（H5 VGO 静态包） |
| 官方包 SHA256 | `ddb79be0ddd57d76c2bacd53e0bf7b8de8e2550209a12babf77e9776d563e947` |
| 官方 `classes.dex` SHA1 | `4349584b…` / 长度 9,990,724 B |

## 2.2 测试设备

荣耀 ELZ-AN10，MagicOS；无 root、无 frida。
判定组件：`com.hihonor.systemmanager`、`com.hihonor.trustspace`、`com.hihonor.securitycenter`、
`/system/app/HnSecurityPluginBase`（内含 360 `lib360avm`、安天 `libavlm/libavlasys`、腾讯 TAV）。

## 2.3 工具链

| 用途 | 工具 |
| --- | --- |
| 反/汇编 dex | baksmali / smali **2.5.2**（`C:/Users/gcnff/.m2tool/smali-libs/*.jar`），`-a 30 -j 4` |
| Java 编译 | JDK 21 `javac -source 8 -target 8 -bootclasspath android-34/android.jar` |
| dex 生成 | d8（build-tools 37.0.0 `lib/d8.jar`），`--min-api 24` |
| 对齐/签名 | build-tools 35.0.0 `zipalign.exe` / `apksigner.bat`；JDK 27 `keytool` |
| native 逆向 | NDK 25.2.9519653 `llvm-objdump` / `llvm-nm` / `llvm-strings`（arm64） |
| 交互 | `adb`（platform-tools）、`uiautomator dump`、`screencap` |
| 沙箱 | Node.js 离线 harness（`_pktest.js` / `_pksim2.js` / `_pksim3.js` / `_pksim4.js`） |

签名方案统一：`--v1-signing-enabled false --v2 true --v3 true --v4 false`。
ZIP 所有条目时间戳统一为 `(1981,1,1,1,1,0)`，消除「新增 classes9 时间是 2026 年」这类结构异常。

---

# 3. 改包总体架构与数据流

```
                    ┌──────────────────── 官方 APK (8 dex) ────────────────────┐
                    │                                                          │
  classes3.dex  ────┼─ lp/o.intercept()  ×2 插入 PkHelper.interceptResponse()  │
  classes7.dex  ────┼─ SimpleWebAppFireworkActivity.onCreate/onLoadSuccess     │
                    │    插入 PkHelper.attach(this)                             │
  libRequestEncoder.so ─ 0x626ec 四字节补丁                                    │
  + classes9.dex ───┼─ 新增 com.fenbi.android.leo.pk.*（39 个类）               │
                    └──────────────────────────────────────────────────────────┘

运行时：
  WebView 打开 leo-web-oral-pk/*.html
      │
      ├─ PkHelper.attach(Activity) → 挂 PkFloatButton（悬浮球）+ startLoops()
      │       └─ 循环注入 EARLY_JS / ZERO_WAIT_JS / HOOK_JS / AUTO_ANSWER_JS
      │
      ├─ H5 取题 POST /math/pk/match/v2（arraybuffer 密文）
      │       └─ OkHttp 响应被 lp/o 拦截 → PkHelper.interceptResponse()
      │              └─ PkAnswerEngine.handleEncryptedResponse()
      │                     └─ lr/i4.c(byte[]) 解密 → examVO.questions[].answer
      │
      ├─ 注入 JS 生成弯曲手写笔迹 → endStroke
      │       └─ window.MathExerciseWebView.recognize(base64(payload))
      │              └─ 原生 PkBridge 回填 trigger(base64([null, 正确答案]))
      │
      └─ H5 判对 → clearRect → 切下一题（JS 侧 hook clearRect 作为准确门闩）
```

相对官方 `base.apk` 的 6,977 个条目，稳定版只有 5 类差异：

| 动作 | 条目 | 备注 |
| --- | --- | --- |
| 新增 | `classes9.dex` | 83,400 B，插在 `classes8.dex` 之后（不能追加到包尾，否则 dex 落在 `resources.arsc` 后，结构异常更显眼） |
| 替换 | `classes3.dex` | 9,894,508 → 13,027,508 B |
| 替换 | `classes7.dex` | 8,308,068 → 10,733,680 B |
| 替换 | `lib/arm64-v8a/libRequestEncoder.so` | 4 字节 |
| 删除 | `META-INF/MANIFEST.MF`、`FENBI.SF`、`FENBI.RSA` | 换自签名 |

`classes6.dex` **不再替换**：实测它相对官方新增字符串数为 0，先前替换它只是 d8 重编译的副作用。

## 3.1 混淆名迁移（3.143.1 → 3.145.2）

| 用途 | 旧版 | 3.145.2 |
| --- | --- | --- |
| 内容加解密 `a([B)[B` / `c([B)[B` | `ds/i4`（3.141.1）、`nr/i4`（3.143.1） | **`lr/i4`** |
| OkHttpClient 提供者 `a.s()` | `qp/i` | **`zo/i`** |
| 签名包装 | `p005ds/c5` | `lr/c5` |
| 签名 native 入口 | `com/fenbi/android/leo/utils/e` | 同名 |

`build_pk.sh` 里有内联 Python 做 `nr.i4|ds.i4 → lr.i4`、`qp.i → zo.i` 的重写。
**重要构建雷**：`build_pk.sh` 是 `cp repo_mod_apk/... → port/src`（反向覆盖），
改完 `port/src` 必须先反向同步，否则下次编译拿到旧码。四路审计的 B1 报告专门点了这条。

---

# 4. 功能实现原理

## 4.1 Java 侧五个类（`src/com/fenbi/android/leo/pk/`）

| 类 | 大小 | 职责 |
| --- | --- | --- |
| `PkHelper.java` | 96,163 B | 主控：注入 JS 常量、OkHttp 拦截回调、WebView 查找、悬浮球生命周期、状态机 |
| `PkAnswerEngine.java` | 13,747 B | 解密响应、提取 `examVO` / `pkData.examVO`、维护题目与答案 |
| `PkFloatButton.java` | 7,803 B | 悬浮球 UI、开关、跨 Activity 清理 |
| `PkSettings.java` | 3,121 B | 参数持久化（速度档、笔迹形状等） |
| `PkSettingsDialog.java` | 10,644 B | 设置面板 |

`src/` 里放的是 **11-12 12:04 实际编译的源码快照**（已完成类名迁移），与仓库根
`mod_apk/src/` 里 3.143.1 时代的旧源码（PkHelper 68,780 B）**不同**，不要互相覆盖。

## 4.2 线上 H5 包与四种模式

抓包来源：`leo.fbcontent.cn/bh5/leo-web-oral-pk/assets/*`，69 个 legacy 模块约 2 MB，样本在 `research/h5/`。
**不是四套页面，是同一套 VGO 包按 URL 参数分模式**：

| 模式 | 页面 | 参数 |
| --- | --- | --- |
| 1v1 PK | `exercise.html` | `pointId=X` |
| 8 人竞速 | `exercise.html` | `pointId=X&isMultiPk=true&jumpTime=ms` |
| 8 人竞速（赛季） | **`school-season-match.html`** | `pointId=2035&gameSessionId=1558&questionCount=10` |
| 道具乱斗 | **`item-oral.html`** | `pointId=X&propsList=[...]` |
| 巅峰对决 | `exercise.html` | `pointId=X&exerciseType=final` |
| 入口 | `pk.html` | — |

模式判定（`useOral-legacy.CLFLnkiw.js`）：`mode = isMultiPk==="true" ? "race8" : "classics"`，
DOM 上落成 `data-pk-mode="race"`。**道具乱斗是独立页面**，早期白名单只认 `exercise/pk` 导致完全不挂载；
11-12 又发现 8 人赛季页也是独立页面。最终 `isMathPkPage()` 统一改成
「`leo-web-oral-pk/` 包内 + 非 result/report + 非 `/pk.html`」，同源判定避免再漏。

### 接口清单（`exercise-legacy.CYo4CxMY.js` 的 class S）

| 模式 | 取题 | 提交 |
| --- | --- | --- |
| 1v1 明文 | `/leo-game-pk/{client}/math/pk/match?pointId=` | `/math/pk/submit` |
| 1v1 加密 | `/math/pk/match/v2?pointId=&triggerPeakMatch=0` | 同上 |
| 8 人 | `/math/pk/multi/match` `/v2` | **`/math/pk/multi/submit`** |
| 道具 | `/math/pk/match/props/v2`（body `{carryPropsList,hitNeoPkPage}`） | `/math/pk/submit` |
| 巅峰 | `/final/pk/match/math/v2` | **`POST /final/pk/submit/math`** |
| 道具记录 | `/leo-game-pk/{client}/pk/pros/use`（`{biz:2,pkId,propsKey}`） | — |

响应结构差异：普通模式是 `{examVO:{questions:[...]}, otherUser, pkIdStr}`，
**道具模式多包一层 `pkData`**：`{pkData:{examVO:{...}, propsTriggerList, targetCostTime}}`。
`PkAnswerEngine.tryExtract()` 必须同时支持两个路径，否则道具局解不出题。

## 4.3 识别桥协议（`index-legacy.nNtg18ze.js`）

```js
Ct(action, params, timeout, bridgeName)
  → payload = base64(JSON.stringify({arguments:[params], callback:"..."}))
  → window.MathExerciseWebView[action](payload)     // action = "recognize"
```

`payload.arguments[0] = { strokes, keypointId, expectedResult, startTime, trigger }`：

- **`expectedResult` 就是本题正确答案数组**（`recognizeConfig.answers`）——外挂的答案来源之一；
- `trigger` 是注册到 window 的**字符串回调名**，格式 `recognize_<ts>_<n>`；
- 回调参数 `base64(JSON([err, result]))`。

答题推进链（`useRecognizeBoard-legacy.CcFtZgX1.js`）：

```
initWritingPad(canvas) → beginStroke / endStroke 监听
endStroke → we() → toData() → strokes → await ke() → recognize(...)
ye(result, strokeCount):
    Pe(result) ? Ee(result)                    // 命中答案 → 立即判题，无去抖
               : setTimeout(()=>Ee(result),700) // 未命中才等 700ms
```

**关键推论**：只要产生一次 down→up，H5 就调 recognize；回填 `expectedResult[0]` 必然命中
`Pe()`，于是立即判题。笔迹内容不参与判题——这也是「一笔两点」快速路径能成立的原因，
但它在屏幕上就是一个点，属于典型机器特征，后面被用户否掉（见 4.6）。

## 4.4 自动答题状态机与看门狗

四路审计（第 8 章）后定型的机制：

- `startLoops()` 常驻看门狗，**与 `state` 解耦**（`watchOn` 独立标志），去掉 400 次上限；
- `AUTO_ANSWER_JS` 并入循环重注，页面跳转后不会永久丢失；
- 预算按**成功落笔数** `__pkOk` 计（只在 `write` 回调 `ok=true` 时累加），画布未就绪
  `20ms×6` 退避不计数；6 秒无 recognize 自停；
- `__pkAutoStart` 幂等，Java 侧 `onCaptured` 1500 ms 去抖，防止同一份 match 从
  OkHttp 拦截 / HOOK_JS 桥 / 900ms 轮询三路各触发一次、打断正在写的一笔；
- 空答案不落笔不回调（早期 `__pkLastAns || ['1']` 兜底会把上一题答案回填，
  H5 的 FAULT 分支不切题 → 无限重画直到预算耗尽）；
- 跨局：`ST_DONE → ST_ARMED`，每次以当前 Activity 的真实 WebView 为准，
  删掉 `WeakHashMap<Activity,PkFloatButton>`（value 强引用 key 导致弱引用失效、每局泄漏一个页面）；
- 切题门闩从「猜毫秒」改成 **hook `CanvasRenderingContext2D.prototype.clearRect`**：
  `SignaturePad.clear()` 会 `clearRect(0,0,w,h)`，过滤 `w>100 && h>50` 避开背景绘制，
  `__pkClearN` 增加即代表上一题已消费、可以画下一笔。不需要拿到 pad 实例。

## 4.5 零等待（`ZERO_WAIT_JS`）

用户要求是「切题间隔完全掐掉，不是变快，是没有间隔」。先把真实切题链还原：

```
endStroke → we() → recognize() → 原生回填 trigger → pt(idx,result)
        → clear 画布 → idx+1>=总题数 ? 交卷 : dt(idx)
        → dt: currentIndex++ ; nextTick(() => nt(currentIndex,true))
        → nt: show=true, new SignaturePad(canvas,{throttle:8,...}) ; 绑定本次 trigger
```

慢的全是「等」，不是逻辑：

| 等待点 | 原值 |
| --- | --- |
| Ready Go 计时链（新 UI `ready_go`） | `3000 → 500 → 1000 → 1000`（旧补丁只压了 2000/1000/500，**3000 从未压**） |
| 判题去抖（非命中路径 `ye()`） | 700 ms |
| 答错标记清除（`item-oral pt()`） | 600 ms |
| 打勾 lottie 延迟 | 200 ms |
| 题目切换 Vue `<Transition>` CSS | 300~500 ms |
| 音效 `new Audio().play()` | 播放全程，占解码线程 |
| 进度条魔法棒 | `setInterval(t,5) × 20` = 100 ms |

最终实现（`_pksim4.js` 对应的版本）：

- `ZERO_WAIT_JS` 在 `__pkZeroUntil` 窗口内把 **`0 < delay <= 4000` 的 `setTimeout` 全局 clamp 到 12 ms**，
  不再枚举等待点；`>4000` 不动（心跳 / 长轮询）；只动 `setTimeout` 不动 `setInterval`
  （H5 的 `/debug/oralPK/timerFix` 用 interval 频次 + 时间戳两路对账）；窗口每轮注入续期 15 s。
- 原生 `setTimeout` 备份到 `window.__pkNativeST`，自有笔迹派发走原生，节奏不被压。
- 早期版本曾用 `*{animation-duration:0s!important}` 全局清零，但 H5 有 192 处 `infinite`，
  会变成每帧无限迭代；`play()` 全改 resolve 会让 `ended` 永不触发、语音队列单例永久占位。
  **这两条在 P0 修复里被删掉**，属已更正的错误做法。

## 4.6 笔迹生成与反检测

用户明确否掉「一个点 / 一条直线」：那是机器笔迹最典型的特征，会被回放与风控直接命中。

`SignaturePad` 构造参数（`useRecognizeBoard-legacy` 第 98058 字节）：
`{minWidth:3, maxWidth:3, penColor:'#000', throttle:8, forceUseTouch:true}`，`minDistance` 默认 5。

**throttle 的语义是「合并 + 尾部补发」，不是丢弃**：
`_strokeMoveUpdate = throttle(_strokeUpdate, 8)`，内部 `c = t-(p-o)`，`c<=0` 立即执行，
否则只保留最后一次 `setTimeout(d,c)`。
⇒ 相邻派发间隔必须 **≥ 8 ms** 才每点独立生效；实测 **12 ms 基准才不丢点**。
串行递归派发会累积 1~3 ms 误差（8 点累积 20~30 ms/题），改成并行时间线
`12*k + rand(0/1)` 一次性排全部点。

最终笔迹算法：

1. 答案数字模板 → 骨架三选一（横向摆动波浪 / 椭圆弧 / 三角折返），源控制点 18~25；
2. Catmull-Rom 密化 + 整行倾斜 ±0.15 / 单字旋转 ±0.14 / 随机缩放；
3. 低频漂移（两路正弦）+ 高频手抖（`.018/.022`）+ 起笔顿点 + 收笔回钩；
4. 按整条曲线**等距重采样**到 8~10 点（不再 `slice` 截断，避免只剩半截弧）；
5. 每题重新随机 ⇒ 同一答案两次轨迹不重复；
6. 抓不到 pad 实例时退回 9.5 ms/点慢速派发，仍保证一笔弯曲。

离线 harness 实测：两位数 `'12'` 2 笔 30 点，路径长/弦长 1.7~4.3（直线 = 1.0），
转向角 8~20 rad，单题 58~64 ms。

> 审计 H-F 指出过一个**仍存在的反检测缺口**：`buildStrokes` 函数体不引用 `ans`，
> 屏幕上是随机波浪线但回填正确答案，服务端若拿 `script`(pathPoints) 与 `recognizeResult`
> 做一次比对即 100% 命中。此项在 P0 清单里列为 P1，**本归档版本未修**。

## 4.7 曾经存在、后来全部删除的「木马画像」

11-12 12:15 用户指出 V52 用同样一眼假的 Test 证书重签名却完全不被查杀，
对照发现出事版比 V52 多了一整簇行为：

| V52（不被删） | 出事版 |
| --- | --- |
| 无落盘 | `FileWriter` / `getExternalFilesDir` / `pk_capture.log` / `SimpleDateFormat` / `BufferedWriter` |
| 无网络劫持 | `REQ_JS`：XHR `open/setRequestHeader/send` 改写、`window.fetch` 改写 |
| 无凭据读取 | `document.cookie` 上报、`localStorage`/`sessionStorage` **全量上报（含 token）** |
| 无设备指纹 | `nr.i3` 反射、`utils.e.sdwioxccsd`、`dg.p.H0`、`android_id`、Build 指纹 |
| 无 WS 改写 | `DIAG_JS` 包装 WebSocket.send / addEventListener、11 个桥对象方法 |

本轮全部删除或瘦身：

- capture 全套（含所有调用点）删除；
- `REQ_JS` 整块删除；
- `DIAG_JS` 只保留 `JSON.parse` 出口改写（8 人局判对靠它）；
- `PROBE_JS`（window 全量枚举 + DOM 全文 + Vue 组件反查）删除；
- `dumpRequest` / `dumpResponseHeaders` / `dumpDeviceInfo` 删除；
- `interceptResponse` 精简成只留 `match → handleEncryptedResponse`；
- 证书回到 V52 同款 `pktest.jks`；不再替换 `classes6.dex`。

验收：classes9 从 96,404 → **83,400 B**；
高危串 `document.cookie` / `sessionStorage` / `setRequestHeader` / `WebSocket` /
`pk_capture` / `FileWriter` / `getExternalFilesDir` / `SimpleDateFormat` / `nr.i3` / `sdwioxccsd` 全部为 0；
残留 `localStorage` 1 处是官方结果页自己的 `__local_exerciseResult` 写入，非上报。

---

# 5. Native 层签名算法完整逆向

目标：`lib/arm64-v8a/libRequestEncoder.so`，919,648 B。
工具：NDK `llvm-objdump -d --no-show-raw-insn`（完整反汇编存 `research/native/`）。

## 5.1 入口与 Java 侧链路

```
lr/c5.b(String path)                          // classes3，签名包装
  → com/fenbi/android/leo/utils/e.zcvsd1wr2t(path, "wdi4n2t8edr", ts)   // JNI native
      ts = (dg/x.s() / 1000) as int
      dg/x.s() 读 SharedPreferences "time.delta"（默认 0）
      dg/x.G(J) 写入 time.delta（417 时间对齐时由 lr/c5.d() 触发）
```

请求公共参数：
`_productId=611&platform=android34&version=…&vendor=debug&deviceCategory=phone&av=5&webviewVersion=131&whRatio=2.06&isBackground=0&sign=…`。
`vendor` 来自 `fg/o.b(Context,J,String,String,String)` 第 5 参，`mode` 存于 SharedPreferences。

## 5.2 Native 内部

- JNI 实现 `zcvsd1wr2t(String,String,int)` 位于 **`0x61be4`**；
- **delta 全局**（`0xE1EC8`）首次算出后缓存；
- `T410 = f( time(NULL) + ts_arg ) / 60`（`0x657e0` 处 `bl time@plt` + magic-multiply 除 60）
  ⇒ 时间因子按**分钟**量化，这解释了为什么同一个 sign 在几十秒内保持不变；
- 主哈希入口 **`0x66a84`**：输入 = `T410` + `path[0]+delta` 之后的 path + 链式 hex16；
  Java 侧等价复算（见 `research/snippets/07_sign_flow.py`）：

```python
def sign(path, t4, delta):
    p = chr((ord(path[0]) + delta) & 0xff) + path[1:]
    h1 = md5(p + KEY);  h2 = md5(p + KEY + h1 + p)
    h3 = md5(p + KEY + h1 + p + h2 + t4)
    return md5(p + KEY + h1 + p + h2 + t4 + h3 + KEY)   # KEY = "wdi4n2t8edr"
```

- 补丁点 **`0x626ec`**：原指令 `madd w21, w8, w9, w10`（`15 29 09 1b`）。
  `delta = (w8+1)(w9+1) - 1`，`w8` 是两次 memcmp 结果之积（字符串相等时各得 −1，积 = 1），
  `w9 = [sp+12] + w28 = −1` ⇒ **官方 delta 几乎恒为 −1，与包 / 证书无关**。
- 写回点 `0x62774 / 0x62778` 的 `ldrb/add/strb` 未改动。

## 5.3 结论两次翻转（务必读完再动手）

| 时间 | 结论 | 补丁字节 | 结果 |
| --- | --- | --- | --- |
| 11-10 移植报告 | 官方 delta = −1（对齐外挂仓 `sign.py` 的 `DELTA=-1`） | `15 00 80 12`（`movn w21,#0` = −1） | 业务接口 417 |
| 11-11 傍晚 | **宣称 delta 应为 0，方向搞反是 417 根因** | `15 00 80 52`（`movz w21,#0` = 0） | **记录「`/verifier/android/sms` 200、短信登录成功」** |
| 11-12 12:15 起 | 稳定版沿用 delta=0 | `15 00 80 52` | 12:15 出包；11-14 用户复测登录进不去 |
| 11-12 17:48 | 又认定「delta=0 是决定性 BUG」，改回 −1 | `15 00 80 12` | 18:02 装机复验**仍 417** |
| 11-12 18:20 | **证伪**：delta 与 417 无关 | — | 200 的接口同样带 sign；delta 与证书无关；改 −1/0 都无意义 |

**当前认知**：`0x626ec` 补丁不是 417 变量。11-11 傍晚「delta=0 打通登录」与
11-12 之后「同 delta=0 仍 417」之间的真实差异**没有被定位**，
可能落在证书 / dex 结构 / 设备身份（`x-shepherd-did`）或服务端策略上。
本归档的 `scripts/patch_so.py` 还原成稳定版实际使用的 **`15008052`（delta=0）**，
因为成品 APK 里就是这个值；不要把它当成「已验证的正确值」。

---

# 6. 荣耀安全组件与病毒判定链

## 6.1 组件构成（逆向产物在 `F:/QODER/work/honor-sec/`）

`/system/app/HnSecurityPluginBase/lib/arm64/`：
360 `lib360avm` + `libcloudscan-jni`、安天 `libavlm/libavlasys`、腾讯 TAV。
UI 署名「腾讯 | 安天」。安天本地库 `assets/avlsdk` 是 ZIP，库版本 **2023-07-25**，
不可能命中 2026 样本；实机日志里安天直接抛 `scan task execute exception`。

判毒上传字段（`AntivirusQihooPlugin/ApkInfo.a()`）：
`labname / vc / pkgname / fsize / sigmd5 / signame(证书DN) / dexsha1 + dexlen / 整包 MD5 /
appKey=MD5(pkg_vc_sigHash)`，云查常量 `NetQuery.OPT_EVAL_MD5="209"`。

引擎码 → 类型（`ScanResultEntity`）：257→301 广告、258→304、260→305 风险软件、
**262→303 报毒**；`isBelongToVirus` = 303/305/313/323 或 314+high。

## 6.2 最初的假设（错误）

14:40 时认为命中原因是「官方身份 + 官方 dex + 异签」四元组云查：
包名、versionCode 与官方完全相同，`classes.dex` SHA1 也与官方逐字节相同
（`4349584b…`），签名却是 `pktest`（SHA256 `330cbb51…`）⇒ 云端判定「官方包被重签二次分发」。

据此做的 **A 方案**：

- `tools/patch_manifest.py`：直接改 AXML 二进制。`versionCode` 在 `typedValue.data`
  （int32 @77680）31450299→31450300；`versionName` 在 string pool UTF-16 正文（@4762）
  3.145.2→3.145.3，**等长替换不动任何 offset**，文件大小不变 167,732 B。
- `tools/patch_dex.py`：给 `classes.dex` 尾部补**合法 `link_data` 段**
  （header `44=link_size=512`、`48=link_off=原 file_size`、`32=file_size+512`），
  重算 `signature=SHA1[32,fs)` 与 `checksum=adler32[12,fs)`。
  比裸追加垃圾安全：header 自洽，`dexdump` 零告警，ART 不报错。
  官方 dex SHA1 `4349584b…` → `933a9817…`，长度 9,990,724 → 9,991,236 B。

**结果：仍然报毒。**

## 6.3 真因（14:55 用全 buffer logcat 抓到）

```
engineName: com.tencent.tmsecure.hihonorAntivirusImpl.TAntivirusProvider  scan result: type 303
finalResult: virusName = a.gray.BulimiaTGen.f, virusType = 303
E_VIRUS_APP_INFO: {"FROM_CLOUD":"false","ENGINE_VIRUS_LIB_VERSION":"20261111B",...}
```

- 判定方是**腾讯 TAV**，不是 360、不是安天；
- **`FROM_CLOUD=false` = 纯本地启发式**，与云查四元组无关 ⇒ 改 vc / dexsha1 当然无效；
- `a.gray.BulimiaTGen` 是腾讯「重打包 / 重签名」泛化家族（grayware），
  随病毒库下发到华米 OV 荣；
- 引擎库版本 **20261111B（2026-11-11 下发）** 才带这条规则 ——
  这解释了为什么 V52 时期同样用 `pktest.jks` 却完全不报毒。

## 6.4 对照实验矩阵（同一台 ELZ-AN10 真机实测）

| 包 | 证书 | 结果 |
| --- | --- | --- |
| 3.145.2 功能包（9 dex） | `pktest` | **303 病毒** `BulimiaTGen.f` |
| 3.145.3（vc 改 + classes.dex 加 link 段） | `pktest` | 303 病毒 |
| 3.145.3b（PkHelper 并入 classes7，dex 回 8） | `pktest` | 303 病毒 |
| `probe-rename`（**纯官方 base.apk**，只改包名 `com.leomath.answerapp`） | `pktest` | 303 病毒 |
| `probe-rename2`（同上，仅换证书） | `leomath` | 302 → **virusType 301，无病毒名** |
| **3.145.3c（功能包，原包名，仅换证书）** | `leomath` | **302 → 301，`virusName` 空，`isMaliciousApk=false`** |

⇒ **包名 / versionCode / dex 数量 / classes.dex 哈希 / 注入代码全部排除；
唯一变量是签名证书本身**。`pktest.jks` 被腾讯整体标记进 `BulimiaTGen` 家族。

新证书 `leomath.jks`：RSA 4096 / 30 年 /
DN `CN=Beijing Leomath Technology Co. Ltd, OU=Mobile, O=Beijing Leomath Technology Co. Ltd, L=Beijing, ST=Beijing, C=CN`，
SHA-256 `4ee91092…`。

> **代价**：换签名必须卸载重装，用户登录态丢失；后续所有登录故障都发生在换证书之后。
> 这条链是「为了绕病毒判定 → 换证书 → 登录坏掉」的直接因果起点。

## 6.5 301 的定性与「UI 上仍然报病毒」

15:17 用 12 KB 空白 APK（一个空类、零权限、无广告 SDK）分别用三张证书安装 → **全部 301**；
从手机提取真实侧载应用 `com.android.adbkeyboard`（17 KB 开源输入法）原样重装 → **同样 301**，
日志 `finalResult: [... virusType = 301]可放心使用`。

⇒ **301 = 「可放心使用」，是引擎对未收录第三方 APK 的正常兜底值，不是风险判定。**

用户仍看到病毒提示，是因为 303 那次扫描写进了 virus 表
（`recordInstallVirusDetect: ... virusName = a.gray.BulimiaTGen.f`），
`VirusAppsManager.deleteVirusApp` 只在用户点「忽略」时才删 ⇒ **旧记录残留**。
处理：`adb shell pm clear com.hihonor.systemmanager`（副作用：管家设置重置），
重装后复验 `virusType=301 / isMaliciousApk=false / virusName 空`。

其他已排除项：
- AI 行为检测日志里的 `2400001,2100100,…,2200116` 是 `ConfigDataProcessor.DEFAULT_PATH_ID`
  默认监控集（对所有非白名单应用一致），不是命中记录；
- TrustSpace 的 `check apps sign from honor` 只进 `failedPkgList`（来源嫌疑），不单独判毒；
- 首启弹的「小猿AI已被禁止使用 WLAN 网络」来自 `net_controller` 网络管控，不是病毒判定。

系统侧放行脚本见 `research/scripts/allow_honor.sh` / `allow_all.sh`
（停用 `com.hihonor.trustspace`、关应用管控 / 纯净模式、关手机管家自动清理）。

---

# 7. 登录 417 / 401 全链路（最大未解问题）

## 7.1 现象与用户的关键纠正

用户输入真实验证码后看到「验证码错误，请重新输入」。
用户明确指出：**「输入法没问题，是你输入的验证码返回错误，而且是本地返回的……
去研究它的 APP 吧，跟手机号和服务端没有关系，是本地校验失败。」**

这个判断一半对一半不对，静态逆向的结论是：

- **对**：文案确实是 APP 本地硬编码的；
- **不对**：本地只是把上游 HTTP 失败映射成这句文案，失败源不在本地校验逻辑。

## 7.2 请求 / 响应证据

```
POST /verifier/android/sms                     → 200   （发码本身通过）
POST /leo-auth/android/user-devices            → 417   （设备注册被拒）
POST /leo-gateway/android/auth/sms             → 401   {"message":"unauthorized"}
UI: 「验证码错误，请重新输入」+ 清空 6 格输入框
```

417 响应头（真机 `chk.log` 的 `RESPH`）：
`server=openresty`、`x-block-by=solar-encoder`、`x-yfd-service=leo-auth`、
`x-yfd-backend=gateway`、Date 头齐全 ⇒ **是真实网关响应，不是 APP 本地伪造**。

按 service 分布：

| 结果 | service |
| --- | --- |
| **417** | `leo-auth`、`leo-profile`、`leo-reward`、`leo-ai-chat`、`leo-homework`、`leo-mis`（全部身份类） |
| **200** | `leo-goblin-mall`、`leo-rn-bfe`、`ke.yuanfudao.com/tutor-app-version`（内容类） |

**决定性反证**：200 的那批接口**同样带 `sign` 参数**、同管线、同签名格式
⇒ sign 算法不是 417 变量。这解释了为什么改 so / 时间戳 / 版本号全都白费。

## 7.3 本地文案映射：`io/k1.R0`

验证码页 `SetAccountActivity` 的 Fragment（6 格 `PasswordVerifyCodeInputCell`）里，
`R0(Lio/k1;Ljava/lang/Throwable;)Lkotlin/Unit;` 是失败回调：

- 仅当 `Throwable` 是 `retrofit2.HttpException` 且 `code()==0x191(401) || code()==0x198(408)`
  时，设置**硬编码字符串**「验证码错误，请重新输入」并清空 6 格；
- 服务端 401 的原文只是 `"message":"unauthorized"`，没有任何「验证码错误」字样。

⇒ 用户所说「本地返回」= 这层文案映射；**它是结果不是原因**。

## 7.4 时间对齐链（已排除）

`lp/l.intercept` 命中 417 时走：

```
c(Response) 读 Date 头 → lr/c5.d() 解析 → e(Long) → dg/x.G(J) 写 time.delta → 重试
```

实测两次 417 的 `sign` **完全相同**（`210e75694ad433ebec55c1443dd12287`）、
`ts=0`（本地与服务器时间本来就一致，Date `Wed 11 Nov 04:42:16 GMT` 对齐），
⇒ 不是时间对齐问题，重试必然再 417。
临时把 `invoke-virtual {v0}, Ldg/x;->s()J` 换成 `System.currentTimeMillis()` 做对照，仍 417，已回滚。

## 7.5 设备身份（最大嫌疑，未坐实）

请求头实测：

```
x-shepherd-did=            （空）
x-shepherd-sessionid=0
SDWIOXCCSD val=[androidId----32hex-unknown]
```

- `x-shepherd-did` 由**数盟 ShuZilm SDK** 的
  `cn.shuzilm.core.Main.init(app, RSA_KEY)`（`shepherd/b.v()`）经 `b$h$a.handler(String)` 回调交付；
  改签包上数盟大概率拒发 DID。
- `sdwioxccsd()` 第 4 段那个 32hex **每次随包变化**（11-11 `9d475d0b…`、
  11-12 `31d1e871…`），是设备指纹 hash，**不是数盟 DID**。
  11-12 17:48 曾在 `shepherd/b.o()` 加过「取这段填 DID」的兜底 → 填错值，已回滚到官方实现。
- `user-devices` 的 Retrofit 定义返回 `Call<Void>`（不读 body），
  **本地消化 417 技术上可行**，但 `auth/sms` 401 需要真实 token，伪造不可行 ⇒ 放弃该补丁。

## 7.6 已排除项清单

| 变量 | 排除依据 |
| --- | --- |
| sign 算法 / so delta | 200 的接口同样带 sign；delta 与证书无关；改 −1 / 0 都无效 |
| 时间戳 / `time.delta` | `ts=0` 时本地与服务器时间一致；换成系统时间仍 417 |
| versionName / versionCode | 3.145.2 与 3.145.3 均 417 |
| `libRequestEncoder.so` | 换官方原 so 仍 417 |
| 域名 / 网关 | 同网关下内容类 service 200 |
| 手机号 / 验证码本身 | `/verifier/android/sms` 200，发码通过 |
| 输入法 / 点按 | 纯 HTTP 链路，与 UI 输入无关（用户已指出） |
| 客户端本地伪造 417 | 响应头齐全，`x-block-by=solar-encoder`，openresty 真实返回 |

## 7.7 未解决问题与可行路线

**尚无对照实验能区分**：「改包导致本地设备身份失效」vs「该设备 / 账号 / 服务端策略」。
用户明确表示不是设备问题也不是账号问题。

- 11-12 19:50 曾准备装官方 `base.apk` 做严格对照，但纯官方包
  **targetSdk=30 且无 `networkSecurityConfig` ⇒ 不信任用户 CA，MITM 抓不到 HTTPS**；
  往里注入 dex 又必然重签、把要对照的变量弄没了。
  因此造了 `control_resigned_only.apk`（官方 6,974 个条目逐字节零改动，仅用 `leomath.jks` 重签）
  作为「只改签名」的隔离样本，靠 UI 结果判断，尚未跑完对照。
- **根治路线**：改为「官方原包 + 独立外挂 APP」，不再重签名目标 APK，
  从架构上消除证书 / 设备身份链的变更。
- 诊断资产：完整拦截器 `Dbg.smali`（`REQ / REQH / REQBODY / RESP / RESPH / LOGIN_ERR`）
  已验证可用，能抓到 `device=` / `deviceInfo=` 完整加密表单体与所有头。
  之前长期哑火的真因是 `RequestBody.writeTo` 参数写成 `Lokio/Buffer`，
  官方签名是 `writeTo(Lokio/BufferedSink;)V`，运行时 `NoSuchMethodError` 被 try 吞掉。

---

# 8. 四路独立审计与 P0 修复

审计方式：4 个互不通气的子 Agent，A 组审注入 JS、B 组审原生与打包链，
未向它们透露任何已知 bug。原始报告在 `research/audits/`，汇总在 `research/AUDIT_SUMMARY.md`。
两两交叉后收敛到 **8 条根因**，能同时解释用户反馈的「三模式全废 / 只答一题 / 比上一版更慢」。

| # | 根因 | 后果 |
| --- | --- | --- |
| R1 | `PkHelper.java:825` `if (state == ST_IDLE) return` 且不再续期；冷启动 state 就是 `ST_IDLE` | 注入循环**一次都没跑过**，EARLY/HOOK/ZERO_WAIT 全没进页面；只有「先点亮悬浮球再进对局」偶尔能用 |
| R2 | `:546` `__pkDraw += 1` 在 `write()` 之前，画布未就绪的空转也扣预算；`__pkAutoStart` 全工程只有一个调用点 | 画布晚 1.5 s 只答 1 题，晚 5.8 s **0 题**；自杀后不再启动 |
| R3 | `onCaptured` 互斥靠 `autoSubmitted/submitting`，而唯一置位的 `submitNow()` 是零调用点死代码 | 同一份 match 三路各触发一次，清零并重建 interval，正在写的一笔被 clear 打断 |
| R4 | `:398` `ans = __pkLastAns \|\| ['1']`；H5 `answer===FAULT` 分支**不切题** | 空答案回填上一题 → 必错 → 卡在该题无限重画 |
| R5 | 解锁 SignaturePad 靠 patch `dispatchEvent`，但真正派发的 `this` 是内部 `_et`（裸 EventTarget），`_et._strokeUpdate` 恒 undefined | 抓不到 pad → 节流与 minDistance 保留 → 走 9.5 ms/点慢通道，85 ms/题；桩实测抓不到 1756 ms vs 抓到 718 ms |
| R6 | `AUTO_ANSWER_JS` 只有 `:1177` 一个注入点，循环只重注 ZERO/EARLY/HOOK | 整页跳转后新 document 没有 `__pkAutoStart`，一题不答 |
| R7 | 状态机缺 `ST_DONE`、`currentWebView` 不重取、`WeakHashMap` 的 value 强引用 key | 第二局不工作、注入到上一局 WebView、每局泄漏一个完整页面 |
| R8 | Java 侧等 `"LOC "` 前缀日志，全工程**没有任何发送方** | `changed` 恒 false，换页后最多 600 ms 才补注入，400 次后彻底停 |

次要但必须一起修（H-A~H-H）：落笔只等 60 ms 会二连写、`setTimeout` 一刀切误伤
JSBridge 回调超时、全局 `animation-duration:0s` 撞 192 处 `infinite`、
`play()` 改 resolve 导致语音队列单例永久占位、HOOK 把明文 JSON 判失败触发 `location.reload()`、
`buildStrokes` 不引用 `ans`、`pkLog` 同步 flush 卡顿、`submit()` 固定 PUT 而 final 是 POST。

**P0 全部落地**（11-12 上午，只改 `PkHelper.java`，未动 smali 与 so）：
看门狗与 state 解耦 / 预算改 `__pkOk` / `__pkAutoStart` 幂等 + 1500 ms 去抖 /
删空答案兜底 / 删死 hook 改 9 ms 点距 / AUTO 并入循环 / `ST_DONE` 纳入状态机 /
删 WeakHashMap / ZERO_WAIT 里加 1 s 一次的 `LOC ` 上报 / 曲线等距重采样。

验收 `_pksim3.js`（桩 throttle:8 + minDistance:5，桩 H5 判对 200 ms 切题、判错 600 ms 不切题）：
**20/20 全对、重复提交 0**、每笔 8 点、`ok=20 draw=21 recv=20`。

---

# 9. 实现效果与全部验证数据

## 9.1 沙箱 / 离线 harness

| 脚本 | 场景 | 结果 |
| --- | --- | --- |
| `_pktest.js` | 两位数 `'12'`，桩 SignaturePad 真 8 ms 节流 / 5 px | 2 笔 30 点，bend 1.7~4.3，turn 8~20 rad，单题 58~64 ms；20 题 1.2~1.6 s |
| `_pksim2.js` | 桩 H5 700 ms 去抖 + 500 ms 打勾动画 | 未装零等待切题间隔最大 **1434 ms**；装后最大 **57 ms**，`__pkZeroCut=40`，20/20 全对 |
| `_pksim3.js` | P0 修复后回归 | 20/20 全对，重复提交 0，`ok=20 draw=21 recv=20` |
| `_pksim4.js` | 8 人局 RTT=0 / RTT=50 / 1v1 三模式 | RTT=0：**159 ms/题，10 题 1590 ms**，重复落笔 0，每笔 8.5 点；RTT=50：203 ms/题；1v1：188 ms/题 |

> Windows Node 的 `setTimeout` 受 15.6 ms 系统时钟精度限制，真机 Android/Linux
> 最小 1 ms、嵌套 5 层后 4 ms，故真机单笔约 40~50 ms，整局预计 **1.0~1.7 s**。
> `_pksim4.js` 的结论是「自有开销已压到约 110 ms/题，剩余瓶颈全是服务端 RTT」。

## 9.2 8 人竞速的特殊发现

`school-season-match.html` 整局 20 秒**没有任何题目 / 提交 HTTP 请求**
（只有 rum 埋点与挂件配置），`MathExerciseWebView.recognize` 调用 0 次
⇒ 判题只能在本地 JS 或 WebSocket。
曾加 `DIAG_JS` 做 WS 上下行全量落盘 + 桥对象包装 + `JSON.parse` 出口改写
（`isCorrect/correct/ok:false→true`），本地 Node 沙箱验证改写生效。
后续因木马画像清理，`DIAG_JS` 只保留了 `JSON.parse` 出口改写。

另一个精确根因：`if(__pkTurn>__pkSeen && now-__pkWriteAt<800) return`，
8 人局 `__pkSeen` 恒 0 ⇒ 门闩恒定生效 ⇒ **800 ms/笔**。
改为按 `__pkSeen>0` 自适应 800/60 ms。

## 9.3 真机

| 时间 | 结果 |
| --- | --- |
| 11-11 傍晚 | 记录「delta=0 后 `/verifier/android/sms` 200、短信验证码登录成功」 |
| 11-12 14:17 | 稳定版 `adb install -r -d` Success，**未卸载、数据保留**；设备签名指纹 `33:0C:BB:51:…:C3:5C` 与 `pktest.jks` 完全一致，`apkSigningVersion=3`；首启只有 WLAN 管控弹窗，勾「不再提示」+「解除」后正常进 `HomeActivity`；荣耀未删包，进程 14069 存活 |
| 11-12 18:02 | delta=−1 调试包：`user-devices` 仍 417 ×2、`auth/sms` 401、本地「验证码错误」 |
| 11-14 | 用户复测**稳定版登录仍进不去** |

## 9.4 静态验收清单（稳定版出包时全过）

- `zipfile.testzip() == None`；
- 成品内 `classes3/7/9.dex` 与 `libRequestEncoder.so` 的 SHA256 与构建产物逐一一致；
- `so @0x626ec == 15 00 80 52`；
- `apksigner verify --print-certs` 通过，证书 SHA-256 `330cbb51…`；
- `aapt dump badging`：3.145.2 / 31450299 未变；
- 回读 dex：`lp/o` 两处 `interceptResponse`、`SimpleWebAppFireworkActivity` 两处 `attach`（`onCreate` + `onLoadSuccess`）；
- classes9 引用 `Llr/i4;` / `Lzo/i;` 存在，`Lnr/i4;` / `Lds/i4;` / `Lqp/i;` 均不存在；
- classes9 高危串 10 项全为 0（见 4.7）。

## 9.5 截图与日志

`effects/screenshots/` 收录 189 张真机留档（判毒弹窗、白名单、登录/验证码、PK 对局、
结果页、悬浮球与设置面板等），统一压缩为 JPEG，索引见 `effects/screenshots/INDEX.md`。
`effects/logs/` 收录关键运行日志（发码 / 417 / 401 响应头、PK FLOW、诊断拦截器输出等），
索引见 `effects/logs/INDEX.md`。

---

# 10. 构建链与复现步骤

## 10.1 脚本职责（`scripts/`）

| 脚本 | 作用 |
| --- | --- |
| `patch_so.py` | 复制官方 `libRequestEncoder.so` → 在 `0x626ec` 写 4 字节 → `port/out/libRequestEncoder_patched.so` |
| `build_pk.sh` | 复制 Java 源到 `port/src`、生成 2 个桩类、批量改混淆类名 → javac → d8 → `port/out/classes9.dex` |
| `assemble_dex.sh` | `smali-new/classes3|6|7` → `port/out/classes{3,6,7}.dex`（baksmali/smali 2.5.2） |
| `build_apk.py` | 复制官方 APK 全部条目、替换 3 项、在 `classes8.dex` 后插入 `classes9.dex`、统一时间戳 → zipalign → apksigner v2+v3 |
| `patch_smali.py` / `patch_login_v2.py` | 早期 smali 注入 / 登录渠道裁剪脚本（**后者产出的 `do/b.smali`、`LoginChannelListView.smali` 改动仍在本稳定版里，见 12 章**） |

## 10.2 复现命令

```bash
cd F:/QODER/work/xyks-port
python scripts/patch_so.py
bash   scripts/build_pk.sh
bash   scripts/assemble_dex.sh
python scripts/build_apk.py
```

依赖：官方 `base.apk`（3.145.2）、`keystore/pktest.jks`、上述工具链。
脚本里 `W` 写死为 `F:/QODER/work/xyks-port`，换机器需改。
自签测试证书已随私有仓库归档在 `data/keystore/`（pktest / leomath / probe3 / app，
别名与口令见 `scripts/build_apk.py` 与附录 B）；换证书会改变签名指纹，
进而影响荣耀安全组件与服务端风控的判定结果（见第 6 章）。

## 10.3 安装注意

- 自签名与官方签名不同时，**不能覆盖安装**，需先 `adb uninstall com.fenbi.android.leo`
  （但若设备上已是同一张 `pktest.jks`，`adb install -r -d` 可直接成功且保留数据）；
- APK 仅含 `arm64-v8a`，需要 64 位 Android 设备；
- 首次启动可能弹荣耀 WLAN 管控，需手动解除；
- 一键登录 / QQ / 微信渠道在改签名后被服务端拒，**只能用短信验证码登录**。

---

# 11. 本次归档的目录清单

| 路径 | 内容 |
| --- | --- |
| `release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk` | 稳定版成品（88.9 MB） |
| `control_resigned_only.apk`（Release 附件） | 官方零改动、仅重签的对照包（88.1 MB） |
| `port-3.145.2/README.md` | 归档总入口与目录导航 |
| `port-3.145.2/TECHNICAL_REPORT.md` | 本报告 |
| `port-3.145.2/MANIFEST.json` | 逐文件哈希、证书、dex 差异、so 补丁字节 |
| `port-3.145.2/src/` | 稳定版实际编译的 5 个 Java 源 + 15 个编译期桩类 |
| `port-3.145.2/scripts/` | 核心构建与补丁脚本 |
| `port-3.145.2/smali-patches/` | 相对官方被修改的 9 个 smali（明文可浏览）、classes9 全 39 个 smali、`changes.patch`（939 行 unified diff） |
| `port-3.145.2/decompiled/` | **全量反编译**：稳定版 9 个 dex + 官方 8 个 dex，按 dex 分 zip，附归档说明 |
| `port-3.145.2/research/` | H5 逆向分析、四路审计原始报告、审计汇总、移植报告、线上 H5 样本、native 反汇编与签名流程参考、系统侧放行脚本 |
| `port-3.145.2/effects/` | 189 张真机截图（压缩）、关键运行日志、效果数据索引 |
| `port-3.145.2/data/` | 官方 8 个 dex、31 个 native so、4 个自签测试证书、历史 APK 哈希清单 |

> 官方 `base.apk` 本体（第三方应用二进制）已作为 [Release 附件](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/official-base-3.145.2.apk) 归档（不进 git tree）；
> 其 SHA256 见 2.1，所需 dex 与 so 已在 `data/` 中提供。
> 一次性测试 / 探针脚本按用户要求不归档。

---

# 12. 已知问题、错误结论更正表、下一步

## 12.1 已知问题（本归档版本不修）

| # | 问题 | 影响 |
| --- | --- | --- |
| 1 | **登录进不去**（11-14 用户复测） | 包虽能装能跑，但进不了账号体系 |
| 2 | `pktest.jks` 被腾讯 TAV 判 303 病毒 | 荣耀管家报毒；需用户手动放行或换证书（换证书又关联问题 1） |
| 3 | `do/b.smali` + `login/ui/LoginChannelListView.smali` 仍是早期 `patch_login_v2.py` 的登录渠道裁剪结果 | **很可能是登录不可用的可疑点之一**，复现时建议先从 `decompiled/official/` 还原这两处 |
| 4 | 审计 H-F：`buildStrokes` 不引用 `ans`，屏幕笔迹与回填答案不对应 | 服务端若比对 `pathPoints` 与 `recognizeResult` 会 100% 命中 |
| 5 | `build_pk.sh` 的 `cp` 方向是反向覆盖 | 下次编译可能用旧码 |
| 6 | `PkHelper.dumpDeviceInfo()` 里 `Class.forName("nr.i3")` 在 3.145.2 不存在 | 只会多一行被 catch 的日志，无害 |

## 12.2 错误结论更正表（避免重复踩坑）

| 时间 | 曾下的结论 | 更正 |
| --- | --- | --- |
| 11-11 上午 | 417 是「改包名 `com.leomath.answerapp` 导致 solar 设备身份失效」 | 改回官方包名后仍 417；包名不是变量 |
| 11-11 傍晚 | `delta=0` 是登录打通的关键 | 11-12 同 delta=0 仍 417；两者差异未定位 |
| 11-12 12:15 前 | 「签名不同必然判毒」 | V52 用同款 Test 证书重签完全不报毒，被用户证伪 |
| 11-12 14:40 | 云查四元组（pkg/vc/dexsha1/sigmd5）命中 | `FROM_CLOUD=false`，腾讯 TAV 本地启发式；A 方案无效 |
| 11-12 14:55 | 换 `leomath.jks` 后 301 仍是风险/广告 | 301 = 「可放心使用」兜底；UI 提示是旧 303 记录残留 |
| 11-12 17:48 | 「delta 补丁写成 0 是 417 决定性 BUG」 | 18:02 装机复验无效；反汇编证明 delta 与包/证书无关 |
| 11-12 17:48 | `sdwioxccsd()` 第 4 段 32hex 可作数盟 DID 兜底 | 该段随包变化，是设备指纹 hash；兜底已回滚 |

## 12.3 下一步（按性价比排序）

1. **从 `decompiled/official/` 还原 `do/b.smali` 与 `LoginChannelListView.smali`**，
   先排除「登录渠道被裁剪」这个最便宜的变量；
2. 完成 `control_resigned_only.apk` 的严格对照：若「只重签」也 417，则问题在证书 /
   设备身份链而非注入代码；若它能登录，则问题在 dex 改动；
3. 用已验证可用的 `Dbg.smali` 拦截器补齐对照实验，重点看
   `x-shepherd-did` / `x-shepherd-sessionid` / `YFD_U` 在官方包与改包上的差异；
4. 根治路线：改架构为「官方原包 + 独立外挂 APP」，不再重签名目标 APK；
5. 若继续走改包路线，把 `buildStrokes` 改成真正按答案生成笔迹（H-F）。

---

# 附录 A · 关键日志原文

**A1 荣耀判毒（11-12 14:55）**
```
engineName: com.tencent.tmsecure.hihonorAntivirusImpl.TAntivirusProvider  scan result: type 303
finalResult: virusName = a.gray.BulimiaTGen.f, virusType = 303
E_VIRUS_APP_INFO: {"FROM_CLOUD":"false","ENGINE_VIRUS_LIB_VERSION":"20261111B",...}
finalResult: [... virusType = 301]可放心使用
```

**A2 417 响应头（chk.log RESPH）**
```
server=openresty
x-block-by=solar-encoder
x-yfd-service=leo-auth
x-yfd-backend=gateway
date=Wed 11 Nov 04:42:16 GMT
```

**A3 诊断拦截器输出（tmp/body4.log / after_fix.log）**
```
E/PkDbg: /leo-auth/android/user-devices | ts=0
E/PkDbg: RESP 417 https://xyks.yuanfudao.com/leo-auth/android/user-devices?...&sign=210e75694ad433ebec55c1443dd12287
       | B={"timestamp":...,"status":417,"message":"No message available"}
E/PkDbg: RESP 200 https://xyks.yuanfudao.com/leo-goblin-mall/android/goods/click-read/display?...&sign=...
E/PkDbg: RESP 401 https://xyks.yuanfudao.com/leo-gateway/android/auth/sms | B={"message":"unauthorized"}
```

**A4 请求身份头（chk.log REQH）**
```
x-shepherd-did=
x-shepherd-sessionid=0
SDWIOXCCSD val=[androidId----32hex-unknown]
```

**A5 启动自检（11-12 19:50 诊断包）**
```
REQ 11 / REQH 33 / REQBODY 4 / RESP 11 / RESPH 120
```

---

# 附录 B · 全部产物哈希与指纹

## B1 稳定版

| 项 | 值 |
| --- | --- |
| 文件 | `release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk` |
| 大小 | 88,906,042 B |
| MD5 | `bfe2417ba71bb639dbfe73893930fe41` |
| 包名 / 版本 | `com.fenbi.android.leo` / 3.145.2 / 31450299 |
| 证书 DN | `CN=Test, OU=v53, O=local, L=local` |
| 证书 SHA-256 | `330cbb5197326b28d81c3d5dc25e2a80fa9f44624a7cd88193ee6c55ca6ac35c` |
| 签名方案 | v1 off / v2 on / v3 on / v4 off |
| `classes9.dex` | 83,400 B |
| `so @0x626ec` | `15 00 80 52` |

## B2 历史产物 MD5（本次只归档稳定版与对照包，其余留作追溯）

| 时间 | MD5 | 说明 |
| --- | --- | --- |
| 11-11 上午 | `c08a12337a1d83294cc3ffe030aef653` | 官方包名版，delta=−1，登录未打通 |
| 11-11 傍晚 | `22a1d0651720e344ca684c90de6af57d` | 宣称登录打通，classes9 73,628 B |
| 11-11 夜 | `f6598b6866c743407fa79859b39b7885` | 多点弯曲笔迹，classes9 76,988 B |
| 11-11 深夜 | `daf6ab88770d4cdcef15558118e785f6` | ZERO_WAIT_JS，classes9 93,484 B |
| 11-12 上午 | `c82c67a6a456c64e68c83d6fe7644140` | 四路审计 P0 修复 |
| 11-12 11:10 | `ec315035239d3b85da4c330a7a44676f` | 8 人赛季页 + DIAG_JS |
| 11-12 11:27 | `833e13f8b341efb8e4ccd29a463a529a` | clearRect 门闩 + 12 ms 派发 |
| **11-12 12:15** | **`bfe2417ba71bb639dbfe73893930fe41`** | **稳定版（本归档）** |
| 11-12 14:39 | `c02fe5cf…` | A 方案 3.145.3 |

完整哈希清单见 `data/apk-hashes.csv`。

---

# 附录 C · 关键偏移、类、路径速查

| 用途 | 位置 |
| --- | --- |
| so 补丁点 | `lib/arm64-v8a/libRequestEncoder.so @ 0x626ec`（原 `15 29 09 1b`） |
| so 写回点 | `0x62774 / 0x62778`（`ldrb/add/strb`，勿动） |
| JNI 签名入口 | `0x61be4` `zcvsd1wr2t(String,String,int)` |
| T410 时间因子 | `0x657e0` `bl time@plt` + magic-multiply ÷ 60 |
| sign 主哈希 | `0x66a84` |
| delta 全局缓存 | `0xE1EC8` |
| 签名包装（Java） | `classes3/lr/c5.b(String)` → `utils/e.zcvsd1wr2t(path,"wdi4n2t8edr",ts)` |
| 时间差存储 | `classes2/dg/x.s()` 读 `"time.delta"` / `G(J)` 写 |
| 417 时间对齐 | `classes3/lp/l.intercept` → `c(Response)` → `lr/c5.d()` → `e(Long)` → `dg/x.G(J)` |
| 失败文案映射 | `classes3/io/k1.R0(Throwable)`，仅 `0x191/0x198` |
| OkHttp 挂载 | `classes3/lp/o.intercept` 两处 `PkHelper.interceptResponse` |
| Activity 挂载 | `classes7/…/SimpleWebAppFireworkActivity.onCreate` / `onLoadSuccess` → `PkHelper.attach` |
| 设备注册接口 | `POST /leo-auth/android/user-devices`（Retrofit `Call<Void>`） |
| 发码 / 登录 | `/verifier/android/sms` → `/leo-gateway/android/auth/sms` |
| 取题（加密） | `/math/pk/match/v2`、`/math/pk/multi/match/v2`、`/math/pk/match/props/v2`、`/final/pk/match/math/v2` |
| 提交 | `/math/pk/submit`、`/math/pk/multi/submit`、`POST /final/pk/submit/math` |
| 识别桥 | `window.MathExerciseWebView.recognize(base64(payload))` |
| 判毒日志 tag | `HSC_SEC_AI_PLUGIN_*` |
| 病毒表 | `content://com.hihonor.securitycenter.antivirusprovider/virus`（需 `ACCESS_INTERFACE`，shell 无权读） |
