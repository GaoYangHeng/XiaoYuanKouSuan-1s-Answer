.class Lcom/fenbi/android/leo/pk/PkHelper$17$1;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fenbi/android/leo/pk/PkHelper$17;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/fenbi/android/leo/pk/PkHelper$17;Z)V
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

    .line 1330
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$17$1;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$17;

    iput-boolean p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$17$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1333
    const/4 v0, 0x0

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2902(Z)Z

    .line 1334
    iget-boolean v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$17$1;->val$ok:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_45

    .line 1335
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z
    invoke-static {v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2802(Z)Z

    .line 1336
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1900()Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getPkIdStr()Ljava/lang/String;

    move-result-object v0

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastSubmittedPkId:Ljava/lang/String;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3602(Ljava/lang/String;)Ljava/lang/String;

    .line 1337
    const/4 v0, 0x2

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2402(I)I

    .line 1338
    const-string v0, ""

    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1202(Ljava/lang/String;)Ljava/lang/String;

    .line 1339
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3702(Ljava/lang/String;)Ljava/lang/String;

    .line 1340
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1100()Lcom/fenbi/android/leo/pk/PkFloatButton;

    move-result-object v0

    if-eqz v0, :cond_3b

    .line 1341
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1100()Lcom/fenbi/android/leo/pk/PkFloatButton;

    move-result-object v0

    const-string v1, "\u5df2\u5b8c\u6210\u00b7\u79d2\u7b54\u6210\u529f"

    invoke-virtual {v0, v1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->setAnswerLabel(Ljava/lang/String;)V

    .line 1342
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->button:Lcom/fenbi/android/leo/pk/PkFloatButton;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1100()Lcom/fenbi/android/leo/pk/PkFloatButton;

    move-result-object v0

    const-string v1, "\u590d\u5236\u62a5\u9519"

    invoke-virtual {v0, v1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->setCopyLabel(Ljava/lang/String;)V

    .line 1344
    :cond_3b
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$17$1;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$17;

    iget-object v0, v0, Lcom/fenbi/android/leo/pk/PkHelper$17;->val$activity:Landroid/app/Activity;

    const-string v1, "\u5df2\u63d0\u4ea4\uff0c1\u79d2\u5b8c\u6210\u5168\u90e8\u9898\u76ee"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1000(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_63

    .line 1346
    :cond_45
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$17$1;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$17;

    iget-object v0, v0, Lcom/fenbi/android/leo/pk/PkHelper$17;->val$activity:Landroid/app/Activity;

    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->lastError:Ljava/lang/String;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1200()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 1347
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2400()I

    move-result v0

    if-ne v0, v1, :cond_63

    .line 1348
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$17$1;->this$0:Lcom/fenbi/android/leo/pk/PkHelper$17;

    iget-object v0, v0, Lcom/fenbi/android/leo/pk/PkHelper$17;->val$activity:Landroid/app/Activity;

    const-string v1, "\u63d0\u4ea4\u5931\u8d25\u00b7\u518d\u70b9\u91cd\u8bd5"

    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->errCode:Ljava/lang/String;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3700()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1351
    :cond_63
    :goto_63
    return-void
.end method
