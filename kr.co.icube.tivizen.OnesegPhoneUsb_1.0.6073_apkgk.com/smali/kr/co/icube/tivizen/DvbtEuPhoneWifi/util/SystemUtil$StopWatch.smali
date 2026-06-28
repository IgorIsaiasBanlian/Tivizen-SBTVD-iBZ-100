.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;
.super Ljava/lang/Object;
.source "SystemUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "StopWatch"
.end annotation


# instance fields
.field private s:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;->s:J

    .line 55
    return-void
.end method


# virtual methods
.method public stop()J
    .locals 4

    .prologue
    .line 58
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;->s:J

    sub-long/2addr v0, v2

    return-wide v0
.end method
