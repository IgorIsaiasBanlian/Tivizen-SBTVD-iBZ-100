.class public Lcom/elgato/eyetv/ui/HomeModeInfoAct;
.super Lcom/elgato/eyetv/ui/p;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private m:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/p;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->m:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->onCreate(Landroid/os/Bundle;)V

    sget v0, Lcom/elgato/eyetv/n;->frag_home_mode_info:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->setContentView(I)V

    sget v0, Lcom/elgato/eyetv/m;->btn_right:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->m:Landroid/widget/Button;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->m:Landroid/widget/Button;

    sget v1, Lcom/elgato/eyetv/o;->button_done:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->m:Landroid/widget/Button;

    sget v1, Lcom/elgato/eyetv/l;->topbar_blue_button:I

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->m:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/HomeModeInfoAct;->m:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
