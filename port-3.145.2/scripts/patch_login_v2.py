import re, os, sys

S = r"F:/QODER/work/xyks-port/smali-new/classes3"


def read(p):
    return open(p, encoding="utf-8").read()


def write(p, s):
    open(p, "w", encoding="utf-8", newline="\n").write(s)


# 1) 荣耀登录可用性判断 -> 恒 false
p = os.path.join(S, "do", "b.smali")
s = read(p)
pat = re.compile(r"\.method public final d\(\)Z\n.*?\.end method\n", re.S)
assert len(pat.findall(s)) == 1, "do/b.d() 匹配数异常"
new = (
    ".method public final d()Z\n"
    "    .locals 1\n"
    "\n"
    "    # [port-3.145.2] 禁用荣耀账号登录（等价于非荣耀设备）\n"
    "    const/4 v0, 0x0\n"
    "\n"
    "    return v0\n"
    ".end method\n"
)
s = pat.sub(new, s, count=1)
write(p, s)
print("patched do/b.d() -> false")

# 2) 渠道列表：密码/短信按服务端渠道，华为/荣耀/vivo 恒隐藏
p = os.path.join(S, "com", "fenbi", "android", "leo", "login", "ui", "LoginChannelListView.smali")
s = read(p)
pat = re.compile(
    r"\.method public final setChannelsEnable\(Ljava/util/List;\)V\n.*?\.end method\n",
    re.S,
)
assert len(pat.findall(s)) == 1, "setChannelsEnable 匹配数异常"
new = """\
.method public final setChannelsEnable(Ljava/util/List;)V
    .locals 4
    .param p1    # Ljava/util/List;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/fenbi/android/leo/login/ui/a;",
            ">;)V"
        }
    .end annotation

    # [port-3.145.2] 只保留密码登录与手机号登录；厂商快捷登录恒隐藏
    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->d:Landroid/widget/LinearLayout;

    const-string v1, "itemPwd"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/fenbi/android/leo/login/ui/a;->PASSWORD:Lcom/fenbi/android/leo/login/ui/a;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_pwd_gone

    move v1, v3

    goto :goto_pwd

    :cond_pwd_gone
    move v1, v2

    :goto_pwd
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->e:Landroid/widget/LinearLayout;

    const-string v1, "itemSms"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/fenbi/android/leo/login/ui/a;->SMS:Lcom/fenbi/android/leo/login/ui/a;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_sms_gone

    move v1, v3

    goto :goto_sms

    :cond_sms_gone
    move v1, v2

    :goto_sms
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->c:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
"""
s = pat.sub(new, s, count=1)
write(p, s)
print("patched LoginChannelListView.setChannelsEnable -> pwd/sms only")

# 3) 兜底：HonorLoginActivity.onCreate 直接 finish（即使被外部拉起也不显示）
p = os.path.join(S, "com", "fenbi", "android", "leo", "login", "honor", "HonorLoginActivity.smali")
s = read(p)
m = re.search(r"\.method public onCreate\(Landroid/os/Bundle;\)V\n", s)
print("HonorLoginActivity onCreate present:", bool(m))
