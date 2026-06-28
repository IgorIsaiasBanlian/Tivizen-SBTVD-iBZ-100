.class public Lcom/valups/protocol/glovane/CommandCallback$SystemInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SystemInfo"
.end annotation


# instance fields
.field public audioVolume:I

.field public chipInformation:I

.field public currentChannel:I

.field public currentFmFrequency:I

.field public currentFmPresetChannelIndex:I

.field public currentFmSeekMode:I

.field public eqMode:I

.field public frequencyTable:I

.field public muteStatus:I

.field public numberOfChannels:I

.field public numberOfEnsembles:I

.field public numberOfFavoriteChannels:I

.field public numberOfFmChannel:I

.field public numberOfFmFavoriteChannel:I

.field public playMode:I

.field public sortTypeChannelList:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
