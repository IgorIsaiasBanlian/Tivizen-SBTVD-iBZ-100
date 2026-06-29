.class public Lcom/elgato/eyetv/ui/controls/IpadToggle;
.super Landroid/widget/SlidingDrawer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/SlidingDrawer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public getState()Z
    .locals 1

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->isOpened()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setState(Z)V
    .locals 0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->close()V

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/controls/IpadToggle;->open()V

    goto :goto_0
.end method
