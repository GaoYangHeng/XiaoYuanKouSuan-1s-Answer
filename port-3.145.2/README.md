# 3.145.2 稳定版归档（荣耀安全组件改动前）

成品：[`../release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk`](../release/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk)
MD5 `bfe2417ba71bb639dbfe73893930fe41` ｜ 88,906,042 B ｜ 构建于 2026-11-12 12:15 ｜ 归档于 2026-11-14

**先读 [`TECHNICAL_REPORT.md`](TECHNICAL_REPORT.md)** —— 完整技术报告（12 章 + 3 个附录），
含项目谱系、功能实现原理、native 签名算法逆向、荣耀判毒链、登录 417 全链路、
四路独立审计、全部验证数据、错误结论更正表与下一步路线。

## 状态（如实）

- 口算 PK 自动答题功能完整（1v1 / 8 人竞速 / 道具乱斗 / 巅峰对决），沙箱 20/20 全对。
- 木马画像（落盘 / 网络劫持 / cookie / localStorage / 设备指纹上报）已全部清除。
- 真机能装能跑；但 **2026-11-14 用户复测登录进不去**，未修复。
- `pktest.jks` 被腾讯 TAV 判 303 病毒；换证书会关联登录故障，见报告第 6、7 章。

## 目录

| 路径 | 内容 |
| --- | --- |
| `TECHNICAL_REPORT.md` | 超详细技术报告 |
| `MANIFEST.json` | 成品逐文件哈希、证书指纹、dex 差异、so 补丁字节 |
| `src/` | 稳定版**实际编译**的 5 个 Java 源 + 15 个编译期桩类（11-12 12:04 快照） |
| `scripts/` | 核心构建 / 补丁脚本：`patch_so.py`、`build_pk.sh`、`assemble_dex.sh`、`build_apk.py`、smali 注入脚本 |
| `smali-patches/` | 相对官方被改动的 9 个 smali（明文）、`classes9` 全 39 个 smali、`changes.patch`（unified diff） |
| `decompiled/` | **全量反编译**：稳定版 9 个 dex + 官方 8 个 dex，按 dex 分 zip，附说明与类索引 |
| `research/` | H5 线上包逆向、四路独立审计原始报告、审计汇总、移植报告、native 反汇编、签名流程参考、系统侧放行脚本、VGO 抓包样本 |
| `effects/` | 189 张真机截图、18 份原始运行日志，各带索引 |
| `data/` | 官方 8 个 dex、31 个 native so、4 个自签测试证书、全部历史 APK 哈希清单 |

另有对照包 [`control_resigned_only.apk`](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/control_resigned_only.apk)：
官方 `base.apk` 6,974 个条目逐字节零改动，仅用 `leomath.jks` 重签，用于隔离「仅重签名」变量。

## 与其它目录的关系

- 仓库根 `mod_apk/src/` 是 **3.143.1 / v52** 时代的旧源码（PkHelper 68 KB）；
  本目录 `src/` 是 **3.145.2** 的源码（PkHelper 96 KB），两者不同，不要互相覆盖。
- 仓库根 `TECHNICAL_REPORT.md` 是 3.143.1 世代的旧报告；本报告是 3.145.2 世代，不替代前者。
- 官方 `base.apk` 本体（第三方应用二进制）已作为 [Release 附件](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/official-base-3.145.2.apk) 归档，SHA256 见报告 2.1；
  所需 dex 与 so 已在 `data/` 中提供。
- 一次性测试 / 探针脚本按要求未归档，其验证结论全部写入报告第 9 章。

## 复现

```bash
python scripts/patch_so.py
bash   scripts/build_pk.sh
bash   scripts/assemble_dex.sh
python scripts/build_apk.py
```

环境、依赖与安装注意事项见报告第 10 章。脚本内工作区路径写死，换机器需改 `W`。
