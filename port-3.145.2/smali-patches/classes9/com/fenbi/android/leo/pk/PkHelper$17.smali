.class Lcom/fenbi/android/leo/pk/PkHelper$17;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->submitNow(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$card:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1326
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$17;->val$card:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$17;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1329
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$17;->val$card:Lorg/json/JSONObject;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->submit(Lorg/json/JSONObject;)Z
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3500(Lorg/json/JSONObject;)Z

    move-result v0

    .line 1330
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/fenbi/android/leo/pk/PkHelper$17$1;

    invoke-direct {v2, p0, v0}, Lcom/fenbi/android/leo/pk/PkHelper$17$1;-><init>(Lcom/fenbi/android/leo/pk/PkHelper$17;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1353
    return-void
.end method
