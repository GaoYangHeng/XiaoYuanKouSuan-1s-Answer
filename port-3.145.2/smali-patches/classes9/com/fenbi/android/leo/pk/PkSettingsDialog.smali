.class public Lcom/fenbi/android/leo/pk/PkSettingsDialog;
.super Ljava/lang/Object;
.source "PkSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .registers 2

    .line 241
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static row(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 10

    .line 166
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 167
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 168
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 170
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    const/4 p1, -0x1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 173
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 174
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 176
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    const/16 p1, -0x546f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 179
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 180
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 182
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    const p3, -0x6f5b52

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    const/high16 p3, 0x41400000    # 12.0f

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 185
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 190
    const p2, -0x876f64

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 192
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    return-void
.end method

.method private static seek(Landroid/content/Context;III)Landroid/widget/SeekBar;
    .registers 5

    .line 222
    new-instance v0, Landroid/widget/SeekBar;

    invoke-direct {v0, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 223
    sub-int/2addr p2, p1

    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 224
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 225
    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result p1

    const/16 p3, 0xa

    invoke-static {p0, p3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p2, p1, p2, p0}, Landroid/widget/SeekBar;->setPadding(IIII)V

    .line 226
    return-object v0
.end method

.method private static sep(Landroid/content/Context;)Landroid/view/View;
    .registers 5

    .line 230
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 231
    const v1, 0x33ffffff

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 232
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 233
    const/4 v2, 0x1

    invoke-static {p0, v2}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 234
    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 235
    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 236
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    return-object v0
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 14

    .line 23
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 24
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 26
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 27
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 28
    const v3, -0xd9cdc8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 29
    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xc

    invoke-static {p0, v5}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v2, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 32
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 33
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 34
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 36
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 37
    const-string v6, "1\u79d2\u7b54\u9898 \u00b7 \u8bbe\u7f6e"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    const/4 v6, -0x1

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 39
    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 40
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 42
    invoke-virtual {v4, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 45
    const-string v6, "\u2715"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    const/16 v6, -0x759b

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 48
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 49
    const/16 v7, 0xa

    invoke-static {p0, v7}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v9

    const/4 v10, 0x2

    invoke-static {p0, v10}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {p0, v7}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v10}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v3, v9, v11, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 50
    new-instance v7, Lcom/fenbi/android/leo/pk/PkSettingsDialog$1;

    invoke-direct {v7, v0}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->sep(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 62
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRoundTime(Landroid/content/Context;)I

    move-result v4

    sub-int/2addr v4, v1

    const/4 v7, 0x4

    invoke-static {p0, v1, v7, v4}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->seek(Landroid/content/Context;III)Landroid/widget/SeekBar;

    move-result-object v4

    .line 64
    const-string v7, "\u5355\u5c40\u65f6\u95f4"

    const-string v9, "\u81ea\u52a8\u7b54\u5b8c\u4e00\u5c40\u7684\u76ee\u6807\u8017\u65f6\uff081-4 \u79d2\uff09"

    const-string v10, "\u79d2"

    invoke-static {v2, v7, v9, v3, v10}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->row(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 65
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRoundTime(Landroid/content/Context;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    new-instance v7, Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;

    invoke-direct {v7, p0, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v4, v7}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 74
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getHumanStroke(Landroid/content/Context;)Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 79
    const v4, -0x13100f

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextColor(I)V

    .line 80
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v3, v7}, Landroid/widget/Switch;->setTextSize(F)V

    .line 81
    const-string v9, "\u6162\u901f\u624b\u5199\u8282\u594f"

    const-string v11, "\u5173\u95ed=\u6b63\u5e38\u4e66\u5199\uff08\u6574\u5c40\u7ea61-2\u79d2\uff09\uff1b\u5f00\u542f=\u6bcf\u7b14\u66f4\u6162\u66f4\u6296\uff08\u7ea63-5\u79d2\uff09\u3002\u4e24\u8005\u7b14\u8ff9\u5747\u4e3a\u591a\u70b9\u5f2f\u66f2\u624b\u5199"

    invoke-static {v2, v9, v11, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)V

    .line 82
    new-instance v9, Lcom/fenbi/android/leo/pk/PkSettingsDialog$3;

    invoke-direct {v9, p0}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$3;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v9}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 90
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    const/16 v9, 0x64

    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getIntensity(Landroid/content/Context;)I

    move-result v11

    invoke-static {p0, v5, v9, v11}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->seek(Landroid/content/Context;III)Landroid/widget/SeekBar;

    move-result-object v5

    .line 92
    const-string v9, "\u7b14\u8bb0\u5f3a\u5ea6"

    const-string v11, "\u7b14\u8ff9\u5750\u6807\u6296\u52a8\u5e45\u5ea6\uff08\u4eba\u7c7b\u5316\u7b14\u8bb0\u5f00\u542f\u65f6\u751f\u6548\uff09"

    const-string v12, "%"

    invoke-static {v2, v9, v11, v3, v12}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->row(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 93
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getIntensity(Landroid/content/Context;)I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    new-instance v9, Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;

    invoke-direct {v9, p0, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v5, v9}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 101
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 105
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRetryInterval(Landroid/content/Context;)I

    move-result v5

    const/4 v9, 0x3

    sub-int/2addr v5, v9

    const/16 v11, 0x1e

    invoke-static {p0, v9, v11, v5}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->seek(Landroid/content/Context;III)Landroid/widget/SeekBar;

    move-result-object v5

    .line 106
    const-string v9, "\u91cd\u8bd5\u95f4\u9694"

    const-string v11, "\u5339\u914d\u5931\u8d25\u540e\u81ea\u52a8\u91cd\u8bd5\u7684\u95f4\u9694\uff08\u9632\u89e6\u53d1\u9650\u6d41\u52ff\u8c03\u592a\u5c0f\uff09"

    invoke-static {v2, v9, v11, v3, v10}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->row(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;)V

    .line 107
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getRetryInterval(Landroid/content/Context;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    new-instance v9, Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;

    invoke-direct {v9, p0, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;-><init>(Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-virtual {v5, v9}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 116
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 120
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getAutoArm(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/Switch;->setChecked(Z)V

    .line 121
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextColor(I)V

    .line 122
    invoke-virtual {v3, v7}, Landroid/widget/Switch;->setTextSize(F)V

    .line 123
    const-string v5, "\u81ea\u52a8\u5f00\u542f"

    const-string v9, "\u8fdb\u5165 PK \u9875\u81ea\u52a8\u6b66\u88c5\uff0c\u65e0\u9700\u624b\u52a8\u70b9\u6309\u94ae"

    invoke-static {v2, v5, v9, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)V

    .line 124
    new-instance v5, Lcom/fenbi/android/leo/pk/PkSettingsDialog$6;

    invoke-direct {v5, p0}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 132
    new-instance v3, Landroid/widget/Switch;

    invoke-direct {v3, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-static {p0}, Lcom/fenbi/android/leo/pk/PkSettings;->getToastEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/Switch;->setChecked(Z)V

    .line 134
    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setTextColor(I)V

    .line 135
    invoke-virtual {v3, v7}, Landroid/widget/Switch;->setTextSize(F)V

    .line 136
    const-string v4, "\u754c\u9762\u63d0\u793a"

    const-string v5, "\u5173\u95ed\u540e\u4e0d\u518d\u5f39 Toast\uff08\u65e5\u5fd7\u4e0d\u53d7\u5f71\u54cd\uff09"

    invoke-static {v2, v4, v5, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)V

    .line 137
    new-instance v4, Lcom/fenbi/android/leo/pk/PkSettingsDialog$7;

    invoke-direct {v4, p0}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 144
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 146
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 147
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 149
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 150
    if-eqz v1, :cond_1b0

    .line 151
    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 153
    :cond_1b0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 154
    if-eqz v1, :cond_1d6

    .line 155
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 156
    const/16 v2, 0x30

    invoke-static {p0, v2}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v0, v2

    const/16 v2, 0x154

    invoke-static {p0, v2}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    .line 157
    invoke-virtual {v1, p0, v8}, Landroid/view/Window;->setLayout(II)V

    .line 158
    invoke-virtual {v1, v6}, Landroid/view/Window;->setGravity(I)V

    .line 160
    :cond_1d6
    return-void
.end method

.method private static switchRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/widget/Switch;)V
    .registers 9

    .line 196
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 199
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/fenbi/android/leo/pk/PkSettingsDialog;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 201
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 203
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 204
    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 205
    const/4 p1, -0x1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 206
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 207
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 208
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 209
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    const p2, -0x876f64

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 211
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 212
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 214
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 216
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    return-void
.end method
