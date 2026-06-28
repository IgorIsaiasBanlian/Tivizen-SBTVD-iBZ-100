.class public Lcom/valups/brengine/scanlist/T1ScanListRetriever;
.super Ljava/lang/Object;
.source "T1ScanListRetriever.java"


# instance fields
.field public mScanList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/scanlist/T1ScanDataInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanListRetriever;->mScanList:Ljava/util/List;

    .line 13
    return-void
.end method


# virtual methods
.method public AddScanData(Lcom/valups/brengine/scanlist/T1ScanDataInfo;)Z
    .locals 1
    .param p1, "Info"    # Lcom/valups/brengine/scanlist/T1ScanDataInfo;

    .prologue
    .line 16
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanListRetriever;->mScanList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public GetScanDataList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/scanlist/T1ScanDataInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 20
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanListRetriever;->mScanList:Ljava/util/List;

    return-object v0
.end method
