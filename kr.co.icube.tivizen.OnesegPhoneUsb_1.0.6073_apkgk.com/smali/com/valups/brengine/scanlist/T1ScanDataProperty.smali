.class public Lcom/valups/brengine/scanlist/T1ScanDataProperty;
.super Ljava/lang/Object;
.source "T1ScanDataProperty.java"


# instance fields
.field public mLangCode:[C

.field public mName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const/4 v0, 0x4

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataProperty;->mLangCode:[C

    .line 11
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[C)V
    .locals 1
    .param p1, "strName"    # Ljava/lang/String;
    .param p2, "Code"    # [C

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    const/4 v0, 0x4

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataProperty;->mLangCode:[C

    .line 14
    invoke-virtual {p0, p1}, Lcom/valups/brengine/scanlist/T1ScanDataProperty;->setName(Ljava/lang/String;)V

    .line 15
    invoke-virtual {p0, p2}, Lcom/valups/brengine/scanlist/T1ScanDataProperty;->setLangCode([C)V

    .line 16
    return-void
.end method


# virtual methods
.method public setLangCode([C)V
    .locals 3
    .param p1, "Code"    # [C

    .prologue
    const/4 v2, 0x0

    .line 23
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataProperty;->mLangCode:[C

    array-length v1, p1

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 24
    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0
    .param p1, "strName"    # Ljava/lang/String;

    .prologue
    .line 19
    iput-object p1, p0, Lcom/valups/brengine/scanlist/T1ScanDataProperty;->mName:Ljava/lang/String;

    .line 20
    return-void
.end method
