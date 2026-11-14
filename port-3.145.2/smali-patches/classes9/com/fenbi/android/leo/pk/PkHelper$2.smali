.class Lcom/fenbi/android/leo/pk/PkHelper$2;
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

    .line 258
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 261
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$2;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->handleMainClick(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$600(Landroid/app/Activity;)V

    .line 262
    return-void
.end method
