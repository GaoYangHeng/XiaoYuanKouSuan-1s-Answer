.class Lcom/fenbi/android/leo/pk/PkHelper$9;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->evalJs(Ljava/lang/Object;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$readResult:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 824
    iput-boolean p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$9;->val$readResult:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 827
    iget-boolean p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$9;->val$readResult:Z

    if-eqz p1, :cond_58

    if-eqz p3, :cond_58

    array-length p1, p3

    if-lez p1, :cond_58

    const/4 p1, 0x0

    aget-object p2, p3, p1

    if-eqz p2, :cond_58

    .line 828
    aget-object p2, p3, p1

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 829
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pollResult "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const/16 v0, 0x78

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "PkHelper"

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 830
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p3, 0x4

    if-le p1, p3, :cond_58

    const-string p1, "null"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_58

    .line 831
    new-instance p1, Ljava/lang/Thread;

    new-instance p3, Lcom/fenbi/android/leo/pk/PkHelper$9$1;

    invoke-direct {p3, p0, p2}, Lcom/fenbi/android/leo/pk/PkHelper$9$1;-><init>(Lcom/fenbi/android/leo/pk/PkHelper$9;Ljava/lang/String;)V

    const-string p2, "pk-poll-parse"

    invoke-direct {p1, p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 843
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 846
    :cond_58
    const/4 p1, 0x0

    return-object p1
.end method
