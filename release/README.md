# release/ —— 成品 APK

本目录存放各世代的成品 APK。GitHub 对单个文件建议不超过 50 MB，
因此 **3.145.2 世代的两个包同时以 Release 附件形式提供**（内容完全一致）：

| 文件 | 大小 | 获取方式 |
| --- | --- | --- |
| `xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk` | 88.9 MB | 本目录（git tree）／[Release 附件](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk) |
| `control_resigned_only.apk` | 88.1 MB | [Release 附件](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/control_resigned_only.apk) |

Release 页面：https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/tag/archive-3.145.2

## 说明

- `xiaoyuan-kousuan-1s-answer-3.145.2-before-honor.apk`：荣耀安全组件兼容性改动**之前**的
  9-dex 稳定版，MD5 `bfe2417ba71bb639dbfe73893930fe41`，`pktest.jks` 签名。
  已知状态：**登录仍进不去**（`user-devices` 417 / `auth/sms` 401），详见
  [`../port-3.145.2/TECHNICAL_REPORT.md`](../port-3.145.2/TECHNICAL_REPORT.md)。
- `control_resigned_only.apk`：官方 `base.apk` 6,974 个条目逐字节零改动，
  仅用 `leomath.jks` 重签，用于隔离「仅重签名」变量。
- `xiaoyuan-kousuan-1s-answer-3.143.1.apk` / `xiaoyuan-kousuan-1s-answer-v52.apk`：
  旧世代成品，保留在 git tree 内。

官方 `base.apk` 本体（88.6 MB，MD5 `5e7a479e87d595aeb7172bfc67d27d26`）已作为 [Release 附件](https://github.com/GaoYangHeng/XiaoYuanKouSuan-1s-Answer/releases/download/archive-3.145.2/official-base-3.145.2.apk) 归档，不进 git tree；其 8 个 dex、31 个 native `.so`
及 4 个签名证书已归档在 [`../port-3.145.2/data/`](../port-3.145.2/data/)。
