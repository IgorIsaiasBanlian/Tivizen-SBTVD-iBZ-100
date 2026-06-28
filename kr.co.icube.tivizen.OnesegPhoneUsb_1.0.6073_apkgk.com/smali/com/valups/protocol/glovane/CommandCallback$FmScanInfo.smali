.class public Lcom/valups/protocol/glovane/CommandCallback$FmScanInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FmScanInfo"
.end annotation


# instance fields
.field public currentFrequency:I

.field public numberOfScannedFrequency:I

.field public scanProgress:I

.field public status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 250
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
