.class public Lcom/elgato/eyetv/ui/bo;
.super Lcom/elgato/eyetv/ui/bg;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private d:Landroid/widget/TextView;

.field private e:Landroid/widget/ImageButton;

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/m;->message_control:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0, p3}, Lcom/elgato/eyetv/ui/bg;-><init>(Lcom/elgato/eyetv/ui/PlayViewActivityPager;Landroid/view/View;Lcom/elgato/eyetv/a/a;)V

    sget v0, Lcom/elgato/eyetv/m;->message:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bo;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bo;->d:Landroid/widget/TextView;

    sget v0, Lcom/elgato/eyetv/m;->btn_more_info:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/bo;->a(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bo;->e:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bo;->e:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bo;->f:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bo;->b:Lcom/elgato/eyetv/ui/PlayViewActivityPager;

    invoke-virtual {v1, v0}, Lcom/elgato/eyetv/ui/PlayViewActivityPager;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
