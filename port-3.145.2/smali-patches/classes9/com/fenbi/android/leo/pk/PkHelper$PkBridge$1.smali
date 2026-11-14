.class Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$1;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;->pkMatchCaptured(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;

.field final synthetic val$body:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 740
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$1;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$PkBridge;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$1;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 743
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1900()Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$PkBridge$1;->val$body:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->parseCaptured(Ljava/lang/String;)V

    .line 744
    return-void
.end method
