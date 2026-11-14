.class Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$3;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;->pkMatchOk()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;


# direct methods
.method constructor <init>(Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 763
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$3;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 766
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->stopRetryLoop()V
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$700()V

    .line 767
    const/4 v0, 0x0

    const/4 v1, 0x0

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->showRetryBar(ZLjava/lang/String;)V
    invoke-static {v1, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$800(ZLjava/lang/String;)V

    .line 768
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->retryCount:I
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$902(I)I

    .line 769
    return-void
.end method
