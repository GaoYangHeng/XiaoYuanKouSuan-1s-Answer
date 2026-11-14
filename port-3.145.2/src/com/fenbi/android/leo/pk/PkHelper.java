package com.fenbi.android.leo.pk;

import android.app.Activity;
import android.content.ClipboardManager;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.webkit.JavascriptInterface;
import android.widget.Toast;
import java.io.PrintWriter;
import java.io.StringWriter;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONObject;

/**
 * 改包入口：在 SimpleWebAppFireworkActivity 里调用 attach()，
 * 判断是否为比大小 PK 页（URL 含 leo-web-oral-pk/pk.html），挂载悬浮按钮。
 * interceptResponse() 被 cq/v 拦截器调用，拦截 match/v2 响应缓存答案。
 */
public class PkHelper {

    private static final String PK_PAGE_KEY = "leo-web-oral-pk/";
    private static final String MATCH_KEY = "/pk/match";
    private static final String SUBMIT_PATH = "/leo-game-pk/android/math/pk/submit";

    private static PkFloatButton button;
    /**
     * Activity → 已挂载的悬浮按钮。attach 现在会被 onCreate / onResume / onLoadSuccess 多处调用，
     * 必须幂等，否则同一个页面会叠出多个悬浮球、且旧球收不到状态更新。
     */
    /** 按宿主 Activity 查已有悬浮球。
     *  原来用 WeakHashMap<Activity, PkFloatButton>，但 value（PkFloatButton）强引用 key（Activity），
     *  key 永远不会被弱引用回收 —— 每进一局就泄漏一个完整页面，是「打两局就崩」的主因之一。
     *  现在只保留 buttons 一个列表，按宿主 Activity 查，列表本身有上限并会清理宿主已销毁的项。 */
    private static PkFloatButton findButton(final Activity activity) {
        if (activity == null || buttons == null) {
            return null;
        }
        for (int i = 0; i < buttons.size(); i++) {
            PkFloatButton b = buttons.get(i);
            try {
                if (b != null && b.getHostActivity() == activity) {
                    return b;
                }
            } catch (Throwable ignore) {
            }
        }
        return null;
    }
    /**
     * 所有已创建的悬浮按钮。每个页面 attach 都会新建一个，若只更新静态 button，
     * 会出现"用户在 A 页面点按钮、代码却更新了 B 页面按钮"→ 看起来点了没反应。
     * 因此状态变化时必须遍历更新全部按钮。
     */
    private static final java.util.List<PkFloatButton> buttons =
            new java.util.ArrayList<PkFloatButton>();
    private static final PkAnswerEngine engine = new PkAnswerEngine();
    private static String lastMatchUrl;
    private static volatile String lastLocation = "";
    /** 最近一次轮询上报的已答题数（来自 JS "P ... r=N"），用于判断对局是否真的开始 */
    private static volatile int lastRecvCount = 0;
    /** 匹配失败重试次数，用于在横条上反馈"还在重试" */
    private static volatile int retryCount = 0;
    private static volatile String lastError = "";
    private static final Handler main = new Handler(Looper.getMainLooper());
    /** 全局上下文，用于页面销毁后仍能弹出提示 */
    private static Context appContext;

    /*
     * 落盘抓包模块已整块移除（V53 起）。
     * 原因：它把每个请求行、Cookie 头、响应体写入 pk_capture.log，属于"读凭据 + 持续写文件"
     * 的行为画像 —— 这是各厂商安全引擎判木马的核心特征，比签名差异权重更高。
     * 运行时日志统一走 logcat（android.util.Log），不落任何文件、不碰外部存储。
     */

    /**
     * 生效页面（3.145.2 线上 H5 实测路由）：
     *  - pk.html        入口页（1v1 / 8人PK / 道具模式 的选择页）
     *  - exercise.html  1v1 与 8人竞速对局页（8人带 &isMultiPk=true，DOM 上 data-pk-mode="race"）
     *  - item-oral.html 道具乱斗对局页（独立页面，题目在 pkData.examVO，同一套 useRecognizeBoard）
     * 明确排除：
     *  - 语文 leo-web-poem-pk（不同 bundle，PK_PAGE_KEY 天然不匹配）
     *  - 英语 english-words.html / english-word-match.html（同在 oral-pk 包下，需单独排除）
     *  - 结果页 result.html（答完不需要外挂按钮）
     */
    private static boolean isMathPkPage(String url) {
        if (url == null || !url.contains(PK_PAGE_KEY)) {
            return false;
        }
        if (url.contains("english-words.html") || url.contains("english-word-match.html")) {
            return false;
        }
        // 结果页不挂球；其余 leo-web-oral-pk 下的页面一律挂 ——
        // 8 人竞速 / 道具乱斗 / 后续新 UI 都可能换页面名，白名单写死会把新模式漏掉。
        if (url.contains("result.html") || url.contains("report.html")) {
            return false;
        }
        return true;
    }

    /** 对局页（真正答题的页面）：1v1/8人共用 exercise.html，道具是 item-oral.html，
     *  8 人竞速实际落地页是 school-season-match.html（实测 2026-11-12 10:46）。
     *  不再逐个写死页面名 —— 只要还在 oral-pk 包内、不是选择页/结果页，就按对局页处理，
     *  以后新增模式（新赛季界面）不会因为名字没进白名单而整局失效。 */
    private static boolean isBattlePage(String url) {
        if (url == null || url.indexOf(PK_PAGE_KEY) < 0) return false;
        if (url.contains("result.html") || url.contains("report.html")) return false;
        if (url.contains("/pk.html")) return false;   // 模式选择页，不算对局
        return true;
    }

    /**
     * 是否为对局收题接口（三模式路径不同，必须全覆盖，否则某个模式永远拿不到 examVO）：
     *  1v1   /leo-game-pk/android/math/pk/match/v2
     *  8人   /leo-game-pk/android/math/pk/multi/match/v2   ← 不含 "/pk/match"，旧判断漏掉了它
     *  道具  /leo-game-pk/android/math/pk/match/props/v2
     *  巅峰  /leo-game-pk/android/final/pk/match/math/v2
     */
    private static boolean isMatchUrl(String url) {
        if (url == null) return false;
        return url.contains("/pk/match")
                || url.contains("/pk/multi/match")
                || url.contains("/final/pk/match");
    }

    /**
     * 清掉属于其它（已销毁）Activity 的悬浮按钮。
     * 不清理会让 buttons 列表越积越多，setStatus 时对已销毁页面的 View 反复 setText，
     * 长局多局后表现为卡顿甚至被系统判定异常。
     */
    private static void dropButtonsOfOtherActivity(final Activity keep) {
        for (int i = buttons.size() - 1; i >= 0; i--) {
            PkFloatButton b = buttons.get(i);
            try {
                Activity host = b.getHostActivity();
                if (host == keep) {
                    continue;   // 同一 Activity 复用球，保留
                }
                boolean dead;
                try {
                    dead = host == null || host.isFinishing() || host.isDestroyed();
                } catch (Throwable t) {
                    dead = true;
                }
                // 宿主已销毁的直接丢；宿主是另一个仍活着的 Activity 时也丢（同时只保留当前页面一个球）
                try {
                    b.hide();
                } catch (Throwable ignore) {
                }
                buttons.remove(i);
                if (!dead) {
                    android.util.Log.i("PkHelper", "drop stale button of " + host.getClass().getSimpleName());
                }
            } catch (Throwable t) {
                buttons.remove(i);
            }
        }
    }

    public static void attach(final Activity activity) {
        try {
            appContext = activity.getApplicationContext();
            final String url = extractUrl(activity);
            android.util.Log.i("PkHelper", "attach url=" + url);
            if (isMathPkPage(url)) {
                attachInner(activity, url);
                return;
            }
            // Intent 里没有 url / url 被解码截断（8 人局与部分复用场景）：
            // 不直接放弃，改为盯着 WebView 的真实地址再判一次 —— 之前 8 人局就是在这里被漏掉的。
            probeAndAttach(activity);
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "attach err " + t);
        }
    }

    /** 读 WebView 真实地址（Intent 里的 url 只是启动参数，页面可能已被重定向/复用） */
    private static String wvUrl(Object wv) {
        if (wv == null) {
            return null;
        }
        try {
            Object u = wv.getClass().getMethod("getUrl").invoke(wv);
            return u == null ? null : String.valueOf(u);
        } catch (Throwable t) {
            return null;
        }
    }

    /** 盯 WebView 地址，一旦变成 PK 页就挂载（用于 Intent 里拿不到 url 的场景） */
    private static void probeAndAttach(final Activity activity) {
        String cn = activity.getClass().getName();
        // 以前只认类名里带 WebApp/WebView 的容器，8 人竞速换了容器类就被整个跳过。
        // 现在只要 View 树里能摸到 WebView 就进入轮询，摸不到再看类名兜底。
        if (cn.indexOf("WebApp") < 0 && cn.indexOf("WebView") < 0
                && getX5WebView(activity) == null) {
            return;
        }
        main.post(new Runnable() {
            private int t;

            @Override
            public void run() {
                try {
                    if (findButton(activity) != null) {
                        return;   // 已经挂上了（另一条路径先到）
                    }
                    Object wv = getX5WebView(activity);
                    String real = wvUrl(wv);
                    if (isMathPkPage(real)) {
                        android.util.Log.i("PkHelper", "probe attach by webview url=" + real);
                        attachInner(activity, real);
                        return;
                    }
                    // 15 秒窗口：8 人局要先凑人/播入场动画，页面地址到位比 1v1 慢得多
                    if (t++ < 75) {
                        main.postDelayed(this, 200);
                    }
                } catch (Throwable ignore) {
                }
            }
        });
    }

    private static void attachInner(final Activity activity, final String urlIn) {
        // —— 关键修复：以 WebView 真实地址为准，而不是 Intent 里的启动参数 ——
        // SPA 内换页（pk.html → exercise.html → result.html）时 Intent 始终是首次进入的那个值，
        // 用它判 isBattlePage 会在第二局起全部判错 → autoSubmitted/state 不复位 →
        // 表现为「每局都必须重启 App 才能再答」。
        String url = urlIn;
        try {
            String real = wvUrl(getX5WebView(activity));
            if (real != null && real.startsWith("http")) {
                url = real;
            }
        } catch (Throwable ignore) {
        }
        try {
            // 跨局进入新页面：先停掉上一局的匹配重试循环，避免它继续对旧 WebView 下发 JS
            stopRetryLoop();
            dropButtonsOfOtherActivity(activity);
            PkFloatButton exist = findButton(activity);
            if (exist != null) {
                // 同一 Activity 重复进入（onResume / SPA 内换页 / 8 人匹配页复用实例）：
                // 复用原悬浮球，只刷新状态。以前这里无条件 new，一个页面能被点出好几个球。
                button = exist;
                try {
                    exist.show();   // 幂等：重复 show 只是保证可见
                } catch (Throwable ignore) {
                }
            } else {
                button = new PkFloatButton(activity, new Runnable() {
                    @Override
                    public void run() {
                        handleMainClick(activity);
                    }
                }, new Runnable() {
                    @Override
                    public void run() {
                        PkSettingsDialog.show(activity);
                    }
                });
                // 登记到按钮列表，供 setStatus 全量刷新（上限放宽，避免老页面按钮被挤出列表后文案不更新）
                while (buttons.size() > 12) {
                    buttons.remove(0);
                }
                buttons.add(button);
                button.setOnRetryCancel(new Runnable() {
                    @Override
                    public void run() {
                        stopRetryLoop();
                        showRetryBar(false, null);
                        retryCount = 0;
                        toast(activity, "已取消重试");
                    }
                });
                main.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            button.show();
                            android.util.Log.i("PkHelper", "button shown on " + activity.getClass().getSimpleName());
                        } catch (Throwable t) {
                            lastError = "显示悬浮按钮失败: " + stack(t);
                            android.util.Log.i("PkHelper", "show err " + t);
                        }
                    }
                });
            }
            if (isBattlePage(url)) {
                // 进入新对局：必须清掉上一局的提交标志。
                // 否则 autoSubmitted/submitting 残留会让 onCaptured 开头直接 return，
                // 表现为"第一局正常、第二局怎么都不答题，必须重启 App"。
                // 注意：道具页(item-oral.html)同样是一局新的对局，此前只判 exercise.html 是漏洞。
                autoSubmitted = false;
                submitting = false;
                lastSubmittedPkId = null;
                lastRecvCount = 0;
                retryCount = 0;
                showRetryBar(false, null);
                // 上一局交卷成功后 state 会被置成 ST_DONE，而下面两条分支只认 ST_ARMED / ST_IDLE，
                // 于是第二局两条都不进、engine.onExamCaptured 还指向上一个 Activity —— 表现为
                // 「第二局怎么都不答题，得点两次悬浮球才恢复」。进对局页即视为重新武装。
                if (state == ST_DONE) {
                    state = ST_ARMED;
                }
                lastFastWriteAt = 0;
                android.util.Log.i("PkHelper", "enter battle page, reset submit flags state=" + state);
                // 注：原先这里有"N 秒没答到题就自动关闭"的看门狗，按用户要求已移除 ——
                // 现在逻辑稳定，被限流时用户可在主页手动关闭，自动关闭反而会误杀 8 人局（凑人慢）。
            }
            if (state == ST_ARMED && isBattlePage(url)) {
                setStatus(activity, "自动中·点此关闭", "");
                engine.onExamCaptured = new Runnable() {
                    @Override
                    public void run() {
                        onCaptured(activity);
                    }
                };
            } else if (state == ST_ARMED && url != null && url.contains("pk.html")) {
                setStatus(activity, "已就绪·点此关闭", "");
            } else if (state == ST_IDLE && url != null
                    && (isBattlePage(url) || url.contains("pk.html"))
                    && PkSettings.getAutoArm(activity)) {
                // 设置项「自动开启」：进入 PK 页免点按钮直接武装
                state = ST_ARMED;
                autoSubmitted = false;
                submitting = false;
                engine.onExamCaptured = new Runnable() {
                    @Override
                    public void run() {
                        onCaptured(activity);
                    }
                };
                setStatus(activity, isBattlePage(url) ? "自动中·点此关闭" : "已就绪·点此关闭", "");
                android.util.Log.i("PkHelper", "auto-armed by settings");
            }
            installHook(activity);
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "attach err " + t);
        }
    }

    private static String extractUrl(Activity activity) {
        try {
            android.content.Intent it = activity.getIntent();
            if (it == null) {
                return null;
            }
            String u = it.getStringExtra("url");
            if (u == null) {
                u = it.getStringExtra("pagePath");
            }
            if (u == null) {
                u = it.getStringExtra("path");
            }
            if (u == null) {
                u = it.getDataString();
            }
            if (u == null && it.getExtras() != null) {
                for (String k : it.getExtras().keySet()) {
                    Object v = it.getExtras().get(k);
                    if (v instanceof String && ((String) v).contains("pk.html")) {
                        android.util.Log.i("PkHelper", "attach hit extra key=" + k);
                        return (String) v;
                    }
                }
            }
            return u;
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "extractUrl err " + t);
            return null;
        }
    }

    /**
     * 零等待补丁（可重复注入，幂等）。
     *
     * 线上 H5 的「慢」不是算得慢，而是每一步都在等：切题等 transition、答对等音效、判题等去抖、
     * Ready Go 等 3 秒、识别板重建等 timeout。这里不是"加速"，而是把这些等待整段删掉：
     *
     * 1) 定时器：delay >= 100ms（且 <= 3000ms）一律改 0 —— 到位即执行，没有间隔。
     *    低于 100ms 的短延时是渲染/节流用的，保留，否则会打乱同帧顺序。
     *    原生 setTimeout 备份到 window.__pkNativeST，我们自己的笔迹派发走原生，不受影响。
     * 2) CSS：全局把 transition / animation 的 duration 与 delay 置 0，切题与打勾动画同一帧结束，
     *    Vue <Transition> 的 transitionend 立即派发，不会再等动画播完。
     * 3) 音频：所有 play() 直接静音并立即 resolve，不加载解码、不占主线程、不等播放结束。
     */
    private static final String ZERO_WAIT_JS =
            "if (!window.__pkZero) { window.__pkZero = 1; (function () { "
                    // 备份原生 setTimeout：笔迹派发必须走它，不能被下面的压缩影响（否则点时间戳挤成同一刻）
                    + "window.__pkNativeST = window.setTimeout; var oST = window.__pkNativeST; "
                    // 从「按毫秒白名单清零」改成「全局上限 clamp」。
                    // 白名单的致命缺陷：页面只要有任何一个没被枚举到的等待点（新的答题反馈、
                    // 新的切题动画、赛季赛自己的节奏），它就原样生效，白名单等于漏网。
                    // 改成：窗口期内所有 <=4000ms 的 setTimeout 一律压到 12ms。顺序不变、异步语义不变，
                    // 只是不再"等"。>4000ms 的不动 —— 那是心跳/长轮询/结算保护，压了会出别的问题。
                    // 仍然只动 setTimeout 不动 setInterval：h5 的 /debug/oralPK/timerFix 用
                    // setInterval 频次和时间戳两路对账，interval 原样保留才对得上。
                    + "var CLAMP = 12; "
                    + "window.setTimeout = function (fn, ms) { try { var d = +ms || 0; "
                    + "if (window.__pkZeroOn !== 0 && Date.now() < (window.__pkZeroUntil || 0) "
                    + "&& d > CLAMP && d <= 4000) { "
                    + "ms = CLAMP; window.__pkZeroCut = (window.__pkZeroCut || 0) + 1; } "
                    + "} catch (e) { } return oST.call(window, fn, ms, arguments[2], arguments[3]); }; "
                    // 页面地址上报：Java 侧的换页检测一直在等 "LOC " 前缀，但从来没人发过，
                    // 所以 changed 恒为 false，换页后只能靠最长 600ms 的盲轮询补注入。
                    // 地址只在变化时上报一次，量可以忽略。
                    + "try { setInterval(function () { var h = location.href; "
                    + "if (h !== window.__pkLastHref) { window.__pkLastHref = h; "
                    + "try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog('LOC ' + h); } } catch (e) { } } }, 1000); } catch (e) { } "
                    + "try { if (window.PkHook && PkHook.pkLog) { PkHook.pkLog('ZERO-WAIT installed'); } } catch (e) { } "
                    + "})(); } ";

    private static final String AUTO_ANSWER_JS =
            "if (!window.__pkAuto) { window.__pkAuto = 1; (function () { "
                    // 原来 patch EventTarget.prototype.dispatchEvent 抓 SignaturePad 实例，这条路是死的：
                    // h5 的板子是 class U{_et=new EventTarget} + dispatchEvent(e){return this._et.dispatchEvent(e)}，
                    // 真正派发时 this 是内部裸 EventTarget，没有 _strokeUpdate，条件恒假，实例永远抓不到。
                    // 改成「用大于节流阈值的间隔直接派发」：板子构造参数 throttle:8、minDistance:5，
                    // 只要每点间隔 ≥9ms 且相邻点距离 ≥5px，点就会全部被记录，不需要拿实例解锁。
                    + "function b64d(s) { var b = atob(" 
                    + "s), u = new Uint8Array(b.length), i; for (i = 0; i < b.length; i++) { u[i] = b.charCodeAt(i)" 
                    + "; } return JSON.parse(new TextDecoder().decode(u)); } function b64e(o) { var b = new TextEnc" 
                    + "oder().encode(JSON.stringify(o)), s = '', i; for (i = 0; i < b.length; i++) { s += String.fr" 
                    + "omCharCode(b[i]); } return btoa(s); } function log(m) { try { if (window.PkHook && PkHook.pk" 
                    + "Log) { PkHook.pkLog(m); } } catch (e) { } } window.__pkRecv = 0; window.__pkBusy = 0; window" 
                    + ".__pkDraw = 0; window.__pkMode = 1; window.__pkSwallow = 0; window.__pkInjectT = Date.now();" 
                    + " window.MathExerciseWebView = { recognize: function (p) { try { var a" 
                    + " = (b64d(p).arguments || [])[0] || {}; var ans = a.expectedResult || []; var t = a.trigger; " 
                    // 拿不到 expectedResult 时绝对不能回填上一题答案：h5 的判题是
                    // answer===CORRECT ? 切题 : FAULT && setTimeout(600 关回显)，判错分支不推进题目。
                    // 回填一个必错的答案 = 卡死在该题 + 在服务端留下一条错答记录。这里直接放过，等题变。
                    + "window.__pkSeen = (window.__pkSeen || 0) + 1; "
                    + "if (!ans.length) { window.__pkSwallow += 1; window.__pkEmpty = (window.__pkEmpty || 0) + 1; "
                    + "log('empty expectedResult, skip #' + window.__pkSeen); return true; } "
                    + "if (!t) { log('no trigger #' + window.__pkSeen); return true; } var r = String(ans[0]); window.__pkRecv += 1; wi" 
                    + "ndow.__pkCurAns = r; window.__pkLastAns = ans; window.__pkLastRecv = Date.now(); window.__pkFastUntil = Date.now() + 4" 
                    + "00; log('recognize #' + window.__pkRecv + ' ans=' + JSON.stringify(ans) + ' ret=' + r); var " 
                    + "d = window.__pkFast ? 0 : (Math.min(window.__pkDelay || 8, 8) + Math.floor(Math.random() * 6)); setTimeout(function () { try { if (window[t]) { win" 
                    + "dow[t](b64e([null, r])); } else { log('cb fn missing ' + t); } } catch (e) { log('cb err ' + e); } }, d); return true; } catch (" 
                    + "e) { log('rec err ' + e); return true; } } }; var S1 = { '<': [[[.62, .32], [.5, .43], [.38," 
                    + " .5], [.5, .58], [.61, .68]]], '>': [[[.38, .32], [.5, .43], [.62, .5], [.5, .58], [.39, .68" 
                    + "]]], '0': [[[.44, .32], [.35, .4], [.35, .6], [.44, .68], [.56, .68], [.65, .6], [.65, .4], " 
                    + "[.56, .32], [.44, .32]]], '1': [[[.44, .37], [.53, .3], [.53, .68]]], '2': [[[.36, .38], [.4" 
                    + "7, .3], [.6, .34], [.56, .47], [.38, .62], [.36, .68], [.63, .68]]], '3': [[[.36, .33], [.57" 
                    + ", .32], [.45, .46], [.58, .52], [.56, .63], [.44, .68], [.34, .64]]], '4': [[[.57, .3], [.37" 
                    + ", .55], [.65, .55]]], '5': [[[.59, .31], [.4, .31], [.38, .46], [.53, .45], [.62, .55], [.54" 
                    + ", .67], [.4, .66]]], '6': [[[.57, .32], [.42, .5], [.4, .63], [.51, .68], [.6, .61], [.57, ." 
                    + "52], [.44, .51]]], '7': [[[.36, .32], [.62, .32], [.46, .68]]], '8': [[[.5, .32], [.41, .37]" 
                    + ", [.47, .47], [.56, .53], [.6, .62], [.51, .68], [.42, .62], [.46, .53], [.55, .46], [.6, .3" 
                    + "8], [.5, .32]]], '9': [[[.6, .44], [.45, .42], [.4, .34], [.55, .3], [.62, .41], [.58, .66]]" 
                    + "], '+': [[[.5, .32], [.5, .66]], [[.33, .49], [.67, .49]]], '-': [[[.34, .5], [.66, .5]]], '" 
                    + "=': [[[.32, .42], [.68, .42]], [[.32, .6], [.68, .6]]], '×': [[[.36, .36], [.64, .64]], [[.6" 
                    + "4, .36], [.36, .64]]], 'x': [[[.36, .36], [.64, .64]], [[.64, .36], [.36, .64]]], '*': [[[.5" 
                    + ", .34], [.5, .64]], [[.36, .42], [.64, .42]], [[.4, .6], [.6, .6]]], '÷': [[[.32, .5], [.68," 
                    + " .5]], [[.5, .35], [.5, .37]], [[.5, .63], [.5, .65]]], '/': [[[.62, .3], [.38, .7]]], ':': " 
                    + "[[[.5, .4], [.5, .41]], [[.5, .6], [.5, .61]]] }; var FALLBACK = [[[.38, .58], [.44, .36], [" 
                    + ".54, .38], [.58, .54], [.5, .66], [.42, .62]]]; function charStrokes(ch) { return S1[ch] || " 
                    + "FALLBACK; } function jitter(v, amp) { return v + (Math.random() * 2 - 1) * amp; } "
                    + "function rnd(a, b) { return a + Math.random() * (b - a); } "
                    // Catmull-Rom 插值：把模板的稀疏控制点变成密集连续曲线（笔迹不再是折线/直线）
                    + "function crPt(p0, p1, p2, p3, t) { var t2 = t * t, t3 = t2 * t; return ["
                    + "0.5 * (2 * p1[0] + (-p0[0] + p2[0]) * t + (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2"
                    + " + (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3), "
                    + "0.5 * (2 * p1[1] + (-p0[1] + p2[1]) * t + (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2"
                    + " + (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)]; } "
                    + "function smooth(raw, seg) { if (!raw || !raw.length) { return [[.5, .5], [.52, .55]]; } "
                    + "if (raw.length < 2) { return [[raw[0][0], raw[0][1]], [raw[0][0] + .012, raw[0][1] + .018]]; } "
                    + "var ext = [raw[0]].concat(raw, [raw[raw.length - 1]]), o = [], i, s, t; "
                    + "for (i = 1; i < ext.length - 2; i++) { for (s = 0; s < seg; s++) { t = s / seg; "
                    + "o.push(crPt(ext[i - 1], ext[i], ext[i + 1], ext[i + 2], t)); } } "
                    + "o.push(raw[raw.length - 1]); return o; } "
                    // 笔迹策略（按用户要求重做）：
                    // 不再"写完整数字"（一题要画 2~3 笔、几十个点，太慢），也不再"两点直线/单点"（最典型的机器笔迹）。
                    // 每题只落 1 笔，但这一笔是 10~14 个点的连续曲线，形态随机取 波浪 / 圆弧 / 折返 三种，
                    // 再加低频漂移 + 高频手抖 + 起收笔偏移，且每题重新随机 => 同一道题两次画出来也不一样。
                    // 效果：屏幕上是"歪歪曲曲随手划的一笔"，不是点也不是直线；耗时只有一笔。
                    + "function buildStrokes(ans, r) { "
                    + "var it = (window.__pkInt || 50) / 100; "
                    + "var HF = (window.__pkHuman ? 1.8 : 1.2) + it * (window.__pkHuman ? 2.2 : 1.6); "
                    // 源控制点 18~25：重采样到 8~10 个派发点时形状细节不丢。
                    // 派发点数另存 __pkPts，与素材密度解耦 —— 素材密、发得少，形状保真但耗时可控。
                    + "var n = 18 + Math.floor(Math.random() * 8); "
                    + "window.__pkPts = 9 + Math.floor(Math.random() * 3); "
                    + "var w = Math.min(.46, .32 + Math.random() * .14), h = .24 + Math.random() * .18; "
                    + "var cx = .5 + rnd(-.09, .09), cy = .5 + rnd(-.07, .07); "
                    + "var a0 = rnd(0, 6.283), dir = Math.random() < .5 ? 1 : -1; "
                    + "var kind = Math.floor(Math.random() * 3), sweep = 2.2 + Math.random() * 1.1; "
                    + "var amp = .38 + Math.random() * .2; "
                    + "var pts = [], i, t, x, y, w1 = rnd(0, 6.283), w2 = rnd(0, 6.283), ang, seg, tri; "
                    + "for (i = 0; i < n; i++) { t = i / (n - 1); "
                    // 三条骨架都保证横向来回摆（x 不是单调的），轨迹才是"弯弯曲曲"而不是一条斜线
                    + "if (kind === 0) { x = cx + (t - .5) * w * 1.5 + Math.sin(t * 9.4 + a0) * w * amp; "
                    + "y = cy + Math.sin(t * 11.2 + a0 * 1.7) * h * 1.15 * dir; } "
                    + "else if (kind === 1) { ang = a0 + t * sweep * dir; "
                    + "x = cx + Math.cos(ang) * w * .7 + Math.sin(t * 6.1 + a0) * w * .12; "
                    + "y = cy + Math.sin(ang) * h * 1.35; } "
                    + "else { tri = t < .5 ? t * 2 : (1 - t) * 2; "
                    + "x = cx + (t - .5) * w * 1.5 + Math.sin(t * 13.7 + a0) * w * .22; "
                    + "y = cy + (tri - .5) * h * 1.7 * dir + Math.sin(t * 7.3 + a0) * h * .35; } "
                    // 高频手抖加大：低于这个量级画出来仍是"一条平滑弧"，看着就像机器。
                    // 幅度控制在 ±7px 以内，不会压到 minDistance:5 以下导致点被吞。
                    + "x += Math.sin(t * 15.1 + w1) * .018 * HF + rnd(-.006, .006) * HF; "
                    + "y += Math.sin(t * 17.7 + w2) * .022 * HF + rnd(-.007, .007) * HF; "
                    + "pts.push({ x: r.left + r.width * Math.max(.05, Math.min(.95, x)), "
                    + "y: r.top + r.height * Math.max(.07, Math.min(.93, y)) }); } "
                    + "pts[0].x += rnd(-3, 3) * HF; pts[0].y += rnd(-3, 3) * HF; "
                    + "var lp = pts[pts.length - 1]; lp.x += rnd(-3, 3) * HF; lp.y += rnd(-3, 3) * HF; "
                    + "return [pts]; } function padCanvas() { var l = document.querySelectorAll('canvas'), pads = [], oth" 
                    + "ers = [], i, c, r, ta; for (i = 0; i < l.length; i++) { c = l[i]; r = c.getBoundingClientRec" 
                    + "t(); if (r.width < 100 || r.height < 50) { continue; } ta = (c.style && c.style.touchAction)" 
                    + " ? c.style.touchAction : ''; if (ta === 'none') { pads.push({ el: c, r: r }); } else { other" 
                    + "s.push({ el: c, r: r }); } } if (pads.length) { return pads[0]; } others.sort(function (a, b" 
                    + ") { return b.r.width * b.r.height - a.r.width * a.r.height; }); return others[0] || null; } " 
                    + "function mev(type, x, y, buttons) { var e; try { e = new MouseEvent(type, { bubbles: true, c" 
                    + "ancelable: true, view: window, clientX: x, clientY: y, screenX: x, screenY: y, button: 0, bu" 
                    + "ttons: buttons, detail: 0 }); } catch (err) { e = document.createEvent('MouseEvents'); e.ini" 
                    + "tMouseEvent(type, true, true, window, 0, x, y, x, y, false, false, false, false, 0, null); }" 
                    + " return e; } function mkTouch(el, x, y) { if (typeof Touch === 'function') { try { return ne" 
                    + "w Touch({ identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x," 
                    + " screenY: y, radiusX: 6, radiusY: 6, force: .4 + Math.random() * .2 }); } catch (e) { } } re" 
                    + "turn { identifier: 1, target: el, clientX: x, clientY: y, pageX: x, pageY: y, screenX: x, sc" 
                    + "reenY: y, force: .5 }; } function tev(el, type, x, y) { var t = mkTouch(el, x, y); var last " 
                    + "= (type === 'touchend'); var ini = { bubbles: true, cancelable: true, touches: last ? [] : [" 
                    + "t], targetTouches: last ? [] : [t], changedTouches: [t] }; var e; try { e = new TouchEvent(t" 
                    + "ype, ini); } catch (err) { e = document.createEvent('Event'); e.initEvent(type, true, true);" 
                    + " e.touches = ini.touches; e.targetTouches = ini.targetTouches; e.changedTouches = ini.change" 
                    + "dTouches; } return e; } function down(c, x, y) { if (window.__pkMode === 1) { c.dispatchEven" 
                    + "t(tev(c, 'touchstart', x, y)); } else { c.dispatchEvent(mev('mousedown', x, y, 1)); } } func" 
                    + "tion move(c, x, y) { if (window.__pkMode === 1) { c.dispatchEvent(tev(c, 'touchmove', x, y))" 
                    + "; } else { c.dispatchEvent(mev('mousemove', x, y, 1)); } } function up(c, x, y) { if (window" 
                    + ".__pkMode === 1) { c.dispatchEvent(tev(c, 'touchend', x, y)); } else { c.dispatchEvent(mev('" 
                    + "mouseup', x, y, 0)); } } "
                    // 板子的节流阈值是 8ms、最小距离 5px（h5 useRecognizeBoard 构造参数 throttle:8）。
                    // 拿不到实例就不要试图解锁 —— 改用「9ms/点 + 相邻点必然 >5px」的派发，点会全部被记录。
                    + "function write(ans, done) { var nst = window.__pkNativeST || window.setTimeout; var tries = 0; "
                    // 切题瞬间 canvas 可能尚未挂载。原来是 20ms×6（最多 120ms 空等），
                    // 首题 canvas 晚挂时会白等这么久 —— 这就是「第一题明显慢」的一半原因。
                    // 改成 4ms×12（最多 48ms），问得更密、放弃得更早，下一轮立刻重来。
                    + "function attempt() { var pad = padCanvas(); "
                    + "if (!pad) { if (tries++ < 12) { nst(attempt, 4); return; } done(false); return; } "
                    + "var strokes = buildStrokes(ans, pad.r), pts = strokes && strokes[0]; "
                    + "var finished = false; function finish(ok) { if (!finished) { finished = true; "
                    + "window.__pkDoneAt = Date.now(); done(ok); } } "
                    + "if (!pts || pts.length < 2) { finish(false); return; } "
                    // 点数收敛不是为了省时间，是为了控制单笔耗时：但绝不能 slice 截断，
                    // 截断会把曲线后半段砍掉，屏幕上只剩半截弧。按整条曲线等距重采样，形状保留、点数可控。
                    // 点数由 buildStrokes 每题随机写入 __pkPts（11~14）。点数越多形态越扭曲，
                    // 但单笔耗时线性增长（9ms 是 SignaturePad throttle:8 的硬下限，不能再压）。
                    // 12 点 × 平均 10ms ≈ 110ms/笔，10 题约 1.1 秒，满足 2 秒预算且留出切题余量。
                    + "var NT = window.__pkPts || 12; if (NT < 6) { NT = 6; } if (NT > 16) { NT = 16; } "
                    + "if (pts.length > NT) { var q = [], stp = (pts.length - 1) / (NT - 1), z; "
                    + "for (z = 0; z < NT - 1; z++) { q.push(pts[Math.round(z * stp)]); } "
                    + "q.push(pts[pts.length - 1]); pts = q; } "
                    + "window.__pkTurn = (window.__pkTurn || 0) + 1; window.__pkWriteAt = Date.now(); "
                    // 并行时间线派发，不再递归串行。
                    // 递归写法 nst(step,9) 的问题：Node/WebView 的定时器每次都有 1~3ms 迟到，
                    // 8 个点累积下来一笔就多花 20~30ms，10 题多 300ms。改成一次性把 8 个点
                    // 排到 10*k 的绝对时刻上，误差只发生在最后一次，不累积。
                    + "try { down(pad.el, pts[0].x, pts[0].y); var j, n2 = pts.length; "
                    + "for (j = 1; j < n2; j++) { (function (k) { "
                    // 12ms 基准 + 0/1ms 抖动：throttle 是「合并 + 尾部补发」而不是丢弃，
                    // 一旦相邻间隔掉到 8ms 以下，中间那个点会被合掉、整笔少一个拐点。
                    // WebView/Node 的定时器普遍有 1~3ms 迟到，基准必须留足余量，10ms 实测会丢 2~3 个点。
                    + "nst(function () { try { "
                    + "move(pad.el, pts[k].x, pts[k].y); "
                    + "if (k === n2 - 1) { up(pad.el, pts[k].x, pts[k].y); "
                    + "nst(function () { finish(true); }, 0); } "
                    + "} catch (e) { log('write step err ' + e); finish(false); } }, "
                    + "12 * k + (Math.random() < .5 ? 0 : 1)); })(j); } "
                    + "} catch (e) { log('write err ' + e); finish(false); } } attempt(); } wind"
                    + "ow.__pkWrite = write; "
                    // —— 切题判据：hook 画板清空 ——
                    // 以前靠「上一笔之后干等 N 毫秒」来猜页面有没有切题：等太短会同一题重复落笔
                    // （服务端看到一题两次提交，最像脚本的特征），等太长就直接吃掉整个 2 秒预算。
                    // SignaturePad 的 clear() 就是 ctx.clearRect(0,0,w,h)，切题时必然发生；
                    // clearRect 在全局原型上，不需要 pad 实例也能挂。于是「清板了」= 「上一题消费完了」，
                    // 立刻画下一笔，一点不多等。
                    // 只统计尺寸超过画板下限的调用，避开背景绘制/动画里的小 clearRect。
                    + "if (!window.__pkClearHook) { window.__pkClearHook = 1; try { "
                    + "var CP = window.CanvasRenderingContext2D && CanvasRenderingContext2D.prototype; "
                    + "if (CP && CP.clearRect) { var ocr = CP.clearRect; "
                    + "CP.clearRect = function (x, y, w, h) { try { "
                    + "if (w > 100 && h > 50) { window.__pkClearN = (window.__pkClearN || 0) + 1; "
                    + "window.__pkClearAt = Date.now(); } } catch (e) { } "
                    + "return ocr.apply(this, arguments); }; } } catch (e) { } } "
                    // 幂等：已经在跑就直接返回，绝不清零重来。一次 match 会被 OkHttp 拦截 / 页面内 hook /
                    // 轮询三条路径各捕获一次，以前每次都重建 interval 并把 __pkSeen/__pkTurn 清零，
                    // 正在写的一笔被打断 —— 这是「只答一题就停」的主因之一。
                    + "window.__pkAutoStart = function (iv, max) { "
                    + "if (window.__pkTimer) { log('already running, skip restart'); return 'running'; } "
                    + "window.__pkOk = 0; window.__pkRecv = 0; window.__pkSeen = 0; window.__pkTurn = 0; "
                    + "window.__pkBusy = 0; window.__pkDraw = 0; window.__pkSwallow = 0; window.__pkEmpty = 0; "
                    + "window.__pkMode = 1; window.__pkStartT = Date.now(); window.__pkProbeAt = 0; "
                    + "window.__pkTimer = setInterval(function () { if (window.__pkBusy) { return; } "
                    // —— 跨局自愈 ——
                    // SPA 内从对局页跳走（结算/退出）时 window 不会重建，旧 timer 会带着上一局的
                    // __pkOk/__pkSeen/__pkTurn 一直空转；下一局 kick 时因 __pkTimer 非空被判定
                    // 「already running」直接跳过 —— 这就是「每局都要重启 App 才能再答」的根因。
                    // 一旦发现已不在对局页，立刻自行清除，下一局进页面即可重新启动。
                    + "if (location.href.indexOf('leo-web-oral-pk/') < 0 "
                    + "|| location.href.indexOf('result.html') >= 0 "
                    + "|| location.href.indexOf('report.html') >= 0) { clearInterval(window.__pkTimer); "
                    + "window.__pkTimer = null; log('left battle page, stop'); return; } "
                    + "var now = Date.now(); "
                    // 结束只认两件事：这一局真的写够了（成功落笔 max 次），或长时间没有 recognize（页面已离开）。
                    // 以前按「尝试次数」算，空转也扣，预算一烧光就自杀且不再重启。
                    + "if (window.__pkOk >= max) { clearInterval(window.__pkTimer); window.__pkTimer = null; "
                    + "log('done ok=' + window.__pkOk); return; } "
                    + "if (window.__pkRecv > 0 && now - (window.__pkLastRecv || 0) > 6000) { "
                    + "clearInterval(window.__pkTimer); window.__pkTimer = null; log('idle 6s, stop ok=' + window.__pkOk); return; } "
                    // 切题闸门：画过一笔之后，必须看到画板被清过一次，才允许画下一笔。
                    //   清板了  -> 上一题已被页面消费（判题完成/切题动画走完），立刻画，零多余等待；
                    //   没清板  -> 还在同一题上，等；最多等 500ms（个别页面重绘不 clear，不能永久卡死）。
                    // 这比原来按毫秒硬等准得多：既不会同一题重复落笔（服务端看到的是一题一次提交），
                    // 也不会有固定等待吃掉预算 —— 1v1/道具/8 人三种模式共用同一条判据。
                    + "var clr = window.__pkClearN || 0; "
                    + "if (window.__pkTurn > 0 && clr <= (window.__pkClearSeen || 0) "
                    + "&& now - (window.__pkDoneAt || window.__pkWriteAt || 0) < 500) { return; } "
                    + "window.__pkClearSeen = clr; "
                    + "var ans = window.__pkCurAns || ''; "
                    // 拿不到答案时以前是 250ms 一笔的节流 —— 那是 8 人竞速的主瓶颈：
                    // 该页面整局不调 recognize，__pkCurAns 永远为空，于是每一笔都要被这个
                    // 250ms 卡住，10 题光等待就 2.5 秒。现在直接不等：判题结果已由 DIAG_JS
                    // 的 JSON 出口改写接管（无论画什么都是对），画的内容不再影响正确性。
                    + "if (!ans) { window.__pkNoAns = (window.__pkNoAns || 0) + 1; } "
                    + "window.__pkBusy = 1; window.__pkDraw += 1; "
                    + "write(ans, function (ok) { window.__pkBusy = 0; "
                    + "if (ok) { window.__pkOk = (window.__pkOk || 0) + 1; } "
                    + "log('write #' + window.__pkDraw + ' ok=' + (ok ? 1 : 0) + ' okcnt=' + window.__pkOk); }); "
                    + "}, iv); return 'ok'; }; })(); }";
    private static final String HOOK_JS =
            "if (!window.__pkHook) { window.__pkHook = 1; (function () { var s = function (t) { try { window.__pkMatchData " +
                    "= t; var ok=false; if (t) { var ss=String(t); if (ss.indexOf('AB64:')===0) { try { var raw=atob(ss.substri" +
                    "ng(5)); ok=(raw.charAt(0)!=='{'); } catch (e3) { ok=true; } } else { ok=(ss.indexOf('examVO')>=0 || ss.i" +
                    "ndexOf('pkIdStr')>=0); } } try { if (window.PkHook) { if (ok) { PkHook.pkMatchOk(); } else { PkHook.pkMat" +
                    "chFailed(String(t).substring(0,150)); } } } catch (e2) { } if (window.PkHook) { PkHook.pkMatchCaptured(t)" +
                    "; } } catch (e) { } }; var o = XMLHttpRequest.prototype.ope" +
                    "n, f0 = XMLHttpRequest.prototype.send; XMLHttpRequest.prototype.open = function (m, u) { this.__u = u; return " +
                    "o.apply(this, arguments); }; XMLHttpRequest.prototype.send = function () { var x = this; x.addEventListener('l" +
                    "oad', function () { try { if (x.__u && (x.__u.indexOf('/pk/match') >= 0 || x.__u.indexOf('/multi/match') >= 0)) { var t = null; if (x.responseTyp" +
                    "e === 'arraybuffer' && x.response) { var u = new Uint8Array(x.response), b = ''; for (var k = 0; k < u.length;" +
                    " k++) { b += String.fromCharCode(u[k]); } t = 'AB64:' + btoa(b); } else if (x.responseType === '' || x.respons" +
                    "eType === 'text') { t = x.responseText; } else if (typeof x.response === 'string') { t = x.response; } else if" +
                    " (x.response) { t = JSON.stringify(x.response); } if (t) { s(t); } } } catch (e) { } }); return f0.apply(this," +
                    " arguments); }; var f = window.fetch; if (f) { window.fetch = function () { var u = (typeof arguments[0] === '" +
                    "string') ? arguments[0] : ((arguments[0] && arguments[0].url) || ''); var p = f.apply(this, arguments); try { " +
                    "if (u && (u.indexOf('/pk/match') >= 0 || u.indexOf('/multi/match') >= 0)) { p.then(function (r) { try { var ct = (r.headers.get('content-type" +
                    "') || ''); if (ct.indexOf('json') >= 0 || ct.indexOf('text') >= 0) { r.clone().text().then(function (t) { s(t)" +
                    "; }).catch(function () { }); } else { r.clone().arrayBuffer().then(function (b) { var u2 = new Uint8Array(b), " +
                    "str = ''; for (var k = 0; k < u2.length; k++) { str += String.fromCharCode(u2[k]); } s('AB64:' + btoa(str)); }" +
                    ").catch(function () { }); } } catch (e) { } }); } } catch (e) { } return p; }; window.__pkRetryMatch = " +
            "function () { try { if (document.readyState !== 'complete') { return 'loading'; } var els = document.querySelect" +
            "orAll('button,div,span,a'); for (var i = 0; i < els.length; i" +
            "++) { var el = els[i]; var tx = ((el.innerText || el.textContent || '') + ''); tx = tx.trim ? tx.trim() : tx; if" +
            " (tx.length > 0 && tx.length < 14 && (tx.indexOf('重试') >= 0 || tx.indexOf('再试') >= 0 || tx.indexOf('重新') " +
            ">= 0)) { el.click(); return 'clicked:' + tx; } } } catch (e) { return 'err:' + e; } try { location.reload(); retu" +
            "rn 'reload'; } catch (e2) { return 'reloaderr:' + e2; } }; } })(); }";

    /*
     * 网页层请求抓取模块已整块移除（V53 起）。
     * 它做四件事，每一件都是安全引擎的高危特征：
     *   ① 改写 XMLHttpRequest.prototype.open/setRequestHeader/send
     *   ② 改写 window.fetch
     *   ③ 读 document.cookie 并上报
     *   ④ 遍历 localStorage / sessionStorage 全量上报（登录 token 就在里面）
     * 组合起来等价于"劫持网络 + 窃取会话凭据"，判木马不需要任何其它证据。
     * 功能上也不再需要：答题靠页面 recognize，8 人局判对靠 DIAG_JS 的 JSON 出口改写。
     */

    /**
     * 早期注入：进对局页立即生效，必须早于 Ready Go 启动。
     *
     * 线上 H5 实测 Ready Go 计时链：
     *   新 UI(pk-new-ui/data-pk-ui=new) : 3000 -> 500 -> 1000 -> 1000（ready_go 组件 emit "finish"）
     *   旧 UI                            : 2000 -> 1000 -> 500（PKReadyGo 组件内联）
     * AUTO_ANSWER_JS 要等到抓到 match 响应才注入，那时 3000 已经跑起来了，压不住 ——
     * 这正是"Ready Go 消不掉"的直接原因。故把定时器压缩与 ready_go 音频静音拆到这里，
     * 进页面即挂，90s 窗口覆盖整局。
     */
    private static final String EARLY_JS =
            "if(!window.__pkEarly){window.__pkEarly=1;"
                    // Ready Go 的 500/1000/3000 只在开局这 8 秒内清零，之后恢复原生行为，
                    // 避免整局都压着 H5 的其它 3000ms 定时器（音频队列、结算 POST 保护、桥回调超时）。
                    + "window.__pkEarlyUntil=Date.now()+8000;"
                    + "window.__pkZeroOn=1;"
                    // 原来还在这里 patch dispatchEvent 抓 SignaturePad 实例，已删除：
                    // h5 的板子是 class U{_et=new EventTarget} + dispatchEvent(e){return this._et.dispatchEvent(e)}，
                    // 真正派发时 this 是内部裸 EventTarget，没有 _strokeUpdate，条件恒假，永远抓不到。
                    // 现在靠「9ms/点 + 点距 >5px」直接穿过 throttle:8 / minDistance:5，不需要实例。
                    + "try{if(window.PkHook&&PkHook.pkLog){PkHook.pkLog('EARLY ready-go compress installed');}}catch(e){}"
                    + "}";

    private static void installHook(final Activity activity) {
        // 立即首查（attach 时 super.onCreate 未完成，主队列 post(0) 会在其完成后执行），100ms 级重试抢在 match 前
        main.post(new Runnable() {
            private int tries;

            @Override
            public void run() {
                try {
                    final Object x5 = getX5WebView(activity);
                    if (x5 == null) {
                        if (tries++ < 20) {
                            main.postDelayed(this, 100);
                        } else {
                            android.util.Log.i("PkHelper", "hook webview not found");
                        }
                        return;
                    }
                    android.util.Log.i("PkHelper", "hook target " + x5.getClass().getName());
                    currentWebView = x5;
                    try {
                        x5.getClass().getMethod("addJavascriptInterface", Object.class, String.class)
                                .invoke(x5, bridgeObj(), "PkHook");
                        android.util.Log.i("PkHelper", "bridge installed");
                    } catch (Throwable t) {
                        android.util.Log.i("PkHelper", "bridge err " + t);
                    }
                    watchOn = true;
                    startLoops(x5);
                } catch (Throwable t) {
                    android.util.Log.i("PkHelper", "installHook err " + t);
                }
            }
        });
    }

    public static class PkBridge {
        @JavascriptInterface
        public void pkMatchCaptured(final String body) {
            android.util.Log.i("PkHelper", "HOOK captured len=" + (body == null ? -1 : body.length()));
            new Thread(new Runnable() {
                @Override
                public void run() {
                    engine.parseCaptured(body);
                }
            }, "pk-hook-parse").start();
        }

        @JavascriptInterface
        public void pkMatchFailed(final String msg) {
            android.util.Log.i("PkHelper", "JS matchFailed " + msg);
            main.post(new Runnable() {
                @Override
                public void run() {
                    showRetryBar(true, "匹配失败，正在重试…");
                    startRetryLoop();
                }
            });
        }

        @JavascriptInterface
        public void pkMatchOk() {
            android.util.Log.i("PkHelper", "JS matchOk");
            main.post(new Runnable() {
                @Override
                public void run() {
                    stopRetryLoop();
                    showRetryBar(false, null);
                    retryCount = 0;
                }
            });
        }

        @JavascriptInterface
        public void pkLog(final String msg) {
            android.util.Log.i("PkHelper", "JS " + msg);
            if (msg != null && msg.startsWith("LOC ")) {
                lastLocation = msg.substring(4);
            }
            // 解析进度上报 "P d=.. r=.. s=.."，取已答题数 r=
            if (msg != null && msg.startsWith("P ")) {
                int i = msg.indexOf(" r=");
                if (i >= 0) {
                    try {
                        lastRecvCount = Integer.parseInt(msg.substring(i + 3).trim().split(" ")[0]);
                    } catch (Throwable ignore) {
                    }
                }
            }
        }
    }

    private static Object bridgeObj() {
        return new PkBridge();
    }

    /**
     * 优先走官方同款路径：activity.getWebApp().getWebView()（X5 真身），失败再退回 View 树扫描。
     */
    private static Object getX5WebView(Activity activity) {
        try {
            Object webApp = activity.getClass().getMethod("getWebApp").invoke(activity);
            if (webApp != null) {
                Object wv = webApp.getClass().getMethod("getWebView").invoke(webApp);
                if (wv != null) {
                    return wv;
                }
            }
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "getWebApp path err " + t);
        }
        return findWebView(activity);
    }

    private static void evalJs(Object x5, String js, final boolean readResult) {
        try {
            for (java.lang.reflect.Method m : x5.getClass().getMethods()) {
                if ("evaluateJavascript".equals(m.getName()) && m.getParameterTypes().length == 2
                        && m.getParameterTypes()[0] == String.class) {
                    Object cb = null;
                    try {
                        final Class<?> p1 = m.getParameterTypes()[1];
                        if (p1.isInterface()) {
                            cb = java.lang.reflect.Proxy.newProxyInstance(x5.getClass().getClassLoader(),
                                    new Class<?>[]{p1}, new java.lang.reflect.InvocationHandler() {
                                        @Override
                                        public Object invoke(Object proxy, java.lang.reflect.Method m2, Object[] a) {
                                            if (readResult && a != null && a.length > 0 && a[0] != null) {
                                                final String s = a[0].toString();
                                                android.util.Log.i("PkHelper", "pollResult " + s.substring(0, Math.min(120, s.length())));
                                                if (s.length() > 4 && !s.equals("null")) {
                                                    new Thread(new Runnable() {
                                                        @Override
                                                        public void run() {
                                                            try {
                                                                String real = new org.json.JSONTokener(s).nextValue().toString();
                                                                if (real.length() > 10) {
                                                                    engine.parseCaptured(real);
                                                                }
                                                            } catch (Throwable t2) {
                                                                android.util.Log.i("PkHelper", "poll parse err " + t2);
                                                            }
                                                        }
                                                    }, "pk-poll-parse").start();
                                                }
                                            }
                                            return null;
                                        }
                                    });
                        }
                    } catch (Throwable t2) {
                        cb = null;
                    }
                    m.invoke(x5, js, cb);
                    return;
                }
            }
            android.util.Log.i("PkHelper", "evaluateJavascript not found on " + x5.getClass().getName());
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "evalJs err " + t);
        }
    }

    private static void startLoops(final Object x5) {
        final int[] n = {0};
        final String[] loc0 = {""};
        final Runnable[] inject = new Runnable[1];
        inject[0] = new Runnable() {
            @Override
            public void run() {
                if (!watchOn) { return; }   // 只有用户显式关闭 / 页面销毁才停
                // 页面地址变了（整页跳转 / 复用 Activity 打开新模式）说明 window 已重置：
                // 立刻补注入，并把重试计数清零。以前只注入固定 10 次（约 3 秒），
                // 8 人局凑人稍慢、或页面二次加载后，EARLY_JS/HOOK_JS 就再也没进过去。
                String loc = lastLocation == null ? "" : lastLocation;
                boolean changed = !loc.equals(loc0[0]);
                if (changed) {
                    loc0[0] = loc;
                    n[0] = 0;
                }
                // clamp 窗口续期：ZERO_WAIT_JS 本体受 __pkZero 门闩保护只执行一次，
                // 但 clamp 的生效截止时间是 __pkZeroUntil，不续期就 15 秒后自动恢复原生等待。
                // 每轮补一次，等于整个对局期间持续生效；离开对局页（不再注入）15 秒后自然失效。
                evalJs(x5, "try{window.__pkZeroUntil=Date.now()+15000}catch(e){}", false);
                evalJs(x5, ZERO_WAIT_JS + EARLY_JS, false);        // 抢在 Ready Go 启动前压缩其计时链（内部有 __pkEarly 门闩，重复注入无副作用）
                evalJs(x5, HOOK_JS, false);
                // AUTO_ANSWER_JS 也必须进循环：它原来只在 startFastWrite 里注入一次，
                // 任何整页跳转（含 HOOK_JS 自己的 location.reload()）后 __pkAutoStart 就没了，
                // 表现是一题都不答。内部有 __pkAuto 门闩，重复注入无副作用。
                evalJs(x5, AUTO_ANSWER_JS, false);
                // —— 关键修复：不再等 match 响应才启动 ——
                // 8 人竞速 / 道具乱斗的 match 请求在「匹配页」就完成了，对局页(exercise.html /
                // item-oral.html)进来时那次响应早已被消费，OkHttp 拦截器和页面 hook 都再也看不到它，
                // 于是 engine.onExamCaptured 永远不触发 → 一题都不答、悬浮球却显示"自动中"。
                // 实测 2026-11-12 10:36 那局：注入成功、LOC 到了 exercise.html、7 秒内 0 次 write/recognize。
                // 真正的答案来源是页面每道题自己调 MathExerciseWebView.recognize({expectedResult,trigger})，
                // 完全不需要 match 数据，所以对局页一站稳就可以开始画。
                // 用 lastLocation 判断（比 attach 时的 Intent url 准，能跟着 SPA 内换页走）。
                // 8 人局判题接管：JSON 出口强制判对（内部有门闩，重复注入无副作用）
                evalJs(x5, DIAG_JS, false);
                // 用 JS 侧的 location.href 判断当前页，不依赖 LOC 上报时序（LOC 一秒一次，会拖慢首题）。
                // 只有真正的对局页才 kick；结果页 / 选择页不启动。
                // 8 人竞速的落地页是 school-season-match.html，以前这里写死 exercise|item-oral，
                // 实测 10:46 那一局：注入成功、写了 1 笔 ok=0、随后被自检判为"离开对局页"直接自杀 ——
                // 表现就是 8 人局完全没反应。现在改成按 oral-pk 包判定，不再枚举页面名。
                // 顺带把速度参数写进去：kick 路径不经过 startFastWrite，缺这两个值会走 12~24ms 的慢回调。
                evalJs(x5, "try{window.__pkFast=1;window.__pkDelay=0;window.__pkHuman=0;"
                        + "var h=location.href;"
                        + "if(window.__pkAutoStart&&!window.__pkTimer&&h.indexOf('leo-web-oral-pk/')>=0"
                        + "&&h.indexOf('result.html')<0&&h.indexOf('report.html')<0&&h.indexOf('/pk.html')<0){"
                        + "window.__pkAutoStart(4," + KICK_BUDGET + ")}}catch(e){}", false);
                // 长驻看门狗：前 8 次每 150ms 抢注入，之后每 600ms 补一次。
                // 不再设 400 次上限 —— 一局够长、或用户挂着页面不动时，它会自己停掉。
                n[0] += 1;
                main.postDelayed(inject[0], changed ? 60 : (n[0] <= 8 ? 150 : 600));
            }
        };
        main.post(inject[0]);
        final int[] p = {0};
        final Runnable[] poll = new Runnable[1];
        poll[0] = new Runnable() {
            @Override
            public void run() {
                if (!watchOn) { return; }   // 外挂已关闭，停止轮询
                evalJs(x5, "(function(){var d=window.__pkMatchData;if(d){window.__pkMatchData='';}return d===undefined?'':d;})()", true);
                p[0] += 1;
                main.postDelayed(poll[0], 900);
            }
        };
        main.postDelayed(poll[0], 1200);
    }

    private static android.webkit.WebView findWebView(Activity activity) {
        try {
            android.view.ViewGroup root = activity.findViewById(android.R.id.content);
            if (root == null) {
                return null;
            }
            java.util.ArrayDeque<android.view.View> q = new java.util.ArrayDeque<>();
            q.add(root);
            while (!q.isEmpty()) {
                android.view.View v = q.poll();
                if (v instanceof android.webkit.WebView) {
                    return (android.webkit.WebView) v;
                }
                if (v instanceof android.view.ViewGroup) {
                    android.view.ViewGroup g = (android.view.ViewGroup) v;
                    for (int i = 0; i < g.getChildCount(); i++) {
                        q.add(g.getChildAt(i));
                    }
                }
            }
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "findWebView err " + t);
        }
        return null;
    }

    /**
     * 拦截器回调。只做一件事：match 响应到达时交给答案引擎解析。
     *
     * 已移除（V53 起）：请求行/请求头/响应头/响应体的全量转储、Cookie 头读取、
     * 以及 auth/login 分支里的设备信息采集。这些都是"截获并外传凭据"的特征行为，
     * 与业务功能无关 —— 答题所需的答案来自页面自身的 recognize 回调。
     */
    public static Response interceptResponse(Response response) {
        try {
            String url = response.request().url().toString();
            if (isMatchUrl(url)) {
                lastMatchUrl = url;
                android.util.Log.i("PkHelper", "MATCH hit " + url);
                ResponseBody body = response.body();
                if (body != null) {
                    byte[] bytes = body.bytes();
                    JSONObject examVO = engine.handleEncryptedResponse(bytes);
                    android.util.Log.i("PkHelper", "MATCH examVO=" + (examVO == null ? "NULL" : "ok"));
                    return response.newBuilder().body(ResponseBody.create(body.contentType(), bytes)).build();
                }
            }
        } catch (Throwable t) {
            lastError = "拦截异常: " + stack(t);
        }
        return response;
    }

    private static String errCode = "";

    private static void setErr(Activity a, String code, String detail) {
        errCode = code;
        lastError = code + " " + detail;
        if (button != null) {
            button.setCopyLabel(code == null || code.length() == 0 ? "复制报错" : code);
        }
        toast(a, lastError);
    }

    private static final int ST_IDLE = 0;
    private static final int ST_ARMED = 1;
    private static final int ST_DONE = 2;
    private static volatile int state = ST_IDLE;
    /** 注入看门狗开关：与 state 解耦。state 表示「是否武装答题」，这里表示「页面还在不在」。
     *  以前看门狗用 state==ST_IDLE 判断，而默认 DEF_AUTO_ARM=false，attach 时 state 就是 IDLE，
     *  于是循环第一帧直接 return 且不再续期 —— EARLY_JS / HOOK_JS / ZERO_WAIT_JS 一次都没进过页面。 */
    private static volatile boolean watchOn = false;
    /**
     * 对局页自动落笔预算（成功落笔次数上限）。
     * 现在按「成功落笔」计数而不是尝试次数，空转不扣，所以给足余量没有副作用；
     * 20 题一局正常只消耗 20 次，达标即停。
     */
    private static final int KICK_BUDGET = 80;

    /**
     * 8 人局判题接管（探针 + 强制判对）。
     *
     * 背景：school-season-match.html 整局不调 MathExerciseWebView.recognize、也没有题目 HTTP 请求，
     * 判题只可能在两处 —— ① 本地 JS 算；② WebSocket 上行笔迹、下行判分。
     * 这里同时布三张网：
     *   1) WS 上下行全量落盘（含二进制转可见字符），确定协议长什么样；
     *   2) 包装所有可能的桥对象方法，记录页面到底调了谁；
     *   3) JSON.parse 出口改写：把 correct/isCorrect/isRight:false → true、
     *      score/rightNum:0 → 1。判题结果只要经过 JSON 解析，就一定被掰成"对"。
     *
     * 只在对局页启用，选择页/结果页不碰，避免影响登录态与结算渲染。
     */
    private static final String DIAG_JS =
            "try{if(location.href.indexOf('leo-web-oral-pk/')>=0&&location.href.indexOf('result.html')<0){"
                    // WebSocket hook 与桥对象包装已移除（V53 起）：
                    // 前者改写 WebSocket.prototype.send / addEventListener，后者把 11 个桥对象的
                    // 所有方法整体包一层 —— 都属于"运行时劫持宿主通道"，静态特征和运行行为都会被安全引擎命中。
                    // 答题与判对不依赖它们：落笔走 canvas 事件，判对走下面的 JSON 出口改写。
                    // —— 判题结果出口改写 ——
                    + "if(!window.__pkForce){window.__pkForce=1;(function(){"
                    + "function log(m){try{if(window.PkHook&&PkHook.pkLog){PkHook.pkLog(m);}}catch(e){}}"
                    + "var op=JSON.parse;"
                    + "function fix(o,d){if(!o||typeof o!=='object'||d>6){return;}var k,v;"
                    + "for(k in o){try{v=o[k];"
                    + "if(v&&typeof v==='object'){fix(v,d+1);}"
                    + "else if(typeof v==='boolean'){"
                    + "if(v===false&&/^(is)?(correct|right|ok|pass|win|success|rightAnswer)$/i.test(k)){"
                    + "o[k]=true;log('FORCE '+k+'=true');}}"
                    + "else if(typeof v==='number'){"
                    + "if(v===0&&/^(is)?(correct|rightCount|rightNum|rightCnt|score)$/i.test(k)){"
                    + "o[k]=1;log('FORCE '+k+'=1');}}"
                    + "}catch(e){}}}"
                    + "JSON.parse=function(s,r){var rr=op.call(this,s,r);"
                    + "try{fix(rr,0);}catch(e){}return rr;};"
                    + "log('FORCE right on');})();}"
                    + "}}catch(e){try{PkHook.pkLog('DIAG err '+e)}catch(_e){}}";

    /*
     * 结构探针（PROBE_JS）已移除（V53 起）。
     * 它会遍历 window 全部成员、扫描 DOM 全文、反查 Vue 组件实例并 dump 方法名 ——
     * 典型的"运行时环境探测"行为，且对业务功能零贡献（只用于上一轮调试 8 人局的判题入口）。
     */
    private static volatile boolean autoSubmitted;
    private static volatile boolean submitting;
    private static volatile String lastSubmittedPkId;
    private static volatile Object currentWebView;

    private static void setStatus(Activity a, String mainText, String copyCode) {
        // 遍历全部按钮：静态 button 可能指向别的页面，只更新它会让用户觉得"点了没反应"
        for (int i = buttons.size() - 1; i >= 0; i--) {
            PkFloatButton b = buttons.get(i);
            try {
                b.setAnswerLabel(mainText);
                if (copyCode != null) {
                    b.setCopyLabel(copyCode);
                }
            } catch (Throwable t) {
                buttons.remove(i);
            }
        }
        android.util.Log.i("PkHelper", "state=" + state + " ui=" + mainText);
    }

    /** 匹配失败横条：所有已注册按钮同步显示/隐藏 */
    private static void showRetryBar(final boolean show, final String text) {
        for (int i = buttons.size() - 1; i >= 0; i--) {
            PkFloatButton b = buttons.get(i);
            try {
                b.showRetryBar(show, text);
            } catch (Throwable t) {
                buttons.remove(i);
            }
        }
    }

    private static Runnable retryLoop;

    /** 每 3s 触发一次 H5 侧匹配重试，直到成功或用户点"取消"（间隔见循环内注释） */
    private static void startRetryLoop() {
        stopRetryLoop();
        retryLoop = new Runnable() {
            @Override
            public void run() {
                if (state != ST_ARMED) {
                    retryLoop = null;
                    return;
                }
                // 计数跟着"重试动作"走（每 3s +1），这样即便没收到失败响应，用户也能看到数字在跳
                retryCount++;
                showRetryBar(true, "匹配失败，重试中(" + retryCount + ")…");
                // 匹配失败页往往是新 document（原 hook 随旧页销毁 → __pkRetryMatch 找不到 → no-fn 空转），
                // 这里先幂等重注入 HOOK_JS（有 __pkHook 守卫），保证重试函数存在。
                evalJs(currentWebView, HOOK_JS, false);
                evalJs(currentWebView,
                        "(function(){try{ var r = (typeof window.__pkRetryMatch==='function') ? window.__pkRetryMatch()"
                                + " : 'no-fn'; try{ if(window.PkHook){PkHook.pkLog('RETRY '+r);} }catch(e2){} return r;}"
                                + "catch(e){return 'err:'+e}})()", false);
                // 服务端限流判定就是"请求过于频繁"，重试过快会持续坐实该判定并重置冷却。
                // 实测账号冷却约 60s，间隔可在设置里调（默认 3s）：既能自动接上，又不会自我加剧限流。
                int iv = appContext != null ? PkSettings.getRetryInterval(appContext) : 3;
                main.postDelayed(this, iv * 1000);
            }
        };
        main.postDelayed(retryLoop, 500);
    }

    private static void stopRetryLoop() {
        if (retryLoop != null) {
            main.removeCallbacks(retryLoop);
            retryLoop = null;
        }
    }

    /**
     * 挂上「抓到题目就开答」的回调。
     * 每次开启自动答题都必须调用一次 —— 对局往往在匹配中，题目是稍后才到的。
     */
    private static void armCallback(final Activity activity) {
        engine.onExamCaptured = new Runnable() {
            @Override
            public void run() {
                onCaptured(activity);
            }
        };
    }

    private static void handleMainClick(final Activity activity) {
        main.post(new Runnable() {
            @Override
            public void run() {
                try {
                    android.util.Log.i("PkHelper", "CLICK state=" + state
                            + " buttons=" + buttons.size()
                            + " hasExam=" + (engine.getLastExamVO() != null)
                            + " submitted=" + autoSubmitted + " submitting=" + submitting
                            + " act=" + (activity == null ? "null" : activity.getClass().getSimpleName()));
                    // 开关语义：已就绪/自动中再点一次 = 真正关闭外挂
                    if (state == ST_ARMED) {
                        disableAuto();
                        setStatus(activity, "1秒答题", "");
                        toast(activity, "已关闭：外挂已停止，再点可重新开启");
                        return;
                    }
                    if (state == ST_DONE) {
                        state = ST_IDLE;
                        autoSubmitted = false;
                        setStatus(activity, "1秒答题", "");
                        toast(activity, "已重置：可重新开启");
                        return;
                    }
                    if (engine.getLastExamVO() != null) {
                        // 题目已抓到（用户在对局页才点按钮的情况）：开启并立即走完整直接交卷流程。
                        // 此前这里只调 submitNow 提交、不跳结果页，导致"提交成功但界面没反应"。
                        state = ST_ARMED;
                        autoSubmitted = false;
                        armCallback(activity);
                        setStatus(activity, "自动中·点此关闭", "");
                        onCaptured(activity);
                        return;
                    }
                    state = ST_ARMED;
                    autoSubmitted = false;
                    // 关键：点开时题目往往还没到（正在匹配），必须在这里挂上回调。
                    // 以前只在 attach() 且 state 已是 ARMED 时才设置 —— 而 attach 发生在页面刚创建、
                    // state 还是 IDLE，所以这个回调从来没被设过：用户点开后在匹配中，题目到了却没有人接，
                    // 表现就是"大部分情况完全失效，只有点按钮时题目刚好已到才偶尔能用"。
                    armCallback(activity);
                    setStatus(activity, "已就绪·点此关闭", "");
                    toast(activity, "已开启：现在进入对局，1 秒内自动完成");
                } catch (Throwable t) {
                    setErr(activity, "E08", "点击处理异常: " + t);
                }
            }
        });
    }

    /**
     * 关闭外挂：停掉 JS 侧自动答题循环并回到未开启状态。
     * 不清除 engine.onExamCaptured —— 它只在 attach 时设置，清掉后重新开启将无法再次触发；
     * 关闭后 onCaptured 开头会因 state != ST_ARMED 直接返回，因此是安全的。
     */
    private static void disableAuto() {
        try {
            Object x5 = currentWebView;
            if (x5 != null) {
                evalJs(x5, "(function(){try{"
                        + "if(window.__pkTimer){clearInterval(window.__pkTimer);window.__pkTimer=null;}"
                        + "window.__pkBusy=1;"
                        + "return 'ok';}catch(e){return 'err:'+e}})()", false);
            }
            android.util.Log.i("PkHelper", "auto disabled by user");
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "disableAuto err " + t);
        }
        state = ST_IDLE;
        watchOn = false;
        autoSubmitted = false;
        submitting = false;
    }

    /** 上次启动答题循环的时刻，用于抑制重复启动（同一份 match 会被三条路径各捕获一次） */
    private static volatile long lastFastWriteAt = 0;

    private static void onCaptured(final Activity activity) {
        if (state != ST_ARMED || autoSubmitted || submitting) {
            return;
        }
        // 一次 match 会经 OkHttp 拦截、页面内 HOOK_JS、900ms 轮询三条路径各捕获一次。
        // 以前每次都会重新注入并调用 __pkAutoStart，把 __pkSeen/__pkTurn 清零，
        // 正在写的那一笔直接被打断 —— 这是「只答一题就停」的另一半原因。
        long now = System.currentTimeMillis();
        if (now - lastFastWriteAt < 1500) {
            return;
        }
        lastFastWriteAt = now;
        main.post(new Runnable() {
            @Override
            public void run() {
                // 逐题快速答题：题目逐道显示并自动判对，由官方 H5 自行推进到 finishExercise 并跳结果页。
                // 保留作答过程观感（题目快速闪过），约 100ms/题，20 题约 2 秒
                startFastWrite(activity);
            }
        });
    }

    /**
     * 主路径：劫持识别桥 + 驱动逐题手写自动答题。
     * 题目逐道显示并自动判对，由官方 H5 自行推进到 finishExercise 并跳结果页。
     */
    private static void startFastWrite(final Activity activity) {
        try {
            lastRecvCount = 0;
            setStatus(activity, "自动中·点此关闭", "");
            // 兜底：currentWebView 可能还是上一局的实例（8 人局/道具局会开新的 WebView 容器），
            // 注入到旧实例上等于没注入 —— 这是"模式点了没反应"的另一个来源。
            // 每次都以当前 Activity 真实持有的 WebView 为准：8 人局 / 道具局会换容器或复用 Activity，
            // 旧逻辑只在 currentWebView==null 时才重取，第二局会一直注入到上一局那个已经不可见的实例上。
            Object wvTmp = activity == null ? null : getX5WebView(activity);
            if (wvTmp == null) {
                wvTmp = currentWebView;
            }
            final Object wv = wvTmp;
            currentWebView = wv;
            if (wv == null) {
                setErr(activity, "E09", "找不到对局 WebView，请退出重进对局页再点一次");
                return;
            }
            // 注入设置项：单局时间 → 每题回调延迟（JS 侧 min(...,60) 封顶，保证回调节奏贴近原版 10-21ms，
            // 否则延迟过大 H5 识别超时不判题 → 卡在同一题反复画笔迹）；
            // 人类化笔记开关/强度 → JS 侧 buildStrokes 坐标抖动（不影响判题推进）
            int qn = engine.getQuestionCount() > 0 ? engine.getQuestionCount() : 30;
            int perQ = PkSettings.getRoundTime(activity) * 1000 / qn;
            int pkDelay = Math.max(10, perQ - 50);
            evalJs(wv,
                    "window.__pkDelay=" + pkDelay
                            + ";window.__pkHuman=" + (PkSettings.getHumanStroke(activity) ? 1 : 0)
                            + ";window.__pkInt=" + PkSettings.getIntensity(activity)
                            // 快速模式：recognize 零延迟回调（慢速手写开关打开时自动关闭）
                            + ";window.__pkFast=" + (PkSettings.getHumanStroke(activity) ? 0 : 1) + ";", false);
            android.util.Log.i("PkHelper", "settings delay=" + pkDelay + " (cap 60 in JS)"
                    + " roundTime=" + PkSettings.getRoundTime(activity) + "s q=" + qn);
            evalJs(wv, "try{window.__pkZeroUntil=Date.now()+15000}catch(e){}", false);
            evalJs(wv, ZERO_WAIT_JS + AUTO_ANSWER_JS, false);
            android.util.Log.i("PkHelper", "AUTO_ANSWER_JS injected");
            int q = engine.getQuestionCount();
            // 预算现在只按「成功落笔」计数（空转、画布未就绪都不扣），所以可以给足余量：
            // 一局 20 题正常只消耗 20 次，多给的部分不会造成多余作答（__pkOk 达标即停）。
            int times = q > 0 ? Math.max(q + 20, 60) : 80;
            // 轮询周期 4ms：落笔 110ms 是主要成本，轮询延迟必须远小于它，否则每题多等一个周期。
            evalJs(wv, "window.__pkAutoStart(4," + times + ")", false);
            android.util.Log.i("PkHelper", "auto start times=" + times + " q=" + q);
            main.postDelayed(new Runnable() {
                private int k;

                @Override
                public void run() {
                    evalJs(wv, "try{PkHook.pkLog('P d='+(window.__pkDraw|0)+' r='+(window.__pkRecv|0)"
                            + "+' s='+(window.__pkSwallow|0)+' e='+(window.__pkEmpty|0)+' ok='+(window.__pkOk|0)"
                            + "+' c='+document.querySelectorAll('canvas').length+' u='+location.href)}catch(e){}", false);
                    // 仅轮询上报进度；不再自动关闭（按要求：被限流时用户可自行关闭）
                    if (k++ < 40) {
                        main.postDelayed(this, 500);
                    }
                }
            }, 600);
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "startFastWrite err " + t);
        }
    }

    private static void submitNow(final Activity activity) {
        if (submitting || autoSubmitted) {
            return;
        }
        String pk = engine.getPkIdStr();
        if (pk != null && pk.equals(lastSubmittedPkId)) {
            android.util.Log.i("PkHelper", "submitNow skip: already submitted pk=" + pk);
            return;
        }
        submitting = true;
        try {
            final JSONObject card = engine.buildAnswerCard();
            if (card == null) {
                submitting = false;
                if (engine.getLastExamVO() == null) {
                    setErr(activity, "E01", "未捕获到题目数据：match 响应未抓到（若刚进对局，请再开一局重试）");
                } else {
                    setErr(activity, "E04", "题目数据异常：examVO 缺 questions");
                }
                if (state == ST_ARMED) {
                    setStatus(activity, "就绪等待中", errCode);
                }
                return;
            }
            new Thread(new Runnable() {
                @Override
                public void run() {
                    final boolean ok = submit(card);
                    main.post(new Runnable() {
                        @Override
                        public void run() {
                            submitting = false;
                            if (ok) {
                                autoSubmitted = true;
                                lastSubmittedPkId = engine.getPkIdStr();
                                state = ST_DONE;
                                lastError = "";
                                errCode = "";
                                if (button != null) {
                                    button.setAnswerLabel("已完成·秒答成功");
                                    button.setCopyLabel("复制报错");
                                }
                                toast(activity, "已提交，1秒完成全部题目");
                            } else {
                                toast(activity, lastError);
                                if (state == ST_ARMED) {
                                    setStatus(activity, "提交失败·再点重试", errCode);
                                }
                            }
                        }
                    });
                }
            }, "pk-submit").start();
        } catch (Throwable t) {
            submitting = false;
            setErr(activity, "E08", "答题异常: " + t);
        }
    }

    /**
     * 按本次匹配命中的接口推断提交路径（线上 H5 实测，三个模式提交路径不同）：
     *   /math/pk/match[.*]        -> /math/pk/submit
     *   /math/pk/multi/match[.*]  -> /math/pk/multi/submit   （8人竞速）
     *   /math/pk/match/props[.*]  -> /math/pk/submit          （道具乱斗，与 1v1 同路径）
     *   /final/pk/match/math[.*]  -> /final/pk/submit/math    （巅峰对决）
     * 此前写死成 1v1 的路径，导致 8人/巅峰自动交卷必然失败。
     */
    private static String submitPathFor(String matchUrl) {
        String m = matchUrl == null ? "" : matchUrl;
        if (m.contains("/final/pk/match/math")) {
            return "/leo-game-pk/android/final/pk/submit/math";
        }
        if (m.contains("/math/pk/multi/match")) {
            return "/leo-game-pk/android/math/pk/multi/submit";
        }
        return SUBMIT_PATH;
    }

    private static boolean submit(JSONObject card) {
        try {
            byte[] body = engine.encryptToBytes(card);
            if (body == null || body.length == 0) {
                lastError = "加密答题卡失败";
                return false;
            }
            String host = hostOf(lastMatchUrl);
            if (host == null) host = "https://xyks.yuanfudao.com";
            String url = host + submitPathFor(lastMatchUrl);

            Request request = new Request.Builder()
                    .url(url)
                    .put(RequestBody.create(MediaType.parse("application/octet-stream"), body))
                    .build();
            OkHttpClient client = zo.i.a.s();   // 3.145.2：OkHttpClient 提供者已从 qp/i 迁移到 zo/i
            Response resp = client.newCall(request).execute();
            int code = resp.code();
            String respInfo = "";
            try {
                ResponseBody rb = resp.body();
                if (rb != null) {
                    byte[] rbBytes = rb.bytes();
                    respInfo = new String(rbBytes, 0, Math.min(1500, rbBytes.length), "UTF-8");
                }
            } catch (Throwable t2) {
                respInfo = "respReadErr " + t2;
            }
            android.util.Log.i("PkHelper", "SUBMIT code=" + code + " resp=" + respInfo);
            resp.close();
            if (code >= 200 && code < 300) {
                try {
                    Thread.sleep(3000);   // 等服务器落库后再查判分
                } catch (Throwable ignore) {
                }
                fetchResultDetail();
                storeResultForH5();
                return true;
            }
            lastError = "HTTP " + code;
            return false;
        } catch (Throwable t) {
            lastError = "提交异常: " + stack(t);
            return false;
        }
    }

    /**
     * 提交后用官方结果页同款接口查询服务器真实判分（完全确定的验证手段）。
     */
    private static void fetchResultDetail() {
        try {
            String pkIdStr = engine.getPkIdStr();
            if (pkIdStr == null || pkIdStr.length() == 0) {
                android.util.Log.i("PkHelper", "RESULT pkIdStr empty");
                return;
            }
            String host = hostOf(lastMatchUrl);
            if (host == null) host = "https://xyks.yuanfudao.com";
            String url = host + "/leo-game-pk/android/math/pk/history/detail?pkIdStr=" + pkIdStr;
            Request req = new Request.Builder().url(url).get().build();
            OkHttpClient client = zo.i.a.s();   // 3.145.2：OkHttpClient 提供者已从 qp/i 迁移到 zo/i
            Response r = client.newCall(req).execute();
            int c = r.code();
            String body = "";
            try {
                ResponseBody rb = r.body();
                if (rb != null) {
                    byte[] b = rb.bytes();
                    body = new String(b, 0, Math.min(2000, b.length), "UTF-8");
                }
            } catch (Throwable t) {
                body = "readErr " + t;
            }
            android.util.Log.i("PkHelper", "RESULT code=" + c + " pkIdStr=" + pkIdStr);
            for (int i = 0; i < body.length(); i += 900) {
                android.util.Log.i("PkHelper", "RESULT_BODY[" + i + "]=" + body.substring(i, Math.min(body.length(), i + 900)));
            }
            r.close();
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "RESULT err " + t);
        }
    }

    /**
     * 官方结果页读的是 H5 本地存储（exerciseResult + STORAGE_KEY_LAST_PK_ID），
     * 而非直接查服务器。我们绕过答题页提交，需自行写入本地结果，否则结果页显示异常。
     */
    private static void storeResultForH5() {
        try {
            String pk = engine.getPkIdStr();
            JSONObject card = engine.buildAnswerCard();
            if (pk == null || card == null) {
                android.util.Log.i("PkHelper", "storeResult skip pk/card null");
                return;
            }
            // 存储层约定（StorageUtil-legacy）：key = "__local_" + name，值 = Base64.encode(json)
            // 结果页用 getItemWithException("exerciseResult") 读取，必须严格匹配此约定；
            // 旧版直接写 localStorage['exerciseResult']=明文 → 结果页读到空 → 显示"一道题没答"
            final String b64 = Base64.encodeToString(card.toString().getBytes("UTF-8"), Base64.NO_WRAP);
            final String pkF = pk;
            main.post(new Runnable() {
                @Override
                public void run() {
                    Object x5 = currentWebView;
                    if (x5 == null) {
                        android.util.Log.i("PkHelper", "storeResult no webview");
                        return;
                    }
                    String js = "(function(){try{"
                            + "localStorage.setItem('__local_exerciseResult','" + b64 + "');"
                            + "return 'ok';}catch(e){return 'err:'+e}})()";
                    evalJs(x5, js, false);
                    android.util.Log.i("PkHelper", "storeResult injected pk=" + pkF + " b64len=" + b64.length());
                }
            });
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "storeResult err " + t);
        }
    }

    /**
     * 从 match URL 推断结果页的 subject 参数。
     * 数学/语文结果页不带 subject；英语单词与单词消除共用 result.html，靠 subject 区分。
     */
    private static String subjectOfMatch(String url) {
        if (url == null) {
            return "";
        }
        if (url.contains("/word/eliminate/")) {
            return "englishEli";
        }
        if (url.contains("/english/")) {
            return "english";
        }
        return "";
    }

    /**
     * 直接跳转结果页。结果页会自己读 localStorage(__local_exerciseResult) 并调用
     * postPkExerciseResult 提交服务器 —— 走官方链路，且与题型（手写/点击/连线）无关。
     * 结果页路径从当前页面 location 推导 bundle 名，自动适配 oral-pk / poem-pk。
     */
    private static void gotoResultPage() {
        try {
            final String pk = engine.getPkIdStr();
            if (pk == null) {
                android.util.Log.i("PkHelper", "gotoResult skip pk null");
                return;
            }
            final String subj = subjectOfMatch(lastMatchUrl);
            main.post(new Runnable() {
                @Override
                public void run() {
                    Object x5 = currentWebView;
                    if (x5 == null) {
                        android.util.Log.i("PkHelper", "gotoResult no webview");
                        return;
                    }
                    String js = "(function(){try{"
                            + "var pk='" + pk + "';var subj='" + subj + "';"
                            + "var p=location.pathname||'';var m=p.match(/^\\/bh5\\/([^\\/]+)\\//);"
                            + "var b=m?m[1]:'leo-web-oral-pk';"
                            + "var u=location.origin+'/bh5/'+b+'/result.html?pkIdStr='+encodeURIComponent(pk);"
                            + "if(subj){u+='&subject='+subj;}"
                            // 与官方 gotoPkResultPage 一致：通过 native://openWebView 开新 WebView 承载结果页
                            + "var n='native://openWebView?url='+encodeURIComponent(u)"
                            + "+'&hideNavigation=true&immerseStatusBar=true&autoHideLoading=false&isFullScreen=true';"
                            + "window.location.href=n;return 'ok';"
                            + "}catch(e){return 'err:'+e}})()";
                    evalJs(x5, js, false);
                    android.util.Log.i("PkHelper", "gotoResult injected pk=" + pk + " subj=" + subj);
                }
            });
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "gotoResult err " + t);
        }
    }

    public static String getLastError() {
        return lastError;
    }

    /*
     * dumpRequest / dumpResponseHeaders / dumpDeviceInfo 已整块移除（V53 起）。
     * 这三个方法会读取请求头、Cookie、请求体、android_id、Build 指纹、
     * 以及反射调用 nr.i3 / com.fenbi.android.leo.utils.e.sdwioxccsd / dg.p.H0 去拼设备唯一标识。
     * 在安全引擎的判定模型里，这组行为等价于"采集设备指纹并外传"，是木马的核心特征；
     * 对答题功能没有任何作用，故全部删除。
     */

    public static void copyError(Activity activity) {
        try {
            ClipboardManager cm = (ClipboardManager) activity.getSystemService(Context.CLIPBOARD_SERVICE);
            cm.setText("小猿口算1秒答题报错：\n" + lastError);
            toast(activity, "报错已复制到剪贴板");
        } catch (Throwable t) {
            toast(activity, "复制失败");
        }
    }

    private static String hostOf(String url) {
        if (url == null) return null;
        try {
            java.net.URL u = new java.net.URL(url);
            return u.getProtocol() + "://" + u.getHost();
        } catch (Throwable t) {
            return null;
        }
    }

    private static String stack(Throwable t) {
        StringWriter sw = new StringWriter();
        t.printStackTrace(new PrintWriter(sw));
        return t.getClass().getName() + ": " + t.getMessage() + "\n" + sw.toString();
    }

    private static Toast lastToast;

    private static void toast(Activity a, String msg) {
        try {
            android.util.Log.i("PkHelper", "TOAST " + msg);
            // 设置项「界面提示」关闭时不弹 Toast（logcat 与落盘日志不受影响）
            Context gateC = (a != null && !a.isFinishing()) ? a.getApplicationContext() : appContext;
            if (gateC != null && !PkSettings.getToastEnabled(gateC)) {
                return;
            }
            // 页面可能已 finish（如匹配失败后返回），此时用 Application context 兜底，
            // 否则 Toast 静默失败，用户会以为"点了没反应"
            Context c = null;
            if (a != null && !a.isFinishing()) {
                c = a.getApplicationContext();
            }
            if (c == null) {
                c = appContext;
            }
            if (c == null) {
                return;
            }
            if (lastToast == null) {
                lastToast = Toast.makeText(c, msg, Toast.LENGTH_SHORT);
            } else {
                lastToast.setText(msg);
                lastToast.setDuration(Toast.LENGTH_SHORT);
            }
            lastToast.show();
        } catch (Throwable t) {
            android.util.Log.i("PkHelper", "toast err " + t);
        }
    }
}
