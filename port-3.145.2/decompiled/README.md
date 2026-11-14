# 稳定版反编译归档说明

每个 zip 是一个 dex 的完整 baksmali 2.5.2 输出（api 30）。
`official/` = 官方 base.apk 的 8 个 dex；`stable/` = 3.145.2 稳定版的 9 个 dex。
解压后可直接与 `../smali-patches/` 里的明文改动对照，或用 diff -r 比较同名目录。

## 归档清单

| 归档 | smali 文件数 | zip 大小 |
| --- | ---: | ---: |
| `official/classes.smali.zip` | 10,159 | 17.7 MiB |
| `official/classes2.smali.zip` | 10,428 | 17.0 MiB |
| `official/classes3.smali.zip` | 10,778 | 17.9 MiB |
| `official/classes4.smali.zip` | 6,641 | 12.0 MiB |
| `official/classes5.smali.zip` | 8,400 | 14.3 MiB |
| `official/classes6.smali.zip` | 10,215 | 18.8 MiB |
| `official/classes7.smali.zip` | 7,823 | 12.9 MiB |
| `official/classes8.smali.zip` | 6,037 | 11.5 MiB |
| `stable/classes.smali.zip` | 10,159 | 17.7 MiB |
| `stable/classes2.smali.zip` | 10,428 | 17.0 MiB |
| `stable/classes3.smali.zip` | 10,778 | 17.9 MiB |
| `stable/classes4.smali.zip` | 6,641 | 12.0 MiB |
| `stable/classes5.smali.zip` | 8,400 | 14.3 MiB |
| `stable/classes6.smali.zip` | 10,215 | 18.8 MiB |
| `stable/classes7.smali.zip` | 7,823 | 12.9 MiB |
| `stable/classes8.smali.zip` | 6,037 | 11.5 MiB |
| `stable/classes9.smali.zip` | 39 | 0.1 MiB |

## 与功能相关的类

- `stable/classes9.smali.zip` → `com/fenbi/android/leo/pk/*`：PkHelper / PkAnswerEngine / PkFloatButton / PkSettings / PkSettingsDialog（全部新增）
- `stable/classes3.smali.zip` → `lp/o.smali`：OkHttp 拦截器，2 处 `PkHelper.interceptResponse`
- `stable/classes7.smali.zip` → `com/yuanfudao/android/leo/webview/ui/activity/SimpleWebAppFireworkActivity.smali`：`PkHelper.attach`
- `stable/classes3.smali.zip` → `lr/c5.smali`、`lr/v.smali`：签名与内容加解密桥
- `stable/classes3.smali.zip` → `do/b.smali`、`login/ui/LoginChannelListView.smali`：登录渠道裁剪（见 README 的已知问题）
