.class public final Ldo/b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0011\u0010\u0012J\u0006\u0010\u0003\u001a\u00020\u0002J\u0012\u0010\u0005\u001a\u0004\u0018\u00010\u0004H\u0086@\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0012\u0010\u0007\u001a\u0004\u0018\u00010\u0004H\u0086@\u00a2\u0006\u0004\u0008\u0007\u0010\u0006J\u0010\u0010\u000b\u001a\u00020\n2\u0008\u0010\t\u001a\u0004\u0018\u00010\u0008J\u0006\u0010\r\u001a\u00020\u000cR\u0018\u0010\u0010\u001a\u0004\u0018\u00010\u000e8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\r\u0010\u000f\u00a8\u0006\u0013"
    }
    d2 = {
        "Ldo/b;",
        "",
        "",
        "d",
        "",
        "c",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "e",
        "Lcom/hihonor/cloudservice/support/account/result/SignInAccountInfo;",
        "authAccount",
        "",
        "a",
        "Lcom/hihonor/cloudservice/support/account/service/HonorIDSignInService;",
        "b",
        "Ldo/a;",
        "Ldo/a;",
        "authRequestTask",
        "<init>",
        "()V",
        "leo-user-info_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
.end annotation

.annotation build Lkotlin/jvm/internal/SourceDebugExtension;
    value = {
        "SMAP\nHonorAuthSdk.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HonorAuthSdk.kt\ncom/fenbi/android/leo/login/honor/HonorAuthSdk\n+ 2 CancellableContinuation.kt\nkotlinx/coroutines/CancellableContinuationKt\n*L\n1#1,122:1\n314#2,11:123\n*S KotlinDebug\n*F\n+ 1 HonorAuthSdk.kt\ncom/fenbi/android/leo/login/honor/HonorAuthSdk\n*L\n49#1:123,11\n*E\n"
    }
.end annotation


# static fields
.field public static final a:Ldo/b;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static b:Ldo/a;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ldo/b;

    invoke-direct {v0}, Ldo/b;-><init>()V

    sput-object v0, Ldo/b;->a:Ldo/b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/hihonor/cloudservice/support/account/result/SignInAccountInfo;)V
    .registers 3
    .param p1    # Lcom/hihonor/cloudservice/support/account/result/SignInAccountInfo;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 1
    sget-object v0, Ldo/b;->b:Ldo/a;

    .line 2
    .line 3
    if-eqz v0, :cond_7

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ldo/a;->b(Lcom/hihonor/cloudservice/support/account/result/SignInAccountInfo;)V

    .line 6
    .line 7
    .line 8
    :cond_7
    return-void
    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    .line 17
    .line 18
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
.end method

.method public final b()Lcom/hihonor/cloudservice/support/account/service/HonorIDSignInService;
    .registers 4
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    .line 1
    new-instance v0, Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;

    .line 2
    .line 3
    sget-object v1, Lcom/hihonor/cloudservice/support/account/request/SignInOptions;->DEFAULT_AUTH_REQUEST_PARAM:Lcom/hihonor/cloudservice/support/account/request/SignInOptions;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;-><init>(Lcom/hihonor/cloudservice/support/account/request/SignInOptions;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "104414965"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;->setClientId(Ljava/lang/String;)Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    new-instance v1, Lcom/hihonor/cloudservice/support/api/entity/auth/Scope;

    .line 15
    .line 16
    const-string v2, "https://www.hihonor.com/auth/account/mobile.number"

    .line 17
    .line 18
    invoke-direct {v1, v2}, Lcom/hihonor/cloudservice/support/api/entity/auth/Scope;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v1}, Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;->setScope(Lcom/hihonor/cloudservice/support/api/entity/auth/Scope;)Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {v0}, Lcom/hihonor/cloudservice/support/account/request/SignInOptionBuilder;->createParams()Lcom/hihonor/cloudservice/support/account/request/SignInOptions;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-static {}, Led0/a;->d()Landroid/app/Application;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-static {v1, v0}, Lcom/hihonor/cloudservice/support/account/HonorIdSignInManager;->getService(Landroid/content/Context;Lcom/hihonor/cloudservice/support/account/request/SignInOptions;)Lcom/hihonor/cloudservice/support/account/service/HonorIDSignInService;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    const-string v1, "getService(...)"

    .line 38
    .line 39
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    return-object v0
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
    .line 56
    .line 57
    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
.end method

.method public final c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .param p1    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1
    new-instance v0, Lkotlinx/coroutines/CancellableContinuationImpl;

    .line 2
    .line 3
    invoke-static {p1}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-direct {v0, v1, v2}, Lkotlinx/coroutines/CancellableContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;I)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->initCancellability()V

    .line 12
    .line 13
    .line 14
    :try_start_d
    sget-object v1, Ldo/b;->a:Ldo/b;

    .line 15
    .line 16
    invoke-virtual {v1}, Ldo/b;->b()Lcom/hihonor/cloudservice/support/account/service/HonorIDSignInService;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-interface {v1}, Lcom/hihonor/cloudservice/support/account/service/HonorIDSignInService;->silentSignIn()Lcom/hihonor/cloudservice/tasks/Task;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    new-instance v2, Ldo/b$a;

    .line 25
    .line 26
    invoke-direct {v2, v0}, Ldo/b$a;-><init>(Lkotlinx/coroutines/CancellableContinuation;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, v2}, Lcom/hihonor/cloudservice/tasks/Task;->addOnSuccessListener(Lcom/hihonor/cloudservice/tasks/OnSuccessListener;)Lcom/hihonor/cloudservice/tasks/Task;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    new-instance v2, Ldo/b$b;

    .line 34
    .line 35
    invoke-direct {v2, v0}, Ldo/b$b;-><init>(Lkotlinx/coroutines/CancellableContinuation;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1, v2}, Lcom/hihonor/cloudservice/tasks/Task;->addOnFailureListener(Lcom/hihonor/cloudservice/tasks/OnFailureListener;)Lcom/hihonor/cloudservice/tasks/Task;
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_28} :catch_29

    .line 39
    .line 40
    .line 41
    goto :goto_3e

    .line 42
    :catch_29
    move-exception v1

    .line 43
    const-string v2, "HonorAuth"

    .line 44
    .line 45
    const-string v3, "getHonorAuthAccount exception"

    .line 46
    .line 47
    invoke-static {v2, v3, v1}, Lot/a;->e(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 48
    .line 49
    .line 50
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 51
    .line 52
    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    invoke-interface {v0, v1}, Lkotlin/coroutines/Continuation;->resumeWith(Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    :goto_3e
    invoke-virtual {v0}, Lkotlinx/coroutines/CancellableContinuationImpl;->getResult()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    if-ne v0, v1, :cond_4b

    .line 72
    .line 73
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/DebugProbesKt;->probeCoroutineSuspended(Lkotlin/coroutines/Continuation;)V

    .line 74
    .line 75
    .line 76
    :cond_4b
    return-object v0
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    .line 87
    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
.end method

.method public final d()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
    .param p1    # Lkotlin/coroutines/Continuation;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1
    instance-of v0, p1, Ldo/b$c;

    .line 2
    .line 3
    if-eqz v0, :cond_13

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Ldo/b$c;

    .line 7
    .line 8
    iget v1, v0, Ldo/b$c;->d:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_13

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Ldo/b$c;->d:I

    .line 18
    .line 19
    goto :goto_18

    .line 20
    :cond_13
    new-instance v0, Ldo/b$c;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Ldo/b$c;-><init>(Ldo/b;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_18
    iget-object p1, v0, Ldo/b$c;->b:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Ldo/b$c;->d:I

    .line 32
    .line 33
    const/4 v3, 0x2

    .line 34
    const/4 v4, 0x1

    .line 35
    if-eqz v2, :cond_3c

    .line 36
    .line 37
    if-eq v2, v4, :cond_34

    .line 38
    .line 39
    if-ne v2, v3, :cond_2c

    .line 40
    .line 41
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_65

    .line 45
    :cond_2c
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 46
    .line 47
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw p1

    .line 53
    :cond_34
    iget-object v2, v0, Ldo/b$c;->a:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast v2, Ldo/b;

    .line 56
    .line 57
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    goto :goto_52

    .line 61
    :cond_3c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    new-instance p1, Ldo/a;

    .line 65
    .line 66
    invoke-direct {p1}, Ldo/a;-><init>()V

    .line 67
    .line 68
    .line 69
    sput-object p1, Ldo/b;->b:Ldo/a;

    .line 70
    .line 71
    iput-object p0, v0, Ldo/b$c;->a:Ljava/lang/Object;

    .line 72
    .line 73
    iput v4, v0, Ldo/b$c;->d:I

    .line 74
    .line 75
    invoke-virtual {p1, v0}, Ldo/a;->c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    if-ne p1, v1, :cond_51

    .line 80
    .line 81
    return-object v1

    .line 82
    :cond_51
    move-object v2, p0

    .line 83
    :goto_52
    const-string p1, "HonorAuth"

    .line 84
    .line 85
    const-string v4, "getHonorAuthAccount \u7533\u8bf7\u6388\u6743\u7ed3\u675f\uff0c\u91cd\u65b0\u8c03\u7528\u6388\u6743\u7801"

    .line 86
    .line 87
    invoke-static {p1, v4}, Lot/a;->h(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    const/4 p1, 0x0

    .line 91
    iput-object p1, v0, Ldo/b$c;->a:Ljava/lang/Object;

    .line 92
    .line 93
    iput v3, v0, Ldo/b$c;->d:I

    .line 94
    .line 95
    invoke-virtual {v2, v0}, Ldo/b;->c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    if-ne p1, v1, :cond_65

    .line 100
    .line 101
    return-object v1

    .line 102
    :cond_65
    :goto_65
    return-object p1
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
.end method
