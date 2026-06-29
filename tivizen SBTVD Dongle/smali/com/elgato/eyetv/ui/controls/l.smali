.class public Lcom/elgato/eyetv/ui/controls/l;
.super Ljava/lang/Object;


# instance fields
.field private final a:Landroid/view/View;

.field private final b:Landroid/graphics/Rect;

.field private final c:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/elgato/eyetv/ui/controls/l;->a:Landroid/view/View;

    iput-object p2, p0, Lcom/elgato/eyetv/ui/controls/l;->b:Landroid/graphics/Rect;

    iput-object p3, p0, Lcom/elgato/eyetv/ui/controls/l;->c:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public a()Landroid/graphics/Rect;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/l;->b:Landroid/graphics/Rect;

    return-object v0
.end method

.method public b()Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/l;->a:Landroid/view/View;

    return-object v0
.end method

.method public c()Landroid/graphics/Rect;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/controls/l;->c:Landroid/graphics/Rect;

    return-object v0
.end method
