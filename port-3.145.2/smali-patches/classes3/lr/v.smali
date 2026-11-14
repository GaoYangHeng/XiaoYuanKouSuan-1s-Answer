.class public Llr/v;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Landroid/graphics/Bitmap;

.field public static volatile b:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 1
    return-void
.end method

.method public static a()V
    .registers 1

    .line 1
    sget-object v0, Llr/v;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    sput-object v0, Llr/v;->a:Landroid/graphics/Bitmap;

    :cond_7
    return-void
.end method

.method public static b()Landroid/graphics/Bitmap;
    .registers 1

    .line 1
    sget-object v0, Llr/v;->a:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static c()V
    .registers 1

    .line 1
    const/4 v0, 0x1

    sput-boolean v0, Llr/v;->b:Z

    return-void
.end method

.method public static declared-synchronized d(Landroid/graphics/Bitmap;)V
    .registers 3

    .line 1
    const-class v0, Llr/v;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sget-boolean v1, Llr/v;->b:Z

    .line 5
    .line 6
    if-nez v1, :cond_19

    .line 7
    .line 8
    if-eqz p0, :cond_19

    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 11
    .line 12
    .line 13
    move-result v1
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_17

    .line 14
    if-eqz v1, :cond_10

    .line 15
    .line 16
    goto :goto_19

    .line 17
    :cond_10
    :try_start_10
    invoke-static {}, Llr/v;->a()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_13

    .line 18
    .line 19
    .line 20
    :catchall_13
    :try_start_13
    sput-object p0, Llr/v;->a:Landroid/graphics/Bitmap;
    :try_end_15
    .catchall {:try_start_13 .. :try_end_15} :catchall_17

    .line 21
    .line 22
    monitor-exit v0

    .line 23
    return-void

    .line 24
    :catchall_17
    move-exception p0

    .line 25
    goto :goto_1b

    .line 26
    :cond_19
    :goto_19
    monitor-exit v0

    .line 27
    return-void

    .line 28
    :goto_1b
    monitor-exit v0

    .line 29
    throw p0
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
.end method

.method public static e()V
    .registers 1

    .line 1
    const/4 v0, 0x0

    sput-boolean v0, Llr/v;->b:Z

    return-void
.end method
