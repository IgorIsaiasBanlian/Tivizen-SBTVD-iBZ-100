.class public Lcom/valups/brengine/scanlist/T1ScanDataInfo;
.super Ljava/lang/Object;
.source "T1ScanDataInfo.java"


# instance fields
.field public mDateUsed:Ljava/util/Date;

.field public mID:I

.field public mLangCode:[C

.field public mName:Ljava/lang/String;

.field public mNumOfChannels:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x4

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mLangCode:[C

    .line 17
    return-void
.end method


# virtual methods
.method public setDateTime(IIIIII)V
    .locals 7
    .param p1, "year"    # I
    .param p2, "month"    # I
    .param p3, "day"    # I
    .param p4, "hour"    # I
    .param p5, "minute"    # I
    .param p6, "second"    # I

    .prologue
    .line 20
    new-instance v0, Ljava/util/GregorianCalendar;

    const-string v1, "GMT"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 21
    .local v0, "cal":Ljava/util/GregorianCalendar;
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->clear()V

    .line 22
    add-int/lit8 v2, p2, -0x1

    move v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Ljava/util/GregorianCalendar;->set(IIIIII)V

    .line 23
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object v1

    iput-object v1, p0, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mDateUsed:Ljava/util/Date;

    .line 24
    return-void
.end method

.method public setLangCode(CCCC)V
    .locals 2
    .param p1, "Code1"    # C
    .param p2, "Code2"    # C
    .param p3, "Code3"    # C
    .param p4, "Code4"    # C

    .prologue
    .line 27
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mLangCode:[C

    const/4 v1, 0x0

    aput-char p1, v0, v1

    .line 28
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mLangCode:[C

    const/4 v1, 0x1

    aput-char p2, v0, v1

    .line 29
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mLangCode:[C

    const/4 v1, 0x2

    aput-char p3, v0, v1

    .line 30
    iget-object v0, p0, Lcom/valups/brengine/scanlist/T1ScanDataInfo;->mLangCode:[C

    const/4 v1, 0x3

    aput-char p4, v0, v1

    .line 31
    return-void
.end method
