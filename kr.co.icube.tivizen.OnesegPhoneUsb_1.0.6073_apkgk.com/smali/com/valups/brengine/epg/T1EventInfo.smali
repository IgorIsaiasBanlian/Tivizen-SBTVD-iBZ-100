.class public Lcom/valups/brengine/epg/T1EventInfo;
.super Ljava/lang/Object;
.source "T1EventInfo.java"


# instance fields
.field public channelKey:Lcom/valups/brengine/channellist/T1ChannelKey;

.field public duration:I

.field public eitVersionNumber:I

.field public eventId:I

.field public programDescription:Ljava/lang/String;

.field public programName:Ljava/lang/String;

.field public startTime:Ljava/util/Date;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setDuration(IIIIII)V
    .locals 1
    .param p1, "year"    # I
    .param p2, "month"    # I
    .param p3, "day"    # I
    .param p4, "hour"    # I
    .param p5, "minute"    # I
    .param p6, "second"    # I

    .prologue
    .line 29
    mul-int/lit8 v0, p3, 0x18

    add-int/2addr v0, p4

    mul-int/lit8 v0, v0, 0x3c

    add-int/2addr v0, p5

    mul-int/lit8 v0, v0, 0x3c

    add-int/2addr v0, p6

    iput v0, p0, Lcom/valups/brengine/epg/T1EventInfo;->duration:I

    .line 30
    return-void
.end method

.method public setStartTime(IIIIII)V
    .locals 7
    .param p1, "year"    # I
    .param p2, "month"    # I
    .param p3, "day"    # I
    .param p4, "hour"    # I
    .param p5, "minute"    # I
    .param p6, "second"    # I

    .prologue
    .line 21
    new-instance v0, Ljava/util/GregorianCalendar;

    const-string v1, "GMT"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/GregorianCalendar;-><init>(Ljava/util/TimeZone;)V

    .line 22
    .local v0, "cal":Ljava/util/GregorianCalendar;
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->clear()V

    .line 23
    add-int/lit8 v2, p2, -0x1

    move v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v6}, Ljava/util/GregorianCalendar;->set(IIIIII)V

    .line 24
    invoke-virtual {v0}, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;

    move-result-object v1

    iput-object v1, p0, Lcom/valups/brengine/epg/T1EventInfo;->startTime:Ljava/util/Date;

    .line 25
    return-void
.end method
