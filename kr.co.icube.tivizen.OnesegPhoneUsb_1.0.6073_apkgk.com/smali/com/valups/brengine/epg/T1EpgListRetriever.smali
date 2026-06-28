.class public Lcom/valups/brengine/epg/T1EpgListRetriever;
.super Ljava/lang/Object;
.source "T1EpgListRetriever.java"


# instance fields
.field public count:I

.field public key:I

.field protected listEvent:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;"
        }
    .end annotation
.end field

.field public read:I

.field public remain:I

.field public standard:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/epg/T1EpgListRetriever;->listEvent:Ljava/util/List;

    .line 18
    return-void
.end method


# virtual methods
.method public addEventInfo(Lcom/valups/brengine/epg/T1EventInfo;)Z
    .locals 1
    .param p1, "info"    # Lcom/valups/brengine/epg/T1EventInfo;

    .prologue
    .line 22
    iget-object v0, p0, Lcom/valups/brengine/epg/T1EpgListRetriever;->listEvent:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public getEventList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 27
    iget-object v0, p0, Lcom/valups/brengine/epg/T1EpgListRetriever;->listEvent:Ljava/util/List;

    return-object v0
.end method
