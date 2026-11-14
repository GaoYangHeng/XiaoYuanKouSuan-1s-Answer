.class Lcom/fenbi/android/leo/pk/PkHelper$8;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->installHook(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private tries:I

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 703
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$8;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 709
    const-string v0, "PkHelper"

    :try_start_2
    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$8;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$100(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v1

    .line 710
    if-nez v1, :cond_24

    .line 711
    iget v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$8;->tries:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$8;->tries:I

    const/16 v2, 0x14

    if-ge v1, v2, :cond_1e

    .line 712
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v1

    const-wide/16 v2, 0x64

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_23

    .line 714
    :cond_1e
    const-string v1, "hook webview not found"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 716
    :goto_23
    return-void

    .line 718
    :cond_24
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hook target "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1502(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_45
    .catchall {:try_start_2 .. :try_end_45} :catchall_8d

    .line 721
    const/4 v2, 0x1

    :try_start_46
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "addJavascriptInterface"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 722
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->bridgeObj()Ljava/lang/Object;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1600()Ljava/lang/Object;

    move-result-object v4

    const-string v5, "PkHook"

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 723
    const-string v3, "bridge installed"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6e
    .catchall {:try_start_46 .. :try_end_6e} :catchall_6f

    .line 726
    goto :goto_86

    .line 724
    :catchall_6f
    move-exception v3

    .line 725
    :try_start_70
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bridge err "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    :goto_86
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z
    invoke-static {v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1702(Z)Z

    .line 728
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->startLoops(Ljava/lang/Object;)V
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1800(Ljava/lang/Object;)V
    :try_end_8c
    .catchall {:try_start_70 .. :try_end_8c} :catchall_8d

    .line 731
    goto :goto_a4

    .line 729
    :catchall_8d
    move-exception v1

    .line 730
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "installHook err "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 732
    :goto_a4
    return-void
.end method
