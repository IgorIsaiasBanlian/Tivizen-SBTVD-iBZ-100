.class public Lcom/valups/protocol/glovane/CommandCallback$DabChannelInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DabChannelInfo"
.end annotation


# instance fields
.field public applicationType:I

.field public caFlag:I

.field public channelIndex:I

.field public dgFlag:I

.field public dscType:I

.field public ensembleIndex:I

.field public label:[B

.field public packetAddress:I

.field public programType:I

.field public programTypeType:I

.field public ps:I

.field public requestType:I

.field public scid:I

.field public serviceId:I

.field public serviceType:I

.field public subChannelId:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
