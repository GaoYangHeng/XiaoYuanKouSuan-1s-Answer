.class Lcom/fenbi/android/leo/pk/PkSettingsDialog$7;
.super Ljava/lang/Object;
.source "PkSettingsDialog.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$7;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 140
    iget-object p1, p0, Lcom/fenbi/android/leo/pk/PkSettingsDialog$7;->val$activity:Landroid/app/Activity;

    invoke-static {p1, p2}, Lcom/fenbi/android/leo/pk/PkSettings;->setToastEnabled(Landroid/content/Context;Z)V

    .line 141
    return-void
.end method
