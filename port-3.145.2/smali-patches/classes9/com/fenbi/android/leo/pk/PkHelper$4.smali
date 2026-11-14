.class Lcom/fenbi/android/leo/pk/PkHelper$4;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->attachInner(Landroid/app/Activity;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 274
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$4;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 277
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->stopRetryLoop()V
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$700()V

    .line 278
    const/4 v0, 0x0

    const/4 v1, 0x0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->showRetryBar(ZLjava/lang/String;)V
    invoke-static {v1, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$800(ZLjava/lang/String;)V

    .line 279
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$902(I)I

    .line 280
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$4;->val$activity:Landroid/app/Activity;

    const-string v1, "\u5df2\u53d6\u6d88\u91cd\u8bd5"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 281
    return-void
.end method
