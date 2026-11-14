.class Lcom/fenbi/android/leo/pk/PkHelper$16;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->startFastWrite(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private k:I

.field final synthetic val$wv:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1283
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$16;->val$wv:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1288
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$16;->val$wv:Ljava/lang/Object;

    const-string v1, "try{PkHook.pkLog(\'P d=\'+(window.__pkDraw|0)+\' r=\'+(window.__pkRecv|0)+\' s=\'+(window.__pkSwallow|0)+\' e=\'+(window.__pkEmpty|0)+\' ok=\'+(window.__pkOk|0)+\' c=\'+document.querySelectorAll(\'canvas\').length+\' u=\'+location.href)}catch(e){}"

    const/4 v2, 0x0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 1292
    iget v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$16;->k:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$16;->k:I

    const/16 v1, 0x28

    if-ge v0, v1, :cond_1b

    .line 1293
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1295
    :cond_1b
    return-void
.end method
