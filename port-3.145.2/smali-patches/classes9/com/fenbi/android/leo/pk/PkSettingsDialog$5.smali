.class Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;
.super Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;
.source "PkSettingsDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkSettingsDialog;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$retryVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 108
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;->val$retryVal:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;-><init>(Lcom/fenbi/android/leo/pk/PkSettingsDialog$1;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 111
    add-int/lit8 p2, p2, 0x3

    .line 112
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;->val$activity:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/fenbi/android/leo/pk/PkSettings;->setRetryInterval(Landroid/content/Context;I)V

    .line 113
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$5;->val$retryVal:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    return-void
.end method
