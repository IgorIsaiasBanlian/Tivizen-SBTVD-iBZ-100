.class public Lcom/valups/protocol/glovane/CommandCallback$FmPlayInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FmPlayInfo"
.end annotation


# instance fields
.field public audioMode:I

.field public currentPresetIndex:I

.field public fmMode:I

.field public frequency:I

.field public numberOfPresetChannels:I

.field public status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
