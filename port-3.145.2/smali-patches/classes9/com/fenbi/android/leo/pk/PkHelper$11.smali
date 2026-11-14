.class Lcom/fenbi/android/leo/pk/PkHelper$11;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->startLoops(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$p:[I

.field final synthetic val$poll:[Ljava/lang/Runnable;

.field final synthetic val$x5:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;[I[Ljava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 920
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$11;->val$x5:Ljava/lang/Object;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkHelper$11;->val$p:[I

    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkHelper$11;->val$poll:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 923
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->watchOn:Z
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1700()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 924
    :cond_7
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$11;->val$x5:Ljava/lang/Object;

    const-string v1, "(function(){var d=window.__pkMatchData;if(d){window.__pkMatchData=\'\';}return d===undefined?\'\':d;})()"

    const/4 v2, 0x1

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2300(Ljava/lang/Object;Ljava/lang/String;Z)V

    .line 925
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$11;->val$p:[I

    const/4 v1, 0x0

    aget v3, v0, v1

    add-int/2addr v3, v2

    aput v3, v0, v1

    .line 926
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$500()Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$11;->val$poll:[Ljava/lang/Runnable;

    aget-object v1, v2, v1

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 927
    return-void
.end method
