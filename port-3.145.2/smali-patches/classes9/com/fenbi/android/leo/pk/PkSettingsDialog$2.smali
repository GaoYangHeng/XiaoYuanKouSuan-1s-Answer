.class Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;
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

.field final synthetic val$roundVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 66
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;->val$roundVal:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;-><init>(Lcom/fenbi/android/leo/pk/PkSettingsDialog$1;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 69
    add-int/lit8 p2, p2, 0x1

    .line 70
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;->val$activity:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/fenbi/android/leo/pk/PkSettings;->setRoundTime(Landroid/content/Context;I)V

    .line 71
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$2;->val$roundVal:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    return-void
.end method
