.class Lcom/fenbi/android/leo/pk/PkHelper$19;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->gotoResultPage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$pk:Ljava/lang/String;

.field final synthetic val$subj:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1531
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$19;->val$pk:Ljava/lang/String;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$19;->val$subj:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1534
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->currentWebView:Ljava/lang/Object;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1500()Ljava/lang/Object;

    move-result-object v0

    .line 1535
    const-string v1, "PkHelper"

    if-nez v0, :cond_e

    .line 1536
    const-string v0, "gotoResult no webview"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1537
    return-void

    .line 1539
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(function(){try{var pk=\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkHelper$19;->val$pk:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\';var subj=\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkHelper$19;->val$subj:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\';var p=location.pathname||\'\';var m=p.match(/^\\/bh5\\/([^\\/]+)\\//);var b=m?m[1]:\'leo-web-oral-pk\';var u=location.origin+\'/bh5/\'+b+\'/result.html?pkIdStr=\'+encodeURIComponent(pk);if(subj){u+=\'&subject=\'+subj;}var n=\'native://openWebView?url=\'+encodeURIComponent(u)+\'&hideNavigation=true&immerseStatusBar=true&autoHideLoading=false&isFullScreen=true\';window.location.href=n;return \'ok\';}catch(e){return \'err:\'+e}})()"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1550
    const/4 v3, 0x0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v2, v3}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1551
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gotoResult injected pk="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$19;->val$pk:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " subj="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$19;->val$subj:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1552
    return-void
.end method
