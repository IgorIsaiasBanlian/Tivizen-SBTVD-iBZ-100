.class public Lcom/valups/brengine/TvnbAPList;
.super Ljava/lang/Object;
.source "TvnbAPList.java"


# instance fields
.field public apInfoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/TvnbAPInfo;",
            ">;"
        }
    .end annotation
.end field

.field public count:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/TvnbAPList;->apInfoList:Ljava/util/List;

    .line 6
    return-void
.end method


# virtual methods
.method public addTvnbAPInfo(Lcom/valups/brengine/TvnbAPInfo;)V
    .locals 1
    .param p1, "info"    # Lcom/valups/brengine/TvnbAPInfo;

    .prologue
    .line 12
    iget-object v0, p0, Lcom/valups/brengine/TvnbAPList;->apInfoList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 13
    return-void
.end method
