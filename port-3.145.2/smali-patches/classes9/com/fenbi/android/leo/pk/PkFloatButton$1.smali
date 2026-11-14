.class Lcom/fenbi/android/leo/pk/PkFloatButton$1;
.super Ljava/lang/Object;
.source "PkFloatButton.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkFloatButton;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;


# direct methods
.method constructor <init>(Lcom/fenbi/android/leo/pk/PkFloatButton;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 9

    .line 80
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_c8

    .line 111
    return v2

    .line 89
    :pswitch_a
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->downX:F
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$000(Lcom/fenbi/android/leo/pk/PkFloatButton;)F

    move-result v3

    sub-float/2addr v0, v3

    .line 90
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->downY:F
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$100(Lcom/fenbi/android/leo/pk/PkFloatButton;)F

    move-result v3

    sub-float/2addr p2, v3

    .line 91
    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$400(Lcom/fenbi/android/leo/pk/PkFloatButton;)Z

    move-result v3

    if-nez v3, :cond_3f

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_3a

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v4

    if-lez v3, :cond_3f

    .line 92
    :cond_3a
    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # setter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z
    invoke-static {v3, v1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$402(Lcom/fenbi/android/leo/pk/PkFloatButton;Z)Z

    .line 94
    :cond_3f
    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$400(Lcom/fenbi/android/leo/pk/PkFloatButton;)Z

    move-result v3

    if-eqz v3, :cond_86

    .line 95
    iget-object v3, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->startLeft:I
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$200(Lcom/fenbi/android/leo/pk/PkFloatButton;)I

    move-result v3

    float-to-int v0, v0

    add-int/2addr v3, v0

    .line 96
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->startTop:I
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$300(Lcom/fenbi/android/leo/pk/PkFloatButton;)I

    move-result v0

    float-to-int p2, p2

    add-int/2addr v0, p2

    .line 97
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 98
    if-eqz p2, :cond_79

    .line 99
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    # invokes: Lcom/fenbi/android/leo/pk/PkFloatButton;->clamp(III)I
    invoke-static {v3, v2, v4}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$500(III)I

    move-result v3

    .line 100
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    sub-int/2addr p2, v4

    # invokes: Lcom/fenbi/android/leo/pk/PkFloatButton;->clamp(III)I
    invoke-static {v0, v2, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$500(III)I

    move-result v0

    .line 102
    :cond_79
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    add-int/2addr p2, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p1, v3, v0, p2, v2}, Landroid/view/View;->layout(IIII)V

    .line 104
    :cond_86
    return v1

    .line 106
    :pswitch_87
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # getter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z
    invoke-static {p1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$400(Lcom/fenbi/android/leo/pk/PkFloatButton;)Z

    move-result p1

    if-nez p1, :cond_9c

    .line 107
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    # invokes: Lcom/fenbi/android/leo/pk/PkFloatButton;->dispatchClick(FF)V
    invoke-static {p1, v0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$600(Lcom/fenbi/android/leo/pk/PkFloatButton;FF)V

    .line 109
    :cond_9c
    return v1

    .line 82
    :pswitch_9d
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    # setter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->downX:F
    invoke-static {v0, v3}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$002(Lcom/fenbi/android/leo/pk/PkFloatButton;F)F

    .line 83
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    # setter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->downY:F
    invoke-static {v0, p2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$102(Lcom/fenbi/android/leo/pk/PkFloatButton;F)F

    .line 84
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    # setter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->startLeft:I
    invoke-static {p2, v0}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$202(Lcom/fenbi/android/leo/pk/PkFloatButton;I)I

    .line 85
    iget-object p2, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    # setter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->startTop:I
    invoke-static {p2, p1}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$302(Lcom/fenbi/android/leo/pk/PkFloatButton;I)I

    .line 86
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkFloatButton$1;->this$0:Lcom/fenbi/android/leo/pk/PkFloatButton;

    # setter for: Lcom/fenbi/android/leo/pk/PkFloatButton;->dragging:Z
    invoke-static {p1, v2}, Lcom/fenbi/android/leo/pk/PkFloatButton;->access$402(Lcom/fenbi/android/leo/pk/PkFloatButton;Z)Z

    .line 87
    return v1

    nop

    :pswitch_data_c8
    .packed-switch 0x0
        :pswitch_9d
        :pswitch_87
        :pswitch_a
    .end packed-switch
.end method
