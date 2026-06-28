.class public Lcom/valups/protocol/glovane/CommandCallback$DabPlayInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DabPlayInfo"
.end annotation


# instance fields
.field public announcementInfo:I

.field public audioBitrate:I

.field public audioReady:Z

.field public caFlag:I

.field public currentAudioMode:I

.field public currentChannel:I

.field public drcStatus:I

.field public dynamicPTYcode:I

.field public enableDab2DabServiceFollowing:Z

.field public enableDab2FmServiceFollowing:Z

.field public isLocked:Z

.field public numberOfChannels:I

.field public protectionLevel:I

.field public ps:I

.field public serviceType:I

.field public softMuteVolume:I

.field public staticPTYcode:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
