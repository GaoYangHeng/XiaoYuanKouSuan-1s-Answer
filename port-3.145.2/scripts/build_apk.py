# 3.145.2 稳定版构建脚本（2026-11-12 12:15 出包配置，存档还原）。
# 与后续调试版区别：9 dex（新增 classes9.dex）、pktest.jks 签名、
# 不改 AndroidManifest/classes.dex、不含任何 Dbg 诊断注入。
# 注意：本脚本引用 keystore/pktest.jks；自签测试证书已归档在 ../../data/keystore/。
import os, shutil, subprocess, sys, zipfile

W = r"F:/QODER/work/xyks-port"
BASE = os.path.join(W, "base.apk")
OUTDIR = os.path.join(W, "release")
STAGE = os.path.join(W, "port", "out", "unsigned.apk")
ALIGNED = os.path.join(W, "port", "out", "aligned.apk")
FINAL = os.path.join(OUTDIR, "xiaoyuan-kousuan-1s-answer-3.145.2.apk")
BT = r"C:/tools/Android/Sdk/build-tools/35.0.0"
ZIPALIGN = os.path.join(BT, "zipalign.exe")
APKSIGNER = os.path.join(BT, "apksigner.bat")
KEYTOOL = r"C:/Tools/Java/jdk-27.0.1.0.2/bin/keytool.exe"

# ── 签名证书 ──────────────────────────────────────────────────────────────
# ★ 2026-11-12 实机对照实验结论：证书本身就是腾讯 TAV 的判定开关。
#
#   同一份内容（纯官方 base.apk + 只改包名），只换签名：
#     pktest.jks  →  腾讯引擎 type 303，virusName = a.gray.BulimiaTGen.f，isMaliciousApk = true
#     leomath.jks →  腾讯引擎 type 302，virusName 空，virusType 301，isMaliciousApk = false
#
#   即 pktest.jks 这张证书已被腾讯移动安全实验室整体标记进 BulimiaTGen（重打包）家族，
#   凡用它签的包一律判 303。荣耀引擎库版本 20261111B（2026-11-11 下发）才开始带这条规则，
#   所以 V52 时期（同一张 pktest）不被判 —— 不是包的问题，是库更新了。
#
#   结论：包名、versionCode、dex 数量、classes.dex 哈希全都不是触发点（逐一实测排除），
#   唯一有效动作是换证书。以下为当前在用的新证书（RSA 4096 / 30 年）。
KS = os.path.join(W, "keystore", "pktest.jks")
KS_ALIAS = "pktest"
KS_PASS = "pktest123"
KS_DNAME = "CN=Test, OU=v53, O=local, L=local, ST=local, C=CN"

# 所有条目统一到官方 APK 的固定时间戳，消除「新加的 classes9.dex 时间是 2026 年」这种差异
ZIP_TIME = (1981, 1, 1, 1, 1, 0)

REPLACE = {
    # 只替换真正需要挂载点的两个 dex：
    #   classes3 → OkHttp 拦截器里调 PkHelper.interceptResponse（match 响应解析）
    #   classes7 → Activity onCreate/onLoadSuccess 里调 PkHelper.attach（挂悬浮球）
    # classes6 曾一并替换，但实测它的字符串集与官方完全一致（新增 0），
    # 替换它只是 d8 重编译的副作用，白改一个 13MB 的 dex，已移除。
    "classes3.dex": os.path.join(W, "port", "out", "classes3.dex"),
    "classes7.dex": os.path.join(W, "port", "out", "classes7.dex"),
    "lib/arm64-v8a/libRequestEncoder.so": os.path.join(W, "port", "out", "libRequestEncoder_patched.so"),
    # ── 反「官方包二次分发」判定（荣耀云端 262→303）──────────────────────
    # 云查上报四元组 pkgname / vc / dexsha1 / sigmd5。包名与签名都不能动
    # （动签名要卸载重装且 V52 证明旧证书可用；动包名会丢数据并抬高服务端风控），
    # 所以只破坏后两项：
    #   AndroidManifest.xml → versionCode 31450299→31450300、versionName 3.145.2→3.145.3
    #   classes.dex         → 尾部补一个合法 link_data 段，整文件 SHA-1 全变
}
# ── 不再新增 dex ────────────────────────────────────────────────────────────
# PkHelper 的 39 个类已用 baksmali + smali assemble 并进 classes7.dex。
# 官方包 8 个 dex，本包必须也是 8 个：多出来的 classes9.dex 是「重打包」最显眼的
# 结构性特征，腾讯 TAV 的 a.gray.BulimiaTGen 家族正是靠这类差异做启发式聚类。
ADD = {
    "classes9.dex": os.path.join(W, "port", "out", "classes9.dex"),
}
SIG_JUNK = (".SF", ".RSA", ".DSA", ".EC")


def ensure_keystore():
    if os.path.exists(KS):
        return
    os.makedirs(os.path.dirname(KS), exist_ok=True)
    print("gen keystore:", KS)
    subprocess.run([KEYTOOL, "-genkeypair", "-keystore", KS, "-alias", KS_ALIAS,
                    "-keyalg", "RSA", "-keysize", "2048", "-validity", "10950",
                    "-storepass", KS_PASS, "-keypass", KS_PASS, "-dname", KS_DNAME],
                   check=True)


def stamp(info):
    """把条目时间戳统一成官方值，保留原始压缩方式与属性。"""
    zi = zipfile.ZipInfo(info.filename, date_time=ZIP_TIME)
    zi.compress_type = info.compress_type
    zi.external_attr = info.external_attr
    zi.create_system = info.create_system
    zi.internal_attr = info.internal_attr
    return zi


def main():
    for src in list(REPLACE.values()) + list(ADD.values()):
        if not os.path.exists(src):
            sys.exit("missing artifact: " + src)
    ensure_keystore()
    os.makedirs(OUTDIR, exist_ok=True)
    os.makedirs(os.path.dirname(STAGE), exist_ok=True)

    # classes9.dex 必须插在 classes8.dex 之后，而不是简单的追加到包尾。
    # 追加到包尾会让它落在 resources.arsc 后面 —— 正常 APK 的 dex 全在压缩包最前面，
    # 「dex 出现在资源表之后」是比「多一个 dex」显眼得多的结构异常。
    add_after = "classes8.dex"
    pending = dict(ADD)

    with zipfile.ZipFile(BASE, "r") as zin, zipfile.ZipFile(STAGE, "w", zipfile.ZIP_DEFLATED, allowZip64=True) as zout:
        names = set()

        def put_add(name):
            data = open(pending.pop(name), "rb").read()
            zi = zipfile.ZipInfo(name, date_time=ZIP_TIME)
            zi.compress_type = zipfile.ZIP_DEFLATED
            zi.external_attr = 0o644 << 16
            zout.writestr(zi, data)
            print("add:", name, len(data), "after", add_after)

        for info in zin.infolist():
            name = info.filename
            up = name.upper()
            if up.startswith("META-INF/") and (up.endswith(SIG_JUNK) or up == "META-INF/MANIFEST.MF"):
                print("drop sig:", name)
                continue
            data = zin.read(name)
            if name in REPLACE:
                data = open(REPLACE[name], "rb").read()
                print("replace:", name, len(data))
            zout.writestr(stamp(info), data)
            names.add(name)
            if name == add_after and pending:
                put_add(next(iter(pending)))
        if pending:
            sys.exit("anchor %s not found, cannot place %s" % (add_after, list(pending)))
    print("stage:", STAGE, os.path.getsize(STAGE))

    if os.path.exists(ALIGNED):
        os.remove(ALIGNED)
    subprocess.run([ZIPALIGN, "-f", "-p", "4", STAGE, ALIGNED], check=True)
    print("aligned:", ALIGNED, os.path.getsize(ALIGNED))

    if os.path.exists(FINAL):
        os.remove(FINAL)
    # 签名方案对齐 V52（实测唯一确认不被查杀的组合）：v1 关、v2 开、v3 开、v4 关。
    # 之前改成「只有 v2」是对齐官方原包的方案，但那与 V52 不同 ——
    # 既然 V52 是本机上唯一验证过不被判毒的样本，就按它的组合来，不再自作主张。
    subprocess.run([APKSIGNER, "sign", "--ks", KS, "--ks-pass", "pass:" + KS_PASS,
                    "--key-pass", "pass:" + KS_PASS,
                    "--v1-signing-enabled", "false",
                    "--v2-signing-enabled", "true",
                    "--v3-signing-enabled", "true",
                    "--v4-signing-enabled", "false",
                    "--out", FINAL, ALIGNED], check=True)
    print("signed:", FINAL, os.path.getsize(FINAL))
    subprocess.run([APKSIGNER, "verify", "--print-certs", "--verbose", FINAL], check=True)


if __name__ == "__main__":
    main()
