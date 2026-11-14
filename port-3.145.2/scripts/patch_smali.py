import os, re, sys

W = r"F:/QODER/work/xyks-port"
S = os.path.join(W, "smali-new")
log = []


def read(p):
    return open(p, encoding="utf-8").read()


def write(p, s):
    open(p, "w", encoding="utf-8", newline="\n").write(s)


# 1) lp/o.intercept: 在两个 return-object p1 前调用 PkHelper.interceptResponse
p1 = os.path.join(S, "classes3", "lp", "o.smali")
s = read(p1)
needle = "    return-object p1\n"
inj = (
    "    # [port-3.145.2] 捕获 match 响应\n"
    "    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->interceptResponse(Lokhttp3/Response;)Lokhttp3/Response;\n"
    "\n"
    "    move-result-object p1\n"
    "\n"
)
cnt = s.count(needle)
assert cnt == 2, f"lp/o return count={cnt}"
s = s.replace(needle, inj + needle)
write(p1, s)
log.append(f"lp/o: injected {cnt} return sites")

# 2) cd0/f.q(Context) -> 固定 tencent
p2 = os.path.join(S, "classes6", "cd0", "f.smali")
s = read(p2)
pat = re.compile(
    r"\.method public final q\(Landroid/content/Context;\)Ljava/lang/String;\n.*?\.end method\n",
    re.S,
)
m = pat.findall(s)
assert len(m) == 1, f"cd0/f q() matches={len(m)}"
new_method = (
    ".method public final q(Landroid/content/Context;)Ljava/lang/String;\n"
    "    .locals 1\n"
    "    .param p1    # Landroid/content/Context;\n"
    "        .annotation build Lorg/jetbrains/annotations/NotNull;\n"
    "        .end annotation\n"
    "    .end param\n"
    "    .annotation build Lkotlin/jvm/JvmOverloads;\n"
    "    .end annotation\n"
    "\n"
    "    .annotation build Lorg/jetbrains/annotations/NotNull;\n"
    "    .end annotation\n"
    "\n"
    "    # [port-3.145.2] 渠道 vendor 固定与官方一致\n"
    "    const-string/jumbo v0, \"tencent\"\n"
    "\n"
    "    return-object v0\n"
    ".end method\n"
)
s = pat.sub(new_method, s, count=1)
write(p2, s)
log.append("cd0/f: q(Context) -> tencent")

# 3) SimpleWebAppFireworkActivity.onCreate: 注入 PkHelper.attach
p3 = os.path.join(
    S, "classes7", "com", "yuanfudao", "android", "leo", "webview", "ui",
    "activity", "SimpleWebAppFireworkActivity.smali",
)
s = read(p3)
anchor = "    invoke-super {p0, p1}, Lcom/yuanfudao/android/leo/webview/ui/activity/AbsLeoWebAppFireworkActivity;->onCreate(Landroid/os/Bundle;)V\n"
assert s.count(anchor) == 1, f"onCreate anchor count={s.count(anchor)}"
add = (
    "\n"
    "    # [port-3.145.2] 挂载 PK 自动答题入口\n"
    "    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->attach(Landroid/app/Activity;)V\n"
)
s = s.replace(anchor, anchor + add)
write(p3, s)
log.append("SimpleWebAppFireworkActivity: attach() injected")

print("\n".join(log))
