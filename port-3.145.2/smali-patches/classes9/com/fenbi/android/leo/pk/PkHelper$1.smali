.class Lcom/fenbi/android/leo/pk/PkHelper$1;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->probeAndAttach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private t:I

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 205
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 211
    :try_start_0
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$1;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->findButton(Landroid/app/Activity;)Lcom/fenbi/android/leo/pk/PkFloatButton;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$000(Landroid/app/Activity;)Lcom/fenbi/android/leo/pk/PkFloatButton;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 212
    return-void

    .line 214
    :cond_9
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$1;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->getX5WebView(Landroid/app/Activity;)Ljava/lang/Object;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$100(Landroid/app/Activity;)Ljava/lang/Object;

    move-result-object v0

    .line 215
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->wvUrl(Ljava/lang/Object;)Ljava/lang/String;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$200(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 216
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->isMathPkPage(Ljava/lang/String;)Z
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$300(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 217
    const-string v1, "PkHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "probe attach by webview url="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$1;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->attachInner(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$400(Landroid/app/Activity;Ljava/lang/String;)V

    .line 219
    return-void

    .line 222
    :cond_37
    iget v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$1;->t:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$1;->t:I

    const/16 v1, 0x4b

    if-ge v0, v1, :cond_4a

    .line 223
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_4a
    .catchall {:try_start_0 .. :try_end_4a} :catchall_4b

    .line 226
    :cond_4a
    goto :goto_4c

    .line 225
    :catchall_4b
    move-exception v0

    .line 227
    :goto_4c
    return-void
.end method
