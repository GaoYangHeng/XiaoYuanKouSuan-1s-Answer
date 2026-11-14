.class Lcom/fenbi/android/leo/pk/PkHelper$15;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->onCaptured(Landroid/app/Activity;)V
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

    .line 1227
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$15;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1232
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$15;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->startFastWrite(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3400(Landroid/app/Activity;)V

    .line 1233
    return-void
.end method
