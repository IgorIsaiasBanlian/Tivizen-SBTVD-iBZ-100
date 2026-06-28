.class public Lcom/valups/brengine/ParamList;
.super Ljava/lang/Object;
.source "ParamList.java"


# instance fields
.field paramMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/ParamList;->paramMap:Ljava/util/Map;

    .line 8
    return-void
.end method


# virtual methods
.method public assign(Ljava/lang/String;)Z
    .locals 7
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    .line 28
    move-object v2, p1

    .line 31
    .local v2, "remains":Ljava/lang/String;
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-gtz v6, :cond_1

    .line 62
    const/4 v5, 0x1

    :cond_0
    return v5

    .line 34
    :cond_1
    const/16 v6, 0x3d

    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 35
    .local v3, "sep":I
    if-lez v3, :cond_0

    .line 38
    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 40
    .local v0, "arg":Ljava/lang/String;
    add-int/lit8 v6, v3, 0x1

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 43
    const/16 v6, 0x3b

    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 44
    .local v1, "endp":I
    const/4 v6, -0x1

    if-ne v1, v6, :cond_2

    .line 46
    move-object v4, v2

    .line 47
    .local v4, "val":Ljava/lang/String;
    const-string v2, ""

    .line 55
    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 58
    iget-object v6, p0, Lcom/valups/brengine/ParamList;->paramMap:Ljava/util/Map;

    invoke-interface {v6, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    add-int/lit8 v6, v1, 0x1

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 49
    .end local v4    # "val":Ljava/lang/String;
    :cond_2
    if-nez v1, :cond_3

    .line 51
    const-string v4, ""

    .line 52
    .restart local v4    # "val":Ljava/lang/String;
    goto :goto_1

    .line 54
    .end local v4    # "val":Ljava/lang/String;
    :cond_3
    invoke-virtual {v2, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .restart local v4    # "val":Ljava/lang/String;
    goto :goto_1
.end method

.method public getString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "key"    # Ljava/lang/String;

    .prologue
    .line 67
    iget-object v0, p0, Lcom/valups/brengine/ParamList;->paramMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
