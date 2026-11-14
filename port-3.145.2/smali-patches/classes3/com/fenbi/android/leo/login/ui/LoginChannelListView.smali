.class public final Lcom/fenbi/android/leo/login/ui/LoginChannelListView;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fenbi/android/leo/login/ui/LoginChannelListView$a;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0000\u0018\u00002\u00020\u0001B\'\u0008\u0007\u0012\u0006\u0010/\u001a\u00020.\u0012\n\u0008\u0002\u00101\u001a\u0004\u0018\u000100\u0012\u0008\u0008\u0002\u00103\u001a\u000202\u00a2\u0006\u0004\u00084\u00105J_\u0010\u0011\u001a\u00020\u000c2\u0006\u0010\u0003\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u00042\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00062\u0010\u0008\u0002\u0010\n\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00082+\u0008\u0002\u0010\u0010\u001a%\u0012\u0019\u0012\u0017\u0012\u0004\u0012\u00020\u000c0\u0008\u00a2\u0006\u000c\u0008\r\u0012\u0008\u0008\u000e\u0012\u0004\u0008\u0008(\u000f\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000bJ\u0014\u0010\u0015\u001a\u00020\u000c2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0012J\u001a\u0010\u0017\u001a\u00020\u000c2\u0012\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u000c0\u000bJ\u000e\u0010\u0019\u001a\u00020\u000c2\u0006\u0010\u0018\u001a\u00020\u0002J\u0010\u0010\u001b\u001a\u00020\u000c2\u0006\u0010\u001a\u001a\u00020\u0013H\u0002J\u0018\u0010\u001d\u001a\u00020\u000c2\u0006\u0010\u001a\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u0004H\u0002R\u0014\u0010!\u001a\u00020\u001e8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008\u001f\u0010 R$\u0010$\u001a\u0010\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000b8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\"\u0010#R\u0016\u0010\u0003\u001a\u00020\u00028\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008%\u0010&R\u0018\u0010\u0005\u001a\u0004\u0018\u00010\u00048\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008\'\u0010(R\u0018\u0010\u0007\u001a\u0004\u0018\u00010\u00068\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008)\u0010*R\u001e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00088\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008+\u0010,R9\u0010\u0010\u001a%\u0012\u0019\u0012\u0017\u0012\u0004\u0012\u00020\u000c0\u0008\u00a2\u0006\u000c\u0008\r\u0012\u0008\u0008\u000e\u0012\u0004\u0008\u0008(\u000f\u0012\u0004\u0012\u00020\u000c\u0018\u00010\u000b8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008-\u0010#\u00a8\u00066"
    }
    d2 = {
        "Lcom/fenbi/android/leo/login/ui/LoginChannelListView;",
        "Landroid/widget/LinearLayout;",
        "",
        "origin",
        "Lkotlinx/coroutines/CoroutineScope;",
        "lifecycleScope",
        "Lvo/z;",
        "loginViewCallback",
        "Lkotlin/Function0;",
        "",
        "privacyChecker",
        "Lkotlin/Function1;",
        "",
        "Lkotlin/ParameterName;",
        "name",
        "onAgreed",
        "showPrivacyDialog",
        "G",
        "",
        "Lcom/fenbi/android/leo/login/ui/a;",
        "channels",
        "setChannelsEnable",
        "listener",
        "setOnChannelClickListener",
        "label",
        "setSmsLabel",
        "channel",
        "E",
        "scope",
        "u",
        "Lhe/d0;",
        "a",
        "Lhe/d0;",
        "binding",
        "b",
        "Lkotlin/jvm/functions/Function1;",
        "onChannelClick",
        "c",
        "Ljava/lang/String;",
        "d",
        "Lkotlinx/coroutines/CoroutineScope;",
        "e",
        "Lvo/z;",
        "f",
        "Lkotlin/jvm/functions/Function0;",
        "g",
        "Landroid/content/Context;",
        "context",
        "Landroid/util/AttributeSet;",
        "attrs",
        "",
        "defStyle",
        "<init>",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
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
        "SMAP\nLoginChannelListView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LoginChannelListView.kt\ncom/fenbi/android/leo/login/ui/LoginChannelListView\n+ 2 View.kt\nandroidx/core/view/ViewKt\n*L\n1#1,186:1\n256#2,2:187\n256#2,2:189\n256#2,2:191\n256#2,2:193\n256#2,2:195\n*S KotlinDebug\n*F\n+ 1 LoginChannelListView.kt\ncom/fenbi/android/leo/login/ui/LoginChannelListView\n*L\n159#1:187,2\n160#1:189,2\n161#1:191,2\n162#1:193,2\n163#1:195,2\n*E\n"
    }
.end annotation


# instance fields
.field public final a:Lhe/d0;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public b:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/fenbi/android/leo/login/ui/a;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public c:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public d:Lkotlinx/coroutines/CoroutineScope;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public e:Lvo/z;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public f:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public g:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 10
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation build Lkotlin/jvm/JvmOverloads;
    .end annotation

    .line 1
    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation build Lkotlin/jvm/JvmOverloads;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 4
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const/4 p2, 0x1

    .line 5
    invoke-static {p1, p0, p2}, Lhe/d0;->c(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lhe/d0;

    move-result-object p1

    const-string p2, "inflate(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    const-string p2, "other"

    iput-object p2, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->c:Ljava/lang/String;

    .line 6
    iget-object p2, p1, Lhe/d0;->d:Landroid/widget/LinearLayout;

    new-instance p3, Lro/n;

    invoke-direct {p3, p0}, Lro/n;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 7
    iget-object p2, p1, Lhe/d0;->e:Landroid/widget/LinearLayout;

    new-instance p3, Lro/t;

    invoke-direct {p3, p0}, Lro/t;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 8
    iget-object p2, p1, Lhe/d0;->c:Landroid/widget/LinearLayout;

    new-instance p3, Lro/u;

    invoke-direct {p3, p0}, Lro/u;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 9
    iget-object p2, p1, Lhe/d0;->b:Landroid/widget/LinearLayout;

    new-instance p3, Lro/v;

    invoke-direct {p3, p0}, Lro/v;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 10
    iget-object p1, p1, Lhe/d0;->f:Landroid/widget/LinearLayout;

    new-instance p2, Lro/w;

    invoke-direct {p2, p0}, Lro/w;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 6

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_5

    const/4 p2, 0x0

    :cond_5
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_a

    const/4 p3, 0x0

    .line 2
    :cond_a
    invoke-direct {p0, p1, p2, p3}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final A(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;
    .registers 3

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    sget-object v0, Lao/z;->HUAWEI:Lao/z;

    .line 11
    .line 12
    invoke-interface {p0, p1, v0}, Lvo/z;->e(Lcom/yuanfudao/android/leo/user/data/UserVO;Lao/z;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object p0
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

.method public static final B(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;
    .registers 3

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    sget-object v0, Lao/z;->HUAWEI:Lao/z;

    .line 11
    .line 12
    invoke-interface {p0, v0}, Lvo/z;->f(Lao/z;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    invoke-static {p1}, Leo/h;->a(Ljava/lang/Throwable;)Z

    .line 16
    .line 17
    .line 18
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 19
    .line 20
    return-object p0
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

.method public static final C(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 2
    .line 3
    if-eqz p0, :cond_9

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-static {p0, v1, v0, v1}, Lvo/z$a;->a(Lvo/z;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    :cond_9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 11
    .line 12
    return-object p0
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

.method public static final D(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;
    .registers 3

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    sget-object v0, Lao/z;->HONOR:Lao/z;

    .line 11
    .line 12
    invoke-interface {p0, p1, v0}, Lvo/z;->e(Lcom/yuanfudao/android/leo/user/data/UserVO;Lao/z;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object p0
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

.method public static final F(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)Lkotlin/Unit;
    .registers 3

    .line 1
    invoke-virtual {p0, p1, p2}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->u(Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)V

    .line 2
    .line 3
    .line 4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 5
    .line 6
    return-object p0
    .line 7
    .line 8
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
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
.end method

.method public static synthetic a(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->q(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic b(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->D(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic c(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->r(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic d(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->s(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic e(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->A(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic f(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->B(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic g(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->z(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic h(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->v(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic i(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)Lkotlin/Unit;
    .registers 3

    .line 1
    invoke-static {p0, p1, p2}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->F(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic j(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->C(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic k(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->w(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic l(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->x(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic m(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->p(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic n(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->t(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic o(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->y(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final p(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->b:Lkotlin/jvm/functions/Function1;

    .line 2
    .line 3
    if-eqz p0, :cond_9

    .line 4
    .line 5
    sget-object p1, Lcom/fenbi/android/leo/login/ui/a;->PASSWORD:Lcom/fenbi/android/leo/login/ui/a;

    .line 6
    .line 7
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    :cond_9
    return-void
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

.method public static final q(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->b:Lkotlin/jvm/functions/Function1;

    .line 2
    .line 3
    if-eqz p0, :cond_9

    .line 4
    .line 5
    sget-object p1, Lcom/fenbi/android/leo/login/ui/a;->SMS:Lcom/fenbi/android/leo/login/ui/a;

    .line 6
    .line 7
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    :cond_9
    return-void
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

.method public static final r(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 3

    .line 1
    sget-object p1, Lco/c;->a:Lco/c;

    .line 2
    .line 3
    const-string v0, "huawei"

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Lco/c;->a(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sget-object p1, Lcom/fenbi/android/leo/login/ui/a;->HUAWEI:Lcom/fenbi/android/leo/login/ui/a;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->E(Lcom/fenbi/android/leo/login/ui/a;)V

    .line 11
    .line 12
    .line 13
    return-void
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

.method public static final s(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 3

    .line 1
    sget-object p1, Lco/c;->a:Lco/c;

    .line 2
    .line 3
    const-string v0, "honor"

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Lco/c;->a(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sget-object p1, Lcom/fenbi/android/leo/login/ui/a;->HONOR:Lcom/fenbi/android/leo/login/ui/a;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->E(Lcom/fenbi/android/leo/login/ui/a;)V

    .line 11
    .line 12
    .line 13
    return-void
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

.method public static final t(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Landroid/view/View;)V
    .registers 3

    .line 1
    sget-object p1, Lco/c;->a:Lco/c;

    .line 2
    .line 3
    const-string v0, "vivo"

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Lco/c;->a(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sget-object p1, Lcom/fenbi/android/leo/login/ui/a;->VIVO:Lcom/fenbi/android/leo/login/ui/a;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->E(Lcom/fenbi/android/leo/login/ui/a;)V

    .line 11
    .line 12
    .line 13
    return-void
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

.method public static final v(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;
    .registers 3

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    sget-object v0, Lao/z;->HONOR:Lao/z;

    .line 11
    .line 12
    invoke-interface {p0, v0}, Lvo/z;->f(Lao/z;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    invoke-static {p1}, Ldo/f;->a(Ljava/lang/Throwable;)Z

    .line 16
    .line 17
    .line 18
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 19
    .line 20
    return-object p0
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

.method public static final w(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 2
    .line 3
    if-eqz p0, :cond_9

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-static {p0, v1, v0, v1}, Lvo/z$a;->a(Lvo/z;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    :cond_9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 11
    .line 12
    return-object p0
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

.method public static final x(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/yuanfudao/android/leo/user/data/UserVO;)Lkotlin/Unit;
    .registers 3

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    sget-object v0, Lao/z;->VIVO:Lao/z;

    .line 11
    .line 12
    invoke-interface {p0, p1, v0}, Lvo/z;->e(Lcom/yuanfudao/android/leo/user/data/UserVO;Lao/z;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object p0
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

.method public static final y(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Ljava/lang/Throwable;)Lkotlin/Unit;
    .registers 3

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 7
    .line 8
    if-eqz p0, :cond_e

    .line 9
    .line 10
    sget-object v0, Lao/z;->VIVO:Lao/z;

    .line 11
    .line 12
    invoke-interface {p0, v0}, Lvo/z;->f(Lao/z;)V

    .line 13
    .line 14
    .line 15
    :cond_e
    invoke-static {p1}, Lwo/e;->a(Ljava/lang/Throwable;)Z

    .line 16
    .line 17
    .line 18
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 19
    .line 20
    return-object p0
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

.method public static final z(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)Lkotlin/Unit;
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 2
    .line 3
    if-eqz p0, :cond_9

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-static {p0, v1, v0, v1}, Lvo/z$a;->a(Lvo/z;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    :cond_9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 11
    .line 12
    return-object p0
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


# virtual methods
.method public final E(Lcom/fenbi/android/leo/login/ui/a;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->d:Lkotlinx/coroutines/CoroutineScope;

    .line 2
    .line 3
    if-nez v0, :cond_c

    .line 4
    .line 5
    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->b:Lkotlin/jvm/functions/Function1;

    .line 6
    .line 7
    if-eqz v0, :cond_b

    .line 8
    .line 9
    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    :cond_b
    return-void

    .line 13
    :cond_c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-static {v1, p0}, Lgv/f;->a(Landroid/content/Context;Landroid/view/View;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->f:Lkotlin/jvm/functions/Function0;

    .line 21
    .line 22
    if-eqz v1, :cond_30

    .line 23
    .line 24
    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Ljava/lang/Boolean;

    .line 29
    .line 30
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-nez v1, :cond_30

    .line 35
    .line 36
    iget-object v1, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->g:Lkotlin/jvm/functions/Function1;

    .line 37
    .line 38
    if-eqz v1, :cond_33

    .line 39
    .line 40
    new-instance v2, Lro/x;

    .line 41
    .line 42
    invoke-direct {v2, p0, p1, v0}, Lro/x;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)V

    .line 43
    .line 44
    .line 45
    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    goto :goto_33

    .line 49
    :cond_30
    invoke-virtual {p0, p1, v0}, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->u(Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)V

    .line 50
    .line 51
    .line 52
    :cond_33
    :goto_33
    return-void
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
.end method

.method public final G(Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Lvo/z;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V
    .registers 7
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lkotlinx/coroutines/CoroutineScope;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # Lvo/z;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p4    # Lkotlin/jvm/functions/Function0;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p5    # Lkotlin/jvm/functions/Function1;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lvo/z;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 1
    const-string v0, "origin"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycleScope"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->c:Ljava/lang/String;

    iput-object p2, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->d:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    iput-object p4, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->f:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->g:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setChannelsEnable(Ljava/util/List;)V
    .registers 6
    .param p1    # Ljava/util/List;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/fenbi/android/leo/login/ui/a;",
            ">;)V"
        }
    .end annotation

    const-string v0, "channels"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->d:Landroid/widget/LinearLayout;

    const-string v1, "itemPwd"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/fenbi/android/leo/login/ui/a;->PASSWORD:Lcom/fenbi/android/leo/login/ui/a;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_1b

    move v1, v3

    goto :goto_1c

    :cond_1b
    move v1, v2

    :goto_1c
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->e:Landroid/widget/LinearLayout;

    const-string v1, "itemSms"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/fenbi/android/leo/login/ui/a;->SMS:Lcom/fenbi/android/leo/login/ui/a;

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    move v1, v3

    goto :goto_33

    :cond_32
    move v1, v2

    :goto_33
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->c:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    iget-object v0, v0, Lhe/d0;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final setOnChannelClickListener(Lkotlin/jvm/functions/Function1;)V
    .registers 3
    .param p1    # Lkotlin/jvm/functions/Function1;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/fenbi/android/leo/login/ui/a;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "listener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->b:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public final setSmsLabel(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    .line 1
    const-string v0, "label"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->a:Lhe/d0;

    .line 7
    .line 8
    iget-object v0, v0, Lhe/d0;->h:Landroid/widget/TextView;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 11
    .line 12
    .line 13
    return-void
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

.method public final u(Lcom/fenbi/android/leo/login/ui/a;Lkotlinx/coroutines/CoroutineScope;)V
    .registers 16

    .line 1
    sget-object v0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView$a;->$EnumSwitchMapping$0:[I

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    aget p1, v0, p1

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    if-eq p1, v0, :cond_70

    .line 11
    .line 12
    const/4 v0, 0x2

    .line 13
    if-eq p1, v0, :cond_4b

    .line 14
    .line 15
    const/4 v0, 0x3

    .line 16
    if-eq p1, v0, :cond_15

    .line 17
    .line 18
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 19
    .line 20
    goto/16 :goto_94

    .line 21
    .line 22
    :cond_15
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    instance-of v0, p1, Landroid/app/Activity;

    .line 27
    .line 28
    if-eqz v0, :cond_21

    .line 29
    .line 30
    check-cast p1, Landroid/app/Activity;

    .line 31
    .line 32
    :goto_1f
    move-object v1, p1

    .line 33
    goto :goto_23

    .line 34
    :cond_21
    const/4 p1, 0x0

    .line 35
    goto :goto_1f

    .line 36
    :goto_23
    if-nez v1, :cond_26

    .line 37
    .line 38
    return-void

    .line 39
    :cond_26
    iget-object v2, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 40
    .line 41
    if-eqz v2, :cond_33

    .line 42
    .line 43
    const/4 v3, 0x0

    .line 44
    sget-object v4, Lao/z;->VIVO:Lao/z;

    .line 45
    .line 46
    const/4 v5, 0x0

    .line 47
    const/4 v6, 0x5

    .line 48
    const/4 v7, 0x0

    .line 49
    invoke-static/range {v2 .. v7}, Lvo/z$a;->b(Lvo/z;ZLao/z;Ljava/lang/String;ILjava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    :cond_33
    sget-object v0, Lwo/d;->a:Lwo/d;

    .line 53
    .line 54
    iget-object v3, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->c:Ljava/lang/String;

    .line 55
    .line 56
    new-instance v4, Lro/q;

    .line 57
    .line 58
    invoke-direct {v4, p0}, Lro/q;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 59
    .line 60
    .line 61
    new-instance v5, Lro/r;

    .line 62
    .line 63
    invoke-direct {v5, p0}, Lro/r;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 64
    .line 65
    .line 66
    new-instance v6, Lro/s;

    .line 67
    .line 68
    invoke-direct {v6, p0}, Lro/s;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 69
    .line 70
    .line 71
    move-object v2, p2

    .line 72
    invoke-virtual/range {v0 .. v6}, Lwo/d;->f(Landroid/app/Activity;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lkotlinx/coroutines/Job;

    .line 73
    .line 74
    .line 75
    goto :goto_94

    .line 76
    :cond_4b
    iget-object v7, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 77
    .line 78
    if-eqz v7, :cond_58

    .line 79
    .line 80
    const/4 v8, 0x0

    .line 81
    sget-object v9, Lao/z;->HONOR:Lao/z;

    .line 82
    .line 83
    const/4 v10, 0x0

    .line 84
    const/4 v11, 0x5

    .line 85
    const/4 v12, 0x0

    .line 86
    invoke-static/range {v7 .. v12}, Lvo/z$a;->b(Lvo/z;ZLao/z;Ljava/lang/String;ILjava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    :cond_58
    sget-object v0, Ldo/e;->a:Ldo/e;

    .line 90
    .line 91
    iget-object v2, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->c:Ljava/lang/String;

    .line 92
    .line 93
    new-instance v3, Lro/b0;

    .line 94
    .line 95
    invoke-direct {v3, p0}, Lro/b0;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 96
    .line 97
    .line 98
    new-instance v4, Lro/o;

    .line 99
    .line 100
    invoke-direct {v4, p0}, Lro/o;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 101
    .line 102
    .line 103
    new-instance v5, Lro/p;

    .line 104
    .line 105
    invoke-direct {v5, p0}, Lro/p;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 106
    .line 107
    .line 108
    move-object v1, p2

    .line 109
    invoke-virtual/range {v0 .. v5}, Ldo/e;->f(Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lkotlinx/coroutines/Job;

    .line 110
    .line 111
    .line 112
    goto :goto_94

    .line 113
    :cond_70
    iget-object v6, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->e:Lvo/z;

    .line 114
    .line 115
    if-eqz v6, :cond_7d

    .line 116
    .line 117
    const/4 v7, 0x0

    .line 118
    sget-object v8, Lao/z;->HUAWEI:Lao/z;

    .line 119
    .line 120
    const/4 v9, 0x0

    .line 121
    const/4 v10, 0x5

    .line 122
    const/4 v11, 0x0

    .line 123
    invoke-static/range {v6 .. v11}, Lvo/z$a;->b(Lvo/z;ZLao/z;Ljava/lang/String;ILjava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    :cond_7d
    sget-object v0, Leo/g;->a:Leo/g;

    .line 127
    .line 128
    iget-object v2, p0, Lcom/fenbi/android/leo/login/ui/LoginChannelListView;->c:Ljava/lang/String;

    .line 129
    .line 130
    new-instance v3, Lro/y;

    .line 131
    .line 132
    invoke-direct {v3, p0}, Lro/y;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 133
    .line 134
    .line 135
    new-instance v4, Lro/z;

    .line 136
    .line 137
    invoke-direct {v4, p0}, Lro/z;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 138
    .line 139
    .line 140
    new-instance v5, Lro/a0;

    .line 141
    .line 142
    invoke-direct {v5, p0}, Lro/a0;-><init>(Lcom/fenbi/android/leo/login/ui/LoginChannelListView;)V

    .line 143
    .line 144
    .line 145
    move-object v1, p2

    .line 146
    invoke-virtual/range {v0 .. v5}, Leo/g;->f(Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)Lkotlinx/coroutines/Job;

    .line 147
    .line 148
    .line 149
    :goto_94
    return-void
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    .line 176
    .line 177
    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    .line 208
    .line 209
    .line 210
    .line 211
.end method
