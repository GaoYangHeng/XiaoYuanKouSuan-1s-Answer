.class Lcom/fenbi/android/leo/pk/PkHelper$10;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->startLoops(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$inject:[Ljava/lang/Runnable;

.field final synthetic val$loc0:[Ljava/lang/String;

.field final synthetic val$n:[I

.field final synthetic val$x5:Ljava/lang/Object;


# direct methods
.method constructor <init>([Ljava/lang/String;[ILjava/lang/Object;[Ljava/lang/Runnable;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 867
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$loc0:[Ljava/lang/String;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$n:[I

    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    iput-object p4, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$inject:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 870
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1700()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 874
    :cond_7
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastLocation:Ljava/lang/String;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2100()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, ""

    goto :goto_14

    :cond_10
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastLocation:Ljava/lang/String;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2100()Ljava/lang/String;

    move-result-object v0

    .line 875
    :goto_14
    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$loc0:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 876
    if-nez v1, :cond_27

    .line 877
    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$loc0:[Ljava/lang/String;

    aput-object v0, v3, v2

    .line 878
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$n:[I

    aput v2, v0, v2

    .line 883
    :cond_27
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    const-string v3, "try{window.__pkZeroUntil=Date.now()+15000}catch(e){}"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v3, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 884
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    const-string v3, "if (!window.__pkZero) { window.__pkZero = 1; (function () { window.__pkNativeST = window.setTimeout; var oST = window.__pkNativeST; var CLAMP = 12; window.setTimeout = function (fn, ms) { try { var d = +ms || 0; if (window.__pkZeroOn !== 0 && Date.now() < (window.__pkZeroUntil || 0) && d > CLAMP && d <= 4000) { ms = CLAMP; window.__pkZeroCut = (window.__pkZeroCut || 0) + 1; } } catch (e) { } return oST.call(window, fn, ms, arguments[2], arguments[3]); }; try { setInterval(function () { var h = location.href; if (h !== window.__pkLastHref) { window.__pkLastHref = h; try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(\'LOC \' + h); } } catch (e) { } } }, 1000); } catch (e) { } try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(\'ZERO-WAIT installed\'); } } catch (e) { } })(); } if(!window.__pkEarly){window.__pkEarly=1;window.__pkEarlyUntil=Date.now()+8000;window.__pkZeroOn=1;try{if(window.PkHook&&PkHook.pkLog){PkHook.pkLog(\'EARLY ready-go compress installed\');}}catch(e){}}"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v3, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 885
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    const-string v3, "if (!window.__pkHook) { window.__pkHook = 1; (function () { var s = function (t) { try { window.__pkMatchData = t; var ok=false; if (t) { var ss=String(t); if (ss.indexOf(\'AB64:\')===0) { try { var raw=atob(ss.substring(5)); ok=(raw.charAt(0)!==\'{\'); } catch (e3) { ok=true; } } else { ok=(ss.indexOf(\'examVO\')>=0 || ss.indexOf(\'pkIdStr\')>=0); } } try { if (window.PkHook) { if (ok) { PkHook.pkMatchOk(); } else { PkHook.pkMatchFailed(String(t).substring(0,150)); } } } catch (e2) { } if (window.PkHook) { PkHook.pkMatchCaptured(t); } } catch (e) { } }; var o = XMLHttpRequest.prototype.open, f0 = XMLHttpRequest.prototype.send; XMLHttpRequest.prototype.open = function (m, u) { this.__u = u; return o.apply(this, arguments); }; XMLHttpRequest.prototype.send = function () { var x = this; x.addEventListener(\'load\', function () { try { if (x.__u && (x.__u.indexOf(\'/pk/match\') >= 0 || x.__u.indexOf(\'/multi/match\') >= 0)) { var t = null; if (x.responseType === \'arraybuffer\' && x.response) { var u = new Uint8Array(x.response), b = \'\'; for (var k = 0; k < u.length; k++) { b += String.fromCharCode(u[k]); } t = \'AB64:\' + btoa(b); } else if (x.responseType === \'\' || x.responseType === \'text\') { t = x.responseText; } else if (typeof x.response === \'string\') { t = x.response; } else if (x.response) { t = JSON.stringify(x.response); } if (t) { s(t); } } } catch (e) { } }); return f0.apply(this, arguments); }; var f = window.fetch; if (f) { window.fetch = function () { var u = (typeof arguments[0] === \'string\') ? arguments[0] : ((arguments[0] && arguments[0].url) || \'\'); var p = f.apply(this, arguments); try { if (u && (u.indexOf(\'/pk/match\') >= 0 || u.indexOf(\'/multi/match\') >= 0)) { p.then(function (r) { try { var ct = (r.headers.get(\'content-type\') || \'\'); if (ct.indexOf(\'json\') >= 0 || ct.indexOf(\'text\') >= 0) { r.clone().text().then(function (t) { s(t); }).catch(function () { }); } else { r.clone().arrayBuffer().then(function (b) { var u2 = new Uint8Array(b), str = \'\'; for (var k = 0; k < u2.length; k++) { str += String.fromCharCode(u2[k]); } s(\'AB64:\' + btoa(str)); }).catch(function () { }); } } catch (e) { } }); } } catch (e) { } return p; }; window.__pkRetryMatch = function () { try { if (document.readyState !== \'complete\') { return \'loading\'; } var els = document.querySelectorAll(\'button,div,span,a\'); for (var i = 0; i < els.length; i++) { var el = els[i]; var tx = ((el.innerText || el.textContent || \'\') + \'\'); tx = tx.trim ? tx.trim() : tx; if (tx.length > 0 && tx.length < 14 && (tx.indexOf(\'\u91cd\u8bd5\') >= 0 || tx.indexOf(\'\u518d\u8bd5\') >= 0 || tx.indexOf(\'\u91cd\u65b0\') >= 0)) { el.click(); return \'clicked:\' + tx; } } } catch (e) { return \'err:\' + e; } try { location.reload(); return \'reload\'; } catch (e2) { return \'reloaderr:\' + e2; } }; } })(); }"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v3, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 889
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    const-string v3, "if (!window.__pkAuto) { window.__pkAuto = 1; (function () { function b64d(s) { var b = atob(s), u = new Uint8Array(b.length), i; for (i = 0; i < b.length; i++) { u[i] = b.charCodeAt(i); } return JSON.parse(new TextDecoder().decode(u)); } function b64e(o) { var b = new TextEncoder().encode(JSON.stringify(o)), s = \'\', i; for (i = 0; i < b.length; i++) { s += String.fromCharCode(b[i]); } return btoa(s); } function log(m) { try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(m); } } catch (e) { } } window.__pkRecv = 0; window.__pkBusy = 0; window.__pkDraw = 0; window.__pkMode = 1; window.__pkSwallow = 0; window.__pkInjectT = Date.now(); window.MathExerciseWebView = { recognize: function (p) { try { var a = (b64d(p).arguments || [])[0] || {}; var ans = a.expectedResult || []; var t = a.trigger; window.__pkSeen = (window.__pkSeen || 0) + 1; if (!ans.length) { window.__pkSwallow += 1; window.__pkEmpty = (window.__pkEmpty || 0) + 1; log(\'empty expectedResult, skip #\' + window.__pkSeen); return true; } if (!t) { log(\'no trigger #\' + window.__pkSeen); return true; } var r = String(ans[0]); window.__pkRecv += 1; window.__pkCurAns = r; window.__pkLastAns = ans; window.__pkLastRecv = Date.now(); window.__pkFastUntil = Date.now() + 400; log(\'recognize #\' + window.__pkRecv + \' ans=\' + JSON.stringify(ans) + \' ret=\' + r); var d = window.__pkFast ? 0 : (Math.min(window.__pkDelay || 8, 8) + Math.floor(Math.random() * 6)); setTimeout(function () { try { if (window[t]) { window[t](b64e([null, r])); } else { log(\'cb fn missing \' + t); } } catch (e) { log(\'cb err \' + e); } }, d); return true; } catch (e) { log(\'rec err \' + e); return true; } } }; var S1 = { \'<\': [[[.62, .32], [.5, .43], [.38, .5], [.5, .58], [.61, .68]]], \'>\': [[[.38, .32], [.5, .43], [.62, .5], [.5, .58], [.39, .68]]], \'0\': [[[.44, .32], [.35, .4], [.35, .6], [.44, .68], [.56, .68], [.65, .6], [.65, .4], [.56, .32], [.44, .32]]], \'1\': [[[.44, .37], [.53, .3], [.53, .68]]], \'2\': [[[.36, .38], [.47, .3], [.6, .34], [.56, .47], [.38, .62], [.36, .68], [.63, .68]]], \'3\': [[[.36, .33], [.57, .32], [.45, .46], [.58, .52], [.56, .63], [.44, .68], [.34, .64]]], \'4\': [[[.57, .3], [.37, .55], [.65, .55]]], \'5\': [[[.59, .31], [.4, .31], [.38, .46], [.53, .45], [.62, .55], [.54, .67], [.4, .66]]], \'6\': [[[.57, .32], [.42, .5], [.4, .63], [.51, .68], [.6, .61], [.57, .52], [.44, .51]]], \'7\': [[[.36, .32], [.62, .32], [.46, .68]]], \'8\': [[[.5, .32], [.41, .37], [.47, .47], [.56, .53], [.6, .62], [.51, .68], [.42, .62], [.46, .53], [.55, .46], [.6, .38], [.5, .32]]], \'9\': [[[.6, .44], [.45, .42], [.4, .34], [.55, .3], [.62, .41], [.58, .66]]], \'+\': [[[.5, .32], [.5, .66]], [[.33, .49], [.67, .49]]], \'-\': [[[.34, .5], [.66, .5]]], \'=\': [[[.32, .42], [.68, .42]], [[.32, .6], [.68, .6]]], \'\u00d7\': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], \'x\': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], \'*\': [[[.5, .34], [.5, .64]], [[.36, .42], [.64, .42]], [[.4, .6], [.6, .6]]], \'\u00f7\': [[[.32, .5], [.68, .5]], [[.5, .35], [.5, .37]], [[.5, .63], [.5, .65]]], \'/\': [[[.62, .3], [.38, .7]]], \':\': [[[.5, .4], [.5, .41]], [[.5, .6], [.5, .61]]] }; var FALLBACK = [[[.38, .58], [.44, .36], [.54, .38], [.58, .54], [.5, .66], [.42, .62]]]; function charStrokes(ch) { return S1[ch] || FALLBACK; } function jitter(v, amp) { return v + (Math.random() * 2 - 1) * amp; } function rnd(a, b) { return a + Math.random() * (b - a); } function crPt(p0, p1, p2, p3, t) { var t2 = t * t, t3 = t2 * t; return [0.5 * (2 * p1[0] + (-p0[0] + p2[0]) * t + (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 + (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3), 0.5 * (2 * p1[1] + (-p0[1] + p2[1]) * t + (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 + (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)]; } function smooth(raw, seg) { if (!raw || !raw.length) { return [[.5, .5], [.52, .55]]; } if (raw.length < 2) { return [[raw[0][0], raw[0][1]], [raw[0][0] + .012, raw[0][1] + .018]]; } var ext = [raw[0]].concat(raw, [raw[raw.length - 1]]), o = [], i, s, t; for (i = 1; i < ext.length - 2; i++) { for (s = 0; s < seg; s++) { t = s / seg; o.push(crPt(ext[i - 1], ext[i], ext[i + 1], ext[i + 2], t)); } } o.push(raw[raw.length - 1]); return o; } function buildStrokes(ans, r) { var it = (window.__pkInt || 50) / 100; var HF = (window.__pkHuman ? 1.8 : 1.2) + it * (window.__pkHuman ? 2.2 : 1.6); var n = 18 + Math.floor(Math.random() * 8); window.__pkPts = 9 + Math.floor(Math.random() * 3); var w = Math.min(.46, .32 + Math.random() * .14), h = .24 + Math.random() * .18; var cx = .5 + rnd(-.09, .09), cy = .5 + rnd(-.07, .07); var a0 = rnd(0, 6.283), dir = Math.random() < .5 ? 1 : -1; var kind = Math.floor(Math.random() * 3), sweep = 2.2 + Math.random() * 1.1; var amp = .38 + Math.random() * .2; var pts = [], i, t, x, y, w1 = rnd(0, 6.283), w2 = rnd(0, 6.283), ang, seg, tri; for (i = 0; i < n; i++) { t = i / (n - 1); if (kind === 0) { x = cx + (t - .5) * w * 1.5 + Math.sin(t * 9.4 + a0) * w * amp; y = cy + Math.sin(t * 11.2 + a0 * 1.7) * h * 1.15 * dir; } else if (kind === 1) { ang = a0 + t * sweep * dir; x = cx + Math.cos(ang) * w * .7 + Math.sin(t * 6.1 + a0) * w * .12; y = cy + Math.sin(ang) * h * 1.35; } else { tri = t < .5 ? t * 2 : (1 - t) * 2; x = cx + (t - .5) * w * 1.5 + Math.sin(t * 13.7 + a0) * w * .22; y = cy + (tri - .5) * h * 1.7 * dir + Math.sin(t * 7.3 + a0) * h * .35; } x += Math.sin(t * 15.1 + w1) * .018 * HF + rnd(-.006, .006) * HF; y += Math.sin(t * 17.7 + w2) * .022 * HF + rnd(-.007, .007) * HF; pts.push({ x: r.left + r.width * Math.max(.05, Math.min(.95, x)), y: r.top + r.height * Math.max(.07, Math.min(.93, y)) }); } pts[0].x += rnd(-3, 3) * HF; pts[0].y += rnd(-3, 3) * HF; var lp = pts[pts.length - 1]; lp.x += rnd(-3, 3) * HF; lp.y += rnd(-3, 3) * HF; return [pts]; } function padCanvas() { var l = document.querySelectorAll(\'canvas\'), pads = [], others = [], i, c, r, ta; for (i = 0; i < l.length; i++) { c = l[i]; r = c.getBoundingClientRect(); if (r.width < 100 || r.height < 50) { continue; } ta = (c.style && c.style.touchAction) ? c.style.touchAction : \'\'; if (ta === \'none\') { pads.push({ el: c, r: r }); } else { others.push({ el: c, r: r }); } } if (pads.length) { return pads[0]; } others.sort(function (a, b) { return b.r.width * b.r.height - a.r.width * a.r.height; }); return others[0] || null; } function mev(type, x, y, buttons) { var e; try { e = new MouseEvent(type, { bubbles: true, cancelable: true, view: window, clientX: x, clientY: y, screenX: x, screenY: y, button: 0, buttons: buttons, detail: 0 }); } catch (err) { e = document.createEvent(\'MouseEvents\'); e.initMouseEvent(type, true, true, window, 0, x, y, x, y, false, false, false, false, 0, null); } return e; } function mkTouch(el, x, y) { if (typeof Touch === \'function\') { try { return new Touch({ identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, screenY: y, radiusX: 6, radiusY: 6, force: .4 + Math.random() * .2 }); } catch (e) { } } return { identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, screenY: y, force: .5 }; } function tev(el, type, x, y) { var t = mkTouch(el, x, y); var last = (type === \'touchend\'); var ini = { bubbles: true, cancelable: true, touches: last ? [] : [t], targetTouches: last ? [] : [t], changedTouches: [t] }; var e; try { e = new TouchEvent(type, ini); } catch (err) { e = document.createEvent(\'Event\'); e.initEvent(type, true, true); e.touches = ini.touches; e.targetTouches = ini.targetTouches; e.changedTouches = ini.changedTouches; } return e; } function down(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchstart\', x, y)); } else { c.dispatchEvent(mev(\'mousedown\', x, y, 1)); } } function move(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchmove\', x, y)); } else { c.dispatchEvent(mev(\'mousemove\', x, y, 1)); } } function up(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchend\', x, y)); } else { c.dispatchEvent(mev(\'mouseup\', x, y, 0)); } } function write(ans, done) { var nst = window.__pkNativeST || window.setTimeout; var tries = 0; function attempt() { var pad = padCanvas(); if (!pad) { if (tries++ < 12) { nst(attempt, 4); return; } done(false); return; } var strokes = buildStrokes(ans, pad.r), pts = strokes && strokes[0]; var finished = false; function finish(ok) { if (!finished) { finished = true; window.__pkDoneAt = Date.now(); done(ok); } } if (!pts || pts.length < 2) { finish(false); return; } var NT = window.__pkPts || 12; if (NT < 6) { NT = 6; } if (NT > 16) { NT = 16; } if (pts.length > NT) { var q = [], stp = (pts.length - 1) / (NT - 1), z; for (z = 0; z < NT - 1; z++) { q.push(pts[Math.round(z * stp)]); } q.push(pts[pts.length - 1]); pts = q; } window.__pkTurn = (window.__pkTurn || 0) + 1; window.__pkWriteAt = Date.now(); try { down(pad.el, pts[0].x, pts[0].y); var j, n2 = pts.length; for (j = 1; j < n2; j++) { (function (k) { nst(function () { try { move(pad.el, pts[k].x, pts[k].y); if (k === n2 - 1) { up(pad.el, pts[k].x, pts[k].y); nst(function () { finish(true); }, 0); } } catch (e) { log(\'write step err \' + e); finish(false); } }, 12 * k + (Math.random() < .5 ? 0 : 1)); })(j); } } catch (e) { log(\'write err \' + e); finish(false); } } attempt(); } window.__pkWrite = write; if (!window.__pkClearHook) { window.__pkClearHook = 1; try { var CP = window.CanvasRenderingContext2D && CanvasRenderingContext2D.prototype; if (CP && CP.clearRect) { var ocr = CP.clearRect; CP.clearRect = function (x, y, w, h) { try { if (w > 100 && h > 50) { window.__pkClearN = (window.__pkClearN || 0) + 1; window.__pkClearAt = Date.now(); } } catch (e) { } return ocr.apply(this, arguments); }; } } catch (e) { } } window.__pkAutoStart = function (iv, max) { if (window.__pkTimer) { log(\'already running, skip restart\'); return \'running\'; } window.__pkOk = 0; window.__pkRecv = 0; window.__pkSeen = 0; window.__pkTurn = 0; window.__pkBusy = 0; window.__pkDraw = 0; window.__pkSwallow = 0; window.__pkEmpty = 0; window.__pkMode = 1; window.__pkStartT = Date.now(); window.__pkProbeAt = 0; window.__pkTimer = setInterval(function () { if (window.__pkBusy) { return; } if (location.href.indexOf(\'leo-web-oral-pk/\') < 0 || location.href.indexOf(\'result.html\') >= 0 || location.href.indexOf(\'report.html\') >= 0) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'left battle page, stop\'); return; } var now = Date.now(); if (window.__pkOk >= max) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'done ok=\' + window.__pkOk); return; } if (window.__pkRecv > 0 && now - (window.__pkLastRecv || 0) > 6000) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'idle 6s, stop ok=\' + window.__pkOk); return; } var clr = window.__pkClearN || 0; if (window.__pkTurn > 0 && clr <= (window.__pkClearSeen || 0) && now - (window.__pkDoneAt || window.__pkWriteAt || 0) < 500) { return; } window.__pkClearSeen = clr; var ans = window.__pkCurAns || \'\'; if (!ans) { window.__pkNoAns = (window.__pkNoAns || 0) + 1; } window.__pkBusy = 1; window.__pkDraw += 1; write(ans, function (ok) { window.__pkBusy = 0; if (ok) { window.__pkOk = (window.__pkOk || 0) + 1; } log(\'write #\' + window.__pkDraw + \' ok=\' + (ok ? 1 : 0) + \' okcnt=\' + window.__pkOk); }); }, iv); return \'ok\'; }; })(); }"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v3, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 899
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    const-string v3, "try{if(location.href.indexOf(\'leo-web-oral-pk/\')>=0&&location.href.indexOf(\'result.html\')<0){if(!window.__pkForce){window.__pkForce=1;(function(){function log(m){try{if(window.PkHook&&PkHook.pkLog){PkHook.pkLog(m);}}catch(e){}}var op=JSON.parse;function fix(o,d){if(!o||typeof o!==\'object\'||d>6){return;}var k,v;for(k in o){try{v=o[k];if(v&&typeof v===\'object\'){fix(v,d+1);}else if(typeof v===\'boolean\'){if(v===false&&/^(is)?(correct|right|ok|pass|win|success|rightAnswer)$/i.test(k)){o[k]=true;log(\'FORCE \'+k+\'=true\');}}else if(typeof v===\'number\'){if(v===0&&/^(is)?(correct|rightCount|rightNum|rightCnt|score)$/i.test(k)){o[k]=1;log(\'FORCE \'+k+\'=1\');}}}catch(e){}}}JSON.parse=function(s,r){var rr=op.call(this,s,r);try{fix(rr,0);}catch(e){}return rr;};log(\'FORCE right on\');})();}}}catch(e){try{PkHook.pkLog(\'DIAG err \'+e)}catch(_e){}}"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v3, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 906
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$x5:Ljava/lang/Object;

    const-string v3, "try{window.__pkFast=1;window.__pkDelay=0;window.__pkHuman=0;var h=location.href;if(window.__pkAutoStart&&!window.__pkTimer&&h.indexOf(\'leo-web-oral-pk/\')>=0&&h.indexOf(\'result.html\')<0&&h.indexOf(\'report.html\')<0&&h.indexOf(\'/pk.html\')<0){window.__pkAutoStart(4,80)}}catch(e){}"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v3, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 913
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$n:[I

    aget v3, v0, v2

    add-int/lit8 v3, v3, 0x1

    aput v3, v0, v2

    .line 914
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$inject:[Ljava/lang/Runnable;

    aget-object v3, v3, v2

    if-nez v1, :cond_66

    const-wide/16 v1, 0x3c

    goto :goto_74

    :cond_66
    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$10;->val$n:[I

    aget v1, v1, v2

    const/16 v2, 0x8

    if-gt v1, v2, :cond_71

    const/16 v1, 0x96

    goto :goto_73

    :cond_71
    const/16 v1, 0x258

    :goto_73
    int-to-long v1, v1

    :goto_74
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 915
    return-void
.end method
