.class Lcom/fenbi/android/leo/pk/PkHelper$18;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->storeResultForH5()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b64:Ljava/lang/String;

.field final synthetic val$pkF:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1481
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$18;->val$b64:Ljava/lang/String;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$18;->val$pkF:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1484
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1500()Ljava/lang/Object;

    move-result-object v0

    .line 1485
    const-string v1, "PkHelper"

    if-nez v0, :cond_e

    .line 1486
    const-string v0, "storeResult no webview"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1487
    return-void

    .line 1489
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(function(){try{localStorage.setItem(\'__local_exerciseResult\',\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkHelper$18;->val$b64:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\');return \'ok\';}catch(e){return \'err:\'+e}})()"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1492
    const/4 v3, 0x0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v2, v3}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "storeResult injected pk="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$18;->val$pkF:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " b64len="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$18;->val$b64:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1494
    return-void
.end method
