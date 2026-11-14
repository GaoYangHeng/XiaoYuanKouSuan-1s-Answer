.class Lcom/fenbi/android/leo/pk/PkHelper$14;
.super Ljava/lang/Object;
.source "PkHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/fenbi/android/leo/pk/PkHelper;->handleMainClick(Landroid/app/Activity;)V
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

    .line 1139
    iput-object p1, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 1143
    :try_start_0
    const-string v0, "PkHelper"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CLICK state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2400()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " buttons="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1144
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->buttons:Ljava/util/List;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2700()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " hasExam="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1145
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1900()Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getLastExamVO()Lorg/json/JSONObject;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3b

    move v2, v3

    goto :goto_3c

    :cond_3b
    move v2, v4

    :goto_3c
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " submitted="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1146
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2800()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " submitting="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->submitting:Z
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2900()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " act="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1147
    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    if-nez v2, :cond_69

    const-string v2, "null"

    goto :goto_73

    :cond_69
    iget-object v2, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    :goto_73
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1143
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1149
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2400()I

    move-result v0
    :try_end_82
    .catchall {:try_start_0 .. :try_end_82} :catchall_ee

    const-string v1, "1\u79d2\u7b54\u9898"

    const-string v2, ""

    if-ne v0, v3, :cond_98

    .line 1150
    :try_start_88
    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->disableAuto()V
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3000()V

    .line 1151
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1152
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    const-string v1, "\u5df2\u5173\u95ed\uff1a\u5916\u6302\u5df2\u505c\u6b62\uff0c\u518d\u70b9\u53ef\u91cd\u65b0\u5f00\u542f"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 1153
    return-void

    .line 1155
    :cond_98
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2400()I

    move-result v0

    const/4 v5, 0x2

    if-ne v0, v5, :cond_b2

    .line 1156
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {v4}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2402(I)I

    .line 1157
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z
    invoke-static {v4}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2802(Z)Z

    .line 1158
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1159
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    const-string v1, "\u5df2\u91cd\u7f6e\uff1a\u53ef\u91cd\u65b0\u5f00\u542f"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 1160
    return-void

    .line 1162
    :cond_b2
    # getter for: Lcom/fenbi/android/leo/pk/PkHelper;->engine:Lcom/fenbi/android/leo/pk/PkAnswerEngine;
    invoke-static {}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1900()Lcom/fenbi/android/leo/pk/PkAnswerEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fenbi/android/leo/pk/PkAnswerEngine;->getLastExamVO()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_d4

    .line 1165
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2402(I)I

    .line 1166
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z
    invoke-static {v4}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2802(Z)Z

    .line 1167
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->armCallback(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3200(Landroid/app/Activity;)V

    .line 1168
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    const-string v1, "\u81ea\u52a8\u4e2d\u00b7\u70b9\u6b64\u5173\u95ed"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1169
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->onCaptured(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1400(Landroid/app/Activity;)V

    .line 1170
    return-void

    .line 1172
    :cond_d4
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->state:I
    invoke-static {v3}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2402(I)I

    .line 1173
    # setter for: Lcom/fenbi/android/leo/pk/PkHelper;->autoSubmitted:Z
    invoke-static {v4}, Lcom/fenbi/android/leo/pk/PkHelper;->access$2802(Z)Z

    .line 1178
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->armCallback(Landroid/app/Activity;)V
    invoke-static {v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3200(Landroid/app/Activity;)V

    .line 1179
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    const-string v1, "\u5df2\u5c31\u7eea\u00b7\u70b9\u6b64\u5173\u95ed"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->setStatus(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1180
    iget-object v0, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    const-string v1, "\u5df2\u5f00\u542f\uff1a\u73b0\u5728\u8fdb\u5165\u5bf9\u5c40\uff0c1 \u79d2\u5185\u81ea\u52a8\u5b8c\u6210"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/fenbi/android/leo/pk/PkHelper;->access$1000(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_ed
    .catchall {:try_start_88 .. :try_end_ed} :catchall_ee

    .line 1183
    goto :goto_109

    .line 1181
    :catchall_ee
    move-exception v0

    .line 1182
    iget-object v1, p0, Lcom/fenbi/android/leo/pk/PkHelper$14;->val$activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u70b9\u51fb\u5904\u7406\u5f02\u5e38: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "E08"

    # invokes: Lcom/fenbi/android/leo/pk/PkHelper;->setErr(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v1, v2, v0}, Lcom/fenbi/android/leo/pk/PkHelper;->access$3300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1184
    :goto_109
    return-void
.end method
