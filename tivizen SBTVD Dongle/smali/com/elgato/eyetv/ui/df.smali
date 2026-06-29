.class Lcom/elgato/eyetv/ui/df;
.super Lcom/elgato/eyetv/ui/controls/g;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/dd;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/ui/dd;JLjava/lang/String;Ljava/lang/String;Z)V
    .locals 9

    iput-object p1, p0, Lcom/elgato/eyetv/ui/df;->a:Lcom/elgato/eyetv/ui/dd;

    sget v3, Lcom/elgato/eyetv/l;->chevron:I

    sget v4, Lcom/elgato/eyetv/m;->label:I

    sget v5, Lcom/elgato/eyetv/m;->value:I

    move-object v0, p0

    move-wide v1, p2

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-direct/range {v0 .. v8}, Lcom/elgato/eyetv/ui/controls/g;-><init>(JIIILjava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
