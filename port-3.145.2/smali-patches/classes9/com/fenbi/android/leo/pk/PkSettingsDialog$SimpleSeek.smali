.class abstract Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;
.super Ljava/lang/Object;
.source "PkSettingsDialog.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/fenbi/android/leo/pk/PkSettingsDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40a
    name = "SimpleSeek"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/fenbi/android/leo/pk/PkSettingsDialog$1;)V
    .registers 2

    .line 245
    invoke-direct {p0}, Lcom/fenbi/android/leo/pk/PkSettingsDialog$SimpleSeek;-><init>()V

    return-void
.end method


# virtual methods
.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 248
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 252
    return-void
.end method
