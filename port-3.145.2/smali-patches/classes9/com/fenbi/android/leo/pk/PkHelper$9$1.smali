.class Lcom/fenbi/android/leo/pk/PkHelper$9$1;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper$9;->invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fenbi/android/leo/pk/PkHelper$9;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/fenbi/android/leo/pk/PkHelper$9;Ljava/lang/String;)V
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

    .line 831
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$9$1;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$9;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$9$1;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 835
    :try_start_0
    new-instance v0, Lorg/json/JSONTokener;

    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$9$1;->val$s:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 836
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xa

    if-le v1, v2, :cond_1e

    .line 837
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1900()Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->parseCaptured(Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 841
    :cond_1e
    goto :goto_38

    .line 839
    :catchall_1f
    move-exception v0

    .line 840
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "poll parse err "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PkHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 842
    :goto_38
    return-void
.end method
