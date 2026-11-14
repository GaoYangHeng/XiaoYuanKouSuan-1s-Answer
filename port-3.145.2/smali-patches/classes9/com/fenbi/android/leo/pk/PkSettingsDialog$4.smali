.class Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;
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

.field final synthetic val$intVal:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 3

    .line 94
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;->val$intVal:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;-><init>(Lcom/fenbi/android/leo/pk/PkSettingsDialog$1;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    .line 97
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;->val$activity:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/fenbi/android/leo/pk/PkSettings;->setIntensity(Landroid/content/Context;I)V

    .line 98
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$4;->val$intVal:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "%"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    return-void
.end method
