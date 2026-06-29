.class public Lcom/elgato/eyetv/ui/az;
.super Lcom/elgato/eyetv/ui/ci;

# interfaces
.implements Lcom/elgato/eyetv/ui/dx;


# instance fields
.field N:Lcom/elgato/eyetv/ui/dw;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/elgato/eyetv/ui/az;-><init>(Lcom/elgato/eyetv/ui/ah;)V

    return-void
.end method

.method public constructor <init>(Lcom/elgato/eyetv/ui/ah;)V
    .locals 1

    sget v0, Lcom/elgato/eyetv/n;->frag_options_recordings:I

    invoke-direct {p0, v0, p1}, Lcom/elgato/eyetv/ui/ci;-><init>(ILcom/elgato/eyetv/ui/ah;)V

    return-void
.end method

.method private z()Ljava/util/List;
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v2, 0x0

    sget v4, Lcom/elgato/eyetv/o;->recording_options_email_details:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/az;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/elgato/eyetv/ui/controls/ae;

    const-wide/16 v2, 0x1

    sget v4, Lcom/elgato/eyetv/o;->recording_options_print_details:I

    invoke-virtual {p0, v4}, Lcom/elgato/eyetv/ui/az;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/elgato/eyetv/ui/controls/ae;-><init>(JLjava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 3

    invoke-virtual {p1}, Lcom/elgato/eyetv/ui/controls/m;->b()J

    move-result-wide v0

    long-to-int v0, v0

    packed-switch v0, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/elgato/eyetv/ui/az;->S:Lcom/elgato/eyetv/ui/ah;

    const-class v1, Lcom/elgato/eyetv/ui/ck;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/elgato/eyetv/ui/ah;->a(Ljava/lang/Class;Z)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public w()V
    .locals 4

    sget v0, Lcom/elgato/eyetv/m;->text:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/az;->d(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    sget v1, Lcom/elgato/eyetv/l;->listitem_corner2:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/az;->i()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/elgato/eyetv/d/g;->b(Landroid/view/View;)Landroid/view/View;

    new-instance v0, Lcom/elgato/eyetv/ui/dw;

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/az;->d()Landroid/support/v4/app/g;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dz;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dz;-><init>(Lcom/elgato/eyetv/ui/t;)V

    sget v3, Lcom/elgato/eyetv/m;->stdlist:I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/elgato/eyetv/ui/dw;-><init>(Landroid/content/Context;Lcom/elgato/eyetv/ui/dz;ILcom/elgato/eyetv/ui/dx;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/az;->N:Lcom/elgato/eyetv/ui/dw;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/az;->N:Lcom/elgato/eyetv/ui/dw;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/az;->z()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/elgato/eyetv/ui/dw;->a(Ljava/util/List;)V

    return-void
.end method
