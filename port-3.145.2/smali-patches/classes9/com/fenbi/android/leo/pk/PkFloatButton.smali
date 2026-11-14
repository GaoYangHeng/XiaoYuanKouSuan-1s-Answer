.class public Lcom/fenbi/android/leo/pk/PkFloatButton;
.super Ljava/lang/Object;
.source "PkFloatButton.java"


# static fields
.field private static final CLICK_SLOP:I = 0xc


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final answerBtn:Landroid/widget/TextView;

.field private final container:Landroid/widget/LinearLayout;

.field private final copyBtn:Landroid/widget/TextView;

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final onClick:Ljava/lang/Runnable;

.field private onRetryCancel:Ljava/lang/Runnable;

.field private final onSettings:Ljava/lang/Runnable;

.field private final retryBar:Landroid/widget/LinearLayout;

.field private final retryCancel:Landroid/widget/TextView;

.field private final retryText:Landroid/widget/TextView;

.field private final settingsBar:Landroid/widget/TextView;

.field private startLeft:I

.field private startTop:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .registers 12

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->activity:Landroid/app/Activity;

    .line 39
    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onClick:Ljava/lang/Runnable;

    .line 40
    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onSettings:Ljava/lang/Runnable;

    .line 42
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    .line 43
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 44
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 45
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 47
    const/16 p2, 0xe

    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v4

    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v5

    const-string v1, "1\u79d2\u7b54\u9898"

    const v2, -0x3300a8de

    const/16 v3, 0xe

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/fenbi/android/leo/pk/PkFloatButton;->makeButton(Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->answerBtn:Landroid/widget/TextView;

    .line 48
    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v6

    invoke-direct {p0, p3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v7

    const-string v3, "\u590d\u5236\u62a5\u9519"

    const v4, -0x33cccccd    # -4.6976204E7f

    const/16 v5, 0xc

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/fenbi/android/leo/pk/PkFloatButton;->makeButton(Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->copyBtn:Landroid/widget/TextView;

    .line 49
    const/16 p3, 0x14

    invoke-direct {p0, p3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v6

    const/4 p3, 0x3

    invoke-direct {p0, p3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v7

    const-string v3, "\u2699 \u8bbe\u7f6e"

    const v4, -0x55e5dcd9

    const/16 v5, 0xa

    invoke-direct/range {v2 .. v7}, Lcom/fenbi/android/leo/pk/PkFloatButton;->makeButton(Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->settingsBar:Landroid/widget/TextView;

    .line 51
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->answerBtn:Landroid/widget/TextView;

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 52
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->copyBtn:Landroid/widget/TextView;

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 53
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->settingsBar:Landroid/widget/TextView;

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    .line 57
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x10

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 59
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    const v0, -0x22c8b8b1

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 60
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v0

    const/4 v1, 0x7

    invoke-direct {p0, v1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v1

    invoke-virtual {p3, v0, v2, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    iget-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 63
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryText:Landroid/widget/TextView;

    .line 64
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryText:Landroid/widget/TextView;

    const-string p3, "\u5339\u914d\u5931\u8d25\uff0c\u6b63\u5728\u91cd\u8bd5\u2026"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryText:Landroid/widget/TextView;

    const/4 p3, -0x1

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryText:Landroid/widget/TextView;

    const/high16 p3, 0x41400000    # 12.0f

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 67
    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v6

    const/4 p1, 0x5

    invoke-direct {p0, p1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v7

    const-string v3, "\u53d6\u6d88"

    const v4, -0x3300a8de

    const/16 v5, 0xc

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/fenbi/android/leo/pk/PkFloatButton;->makeButton(Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryCancel:Landroid/widget/TextView;

    .line 68
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p1, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 70
    invoke-direct {p0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 71
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryCancel:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryText:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryCancel:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/fenbi/android/leo/pk/PkFloatButton$1;

    invoke-direct {p2, p0}, Lcom/fenbi/android/leo/pk/PkFloatButton$1;-><init>(Lcom/fenbi/android/leo/pk/PkFloatButton;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 114
    return-void
.end method

.method static synthetic access$000(Lcom/fenbi/android/leo/pk/PkFloatButton;)F
    .registers 1

    .line 18
    iget p0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->downX:F

    return p0
.end method

.method static synthetic access$002(Lcom/fenbi/android/leo/pk/PkFloatButton;F)F
    .registers 2

    .line 18
    iput p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->downX:F

    return p1
.end method

.method static synthetic access$100(Lcom/fenbi/android/leo/pk/PkFloatButton;)F
    .registers 1

    .line 18
    iget p0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->downY:F

    return p0
.end method

.method static synthetic access$102(Lcom/fenbi/android/leo/pk/PkFloatButton;F)F
    .registers 2

    .line 18
    iput p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->downY:F

    return p1
.end method

.method static synthetic access$200(Lcom/fenbi/android/leo/pk/PkFloatButton;)I
    .registers 1

    .line 18
    iget p0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->startLeft:I

    return p0
.end method

.method static synthetic access$202(Lcom/fenbi/android/leo/pk/PkFloatButton;I)I
    .registers 2

    .line 18
    iput p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->startLeft:I

    return p1
.end method

.method static synthetic access$300(Lcom/fenbi/android/leo/pk/PkFloatButton;)I
    .registers 1

    .line 18
    iget p0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->startTop:I

    return p0
.end method

.method static synthetic access$302(Lcom/fenbi/android/leo/pk/PkFloatButton;I)I
    .registers 2

    .line 18
    iput p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->startTop:I

    return p1
.end method

.method static synthetic access$400(Lcom/fenbi/android/leo/pk/PkFloatButton;)Z
    .registers 1

    .line 18
    iget-boolean p0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z

    return p0
.end method

.method static synthetic access$402(Lcom/fenbi/android/leo/pk/PkFloatButton;Z)Z
    .registers 2

    .line 18
    iput-boolean p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z

    return p1
.end method

.method static synthetic access$500(III)I
    .registers 3

    .line 18
    invoke-static {p0, p1, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->clamp(III)I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/fenbi/android/leo/pk/PkFloatButton;FF)V
    .registers 3

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dispatchClick(FF)V

    return-void
.end method

.method private static clamp(III)I
    .registers 3

    .line 159
    if-ge p2, p1, :cond_3

    return p1

    .line 160
    :cond_3
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private dispatchClick(FF)V
    .registers 4

    .line 128
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->answerBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTop()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_21

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->answerBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_21

    .line 129
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onClick:Ljava/lang/Runnable;

    if-eqz p1, :cond_9a

    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onClick:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto/16 :goto_9a

    .line 130
    :cond_21
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->copyBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTop()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_3d

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->copyBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_3d

    .line 131
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkHelper;->copyError(Landroid/app/Activity;)V

    goto :goto_9a

    .line 132
    :cond_3d
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->settingsBar:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTop()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_5d

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->settingsBar:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_5d

    .line 133
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onSettings:Ljava/lang/Runnable;

    if-eqz p1, :cond_9a

    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onSettings:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_9a

    .line 134
    :cond_5d
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    .line 135
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_9a

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p2, p2, v0

    if-gtz p2, :cond_9a

    .line 137
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryCancel:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getLeft()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p2, p1, p2

    if-ltz p2, :cond_9a

    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryCancel:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getRight()I

    move-result p2

    int-to-float p2, p2

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_9a

    .line 138
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onRetryCancel:Ljava/lang/Runnable;

    if-eqz p1, :cond_9a

    .line 139
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onRetryCancel:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 143
    :cond_9a
    :goto_9a
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 164
    int-to-float p1, p1

    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private makeButton(Ljava/lang/String;IIII)Landroid/widget/TextView;
    .registers 8

    .line 117
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    int-to-float p1, p3

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 121
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 122
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 123
    invoke-virtual {v0, p4, p5, p4, p5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 124
    return-object v0
.end method


# virtual methods
.method public getHostActivity()Landroid/app/Activity;
    .registers 2

    .line 196
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public hide()V
    .registers 3

    .line 188
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 189
    if-eqz v0, :cond_f

    .line 190
    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 192
    :cond_f
    return-void
.end method

.method public setAnswerLabel(Ljava/lang/String;)V
    .registers 3

    .line 172
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->answerBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 173
    return-void
.end method

.method public setCopyLabel(Ljava/lang/String;)V
    .registers 3

    .line 168
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->copyBtn:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    return-void
.end method

.method public setOnRetryCancel(Ljava/lang/Runnable;)V
    .registers 2

    .line 155
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->onRetryCancel:Ljava/lang/Runnable;

    .line 156
    return-void
.end method

.method public show()V
    .registers 5

    .line 176
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->activity:Landroid/app/Activity;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 177
    if-eqz v0, :cond_35

    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_16

    goto :goto_35

    .line 178
    :cond_16
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800055

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 182
    const/16 v2, 0x10

    invoke-direct {p0, v2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 183
    const/16 v2, 0xb4

    invoke-direct {p0, v2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 184
    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    return-void

    .line 177
    :cond_35
    :goto_35
    return-void
.end method

.method public showRetryBar(ZLjava/lang/String;)V
    .registers 4

    .line 147
    if-eqz p2, :cond_7

    .line 148
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryText:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    :cond_7
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton;->retryBar:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_d

    const/4 p1, 0x0

    goto :goto_f

    :cond_d
    const/16 p1, 0x8

    :goto_f
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 151
    return-void
.end method
