.class Lcom/fenbi/android/leo/pk/PkHelper$12;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->startRetryLoop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1092
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1095
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2400()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_c

    .line 1096
    const/4 v0, 0x0

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2502(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 1097
    return-void

    .line 1100
    :cond_c
    # operator++ for: Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$908()I

    .line 1101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5339\u914d\u5931\u8d25\uff0c\u91cd\u8bd5\u4e2d("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$900()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->showRetryBar(ZLjava/lang/String;)V
    invoke-static {v1, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$800(ZLjava/lang/String;)V

    .line 1104
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1500()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "if (!window.__pkHook) { window.__pkHook = 1; (function () { var s = function (t) { try { window.__pkMatchData = t; var ok=false; if (t) { var ss=String(t); if (ss.indexOf(\'AB64:\')===0) { try { var raw=atob(ss.substring(5)); ok=(raw.charAt(0)!==\'{\'); } catch (e3) { ok=true; } } else { ok=(ss.indexOf(\'examVO\')>=0 || ss.indexOf(\'pkIdStr\')>=0); } } try { if (window.PkHook) { if (ok) { PkHook.pkMatchOk(); } else { PkHook.pkMatchFailed(String(t).substring(0,150)); } } } catch (e2) { } if (window.PkHook) { PkHook.pkMatchCaptured(t); } } catch (e) { } }; var o = XMLHttpRequest.prototype.open, f0 = XMLHttpRequest.prototype.send; XMLHttpRequest.prototype.open = function (m, u) { this.__u = u; return o.apply(this, arguments); }; XMLHttpRequest.prototype.send = function () { var x = this; x.addEventListener(\'load\', function () { try { if (x.__u && (x.__u.indexOf(\'/pk/match\') >= 0 || x.__u.indexOf(\'/multi/match\') >= 0)) { var t = null; if (x.responseType === \'arraybuffer\' && x.response) { var u = new Uint8Array(x.response), b = \'\'; for (var k = 0; k < u.length; k++) { b += String.fromCharCode(u[k]); } t = \'AB64:\' + btoa(b); } else if (x.responseType === \'\' || x.responseType === \'text\') { t = x.responseText; } else if (typeof x.response === \'string\') { t = x.response; } else if (x.response) { t = JSON.stringify(x.response); } if (t) { s(t); } } } catch (e) { } }); return f0.apply(this, arguments); }; var f = window.fetch; if (f) { window.fetch = function () { var u = (typeof arguments[0] === \'string\') ? arguments[0] : ((arguments[0] && arguments[0].url) || \'\'); var p = f.apply(this, arguments); try { if (u && (u.indexOf(\'/pk/match\') >= 0 || u.indexOf(\'/multi/match\') >= 0)) { p.then(function (r) { try { var ct = (r.headers.get(\'content-type\') || \'\'); if (ct.indexOf(\'json\') >= 0 || ct.indexOf(\'text\') >= 0) { r.clone().text().then(function (t) { s(t); }).catch(function () { }); } else { r.clone().arrayBuffer().then(function (b) { var u2 = new Uint8Array(b), str = \'\'; for (var k = 0; k < u2.length; k++) { str += String.fromCharCode(u2[k]); } s(\'AB64:\' + btoa(str)); }).catch(function () { }); } } catch (e) { } }); } } catch (e) { } return p; }; window.__pkRetryMatch = function () { try { if (document.readyState !== \'complete\') { return \'loading\'; } var els = document.querySelectorAll(\'button,div,span,a\'); for (var i = 0; i < els.length; i++) { var el = els[i]; var tx = ((el.innerText || el.textContent || \'\') + \'\'); tx = tx.trim ? tx.trim() : tx; if (tx.length > 0 && tx.length < 14 && (tx.indexOf(\'\u91cd\u8bd5\') >= 0 || tx.indexOf(\'\u518d\u8bd5\') >= 0 || tx.indexOf(\'\u91cd\u65b0\') >= 0)) { el.click(); return \'clicked:\' + tx; } } } catch (e) { return \'err:\' + e; } try { location.reload(); return \'reload\'; } catch (e2) { return \'reloaderr:\' + e2; } }; } })(); }"

    const/4 v2, 0x0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1105
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1500()Ljava/lang/Object;

    move-result-object v0

    const-string v1, "(function(){try{ var r = (typeof window.__pkRetryMatch===\'function\') ? window.__pkRetryMatch() : \'no-fn\'; try{ if(window.PkHook){PkHook.pkLog(\'RETRY \'+r);} }catch(e2){} return r;}catch(e){return \'err:\'+e}})()"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1111
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->appContext:Landroid/content/Context;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2600()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_51

    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->appContext:Landroid/content/Context;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2600()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRetryInterval(Landroid/content/Context;)I

    move-result v0

    goto :goto_52

    :cond_51
    const/4 v0, 0x3

    .line 1112
    :goto_52
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v1

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v2, v0

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1113
    return-void
.end method
