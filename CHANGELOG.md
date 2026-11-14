# 改动日志

本项目所有成品 APK 的版本变更记录。旧版本文件永久保留在 [`release/`](release/) 目录，不做删除。

## [3.145.2 稳定版归档] — 2026-11-14

> 完整资料见 [`port-3.145.2/`](port-3.145.2/README.md) 与
> [超详细技术报告](port-3.145.2/TECHNICAL_REPORT.md)。
> **已知该版本登录进不去，未修复**；本次是留档与回退基线，不是可直接使用的发布版。

- 成品 [`release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk`](release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk)：
  MD5 `bfe2417ba71bb639dbfe73893930fe41`，88,906,042 B，9 dex，`pktest.jks` v2+v3。
  这是「为兼容荣耀安全组件做 A 方案 / 换证书 / 合并 dex」之前的最后一个版本。
- 对照包 [`control_resigned_only.apk`](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/control_resigned_only.apk)：
  官方 `base.apk` 6,974 条目逐字节零改动，仅用 `leomath.jks` 重签，用于隔离「仅重签名」变量。
- 功能：1v1 / 8 人竞速（含 `school-season-match.html`）/ 道具乱斗（`item-oral.html`）/ 巅峰对决四种模式；
  `ZERO_WAIT_JS` 掐掉切题等待、多点弯曲手写笔迹；沙箱 20/20 全对，整局 1.0~1.7 s。
- 安全：清除全部木马画像（落盘 / XHR+fetch 劫持 / cookie / localStorage / 设备指纹上报），
  classes9 从 96,404 → 83,400 B；但 `pktest.jks` 被腾讯 TAV（库 `20261111B`）判
  `a.gray.BulimiaTGen.f` / 303 病毒，改 vc 与 dexsha1 均无效，唯一变量是证书。
- 未解：换证书后身份类接口 `user-devices` 417（`x-block-by=solar-encoder`）→ `auth/sms` 401，
  前端把 401 映射成本地硬编码文案「验证码错误」。sign 算法、时间戳、版本、so 均已排除。
- 归档：实际编译的 Java 源、核心构建脚本、相对官方的 smali 改动与 unified diff、
  稳定版 9 dex + 官方 8 dex 全量反编译、H5 线上包样本、四路独立审计原始报告、
  native 反汇编、189 张真机截图与全部运行日志。一次性测试脚本按要求未收录，其结论写入报告。

## [3.143.1] — 2026-09-26

成品：[`release/xiaoyuan-kousuan-1s-answer-3.143.1.apk`](release/xiaoyuan-kousuan-1s-answer-3.143.1.apk)（约 87 MB）

### 新增
- **全量移植到官方 3.143.1**（旧版基于官方 3.141.1 / v52），官方签名 `CN=fenbi` 校验通过。
- **设置面板**：可拖动悬浮按钮下方新增「⚙ 设置」小条，点击弹出设置窗口，设置即时保存（SharedPreferences）：
  - **单局时间**：1–4 秒（默认 2 秒），按「目标耗时 ÷ 题数 − H5 固定开销」换算每题回调延迟
    （JS 侧封顶 60ms，更大值无效——避免回调超时导致 H5 不判题卡题）；
  - **人类化笔记**开关：关闭后为机械笔迹（无抖动、最快步进）；
  - **笔记强度**：0–100%（默认 50%），控制笔迹坐标抖动幅度；
  - **匹配失败重试间隔**：3–30 秒（默认 3 秒，防触发服务端限流）；
  - **自动开启**：进入 PK 页免点按钮直接武装；
  - **界面提示** Toast 开关（日志不受影响）。
  - **三种退出方式**：右上角 ✕、系统返回键、点击窗口外空白区域。
- 悬浮按钮布局更新：`1秒答题` / `复制报错` / `⚙ 设置` 小条（可整体拖动）。

### 修复
- **启动即崩溃 `VerifyError: invalid branch target`**（仅新版官方包触发）：拦截器补丁原实现往
  `intercept()` 的 `return-object` 前插入指令，而 3.143.1 的 `np/o.intercept` 内部含跨越插入点的
  前向分支（dex 分支为相对 codeOffset），插入后偏移不重算导致 ART 校验器拒载。
  改为「原方法整体改名 `intercept_orig`（一字不动）+ 新建零分支顺序转发方法」，彻底规避分支重算问题。
- **match 密文解密失败 `NoClassDefFoundError: Lds/i4`**：contentcoder 解密类随官方混淆漂移
  `ds.i4` → `nr.i4`（定位链：`loadLibrary("ContentEncoder")` → native `c([B)[B` → 调用方），
  已同步 `PkAnswerEngine` 全部引用与诊断日志中的 `ds.i3` → `nr.i3`。
- **答题卡在同一题（笔迹反复绘制、不跳下一题）**：设置化后的回答回调延迟 `__pkDelay` 无上限，
  单局时间调大时每题回调拖到数百毫秒，H5 识别超时不判题 → 永不进下一题，而画笔循环持续在同一画布重绘。
  修复：回调延迟封顶 **60ms**（`min(__pkDelay, 60) + rand(12)`，默认档 ≈ 原版 10-21ms）、
  笔画步进/笔间节奏**完全回退原版常量**（`2+rand(3)` / `6+rand(8)`）、
  单局时间范围收敛至 **1-4 秒**（读写双侧 clamp）。真机复测：recognize 每 100-200ms 连续推进，
  30 题 4.6 秒完成、服务端判分 `correctCnt=30`。
- **匹配失败重试空转 `RETRY no-fn`**：匹配失败页是新 document，`HOOK_JS` 随旧页面销毁，
  `window.__pkRetryMatch` 不存在。现每次重试前先幂等重注入 `HOOK_JS`。

### 变更
- 补丁点全部随 3.143.1 混淆重排重新定位（调用图逐一比对确认）：

  | 补丁 | 旧（3.141.1） | 新（3.143.1） |
  |---|---|---|
  | 悬浮按钮挂载 | `SimpleWebAppFireworkActivity.onCreate` | 不变 |
  | 响应拦截 | `cq/v.intercept` | `np/o.intercept` |
  | 渠道 vendor | `xd0/f.q` | `hd0/f.q` |
  | android_id 直读 | `hn0/b.e` | `sm0/b.e` |
  | 隐私门强制通过 | `tg/n.b` + `hn0/a.a` | `Leg/n.b` + `xc/c.a` |

- 签名 so 更新为 3.143.1 版 `libRequestEncoder.so`（重新打 delta=0 补丁，补丁区指令结构
  与旧版逐字节核对一致：`mla/muls/mla + ldr r0,[sp,#0x14] + str r4,[r0]`）。
- `mod_apk/` 构建工程同步：`build.py`、`src/`（含新增 `PkSettings.java`、`PkSettingsDialog.java`）、`stub/nr/i4.java`。

### 真机验证（ELZ-AN10 / Android 14）
- 启动无崩溃，登录态保持；全部接口 `vendor=tencent`、`sign` 服务端接受（match/v2 HTTP 200）。
- 完整一局：30 题全部答对（`correctCnt=30`）、`costTime=3495ms`、服务端落库；
  人类化笔迹坐标带抖动小数真实上报（`script` 字段）。
- 设置面板六项显示、三种退出方式逐一验证通过。

## [v52 / 3.141.1] — 2026-09-18

成品：[`release/xiaoyuan-kousuan-1s-answer-v52.apk`](release/xiaoyuan-kousuan-1s-answer-v52.apk)（约 82 MB）

- 首个发布版本，基于官方 3.141.1 重打包。
- **1 秒答题悬浮按钮**：进对局页点一下开启，自动抓取 match 响应中的答案、合成笔迹、劫持识别桥、
  自动判题并走官方链路提交。
- 构建期补丁：so patch（去签名指纹）、DEX 注入（attach / 响应拦截 / vendor 修正 /
  android_id 直读 / 隐私门强制通过）、自签名重打包。
- 附完整逆向资料：[`TECHNICAL_REPORT.md`](TECHNICAL_REPORT.md)、[`opensource/snippets/`](opensource/snippets/)、
  [`reports/`](reports/)。
