.class Lcom/elgato/eyetv/ui/dl;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lcom/elgato/eyetv/ui/dr;[Lcom/elgato/eyetv/ui/controls/m;)V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    array-length v0, p1

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/elgato/eyetv/ui/dm;->a:[I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/dr;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v0, Lcom/elgato/eyetv/ui/dn;

    invoke-direct {v0, v2}, Lcom/elgato/eyetv/ui/dn;-><init>(Z)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    goto :goto_0

    :pswitch_1
    new-instance v0, Lcom/elgato/eyetv/ui/dn;

    invoke-direct {v0, v3}, Lcom/elgato/eyetv/ui/dn;-><init>(Z)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    goto :goto_0

    :pswitch_2
    new-instance v0, Lcom/elgato/eyetv/ui/dq;

    invoke-direct {v0, v2}, Lcom/elgato/eyetv/ui/dq;-><init>(Z)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    goto :goto_0

    :pswitch_3
    new-instance v0, Lcom/elgato/eyetv/ui/dq;

    invoke-direct {v0, v3}, Lcom/elgato/eyetv/ui/dq;-><init>(Z)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    goto :goto_0

    :pswitch_4
    new-instance v0, Lcom/elgato/eyetv/ui/do;

    invoke-direct {v0, v2}, Lcom/elgato/eyetv/ui/do;-><init>(Z)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    goto :goto_0

    :pswitch_5
    new-instance v0, Lcom/elgato/eyetv/ui/do;

    invoke-direct {v0, v3}, Lcom/elgato/eyetv/ui/do;-><init>(Z)V

    invoke-static {p1, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
