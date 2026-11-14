.class public Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;
.super Ljava/lang/Object;
.source "PkHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fenbi/android/leo/pk/PkHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PkBridge"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 736
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public pkLog(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JS "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PkHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    if-eqz p1, :cond_2a

    const-string v0, "LOC "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 777
    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastLocation:Ljava/lang/String;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2102(Ljava/lang/String;)Ljava/lang/String;

    .line 780
    :cond_2a
    if-eqz p1, :cond_58

    const-string v0, "P "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 781
    const-string v0, " r="

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 782
    if-ltz v0, :cond_58

    .line 784
    add-int/lit8 v0, v0, 0x3

    :try_start_3e
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastRecvCount:I
    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2202(I)I
    :try_end_56
    .catchall {:try_start_3e .. :try_end_56} :catchall_57

    .line 786
    goto :goto_58

    .line 785
    :catchall_57
    move-exception p1

    .line 789
    :cond_58
    :goto_58
    return-void
.end method

.method public pkMatchCaptured(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 739
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HOOK captured len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_f

    const/4 v1, -0x1

    goto :goto_13

    :cond_f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PkHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 740
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$1;

    invoke-direct {v1, p0, p1}, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$1;-><init>(Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;Ljava/lang/String;)V

    const-string p1, "pk-hook-parse"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 745
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 746
    return-void
.end method

.method public pkMatchFailed(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 750
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "JS matchFailed "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PkHelper"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 751
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$2;

    invoke-direct {v0, p0}, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$2;-><init>(Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 758
    return-void
.end method

.method public pkMatchOk()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 762
    const-string v0, "PkHelper"

    const-string v1, "JS matchOk"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$3;

    invoke-direct {v1, p0}, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$3;-><init>(Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 771
    return-void
.end method
