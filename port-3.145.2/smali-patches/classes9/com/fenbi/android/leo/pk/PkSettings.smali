.class public Lcom/fenbi/android/leo/pk/PkSettings;
.super Ljava/lang/Object;
.source "PkSettings.java"


# static fields
.field public static final DEF_AUTO_ARM:Z = false

.field public static final DEF_HUMAN_STROKE:Z = false

.field public static final DEF_INTENSITY:I = 0x32

.field public static final DEF_RETRY_INTERVAL:I = 0x3

.field public static final DEF_ROUND_TIME:I = 0x2

.field public static final DEF_TOAST:Z = true

.field private static final NAME:Ljava/lang/String; = "pk_settings"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clamp(III)I
    .registers 3

    .line 77
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static getAutoArm(Landroid/content/Context;)Z
    .registers 3

    .line 61
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "auto_arm"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static getHumanStroke(Landroid/content/Context;)Z
    .registers 3

    .line 37
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "human_stroke"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static getIntensity(Landroid/content/Context;)I
    .registers 3

    .line 45
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "intensity"

    const/16 v1, 0x32

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getRetryInterval(Landroid/content/Context;)I
    .registers 3

    .line 53
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "retry_interval"

    const/4 v1, 0x3

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getRoundTime(Landroid/content/Context;)I
    .registers 3

    .line 29
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "round_time"

    const/4 v1, 0x2

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Lcom/fenbi/android/leo/pk/PkSettings;->clamp(III)I

    move-result p0

    return p0
.end method

.method public static getToastEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 69
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "toast"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static setAutoArm(Landroid/content/Context;Z)V
    .registers 3

    .line 65
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "auto_arm"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 66
    return-void
.end method

.method public static setHumanStroke(Landroid/content/Context;Z)V
    .registers 3

    .line 41
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "human_stroke"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 42
    return-void
.end method

.method public static setIntensity(Landroid/content/Context;I)V
    .registers 4

    .line 49
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x0

    const/16 v1, 0x64

    invoke-static {p1, v0, v1}, Lcom/fenbi/android/leo/pk/PkSettings;->clamp(III)I

    move-result p1

    const-string v0, "intensity"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 50
    return-void
.end method

.method public static setRetryInterval(Landroid/content/Context;I)V
    .registers 4

    .line 57
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x3

    const/16 v1, 0x1e

    invoke-static {p1, v0, v1}, Lcom/fenbi/android/leo/pk/PkSettings;->clamp(III)I

    move-result p1

    const-string v0, "retry_interval"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 58
    return-void
.end method

.method public static setRoundTime(Landroid/content/Context;I)V
    .registers 4

    .line 33
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-static {p1, v0, v1}, Lcom/fenbi/android/leo/pk/PkSettings;->clamp(III)I

    move-result p1

    const-string v0, "round_time"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    return-void
.end method

.method public static setToastEnabled(Landroid/content/Context;Z)V
    .registers 3

    .line 73
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "toast"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 74
    return-void
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 24
    const-string v0, "pk_settings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
