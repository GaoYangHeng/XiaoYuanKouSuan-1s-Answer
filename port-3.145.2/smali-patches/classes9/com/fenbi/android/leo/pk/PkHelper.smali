.class public Lcom/fenbi/android/leo/pk/PkHelper;
.super Ljava/lang/Object;
.source "PkHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;
    }
.end annotation


# static fields
.field private static final AUTO_ANSWER_JS:Ljava/lang/String; = "if (!window.__pkAuto) { window.__pkAuto = 1; (function () { function b64d(s) { var b = atob(s), u = new Uint8Array(b.length), i; for (i = 0; i < b.length; i++) { u[i] = b.charCodeAt(i); } return JSON.parse(new TextDecoder().decode(u)); } function b64e(o) { var b = new TextEncoder().encode(JSON.stringify(o)), s = \'\', i; for (i = 0; i < b.length; i++) { s += String.fromCharCode(b[i]); } return btoa(s); } function log(m) { try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(m); } } catch (e) { } } window.__pkRecv = 0; window.__pkBusy = 0; window.__pkDraw = 0; window.__pkMode = 1; window.__pkSwallow = 0; window.__pkInjectT = Date.now(); window.MathExerciseWebView = { recognize: function (p) { try { var a = (b64d(p).arguments || [])[0] || {}; var ans = a.expectedResult || []; var t = a.trigger; window.__pkSeen = (window.__pkSeen || 0) + 1; if (!ans.length) { window.__pkSwallow += 1; window.__pkEmpty = (window.__pkEmpty || 0) + 1; log(\'empty expectedResult, skip #\' + window.__pkSeen); return true; } if (!t) { log(\'no trigger #\' + window.__pkSeen); return true; } var r = String(ans[0]); window.__pkRecv += 1; window.__pkCurAns = r; window.__pkLastAns = ans; window.__pkLastRecv = Date.now(); window.__pkFastUntil = Date.now() + 400; log(\'recognize #\' + window.__pkRecv + \' ans=\' + JSON.stringify(ans) + \' ret=\' + r); var d = window.__pkFast ? 0 : (Math.min(window.__pkDelay || 8, 8) + Math.floor(Math.random() * 6)); setTimeout(function () { try { if (window[t]) { window[t](b64e([null, r])); } else { log(\'cb fn missing \' + t); } } catch (e) { log(\'cb err \' + e); } }, d); return true; } catch (e) { log(\'rec err \' + e); return true; } } }; var S1 = { \'<\': [[[.62, .32], [.5, .43], [.38, .5], [.5, .58], [.61, .68]]], \'>\': [[[.38, .32], [.5, .43], [.62, .5], [.5, .58], [.39, .68]]], \'0\': [[[.44, .32], [.35, .4], [.35, .6], [.44, .68], [.56, .68], [.65, .6], [.65, .4], [.56, .32], [.44, .32]]], \'1\': [[[.44, .37], [.53, .3], [.53, .68]]], \'2\': [[[.36, .38], [.47, .3], [.6, .34], [.56, .47], [.38, .62], [.36, .68], [.63, .68]]], \'3\': [[[.36, .33], [.57, .32], [.45, .46], [.58, .52], [.56, .63], [.44, .68], [.34, .64]]], \'4\': [[[.57, .3], [.37, .55], [.65, .55]]], \'5\': [[[.59, .31], [.4, .31], [.38, .46], [.53, .45], [.62, .55], [.54, .67], [.4, .66]]], \'6\': [[[.57, .32], [.42, .5], [.4, .63], [.51, .68], [.6, .61], [.57, .52], [.44, .51]]], \'7\': [[[.36, .32], [.62, .32], [.46, .68]]], \'8\': [[[.5, .32], [.41, .37], [.47, .47], [.56, .53], [.6, .62], [.51, .68], [.42, .62], [.46, .53], [.55, .46], [.6, .38], [.5, .32]]], \'9\': [[[.6, .44], [.45, .42], [.4, .34], [.55, .3], [.62, .41], [.58, .66]]], \'+\': [[[.5, .32], [.5, .66]], [[.33, .49], [.67, .49]]], \'-\': [[[.34, .5], [.66, .5]]], \'=\': [[[.32, .42], [.68, .42]], [[.32, .6], [.68, .6]]], \'\u00d7\': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], \'x\': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], \'*\': [[[.5, .34], [.5, .64]], [[.36, .42], [.64, .42]], [[.4, .6], [.6, .6]]], \'\u00f7\': [[[.32, .5], [.68, .5]], [[.5, .35], [.5, .37]], [[.5, .63], [.5, .65]]], \'/\': [[[.62, .3], [.38, .7]]], \':\': [[[.5, .4], [.5, .41]], [[.5, .6], [.5, .61]]] }; var FALLBACK = [[[.38, .58], [.44, .36], [.54, .38], [.58, .54], [.5, .66], [.42, .62]]]; function charStrokes(ch) { return S1[ch] || FALLBACK; } function jitter(v, amp) { return v + (Math.random() * 2 - 1) * amp; } function rnd(a, b) { return a + Math.random() * (b - a); } function crPt(p0, p1, p2, p3, t) { var t2 = t * t, t3 = t2 * t; return [0.5 * (2 * p1[0] + (-p0[0] + p2[0]) * t + (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 + (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3), 0.5 * (2 * p1[1] + (-p0[1] + p2[1]) * t + (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 + (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)]; } function smooth(raw, seg) { if (!raw || !raw.length) { return [[.5, .5], [.52, .55]]; } if (raw.length < 2) { return [[raw[0][0], raw[0][1]], [raw[0][0] + .012, raw[0][1] + .018]]; } var ext = [raw[0]].concat(raw, [raw[raw.length - 1]]), o = [], i, s, t; for (i = 1; i < ext.length - 2; i++) { for (s = 0; s < seg; s++) { t = s / seg; o.push(crPt(ext[i - 1], ext[i], ext[i + 1], ext[i + 2], t)); } } o.push(raw[raw.length - 1]); return o; } function buildStrokes(ans, r) { var it = (window.__pkInt || 50) / 100; var HF = (window.__pkHuman ? 1.8 : 1.2) + it * (window.__pkHuman ? 2.2 : 1.6); var n = 18 + Math.floor(Math.random() * 8); window.__pkPts = 9 + Math.floor(Math.random() * 3); var w = Math.min(.46, .32 + Math.random() * .14), h = .24 + Math.random() * .18; var cx = .5 + rnd(-.09, .09), cy = .5 + rnd(-.07, .07); var a0 = rnd(0, 6.283), dir = Math.random() < .5 ? 1 : -1; var kind = Math.floor(Math.random() * 3), sweep = 2.2 + Math.random() * 1.1; var amp = .38 + Math.random() * .2; var pts = [], i, t, x, y, w1 = rnd(0, 6.283), w2 = rnd(0, 6.283), ang, seg, tri; for (i = 0; i < n; i++) { t = i / (n - 1); if (kind === 0) { x = cx + (t - .5) * w * 1.5 + Math.sin(t * 9.4 + a0) * w * amp; y = cy + Math.sin(t * 11.2 + a0 * 1.7) * h * 1.15 * dir; } else if (kind === 1) { ang = a0 + t * sweep * dir; x = cx + Math.cos(ang) * w * .7 + Math.sin(t * 6.1 + a0) * w * .12; y = cy + Math.sin(ang) * h * 1.35; } else { tri = t < .5 ? t * 2 : (1 - t) * 2; x = cx + (t - .5) * w * 1.5 + Math.sin(t * 13.7 + a0) * w * .22; y = cy + (tri - .5) * h * 1.7 * dir + Math.sin(t * 7.3 + a0) * h * .35; } x += Math.sin(t * 15.1 + w1) * .018 * HF + rnd(-.006, .006) * HF; y += Math.sin(t * 17.7 + w2) * .022 * HF + rnd(-.007, .007) * HF; pts.push({ x: r.left + r.width * Math.max(.05, Math.min(.95, x)), y: r.top + r.height * Math.max(.07, Math.min(.93, y)) }); } pts[0].x += rnd(-3, 3) * HF; pts[0].y += rnd(-3, 3) * HF; var lp = pts[pts.length - 1]; lp.x += rnd(-3, 3) * HF; lp.y += rnd(-3, 3) * HF; return [pts]; } function padCanvas() { var l = document.querySelectorAll(\'canvas\'), pads = [], others = [], i, c, r, ta; for (i = 0; i < l.length; i++) { c = l[i]; r = c.getBoundingClientRect(); if (r.width < 100 || r.height < 50) { continue; } ta = (c.style && c.style.touchAction) ? c.style.touchAction : \'\'; if (ta === \'none\') { pads.push({ el: c, r: r }); } else { others.push({ el: c, r: r }); } } if (pads.length) { return pads[0]; } others.sort(function (a, b) { return b.r.width * b.r.height - a.r.width * a.r.height; }); return others[0] || null; } function mev(type, x, y, buttons) { var e; try { e = new MouseEvent(type, { bubbles: true, cancelable: true, view: window, clientX: x, clientY: y, screenX: x, screenY: y, button: 0, buttons: buttons, detail: 0 }); } catch (err) { e = document.createEvent(\'MouseEvents\'); e.initMouseEvent(type, true, true, window, 0, x, y, x, y, false, false, false, false, 0, null); } return e; } function mkTouch(el, x, y) { if (typeof Touch === \'function\') { try { return new Touch({ identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, screenY: y, radiusX: 6, radiusY: 6, force: .4 + Math.random() * .2 }); } catch (e) { } } return { identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, screenY: y, force: .5 }; } function tev(el, type, x, y) { var t = mkTouch(el, x, y); var last = (type === \'touchend\'); var ini = { bubbles: true, cancelable: true, touches: last ? [] : [t], targetTouches: last ? [] : [t], changedTouches: [t] }; var e; try { e = new TouchEvent(type, ini); } catch (err) { e = document.createEvent(\'Event\'); e.initEvent(type, true, true); e.touches = ini.touches; e.targetTouches = ini.targetTouches; e.changedTouches = ini.changedTouches; } return e; } function down(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchstart\', x, y)); } else { c.dispatchEvent(mev(\'mousedown\', x, y, 1)); } } function move(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchmove\', x, y)); } else { c.dispatchEvent(mev(\'mousemove\', x, y, 1)); } } function up(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchend\', x, y)); } else { c.dispatchEvent(mev(\'mouseup\', x, y, 0)); } } function write(ans, done) { var nst = window.__pkNativeST || window.setTimeout; var tries = 0; function attempt() { var pad = padCanvas(); if (!pad) { if (tries++ < 12) { nst(attempt, 4); return; } done(false); return; } var strokes = buildStrokes(ans, pad.r), pts = strokes && strokes[0]; var finished = false; function finish(ok) { if (!finished) { finished = true; window.__pkDoneAt = Date.now(); done(ok); } } if (!pts || pts.length < 2) { finish(false); return; } var NT = window.__pkPts || 12; if (NT < 6) { NT = 6; } if (NT > 16) { NT = 16; } if (pts.length > NT) { var q = [], stp = (pts.length - 1) / (NT - 1), z; for (z = 0; z < NT - 1; z++) { q.push(pts[Math.round(z * stp)]); } q.push(pts[pts.length - 1]); pts = q; } window.__pkTurn = (window.__pkTurn || 0) + 1; window.__pkWriteAt = Date.now(); try { down(pad.el, pts[0].x, pts[0].y); var j, n2 = pts.length; for (j = 1; j < n2; j++) { (function (k) { nst(function () { try { move(pad.el, pts[k].x, pts[k].y); if (k === n2 - 1) { up(pad.el, pts[k].x, pts[k].y); nst(function () { finish(true); }, 0); } } catch (e) { log(\'write step err \' + e); finish(false); } }, 12 * k + (Math.random() < .5 ? 0 : 1)); })(j); } } catch (e) { log(\'write err \' + e); finish(false); } } attempt(); } window.__pkWrite = write; if (!window.__pkClearHook) { window.__pkClearHook = 1; try { var CP = window.CanvasRenderingContext2D && CanvasRenderingContext2D.prototype; if (CP && CP.clearRect) { var ocr = CP.clearRect; CP.clearRect = function (x, y, w, h) { try { if (w > 100 && h > 50) { window.__pkClearN = (window.__pkClearN || 0) + 1; window.__pkClearAt = Date.now(); } } catch (e) { } return ocr.apply(this, arguments); }; } } catch (e) { } } window.__pkAutoStart = function (iv, max) { if (window.__pkTimer) { log(\'already running, skip restart\'); return \'running\'; } window.__pkOk = 0; window.__pkRecv = 0; window.__pkSeen = 0; window.__pkTurn = 0; window.__pkBusy = 0; window.__pkDraw = 0; window.__pkSwallow = 0; window.__pkEmpty = 0; window.__pkMode = 1; window.__pkStartT = Date.now(); window.__pkProbeAt = 0; window.__pkTimer = setInterval(function () { if (window.__pkBusy) { return; } if (location.href.indexOf(\'leo-web-oral-pk/\') < 0 || location.href.indexOf(\'result.html\') >= 0 || location.href.indexOf(\'report.html\') >= 0) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'left battle page, stop\'); return; } var now = Date.now(); if (window.__pkOk >= max) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'done ok=\' + window.__pkOk); return; } if (window.__pkRecv > 0 && now - (window.__pkLastRecv || 0) > 6000) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'idle 6s, stop ok=\' + window.__pkOk); return; } var clr = window.__pkClearN || 0; if (window.__pkTurn > 0 && clr <= (window.__pkClearSeen || 0) && now - (window.__pkDoneAt || window.__pkWriteAt || 0) < 500) { return; } window.__pkClearSeen = clr; var ans = window.__pkCurAns || \'\'; if (!ans) { window.__pkNoAns = (window.__pkNoAns || 0) + 1; } window.__pkBusy = 1; window.__pkDraw += 1; write(ans, function (ok) { window.__pkBusy = 0; if (ok) { window.__pkOk = (window.__pkOk || 0) + 1; } log(\'write #\' + window.__pkDraw + \' ok=\' + (ok ? 1 : 0) + \' okcnt=\' + window.__pkOk); }); }, iv); return \'ok\'; }; })(); }"

.field private static final DIAG_JS:Ljava/lang/String; = "try{if(location.href.indexOf(\'leo-web-oral-pk/\')>=0&&location.href.indexOf(\'result.html\')<0){if(!window.__pkForce){window.__pkForce=1;(function(){function log(m){try{if(window.PkHook&&PkHook.pkLog){PkHook.pkLog(m);}}catch(e){}}var op=JSON.parse;function fix(o,d){if(!o||typeof o!==\'object\'||d>6){return;}var k,v;for(k in o){try{v=o[k];if(v&&typeof v===\'object\'){fix(v,d+1);}else if(typeof v===\'boolean\'){if(v===false&&/^(is)?(correct|right|ok|pass|win|success|rightAnswer)$/i.test(k)){o[k]=true;log(\'FORCE \'+k+\'=true\');}}else if(typeof v===\'number\'){if(v===0&&/^(is)?(correct|rightCount|rightNum|rightCnt|score)$/i.test(k)){o[k]=1;log(\'FORCE \'+k+\'=1\');}}}catch(e){}}}JSON.parse=function(s,r){var rr=op.call(this,s,r);try{fix(rr,0);}catch(e){}return rr;};log(\'FORCE right on\');})();}}}catch(e){try{PkHook.pkLog(\'DIAG err \'+e)}catch(_e){}}"

.field private static final EARLY_JS:Ljava/lang/String; = "if(!window.__pkEarly){window.__pkEarly=1;window.__pkEarlyUntil=Date.now()+8000;window.__pkZeroOn=1;try{if(window.PkHook&&PkHook.pkLog){PkHook.pkLog(\'EARLY ready-go compress installed\');}}catch(e){}}"

.field private static final HOOK_JS:Ljava/lang/String; = "if (!window.__pkHook) { window.__pkHook = 1; (function () { var s = function (t) { try { window.__pkMatchData = t; var ok=false; if (t) { var ss=String(t); if (ss.indexOf(\'AB64:\')===0) { try { var raw=atob(ss.substring(5)); ok=(raw.charAt(0)!==\'{\'); } catch (e3) { ok=true; } } else { ok=(ss.indexOf(\'examVO\')>=0 || ss.indexOf(\'pkIdStr\')>=0); } } try { if (window.PkHook) { if (ok) { PkHook.pkMatchOk(); } else { PkHook.pkMatchFailed(String(t).substring(0,150)); } } } catch (e2) { } if (window.PkHook) { PkHook.pkMatchCaptured(t); } } catch (e) { } }; var o = XMLHttpRequest.prototype.open, f0 = XMLHttpRequest.prototype.send; XMLHttpRequest.prototype.open = function (m, u) { this.__u = u; return o.apply(this, arguments); }; XMLHttpRequest.prototype.send = function () { var x = this; x.addEventListener(\'load\', function () { try { if (x.__u && (x.__u.indexOf(\'/pk/match\') >= 0 || x.__u.indexOf(\'/multi/match\') >= 0)) { var t = null; if (x.responseType === \'arraybuffer\' && x.response) { var u = new Uint8Array(x.response), b = \'\'; for (var k = 0; k < u.length; k++) { b += String.fromCharCode(u[k]); } t = \'AB64:\' + btoa(b); } else if (x.responseType === \'\' || x.responseType === \'text\') { t = x.responseText; } else if (typeof x.response === \'string\') { t = x.response; } else if (x.response) { t = JSON.stringify(x.response); } if (t) { s(t); } } } catch (e) { } }); return f0.apply(this, arguments); }; var f = window.fetch; if (f) { window.fetch = function () { var u = (typeof arguments[0] === \'string\') ? arguments[0] : ((arguments[0] && arguments[0].url) || \'\'); var p = f.apply(this, arguments); try { if (u && (u.indexOf(\'/pk/match\') >= 0 || u.indexOf(\'/multi/match\') >= 0)) { p.then(function (r) { try { var ct = (r.headers.get(\'content-type\') || \'\'); if (ct.indexOf(\'json\') >= 0 || ct.indexOf(\'text\') >= 0) { r.clone().text().then(function (t) { s(t); }).catch(function () { }); } else { r.clone().arrayBuffer().then(function (b) { var u2 = new Uint8Array(b), str = \'\'; for (var k = 0; k < u2.length; k++) { str += String.fromCharCode(u2[k]); } s(\'AB64:\' + btoa(str)); }).catch(function () { }); } } catch (e) { } }); } } catch (e) { } return p; }; window.__pkRetryMatch = function () { try { if (document.readyState !== \'complete\') { return \'loading\'; } var els = document.querySelectorAll(\'button,div,span,a\'); for (var i = 0; i < els.length; i++) { var el = els[i]; var tx = ((el.innerText || el.textContent || \'\') + \'\'); tx = tx.trim ? tx.trim() : tx; if (tx.length > 0 && tx.length < 14 && (tx.indexOf(\'\u91cd\u8bd5\') >= 0 || tx.indexOf(\'\u518d\u8bd5\') >= 0 || tx.indexOf(\'\u91cd\u65b0\') >= 0)) { el.click(); return \'clicked:\' + tx; } } } catch (e) { return \'err:\' + e; } try { location.reload(); return \'reload\'; } catch (e2) { return \'reloaderr:\' + e2; } }; } })(); }"

.field private static final KICK_BUDGET:I = 0x50

.field private static final MATCH_KEY:Ljava/lang/String; = "/pk/match"

.field private static final PK_PAGE_KEY:Ljava/lang/String; = "leo-web-oral-pk/"

.field private static final ST_ARMED:I = 0x1

.field private static final ST_DONE:I = 0x2

.field private static final ST_IDLE:I = 0x0

.field private static final SUBMIT_PATH:Ljava/lang/String; = "/leo-game-pk/android/math/pk/submit"

.field private static final ZERO_WAIT_JS:Ljava/lang/String; = "if (!window.__pkZero) { window.__pkZero = 1; (function () { window.__pkNativeST = window.setTimeout; var oST = window.__pkNativeST; var CLAMP = 12; window.setTimeout = function (fn, ms) { try { var d = +ms || 0; if (window.__pkZeroOn !== 0 && Date.now() < (window.__pkZeroUntil || 0) && d > CLAMP && d <= 4000) { ms = CLAMP; window.__pkZeroCut = (window.__pkZeroCut || 0) + 1; } } catch (e) { } return oST.call(window, fn, ms, arguments[2], arguments[3]); }; try { setInterval(function () { var h = location.href; if (h !== window.__pkLastHref) { window.__pkLastHref = h; try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(\'LOC \' + h); } } catch (e) { } } }, 1000); } catch (e) { } try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(\'ZERO-WAIT installed\'); } } catch (e) { } })(); } "

.field private static appContext:Landroid/content/Context;

.field private static volatile autoSubmitted:Z

.field private static button:Lcom/fenbi/android/leo/pk/PkFloatButton;

.field private static final buttons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/fenbi/android/leo/pk/PkFloatButton;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile currentWebView:Ljava/lang/Object;

.field private static final engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

.field private static errCode:Ljava/lang/String;

.field private static volatile lastError:Ljava/lang/String;

.field private static volatile lastFastWriteAt:J

.field private static volatile lastLocation:Ljava/lang/String;

.field private static lastMatchUrl:Ljava/lang/String;

.field private static volatile lastRecvCount:I

.field private static volatile lastSubmittedPkId:Ljava/lang/String;

.field private static lastToast:Landroid/widget/Toast;

.field private static final main:Landroid/os/Handler;

.field private static volatile retryCount:I

.field private static retryLoop:Ljava/lang/Runnable;

.field private static volatile state:I

.field private static volatile submitting:Z

.field private static volatile watchOn:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    .line 63
    new-instance v0, Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-direct {v0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;-><init>()V

    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    .line 65
    const-string v0, ""

    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastLocation:Ljava/lang/String;

    .line 67
    const/4 v1, 0x0

    sput v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastRecvCount:I

    .line 69
    sput v1, Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I

    .line 70
    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    .line 71
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    .line 985
    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;

    .line 999
    sput v1, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    .line 1003
    sput-boolean v1, Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z

    .line 1213
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastFastWriteAt:J

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)Lcom/fenbi/android/leo/pk/PkFloatButton;
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->findButton(Landroid/app/Activity;)Lcom/fenbi/android/leo/pk/PkFloatButton;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;)Ljava/lang/Object;
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1000(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 26
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100()Lcom/fenbi/android/leo/pk/PkFloatButton;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;

    return-object v0
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1202(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 26
    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->stack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Landroid/app/Activity;)V
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->onCaptured(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1500()Ljava/lang/Object;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1502(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .line 26
    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$1600()Ljava/lang/Object;
    .registers 1

    .line 26
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->bridgeObj()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1700()Z
    .registers 1

    .line 26
    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z

    return v0
.end method

.method static synthetic access$1702(Z)Z
    .registers 1

    .line 26
    sput-boolean p0, Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z

    return p0
.end method

.method static synthetic access$1800(Ljava/lang/Object;)V
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->startLoops(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$1900()Lcom/fenbi/android/leo/pk/PkAnswerEngine;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    return-object v0
.end method

.method static synthetic access$200(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->wvUrl(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2000()V
    .registers 0

    .line 26
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->startRetryLoop()V

    return-void
.end method

.method static synthetic access$2100()Ljava/lang/String;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastLocation:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2102(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 26
    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastLocation:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2202(I)I
    .registers 1

    .line 26
    sput p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastRecvCount:I

    return p0
.end method

.method static synthetic access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V
    .registers 3

    .line 26
    invoke-static {p0, p1, p2}, Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$2400()I
    .registers 1

    .line 26
    sget v0, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    return v0
.end method

.method static synthetic access$2402(I)I
    .registers 1

    .line 26
    sput p0, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    return p0
.end method

.method static synthetic access$2502(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .registers 1

    .line 26
    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2600()Landroid/content/Context;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->appContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$2700()Ljava/util/List;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$2800()Z
    .registers 1

    .line 26
    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    return v0
.end method

.method static synthetic access$2802(Z)Z
    .registers 1

    .line 26
    sput-boolean p0, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    return p0
.end method

.method static synthetic access$2900()Z
    .registers 1

    .line 26
    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    return v0
.end method

.method static synthetic access$2902(Z)Z
    .registers 1

    .line 26
    sput-boolean p0, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    return p0
.end method

.method static synthetic access$300(Ljava/lang/String;)Z
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->isMathPkPage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3000()V
    .registers 0

    .line 26
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->disableAuto()V

    return-void
.end method

.method static synthetic access$3100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 26
    invoke-static {p0, p1, p2}, Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Landroid/app/Activity;)V
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->armCallback(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$3300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 26
    invoke-static {p0, p1, p2}, Lcom/fenbi/android/leo/pk/PkHelper;->setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Landroid/app/Activity;)V
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->startFastWrite(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$3500(Lorg/json/JSONObject;)Z
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->submit(Lorg/json/JSONObject;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3602(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 26
    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastSubmittedPkId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3700()Ljava/lang/String;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3702(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 26
    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 26
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/pk/PkHelper;->attachInner(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .registers 1

    .line 26
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$600(Landroid/app/Activity;)V
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->handleMainClick(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$700()V
    .registers 0

    .line 26
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->stopRetryLoop()V

    return-void
.end method

.method static synthetic access$800(ZLjava/lang/String;)V
    .registers 2

    .line 26
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/pk/PkHelper;->showRetryBar(ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$900()I
    .registers 1

    .line 26
    sget v0, Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I

    return v0
.end method

.method static synthetic access$902(I)I
    .registers 1

    .line 26
    sput p0, Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I

    return p0
.end method

.method static synthetic access$908()I
    .registers 2

    .line 26
    sget v0, Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I

    return v0
.end method

.method private static armCallback(Landroid/app/Activity;)V
    .registers 2

    .line 1130
    new-instance v0, Lcom/fenbi/android/leo/pk/PkHelper$13;

    invoke-direct {v0, p0}, Lcom/fenbi/android/leo/pk/PkHelper$13;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->onExamCaptured:Ljava/lang/Runnable;

    .line 1136
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 5

    .line 168
    const-string v0, "PkHelper"

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->appContext:Landroid/content/Context;

    .line 169
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->extractUrl(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    .line 170
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "attach url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->isMathPkPage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 172
    invoke-static {p0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->attachInner(Landroid/app/Activity;Ljava/lang/String;)V

    .line 173
    return-void

    .line 177
    :cond_2c
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->probeAndAttach(Landroid/app/Activity;)V
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_30

    .line 180
    goto :goto_47

    .line 178
    :catchall_30
    move-exception p0

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "attach err "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :goto_47
    return-void
.end method

.method private static attachInner(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 10

    .line 236
    const-string v0, "PkHelper"

    .line 238
    :try_start_2
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->wvUrl(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 239
    if-eqz v1, :cond_15

    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_16

    if-eqz v2, :cond_15

    .line 240
    move-object p1, v1

    .line 243
    :cond_15
    goto :goto_17

    .line 242
    :catchall_16
    move-exception v1

    .line 246
    :goto_17
    :try_start_17
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->stopRetryLoop()V

    .line 247
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->dropButtonsOfOtherActivity(Landroid/app/Activity;)V

    .line 248
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->findButton(Landroid/app/Activity;)Lcom/fenbi/android/leo/pk/PkFloatButton;

    move-result-object v1

    .line 249
    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    .line 252
    sput-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;
    :try_end_26
    .catchall {:try_start_17 .. :try_end_26} :catchall_106

    .line 254
    :try_start_26
    invoke-virtual {v1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->show()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    .line 256
    :goto_29
    goto :goto_68

    .line 255
    :catchall_2a
    move-exception v1

    goto :goto_29

    .line 258
    :cond_2c
    :try_start_2c
    new-instance v1, Lcom/fenbi/android/leo/pk/PkFloatButton;

    new-instance v3, Lcom/fenbi/android/leo/pk/PkHelper$2;

    invoke-direct {v3, p0}, Lcom/fenbi/android/leo/pk/PkHelper$2;-><init>(Landroid/app/Activity;)V

    new-instance v4, Lcom/fenbi/android/leo/pk/PkHelper$3;

    invoke-direct {v4, p0}, Lcom/fenbi/android/leo/pk/PkHelper$3;-><init>(Landroid/app/Activity;)V

    invoke-direct {v1, p0, v3, v4}, Lcom/fenbi/android/leo/pk/PkFloatButton;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    sput-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;

    .line 270
    :goto_3d
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v3, 0xc

    if-le v1, v3, :cond_4d

    .line 271
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_3d

    .line 273
    :cond_4d
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    sget-object v3, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;

    new-instance v3, Lcom/fenbi/android/leo/pk/PkHelper$4;

    invoke-direct {v3, p0}, Lcom/fenbi/android/leo/pk/PkHelper$4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->setOnRetryCancel(Ljava/lang/Runnable;)V

    .line 283
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v3, Lcom/fenbi/android/leo/pk/PkHelper$5;

    invoke-direct {v3, p0}, Lcom/fenbi/android/leo/pk/PkHelper$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 296
    :goto_68
    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->isBattlePage(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_a0

    .line 301
    sput-boolean v2, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    .line 302
    sput-boolean v2, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    .line 303
    const/4 v1, 0x0

    sput-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastSubmittedPkId:Ljava/lang/String;

    .line 304
    sput v2, Lcom/fenbi/android/leo/pk/PkHelper;->lastRecvCount:I

    .line 305
    sput v2, Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I

    .line 306
    invoke-static {v2, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->showRetryBar(ZLjava/lang/String;)V

    .line 310
    sget v1, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_84

    .line 311
    sput v3, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    .line 313
    :cond_84
    const-wide/16 v4, 0x0

    sput-wide v4, Lcom/fenbi/android/leo/pk/PkHelper;->lastFastWriteAt:J

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "enter battle page, reset submit flags state="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v4, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    :cond_a0
    sget v1, Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    :try_end_a2
    .catchall {:try_start_2c .. :try_end_a2} :catchall_106

    const-string v4, "\u81ea\u52a8\u4e2d\u00b7\u70b9\u6b64\u5173\u95ed"

    const-string v5, ""

    if-ne v1, v3, :cond_b9

    :try_start_a8
    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->isBattlePage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b9

    .line 319
    invoke-static {p0, v4, v5}, Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    new-instance p1, Lcom/fenbi/android/leo/pk/PkHelper$6;

    invoke-direct {p1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$6;-><init>(Landroid/app/Activity;)V

    sput-object p1, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->onExamCaptured:Ljava/lang/Runnable;

    goto :goto_102

    .line 326
    :cond_b9
    sget v1, Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    :try_end_bb
    .catchall {:try_start_a8 .. :try_end_bb} :catchall_106

    const-string v6, "\u5df2\u5c31\u7eea\u00b7\u70b9\u6b64\u5173\u95ed"

    const-string v7, "pk.html"

    if-ne v1, v3, :cond_cd

    if-eqz p1, :cond_cd

    :try_start_c3
    invoke-virtual {p1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_cd

    .line 327
    invoke-static {p0, v6, v5}, Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_102

    .line 328
    :cond_cd
    sget v1, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    if-nez v1, :cond_102

    if-eqz p1, :cond_102

    .line 329
    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->isBattlePage(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_df

    invoke-virtual {p1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_102

    .line 330
    :cond_df
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getAutoArm(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_102

    .line 332
    sput v3, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    .line 333
    sput-boolean v2, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    .line 334
    sput-boolean v2, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    .line 335
    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$7;

    invoke-direct {v1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$7;-><init>(Landroid/app/Activity;)V

    sput-object v1, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->onExamCaptured:Ljava/lang/Runnable;

    .line 341
    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->isBattlePage(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f9

    goto :goto_fa

    :cond_f9
    move-object v4, v6

    :goto_fa
    invoke-static {p0, v4, v5}, Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    const-string p1, "auto-armed by settings"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    :cond_102
    :goto_102
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->installHook(Landroid/app/Activity;)V
    :try_end_105
    .catchall {:try_start_c3 .. :try_end_105} :catchall_106

    .line 347
    goto :goto_11d

    .line 345
    :catchall_106
    move-exception p0

    .line 346
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "attach err "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    :goto_11d
    return-void
.end method

.method private static bridgeObj()Ljava/lang/Object;
    .registers 1

    .line 793
    new-instance v0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;

    invoke-direct {v0}, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;-><init>()V

    return-object v0
.end method

.method public static copyError(Landroid/app/Activity;)V
    .registers 4

    .line 1573
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1574
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5c0f\u733f\u53e3\u7b971\u79d2\u7b54\u9898\u62a5\u9519\uff1a\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setText(Ljava/lang/CharSequence;)V

    .line 1575
    const-string v0, "\u62a5\u9519\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f"

    invoke-static {p0, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    .line 1578
    goto :goto_2c

    .line 1576
    :catchall_26
    move-exception v0

    .line 1577
    const-string v0, "\u590d\u5236\u5931\u8d25"

    invoke-static {p0, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 1579
    :goto_2c
    return-void
.end method

.method private static disableAuto()V
    .registers 5

    .line 1195
    const-string v0, "PkHelper"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;

    .line 1196
    if-eqz v2, :cond_c

    .line 1197
    const-string v3, "(function(){try{if(window.__pkTimer){clearInterval(window.__pkTimer);window.__pkTimer=null;}window.__pkBusy=1;return \'ok\';}catch(e){return \'err:\'+e}})()"

    invoke-static {v2, v3, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1202
    :cond_c
    const-string v2, "auto disabled by user"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_12

    .line 1205
    goto :goto_29

    .line 1203
    :catchall_12
    move-exception v2

    .line 1204
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "disableAuto err "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1206
    :goto_29
    sput v1, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    .line 1207
    sput-boolean v1, Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z

    .line 1208
    sput-boolean v1, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    .line 1209
    sput-boolean v1, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    .line 1210
    return-void
.end method

.method private static dropButtonsOfOtherActivity(Landroid/app/Activity;)V
    .registers 7

    .line 138
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_8
    if-ltz v0, :cond_65

    .line 139
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fenbi/android/leo/pk/PkFloatButton;

    .line 141
    :try_start_12
    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->getHostActivity()Landroid/app/Activity;

    move-result-object v3
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_5c

    .line 142
    if-ne v3, p0, :cond_19

    .line 143
    goto :goto_62

    .line 147
    :cond_19
    if-eqz v3, :cond_2d

    :try_start_1b
    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-nez v4, :cond_2d

    invoke-virtual {v3}, Landroid/app/Activity;->isDestroyed()Z

    move-result v4
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_2a

    if-eqz v4, :cond_28

    goto :goto_2d

    :cond_28
    const/4 v4, 0x0

    goto :goto_2e

    .line 148
    :catchall_2a
    move-exception v4

    .line 149
    move v4, v1

    goto :goto_2f

    .line 147
    :cond_2d
    :goto_2d
    move v4, v1

    .line 150
    :goto_2e
    nop

    .line 153
    :goto_2f
    :try_start_2f
    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->hide()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    .line 155
    goto :goto_34

    .line 154
    :catchall_33
    move-exception v2

    .line 156
    :goto_34
    :try_start_34
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 157
    if-nez v4, :cond_5b

    .line 158
    const-string v2, "PkHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "drop stale button of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5b
    .catchall {:try_start_34 .. :try_end_5b} :catchall_5c

    .line 162
    :cond_5b
    goto :goto_62

    .line 160
    :catchall_5c
    move-exception v2

    .line 161
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 138
    :goto_62
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 164
    :cond_65
    return-void
.end method

.method private static evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    .registers 11

    .line 816
    const-string v0, "PkHelper"

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v2, :cond_61

    aget-object v5, v1, v4

    .line 817
    const-string v6, "evaluateJavascript"

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5e

    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    array-length v6, v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_5e

    .line 818
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    aget-object v6, v6, v3

    const-class v7, Ljava/lang/String;
    :try_end_2d
    .catchall {:try_start_2 .. :try_end_2d} :catchall_80

    if-ne v6, v7, :cond_5e

    .line 819
    nop

    .line 821
    const/4 v1, 0x0

    :try_start_31
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v2

    const/4 v4, 0x1

    aget-object v2, v2, v4

    .line 822
    invoke-virtual {v2}, Ljava/lang/Class;->isInterface()Z

    move-result v6

    if-eqz v6, :cond_53

    .line 823
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    new-array v4, v4, [Ljava/lang/Class;

    aput-object v2, v4, v3

    new-instance v2, Lcom/fenbi/android/leo/pk/PkHelper$9;

    invoke-direct {v2, p2}, Lcom/fenbi/android/leo/pk/PkHelper$9;-><init>(Z)V

    invoke-static {v6, v4, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1
    :try_end_53
    .catchall {:try_start_31 .. :try_end_53} :catchall_54

    .line 852
    :cond_53
    goto :goto_56

    .line 850
    :catchall_54
    move-exception p2

    .line 851
    nop

    .line 853
    :goto_56
    :try_start_56
    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v5, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 854
    return-void

    .line 816
    :cond_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 857
    :cond_61
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evaluateJavascript not found on "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7f
    .catchall {:try_start_56 .. :try_end_7f} :catchall_80

    .line 860
    goto :goto_97

    .line 858
    :catchall_80
    move-exception p0

    .line 859
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "evalJs err "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    :goto_97
    return-void
.end method

.method private static extractUrl(Landroid/app/Activity;)Ljava/lang/String;
    .registers 9

    .line 352
    const-string v0, "PkHelper"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    .line 353
    if-nez p0, :cond_a

    .line 354
    return-object v1

    .line 356
    :cond_a
    const-string v2, "url"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 357
    if-nez v2, :cond_18

    .line 358
    const-string v2, "pagePath"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 360
    :cond_18
    if-nez v2, :cond_20

    .line 361
    const-string v2, "path"

    invoke-virtual {p0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 363
    :cond_20
    if-nez v2, :cond_26

    .line 364
    invoke-virtual {p0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v2

    .line 366
    :cond_26
    if-nez v2, :cond_77

    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_77

    .line 367
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_77

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 368
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 369
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_76

    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    const-string v7, "pk.html"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_76

    .line 370
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "attach hit extra key="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    check-cast v5, Ljava/lang/String;
    :try_end_75
    .catchall {:try_start_3 .. :try_end_75} :catchall_78

    return-object v5

    .line 373
    :cond_76
    goto :goto_3a

    .line 375
    :cond_77
    return-object v2

    .line 376
    :catchall_78
    move-exception p0

    .line 377
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "extractUrl err "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    return-object v1
.end method

.method private static fetchResultDetail()V
    .registers 9

    .line 1432
    const-string v0, "PkHelper"

    :try_start_2
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v1}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getPkIdStr()Ljava/lang/String;

    move-result-object v1

    .line 1433
    if-eqz v1, :cond_e2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_12

    goto/16 :goto_e2

    .line 1437
    :cond_12
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->lastMatchUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/fenbi/android/leo/pk/PkHelper;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1438
    if-nez v2, :cond_1c

    const-string v2, "https://xyks.yuanfudao.com"

    .line 1439
    :cond_1c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/leo-game-pk/android/math/pk/history/detail?pkIdStr="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1440
    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v3, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v2

    .line 1441
    sget-object v3, Lzo/i;->a:Lzo/i;

    invoke-virtual {v3}, Lzo/i;->s()Lokhttp3/OkHttpClient;

    move-result-object v3

    .line 1442
    invoke-virtual {v3, v2}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v2

    invoke-interface {v2}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v2

    .line 1443
    invoke-virtual {v2}, Lokhttp3/Response;->code()I

    move-result v3

    .line 1444
    const-string v4, ""
    :try_end_58
    .catchall {:try_start_2 .. :try_end_58} :catchall_e8

    .line 1446
    const/4 v5, 0x0

    :try_start_59
    invoke-virtual {v2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v6

    .line 1447
    if-eqz v6, :cond_72

    .line 1448
    invoke-virtual {v6}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v4

    .line 1449
    new-instance v6, Ljava/lang/String;

    array-length v7, v4

    const/16 v8, 0x7d0

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const-string v8, "UTF-8"

    invoke-direct {v6, v4, v5, v7, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_71
    .catchall {:try_start_59 .. :try_end_71} :catchall_73

    move-object v4, v6

    .line 1453
    :cond_72
    goto :goto_87

    .line 1451
    :catchall_73
    move-exception v4

    .line 1452
    :try_start_74
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "readErr "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1454
    :goto_87
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "RESULT code="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " pkIdStr="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    nop

    :goto_a8
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v5, v1, :cond_de

    .line 1456
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RESULT_BODY["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit16 v6, v5, 0x384

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1455
    move v5, v6

    goto :goto_a8

    .line 1458
    :cond_de
    invoke-virtual {v2}, Lokhttp3/Response;->close()V

    .line 1461
    goto :goto_ff

    .line 1434
    :cond_e2
    :goto_e2
    const-string v1, "RESULT pkIdStr empty"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e7
    .catchall {:try_start_74 .. :try_end_e7} :catchall_e8

    .line 1435
    return-void

    .line 1459
    :catchall_e8
    move-exception v1

    .line 1460
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RESULT err "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1462
    :goto_ff
    return-void
.end method

.method private static findButton(Landroid/app/Activity;)Lcom/fenbi/android/leo/pk/PkFloatButton;
    .registers 5

    .line 42
    const/4 v0, 0x0

    if-eqz p0, :cond_29

    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    if-nez v1, :cond_8

    goto :goto_29

    .line 45
    :cond_8
    const/4 v1, 0x0

    :goto_9
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 46
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/fenbi/android/leo/pk/PkFloatButton;

    .line 48
    if-eqz v2, :cond_24

    :try_start_1b
    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->getHostActivity()Landroid/app/Activity;

    move-result-object v3
    :try_end_1f
    .catchall {:try_start_1b .. :try_end_1f} :catchall_22

    if-ne v3, p0, :cond_24

    .line 49
    return-object v2

    .line 51
    :catchall_22
    move-exception v2

    goto :goto_25

    .line 52
    :cond_24
    nop

    .line 45
    :goto_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 54
    :cond_28
    return-object v0

    .line 43
    :cond_29
    :goto_29
    return-object v0
.end method

.method private static findWebView(Landroid/app/Activity;)Landroid/webkit/WebView;
    .registers 5

    .line 934
    const v0, 0x1020002

    const/4 v1, 0x0

    :try_start_4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    .line 935
    if-nez p0, :cond_d

    .line 936
    return-object v1

    .line 938
    :cond_d
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    .line 939
    invoke-virtual {v0, p0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 940
    :goto_15
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_40

    .line 941
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 942
    instance-of v2, p0, Landroid/webkit/WebView;

    if-eqz v2, :cond_28

    .line 943
    check-cast p0, Landroid/webkit/WebView;

    return-object p0

    .line 945
    :cond_28
    instance-of v2, p0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_3f

    .line 946
    check-cast p0, Landroid/view/ViewGroup;

    .line 947
    const/4 v2, 0x0

    :goto_2f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_3f

    .line 948
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_3c
    .catchall {:try_start_4 .. :try_end_3c} :catchall_41

    .line 947
    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    .line 951
    :cond_3f
    goto :goto_15

    .line 954
    :cond_40
    goto :goto_5a

    .line 952
    :catchall_41
    move-exception p0

    .line 953
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "findWebView err "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PkHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 955
    :goto_5a
    return-object v1
.end method

.method public static getLastError()Ljava/lang/String;
    .registers 1

    .line 1560
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method private static getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;
    .registers 6

    .line 801
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getWebApp"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 802
    if-eqz v0, :cond_2a

    .line 803
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "getWebView"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_2b

    .line 804
    if-eqz v0, :cond_2a

    .line 805
    return-object v0

    .line 810
    :cond_2a
    goto :goto_44

    .line 808
    :catchall_2b
    move-exception v0

    .line 809
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getWebApp path err "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PkHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    :goto_44
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->findWebView(Landroid/app/Activity;)Landroid/webkit/WebView;

    move-result-object p0

    return-object p0
.end method

.method private static gotoResultPage()V
    .registers 5

    .line 1525
    const-string v0, "PkHelper"

    :try_start_2
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v1}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getPkIdStr()Ljava/lang/String;

    move-result-object v1

    .line 1526
    if-nez v1, :cond_10

    .line 1527
    const-string v1, "gotoResult skip pk null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1528
    return-void

    .line 1530
    :cond_10
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->lastMatchUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/fenbi/android/leo/pk/PkHelper;->subjectOfMatch(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1531
    sget-object v3, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v4, Lcom/fenbi/android/leo/pk/PkHelper$19;

    invoke-direct {v4, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper$19;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_20
    .catchall {:try_start_2 .. :try_end_20} :catchall_21

    .line 1556
    goto :goto_38

    .line 1554
    :catchall_21
    move-exception v1

    .line 1555
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "gotoResult err "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1557
    :goto_38
    return-void
.end method

.method private static handleMainClick(Landroid/app/Activity;)V
    .registers 3

    .line 1139
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$14;

    invoke-direct {v1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$14;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1186
    return-void
.end method

.method private static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1582
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1584
    :cond_4
    :try_start_4
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1585
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "://"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_4 .. :try_end_28} :catchall_29

    return-object p0

    .line 1586
    :catchall_29
    move-exception p0

    .line 1587
    return-object v0
.end method

.method private static installHook(Landroid/app/Activity;)V
    .registers 3

    .line 703
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$8;

    invoke-direct {v1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$8;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 734
    return-void
.end method

.method public static interceptResponse(Lokhttp3/Response;)Lokhttp3/Response;
    .registers 7

    .line 967
    const-string v0, "PkHelper"

    :try_start_2
    invoke-virtual {p0}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object v1

    .line 968
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->isMatchUrl(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 969
    sput-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastMatchUrl:Ljava/lang/String;

    .line 970
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MATCH hit "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 971
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    .line 972
    if-eqz v1, :cond_6e

    .line 973
    invoke-virtual {v1}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v2

    .line 974
    sget-object v3, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v3, v2}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->handleEncryptedResponse([B)Lorg/json/JSONObject;

    move-result-object v3

    .line 975
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MATCH examVO="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v3, :cond_4c

    const-string v3, "NULL"

    goto :goto_4e

    :cond_4c
    const-string v3, "ok"

    :goto_4e
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    invoke-virtual {p0}, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;

    move-result-object v0

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v1

    invoke-static {v1, v2}, Lokhttp3/ResponseBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;

    move-result-object p0
    :try_end_6d
    .catchall {:try_start_2 .. :try_end_6d} :catchall_6f

    return-object p0

    .line 981
    :cond_6e
    goto :goto_89

    .line 979
    :catchall_6f
    move-exception v0

    .line 980
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u62e6\u622a\u5f02\u5e38: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->stack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    .line 982
    :goto_89
    return-object p0
.end method

.method private static isBattlePage(Ljava/lang/String;)Z
    .registers 3

    .line 112
    const/4 v0, 0x0

    if-eqz p0, :cond_29

    const-string v1, "leo-web-oral-pk/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_c

    goto :goto_29

    .line 113
    :cond_c
    const-string v1, "result.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "report.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_28

    .line 114
    :cond_1d
    const-string v1, "/pk.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_26

    return v0

    .line 115
    :cond_26
    const/4 p0, 0x1

    return p0

    .line 113
    :cond_28
    :goto_28
    return v0

    .line 112
    :cond_29
    :goto_29
    return v0
.end method

.method private static isMatchUrl(Ljava/lang/String;)Z
    .registers 3

    .line 126
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 127
    :cond_4
    const-string v1, "/pk/match"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 128
    const-string v1, "/pk/multi/match"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1c

    .line 129
    const-string v1, "/final/pk/match"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    :cond_1c
    const/4 v0, 0x1

    .line 127
    :cond_1d
    return v0
.end method

.method private static isMathPkPage(Ljava/lang/String;)Z
    .registers 3

    .line 93
    const/4 v0, 0x0

    if-eqz p0, :cond_32

    const-string v1, "leo-web-oral-pk/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_32

    .line 96
    :cond_c
    const-string v1, "english-words.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "english-word-match.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_31

    .line 101
    :cond_1d
    const-string v1, "result.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_30

    const-string v1, "report.html"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2e

    goto :goto_30

    .line 104
    :cond_2e
    const/4 p0, 0x1

    return p0

    .line 102
    :cond_30
    :goto_30
    return v0

    .line 97
    :cond_31
    :goto_31
    return v0

    .line 94
    :cond_32
    :goto_32
    return v0
.end method

.method private static onCaptured(Landroid/app/Activity;)V
    .registers 7

    .line 1216
    sget v0, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2a

    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    if-nez v0, :cond_2a

    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    if-eqz v0, :cond_e

    goto :goto_2a

    .line 1222
    :cond_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1223
    sget-wide v2, Lcom/fenbi/android/leo/pk/PkHelper;->lastFastWriteAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v2, v2, v4

    if-gez v2, :cond_1d

    .line 1224
    return-void

    .line 1226
    :cond_1d
    sput-wide v0, Lcom/fenbi/android/leo/pk/PkHelper;->lastFastWriteAt:J

    .line 1227
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$15;

    invoke-direct {v1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$15;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1235
    return-void

    .line 1217
    :cond_2a
    :goto_2a
    return-void
.end method

.method private static probeAndAttach(Landroid/app/Activity;)V
    .registers 3

    .line 198
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 201
    const-string v1, "WebApp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1f

    const-string v1, "WebView"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1f

    .line 202
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1f

    .line 203
    return-void

    .line 205
    :cond_1f
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$1;

    invoke-direct {v1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 229
    return-void
.end method

.method private static setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 988
    sput-object p1, Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;

    .line 989
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    .line 990
    sget-object p2, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;

    if-eqz p2, :cond_2e

    .line 991
    sget-object p2, Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2b

    :cond_29
    const-string p1, "\u590d\u5236\u62a5\u9519"

    :cond_2b
    invoke-virtual {p2, p1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->setCopyLabel(Ljava/lang/String;)V

    .line 993
    :cond_2e
    sget-object p1, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 994
    return-void
.end method

.method private static setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 1061
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    :goto_8
    if-ltz p0, :cond_24

    .line 1062
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fenbi/android/leo/pk/PkFloatButton;

    .line 1064
    :try_start_12
    invoke-virtual {v0, p1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->setAnswerLabel(Ljava/lang/String;)V

    .line 1065
    if-eqz p2, :cond_1a

    .line 1066
    invoke-virtual {v0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->setCopyLabel(Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_12 .. :try_end_1a} :catchall_1b

    .line 1070
    :cond_1a
    goto :goto_21

    .line 1068
    :catchall_1b
    move-exception v0

    .line 1069
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1061
    :goto_21
    add-int/lit8 p0, p0, -0x1

    goto :goto_8

    .line 1072
    :cond_24
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "state="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget p2, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " ui="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PkHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1073
    return-void
.end method

.method private static showRetryBar(ZLjava/lang/String;)V
    .registers 4

    .line 1077
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_1f

    .line 1078
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/fenbi/android/leo/pk/PkFloatButton;

    .line 1080
    :try_start_12
    invoke-virtual {v1, p0, p1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->showRetryBar(ZLjava/lang/String;)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    .line 1083
    goto :goto_1c

    .line 1081
    :catchall_16
    move-exception v1

    .line 1082
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 1077
    :goto_1c
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 1085
    :cond_1f
    return-void
.end method

.method private static stack(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 4

    .line 1592
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 1593
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 1594
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static startFastWrite(Landroid/app/Activity;)V
    .registers 9

    .line 1243
    const-string v0, "PkHelper"

    const/4 v1, 0x0

    :try_start_3
    sput v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastRecvCount:I

    .line 1244
    const-string v2, "\u81ea\u52a8\u4e2d\u00b7\u70b9\u6b64\u5173\u95ed"

    const-string v3, ""

    invoke-static {p0, v2, v3}, Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1249
    if-nez p0, :cond_10

    const/4 v2, 0x0

    goto :goto_14

    :cond_10
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v2

    .line 1250
    :goto_14
    if-nez v2, :cond_18

    .line 1251
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;

    .line 1253
    :cond_18
    nop

    .line 1254
    sput-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;

    .line 1255
    if-nez v2, :cond_25

    .line 1256
    const-string v1, "E09"

    const-string v2, "\u627e\u4e0d\u5230\u5bf9\u5c40 WebView\uff0c\u8bf7\u9000\u51fa\u91cd\u8fdb\u5bf9\u5c40\u9875\u518d\u70b9\u4e00\u6b21"

    invoke-static {p0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1257
    return-void

    .line 1262
    :cond_25
    sget-object v3, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v3}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getQuestionCount()I

    move-result v3

    if-lez v3, :cond_34

    sget-object v3, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v3}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getQuestionCount()I

    move-result v3

    goto :goto_36

    :cond_34
    const/16 v3, 0x1e

    .line 1263
    :goto_36
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRoundTime(Landroid/content/Context;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    div-int/2addr v4, v3

    .line 1264
    add-int/lit8 v4, v4, -0x32

    const/16 v5, 0xa

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1265
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "window.__pkDelay="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ";window.__pkHuman="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1267
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getHumanStroke(Landroid/content/Context;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_63

    move v6, v7

    goto :goto_64

    :cond_63
    move v6, v1

    :goto_64
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ";window.__pkInt="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1268
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getIntensity(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ";window.__pkFast="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1270
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getHumanStroke(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_83

    move v7, v1

    :cond_83
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ";"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1265
    invoke-static {v2, v5, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1271
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "settings delay="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (cap 60 in JS) roundTime="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1272
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRoundTime(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, "s q="

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1271
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1273
    const-string p0, "try{window.__pkZeroUntil=Date.now()+15000}catch(e){}"

    invoke-static {v2, p0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1274
    const-string p0, "if (!window.__pkZero) { window.__pkZero = 1; (function () { window.__pkNativeST = window.setTimeout; var oST = window.__pkNativeST; var CLAMP = 12; window.setTimeout = function (fn, ms) { try { var d = +ms || 0; if (window.__pkZeroOn !== 0 && Date.now() < (window.__pkZeroUntil || 0) && d > CLAMP && d <= 4000) { ms = CLAMP; window.__pkZeroCut = (window.__pkZeroCut || 0) + 1; } } catch (e) { } return oST.call(window, fn, ms, arguments[2], arguments[3]); }; try { setInterval(function () { var h = location.href; if (h !== window.__pkLastHref) { window.__pkLastHref = h; try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(\'LOC \' + h); } } catch (e) { } } }, 1000); } catch (e) { } try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(\'ZERO-WAIT installed\'); } } catch (e) { } })(); } if (!window.__pkAuto) { window.__pkAuto = 1; (function () { function b64d(s) { var b = atob(s), u = new Uint8Array(b.length), i; for (i = 0; i < b.length; i++) { u[i] = b.charCodeAt(i); } return JSON.parse(new TextDecoder().decode(u)); } function b64e(o) { var b = new TextEncoder().encode(JSON.stringify(o)), s = \'\', i; for (i = 0; i < b.length; i++) { s += String.fromCharCode(b[i]); } return btoa(s); } function log(m) { try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog(m); } } catch (e) { } } window.__pkRecv = 0; window.__pkBusy = 0; window.__pkDraw = 0; window.__pkMode = 1; window.__pkSwallow = 0; window.__pkInjectT = Date.now(); window.MathExerciseWebView = { recognize: function (p) { try { var a = (b64d(p).arguments || [])[0] || {}; var ans = a.expectedResult || []; var t = a.trigger; window.__pkSeen = (window.__pkSeen || 0) + 1; if (!ans.length) { window.__pkSwallow += 1; window.__pkEmpty = (window.__pkEmpty || 0) + 1; log(\'empty expectedResult, skip #\' + window.__pkSeen); return true; } if (!t) { log(\'no trigger #\' + window.__pkSeen); return true; } var r = String(ans[0]); window.__pkRecv += 1; window.__pkCurAns = r; window.__pkLastAns = ans; window.__pkLastRecv = Date.now(); window.__pkFastUntil = Date.now() + 400; log(\'recognize #\' + window.__pkRecv + \' ans=\' + JSON.stringify(ans) + \' ret=\' + r); var d = window.__pkFast ? 0 : (Math.min(window.__pkDelay || 8, 8) + Math.floor(Math.random() * 6)); setTimeout(function () { try { if (window[t]) { window[t](b64e([null, r])); } else { log(\'cb fn missing \' + t); } } catch (e) { log(\'cb err \' + e); } }, d); return true; } catch (e) { log(\'rec err \' + e); return true; } } }; var S1 = { \'<\': [[[.62, .32], [.5, .43], [.38, .5], [.5, .58], [.61, .68]]], \'>\': [[[.38, .32], [.5, .43], [.62, .5], [.5, .58], [.39, .68]]], \'0\': [[[.44, .32], [.35, .4], [.35, .6], [.44, .68], [.56, .68], [.65, .6], [.65, .4], [.56, .32], [.44, .32]]], \'1\': [[[.44, .37], [.53, .3], [.53, .68]]], \'2\': [[[.36, .38], [.47, .3], [.6, .34], [.56, .47], [.38, .62], [.36, .68], [.63, .68]]], \'3\': [[[.36, .33], [.57, .32], [.45, .46], [.58, .52], [.56, .63], [.44, .68], [.34, .64]]], \'4\': [[[.57, .3], [.37, .55], [.65, .55]]], \'5\': [[[.59, .31], [.4, .31], [.38, .46], [.53, .45], [.62, .55], [.54, .67], [.4, .66]]], \'6\': [[[.57, .32], [.42, .5], [.4, .63], [.51, .68], [.6, .61], [.57, .52], [.44, .51]]], \'7\': [[[.36, .32], [.62, .32], [.46, .68]]], \'8\': [[[.5, .32], [.41, .37], [.47, .47], [.56, .53], [.6, .62], [.51, .68], [.42, .62], [.46, .53], [.55, .46], [.6, .38], [.5, .32]]], \'9\': [[[.6, .44], [.45, .42], [.4, .34], [.55, .3], [.62, .41], [.58, .66]]], \'+\': [[[.5, .32], [.5, .66]], [[.33, .49], [.67, .49]]], \'-\': [[[.34, .5], [.66, .5]]], \'=\': [[[.32, .42], [.68, .42]], [[.32, .6], [.68, .6]]], \'\u00d7\': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], \'x\': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], \'*\': [[[.5, .34], [.5, .64]], [[.36, .42], [.64, .42]], [[.4, .6], [.6, .6]]], \'\u00f7\': [[[.32, .5], [.68, .5]], [[.5, .35], [.5, .37]], [[.5, .63], [.5, .65]]], \'/\': [[[.62, .3], [.38, .7]]], \':\': [[[.5, .4], [.5, .41]], [[.5, .6], [.5, .61]]] }; var FALLBACK = [[[.38, .58], [.44, .36], [.54, .38], [.58, .54], [.5, .66], [.42, .62]]]; function charStrokes(ch) { return S1[ch] || FALLBACK; } function jitter(v, amp) { return v + (Math.random() * 2 - 1) * amp; } function rnd(a, b) { return a + Math.random() * (b - a); } function crPt(p0, p1, p2, p3, t) { var t2 = t * t, t3 = t2 * t; return [0.5 * (2 * p1[0] + (-p0[0] + p2[0]) * t + (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 + (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3), 0.5 * (2 * p1[1] + (-p0[1] + p2[1]) * t + (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 + (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)]; } function smooth(raw, seg) { if (!raw || !raw.length) { return [[.5, .5], [.52, .55]]; } if (raw.length < 2) { return [[raw[0][0], raw[0][1]], [raw[0][0] + .012, raw[0][1] + .018]]; } var ext = [raw[0]].concat(raw, [raw[raw.length - 1]]), o = [], i, s, t; for (i = 1; i < ext.length - 2; i++) { for (s = 0; s < seg; s++) { t = s / seg; o.push(crPt(ext[i - 1], ext[i], ext[i + 1], ext[i + 2], t)); } } o.push(raw[raw.length - 1]); return o; } function buildStrokes(ans, r) { var it = (window.__pkInt || 50) / 100; var HF = (window.__pkHuman ? 1.8 : 1.2) + it * (window.__pkHuman ? 2.2 : 1.6); var n = 18 + Math.floor(Math.random() * 8); window.__pkPts = 9 + Math.floor(Math.random() * 3); var w = Math.min(.46, .32 + Math.random() * .14), h = .24 + Math.random() * .18; var cx = .5 + rnd(-.09, .09), cy = .5 + rnd(-.07, .07); var a0 = rnd(0, 6.283), dir = Math.random() < .5 ? 1 : -1; var kind = Math.floor(Math.random() * 3), sweep = 2.2 + Math.random() * 1.1; var amp = .38 + Math.random() * .2; var pts = [], i, t, x, y, w1 = rnd(0, 6.283), w2 = rnd(0, 6.283), ang, seg, tri; for (i = 0; i < n; i++) { t = i / (n - 1); if (kind === 0) { x = cx + (t - .5) * w * 1.5 + Math.sin(t * 9.4 + a0) * w * amp; y = cy + Math.sin(t * 11.2 + a0 * 1.7) * h * 1.15 * dir; } else if (kind === 1) { ang = a0 + t * sweep * dir; x = cx + Math.cos(ang) * w * .7 + Math.sin(t * 6.1 + a0) * w * .12; y = cy + Math.sin(ang) * h * 1.35; } else { tri = t < .5 ? t * 2 : (1 - t) * 2; x = cx + (t - .5) * w * 1.5 + Math.sin(t * 13.7 + a0) * w * .22; y = cy + (tri - .5) * h * 1.7 * dir + Math.sin(t * 7.3 + a0) * h * .35; } x += Math.sin(t * 15.1 + w1) * .018 * HF + rnd(-.006, .006) * HF; y += Math.sin(t * 17.7 + w2) * .022 * HF + rnd(-.007, .007) * HF; pts.push({ x: r.left + r.width * Math.max(.05, Math.min(.95, x)), y: r.top + r.height * Math.max(.07, Math.min(.93, y)) }); } pts[0].x += rnd(-3, 3) * HF; pts[0].y += rnd(-3, 3) * HF; var lp = pts[pts.length - 1]; lp.x += rnd(-3, 3) * HF; lp.y += rnd(-3, 3) * HF; return [pts]; } function padCanvas() { var l = document.querySelectorAll(\'canvas\'), pads = [], others = [], i, c, r, ta; for (i = 0; i < l.length; i++) { c = l[i]; r = c.getBoundingClientRect(); if (r.width < 100 || r.height < 50) { continue; } ta = (c.style && c.style.touchAction) ? c.style.touchAction : \'\'; if (ta === \'none\') { pads.push({ el: c, r: r }); } else { others.push({ el: c, r: r }); } } if (pads.length) { return pads[0]; } others.sort(function (a, b) { return b.r.width * b.r.height - a.r.width * a.r.height; }); return others[0] || null; } function mev(type, x, y, buttons) { var e; try { e = new MouseEvent(type, { bubbles: true, cancelable: true, view: window, clientX: x, clientY: y, screenX: x, screenY: y, button: 0, buttons: buttons, detail: 0 }); } catch (err) { e = document.createEvent(\'MouseEvents\'); e.initMouseEvent(type, true, true, window, 0, x, y, x, y, false, false, false, false, 0, null); } return e; } function mkTouch(el, x, y) { if (typeof Touch === \'function\') { try { return new Touch({ identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, screenY: y, radiusX: 6, radiusY: 6, force: .4 + Math.random() * .2 }); } catch (e) { } } return { identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, screenY: y, force: .5 }; } function tev(el, type, x, y) { var t = mkTouch(el, x, y); var last = (type === \'touchend\'); var ini = { bubbles: true, cancelable: true, touches: last ? [] : [t], targetTouches: last ? [] : [t], changedTouches: [t] }; var e; try { e = new TouchEvent(type, ini); } catch (err) { e = document.createEvent(\'Event\'); e.initEvent(type, true, true); e.touches = ini.touches; e.targetTouches = ini.targetTouches; e.changedTouches = ini.changedTouches; } return e; } function down(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchstart\', x, y)); } else { c.dispatchEvent(mev(\'mousedown\', x, y, 1)); } } function move(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchmove\', x, y)); } else { c.dispatchEvent(mev(\'mousemove\', x, y, 1)); } } function up(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, \'touchend\', x, y)); } else { c.dispatchEvent(mev(\'mouseup\', x, y, 0)); } } function write(ans, done) { var nst = window.__pkNativeST || window.setTimeout; var tries = 0; function attempt() { var pad = padCanvas(); if (!pad) { if (tries++ < 12) { nst(attempt, 4); return; } done(false); return; } var strokes = buildStrokes(ans, pad.r), pts = strokes && strokes[0]; var finished = false; function finish(ok) { if (!finished) { finished = true; window.__pkDoneAt = Date.now(); done(ok); } } if (!pts || pts.length < 2) { finish(false); return; } var NT = window.__pkPts || 12; if (NT < 6) { NT = 6; } if (NT > 16) { NT = 16; } if (pts.length > NT) { var q = [], stp = (pts.length - 1) / (NT - 1), z; for (z = 0; z < NT - 1; z++) { q.push(pts[Math.round(z * stp)]); } q.push(pts[pts.length - 1]); pts = q; } window.__pkTurn = (window.__pkTurn || 0) + 1; window.__pkWriteAt = Date.now(); try { down(pad.el, pts[0].x, pts[0].y); var j, n2 = pts.length; for (j = 1; j < n2; j++) { (function (k) { nst(function () { try { move(pad.el, pts[k].x, pts[k].y); if (k === n2 - 1) { up(pad.el, pts[k].x, pts[k].y); nst(function () { finish(true); }, 0); } } catch (e) { log(\'write step err \' + e); finish(false); } }, 12 * k + (Math.random() < .5 ? 0 : 1)); })(j); } } catch (e) { log(\'write err \' + e); finish(false); } } attempt(); } window.__pkWrite = write; if (!window.__pkClearHook) { window.__pkClearHook = 1; try { var CP = window.CanvasRenderingContext2D && CanvasRenderingContext2D.prototype; if (CP && CP.clearRect) { var ocr = CP.clearRect; CP.clearRect = function (x, y, w, h) { try { if (w > 100 && h > 50) { window.__pkClearN = (window.__pkClearN || 0) + 1; window.__pkClearAt = Date.now(); } } catch (e) { } return ocr.apply(this, arguments); }; } } catch (e) { } } window.__pkAutoStart = function (iv, max) { if (window.__pkTimer) { log(\'already running, skip restart\'); return \'running\'; } window.__pkOk = 0; window.__pkRecv = 0; window.__pkSeen = 0; window.__pkTurn = 0; window.__pkBusy = 0; window.__pkDraw = 0; window.__pkSwallow = 0; window.__pkEmpty = 0; window.__pkMode = 1; window.__pkStartT = Date.now(); window.__pkProbeAt = 0; window.__pkTimer = setInterval(function () { if (window.__pkBusy) { return; } if (location.href.indexOf(\'leo-web-oral-pk/\') < 0 || location.href.indexOf(\'result.html\') >= 0 || location.href.indexOf(\'report.html\') >= 0) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'left battle page, stop\'); return; } var now = Date.now(); if (window.__pkOk >= max) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'done ok=\' + window.__pkOk); return; } if (window.__pkRecv > 0 && now - (window.__pkLastRecv || 0) > 6000) { clearInterval(window.__pkTimer); window.__pkTimer = null; log(\'idle 6s, stop ok=\' + window.__pkOk); return; } var clr = window.__pkClearN || 0; if (window.__pkTurn > 0 && clr <= (window.__pkClearSeen || 0) && now - (window.__pkDoneAt || window.__pkWriteAt || 0) < 500) { return; } window.__pkClearSeen = clr; var ans = window.__pkCurAns || \'\'; if (!ans) { window.__pkNoAns = (window.__pkNoAns || 0) + 1; } window.__pkBusy = 1; window.__pkDraw += 1; write(ans, function (ok) { window.__pkBusy = 0; if (ok) { window.__pkOk = (window.__pkOk || 0) + 1; } log(\'write #\' + window.__pkDraw + \' ok=\' + (ok ? 1 : 0) + \' okcnt=\' + window.__pkOk); }); }, iv); return \'ok\'; }; })(); }"

    invoke-static {v2, p0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1275
    const-string p0, "AUTO_ANSWER_JS injected"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1276
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {p0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getQuestionCount()I

    move-result p0

    .line 1279
    if-lez p0, :cond_e2

    add-int/lit8 v3, p0, 0x14

    const/16 v4, 0x3c

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_e4

    :cond_e2
    const/16 v3, 0x50

    .line 1281
    :goto_e4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "window.__pkAutoStart(4,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1282
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "auto start times="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " q="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1283
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$16;

    invoke-direct {v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper$16;-><init>(Ljava/lang/Object;)V

    const-wide/16 v2, 0x258

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_12c
    .catchall {:try_start_3 .. :try_end_12c} :catchall_12d

    .line 1299
    goto :goto_144

    .line 1297
    :catchall_12d
    move-exception p0

    .line 1298
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startFastWrite err "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1300
    :goto_144
    return-void
.end method

.method private static startLoops(Ljava/lang/Object;)V
    .registers 7

    .line 864
    const/4 v0, 0x0

    filled-new-array {v0}, [I

    move-result-object v1

    .line 865
    const-string v2, ""

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    .line 866
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Runnable;

    .line 867
    new-instance v5, Lcom/fenbi/android/leo/pk/PkHelper$10;

    invoke-direct {v5, v2, v1, p0, v4}, Lcom/fenbi/android/leo/pk/PkHelper$10;-><init>([Ljava/lang/String;[ILjava/lang/Object;[Ljava/lang/Runnable;)V

    aput-object v5, v4, v0

    .line 917
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    aget-object v2, v4, v0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 918
    filled-new-array {v0}, [I

    move-result-object v1

    .line 919
    new-array v2, v3, [Ljava/lang/Runnable;

    .line 920
    new-instance v3, Lcom/fenbi/android/leo/pk/PkHelper$11;

    invoke-direct {v3, p0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper$11;-><init>(Ljava/lang/Object;[I[Ljava/lang/Runnable;)V

    aput-object v3, v2, v0

    .line 929
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    aget-object v0, v2, v0

    const-wide/16 v1, 0x4b0

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 930
    return-void
.end method

.method private static startRetryLoop()V
    .registers 4

    .line 1091
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->stopRetryLoop()V

    .line 1092
    new-instance v0, Lcom/fenbi/android/leo/pk/PkHelper$12;

    invoke-direct {v0}, Lcom/fenbi/android/leo/pk/PkHelper$12;-><init>()V

    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;

    .line 1115
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1116
    return-void
.end method

.method private static stopRetryLoop()V
    .registers 2

    .line 1119
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;

    if-eqz v0, :cond_e

    .line 1120
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1121
    const/4 v0, 0x0

    sput-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->retryLoop:Ljava/lang/Runnable;

    .line 1123
    :cond_e
    return-void
.end method

.method private static storeResultForH5()V
    .registers 5

    .line 1470
    const-string v0, "PkHelper"

    :try_start_2
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v1}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getPkIdStr()Ljava/lang/String;

    move-result-object v1

    .line 1471
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->buildAnswerCard()Lorg/json/JSONObject;

    move-result-object v2

    .line 1472
    if-eqz v1, :cond_2e

    if-nez v2, :cond_13

    goto :goto_2e

    .line 1479
    :cond_13
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v2

    .line 1480
    nop

    .line 1481
    sget-object v3, Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;

    new-instance v4, Lcom/fenbi/android/leo/pk/PkHelper$18;

    invoke-direct {v4, v2, v1}, Lcom/fenbi/android/leo/pk/PkHelper$18;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1498
    goto :goto_4b

    .line 1473
    :cond_2e
    :goto_2e
    const-string v1, "storeResult skip pk/card null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_33
    .catchall {:try_start_2 .. :try_end_33} :catchall_34

    .line 1474
    return-void

    .line 1496
    :catchall_34
    move-exception v1

    .line 1497
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "storeResult err "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1499
    :goto_4b
    return-void
.end method

.method private static subjectOfMatch(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1506
    const-string v0, ""

    if-nez p0, :cond_5

    .line 1507
    return-object v0

    .line 1509
    :cond_5
    const-string v1, "/word/eliminate/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1510
    const-string p0, "englishEli"

    return-object p0

    .line 1512
    :cond_10
    const-string v1, "/english/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1b

    .line 1513
    const-string p0, "english"

    return-object p0

    .line 1515
    :cond_1b
    return-object v0
.end method

.method private static submit(Lorg/json/JSONObject;)Z
    .registers 7

    .line 1382
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v1, p0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->encryptToBytes(Lorg/json/JSONObject;)[B

    move-result-object p0

    .line 1383
    if-eqz p0, :cond_de

    array-length v1, p0

    if-nez v1, :cond_e

    goto/16 :goto_de

    .line 1387
    :cond_e
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastMatchUrl:Ljava/lang/String;

    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1388
    if-nez v1, :cond_18

    const-string v1, "https://xyks.yuanfudao.com"

    .line 1389
    :cond_18
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->lastMatchUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/fenbi/android/leo/pk/PkHelper;->submitPathFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1391
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    .line 1392
    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    const-string v2, "application/octet-stream"

    .line 1393
    invoke-static {v2}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v2

    invoke-static {v2, p0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;

    move-result-object p0

    invoke-virtual {v1, p0}, Lokhttp3/Request$Builder;->put(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p0

    .line 1394
    invoke-virtual {p0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p0

    .line 1395
    sget-object v1, Lzo/i;->a:Lzo/i;

    invoke-virtual {v1}, Lzo/i;->s()Lokhttp3/OkHttpClient;

    move-result-object v1

    .line 1396
    invoke-virtual {v1, p0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p0

    invoke-interface {p0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p0

    .line 1397
    invoke-virtual {p0}, Lokhttp3/Response;->code()I

    move-result v1

    .line 1398
    const-string v2, ""
    :try_end_5e
    .catchall {:try_start_1 .. :try_end_5e} :catchall_e3

    .line 1400
    :try_start_5e
    invoke-virtual {p0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    .line 1401
    if-eqz v3, :cond_77

    .line 1402
    invoke-virtual {v3}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object v2

    .line 1403
    new-instance v3, Ljava/lang/String;

    array-length v4, v2

    const/16 v5, 0x5dc

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const-string v5, "UTF-8"

    invoke-direct {v3, v2, v0, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_76
    .catchall {:try_start_5e .. :try_end_76} :catchall_78

    move-object v2, v3

    .line 1407
    :cond_77
    goto :goto_8c

    .line 1405
    :catchall_78
    move-exception v2

    .line 1406
    :try_start_79
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "respReadErr "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1408
    :goto_8c
    const-string v3, "PkHelper"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SUBMIT code="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " resp="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1409
    invoke-virtual {p0}, Lokhttp3/Response;->close()V
    :try_end_b1
    .catchall {:try_start_79 .. :try_end_b1} :catchall_e3

    .line 1410
    const/16 p0, 0xc8

    if-lt v1, p0, :cond_c8

    const/16 p0, 0x12c

    if-ge v1, p0, :cond_c8

    .line 1412
    const-wide/16 v1, 0xbb8

    :try_start_bb
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_bf

    .line 1414
    goto :goto_c0

    .line 1413
    :catchall_bf
    move-exception p0

    .line 1415
    :goto_c0
    :try_start_c0
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->fetchResultDetail()V

    .line 1416
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->storeResultForH5()V

    .line 1417
    const/4 p0, 0x1

    return p0

    .line 1419
    :cond_c8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    .line 1420
    return v0

    .line 1384
    :cond_de
    :goto_de
    const-string p0, "\u52a0\u5bc6\u7b54\u9898\u5361\u5931\u8d25"

    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;
    :try_end_e2
    .catchall {:try_start_c0 .. :try_end_e2} :catchall_e3

    .line 1385
    return v0

    .line 1421
    :catchall_e3
    move-exception p0

    .line 1422
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u63d0\u4ea4\u5f02\u5e38: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkHelper;->stack(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;

    .line 1423
    return v0
.end method

.method private static submitNow(Landroid/app/Activity;)V
    .registers 5

    .line 1303
    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    if-nez v0, :cond_90

    sget-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z

    if-eqz v0, :cond_a

    goto/16 :goto_90

    .line 1306
    :cond_a
    sget-object v0, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getPkIdStr()Ljava/lang/String;

    move-result-object v0

    .line 1307
    if-eqz v0, :cond_33

    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastSubmittedPkId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1308
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "submitNow skip: already submitted pk="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PkHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1309
    return-void

    .line 1311
    :cond_33
    const/4 v0, 0x1

    sput-boolean v0, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    .line 1313
    const/4 v1, 0x0

    :try_start_37
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->buildAnswerCard()Lorg/json/JSONObject;

    move-result-object v2

    .line 1314
    if-nez v2, :cond_64

    .line 1315
    sput-boolean v1, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    .line 1316
    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getLastExamVO()Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_51

    .line 1317
    const-string v2, "E01"

    const-string v3, "\u672a\u6355\u83b7\u5230\u9898\u76ee\u6570\u636e\uff1amatch \u54cd\u5e94\u672a\u6293\u5230\uff08\u82e5\u521a\u8fdb\u5bf9\u5c40\uff0c\u8bf7\u518d\u5f00\u4e00\u5c40\u91cd\u8bd5\uff09"

    invoke-static {p0, v2, v3}, Lcom/fenbi/android/leo/pk/PkHelper;->setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_58

    .line 1319
    :cond_51
    const-string v2, "E04"

    const-string v3, "\u9898\u76ee\u6570\u636e\u5f02\u5e38\uff1aexamVO \u7f3a questions"

    invoke-static {p0, v2, v3}, Lcom/fenbi/android/leo/pk/PkHelper;->setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1321
    :goto_58
    sget v2, Lcom/fenbi/android/leo/pk/PkHelper;->state:I

    if-ne v2, v0, :cond_63

    .line 1322
    const-string v0, "\u5c31\u7eea\u7b49\u5f85\u4e2d"

    sget-object v2, Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;

    invoke-static {p0, v0, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1324
    :cond_63
    return-void

    .line 1326
    :cond_64
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lcom/fenbi/android/leo/pk/PkHelper$17;

    invoke-direct {v3, v2, p0}, Lcom/fenbi/android/leo/pk/PkHelper$17;-><init>(Lorg/json/JSONObject;Landroid/app/Activity;)V

    const-string v2, "pk-submit"

    invoke-direct {v0, v3, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1354
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_73
    .catchall {:try_start_37 .. :try_end_73} :catchall_74

    .line 1358
    goto :goto_8f

    .line 1355
    :catchall_74
    move-exception v0

    .line 1356
    sput-boolean v1, Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z

    .line 1357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7b54\u9898\u5f02\u5e38: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "E08"

    invoke-static {p0, v1, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1359
    :goto_8f
    return-void

    .line 1304
    :cond_90
    :goto_90
    return-void
.end method

.method private static submitPathFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 1370
    if-nez p0, :cond_4

    const-string p0, ""

    .line 1371
    :cond_4
    const-string v0, "/final/pk/match/math"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1372
    const-string p0, "/leo-game-pk/android/final/pk/submit/math"

    return-object p0

    .line 1374
    :cond_f
    const-string v0, "/math/pk/multi/match"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1a

    .line 1375
    const-string p0, "/leo-game-pk/android/math/pk/multi/submit"

    return-object p0

    .line 1377
    :cond_1a
    const-string p0, "/leo-game-pk/android/math/pk/submit"

    return-object p0
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 5

    .line 1601
    const-string v0, "PkHelper"

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TOAST "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1603
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_25

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_27

    :cond_25
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->appContext:Landroid/content/Context;

    .line 1604
    :goto_27
    if-eqz v1, :cond_30

    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkSettings;->getToastEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_30

    .line 1605
    return-void

    .line 1609
    :cond_30
    nop

    .line 1610
    if-eqz p0, :cond_3e

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_3e

    .line 1611
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_3f

    .line 1613
    :cond_3e
    const/4 p0, 0x0

    :goto_3f
    if-nez p0, :cond_43

    .line 1614
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->appContext:Landroid/content/Context;

    .line 1616
    :cond_43
    if-nez p0, :cond_46

    .line 1617
    return-void

    .line 1619
    :cond_46
    sget-object v1, Lcom/fenbi/android/leo/pk/PkHelper;->lastToast:Landroid/widget/Toast;

    const/4 v2, 0x0

    if-nez v1, :cond_52

    .line 1620
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastToast:Landroid/widget/Toast;

    goto :goto_5c

    .line 1622
    :cond_52
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastToast:Landroid/widget/Toast;

    invoke-virtual {p0, p1}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    .line 1623
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastToast:Landroid/widget/Toast;

    invoke-virtual {p0, v2}, Landroid/widget/Toast;->setDuration(I)V

    .line 1625
    :goto_5c
    sget-object p0, Lcom/fenbi/android/leo/pk/PkHelper;->lastToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_61
    .catchall {:try_start_2 .. :try_end_61} :catchall_62

    .line 1628
    goto :goto_79

    .line 1626
    :catchall_62
    move-exception p0

    .line 1627
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "toast err "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1629
    :goto_79
    return-void
.end method

.method private static wvUrl(Ljava/lang/Object;)Ljava/lang/String;
    .registers 6

    .line 185
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 186
    return-object v0

    .line 189
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getUrl"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 190
    if-nez p0, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_1f

    :goto_1e
    return-object v0

    .line 191
    :catchall_1f
    move-exception p0

    .line 192
    return-object v0
.end method
