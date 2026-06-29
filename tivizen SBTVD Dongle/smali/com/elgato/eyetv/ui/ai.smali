.class public Lcom/elgato/eyetv/ui/ai;
.super Lcom/elgato/eyetv/ui/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/e;Z)V
    .locals 1

    invoke-direct {p0, p1, p2, p3}, Lcom/elgato/eyetv/ui/b;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/e;Z)V

    if-eqz p3, :cond_0

    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_more_pin:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->b(Ljava/lang/String;)V

    sget v0, Lcom/elgato/eyetv/o;->dialog_btn_grab:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->c(Ljava/lang/String;)V

    sget v0, Lcom/elgato/eyetv/o;->dialog_btn_cancel:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->d(Ljava/lang/String;)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->a(I)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->b(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->a(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/ai;->setCanceledOnTouchOutside(Z)V

    return-void

    :cond_0
    sget v0, Lcom/elgato/eyetv/o;->tuner_in_use_text_more:I

    goto :goto_0
.end method
