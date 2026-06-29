.class public Lcom/elgato/eyetv/ui/al;
.super Landroid/widget/BaseAdapter;


# instance fields
.field public a:[Lcom/elgato/eyetv/ui/controls/m;

.field protected b:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 1

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    iput-object p2, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/al;->b:Landroid/view/LayoutInflater;

    return-void
.end method

.method private static a([Lcom/elgato/eyetv/ui/controls/m;Ljava/lang/Object;)[Lcom/elgato/eyetv/ui/controls/m;
    .locals 5

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    array-length v2, p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_1

    aget-object v3, p0, v0

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/elgato/eyetv/ui/controls/m;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/elgato/eyetv/ui/controls/m;

    return-object v0
.end method


# virtual methods
.method public a(I)Lcom/elgato/eyetv/ui/controls/m;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public a(Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    invoke-static {v0, p1}, Lcom/elgato/eyetv/ui/al;->a([Lcom/elgato/eyetv/ui/controls/m;Ljava/lang/Object;)[Lcom/elgato/eyetv/ui/controls/m;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    return-void
.end method

.method public a()[Lcom/elgato/eyetv/ui/controls/m;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    array-length v0, v0

    return v0
.end method

.method public synthetic getItem(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/al;->a(I)Lcom/elgato/eyetv/ui/controls/m;

    move-result-object v0

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/elgato/eyetv/ui/al;->a:[Lcom/elgato/eyetv/ui/controls/m;

    aget-object v0, v0, p1

    iget-object v1, p0, Lcom/elgato/eyetv/ui/al;->b:Landroid/view/LayoutInflater;

    invoke-virtual {v0, v1, p2, p3}, Lcom/elgato/eyetv/ui/controls/m;->a(Landroid/view/LayoutInflater;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public isEnabled(I)Z
    .locals 1

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/ui/al;->a(I)Lcom/elgato/eyetv/ui/controls/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/controls/m;->d()Z

    move-result v0

    return v0
.end method
