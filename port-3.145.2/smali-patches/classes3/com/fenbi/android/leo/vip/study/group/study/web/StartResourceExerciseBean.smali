.class public final Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;
.super Lcom/fenbi/android/leo/webapp/JsBridgeBean;
.source "SourceFile"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;",
        "Lcom/fenbi/android/leo/webapp/JsBridgeBean;",
        "segmentId",
        "",
        "type",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;)V",
        "getSegmentId",
        "()Ljava/lang/String;",
        "getType",
        "getNumberBean",
        "Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseData;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final segmentId:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final type:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1
    const-string v0, "segmentId"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "type"

    .line 7
    .line 8
    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    invoke-direct {p0}, Lcom/fenbi/android/leo/webapp/JsBridgeBean;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;->segmentId:Ljava/lang/String;

    .line 15
    .line 16
    iput-object p2, p0, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;->type:Ljava/lang/String;

    .line 17
    .line 18
    return-void
    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    .line 45
    .line 46
    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
.end method


# virtual methods
.method public final getNumberBean()Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseData;
    .registers 5
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    iget-object v1, p0, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;->segmentId:Ljava/lang/String;

    .line 3
    .line 4
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 5
    .line 6
    .line 7
    move-result-wide v1

    .line 8
    iget-object v3, p0, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;->type:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_13

    .line 14
    new-instance v3, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseData;

    .line 15
    .line 16
    invoke-direct {v3, v1, v2, v0}, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseData;-><init>(JI)V

    .line 17
    .line 18
    .line 19
    return-object v3

    .line 20
    :catchall_13
    return-object v0
    .line 21
    .line 22
    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
.end method

.method public final getSegmentId()Ljava/lang/String;
    .registers 2
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;->segmentId:Ljava/lang/String;

    return-object v0
.end method

.method public final getType()Ljava/lang/String;
    .registers 2
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/fenbi/android/leo/vip/study/group/study/web/StartResourceExerciseBean;->type:Ljava/lang/String;

    return-object v0
.end method
