.class Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$2;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;->pkMatchFailed(Ljava/lang/String;)V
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

    .line 751
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$2;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 754
    const/4 v0, 0x1

    const-string v1, "\u5339\u914d\u5931\u8d25\uff0c\u6b63\u5728\u91cd\u8bd5\u2026"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->showRetryBar(ZLjava/lang/String;)V
    invoke-static {v0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$800(ZLjava/lang/String;)V

    .line 755
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->startRetryLoop()V
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2000()V

    .line 756
    return-void
.end method
