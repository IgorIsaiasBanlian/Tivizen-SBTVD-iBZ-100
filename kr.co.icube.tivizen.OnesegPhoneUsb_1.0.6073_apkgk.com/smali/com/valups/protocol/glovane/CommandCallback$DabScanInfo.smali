.class public Lcom/valups/protocol/glovane/CommandCallback$DabScanInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DabScanInfo"
.end annotation


# instance fields
.field public frequency:I

.field public frequencyIndex:I

.field public idOfFrequency:I

.field public numberOfAudioService:I

.field public numberOfComponents:I

.field public numberOfDataService:I

.field public numberOfFrequency:I

.field public scanProgress:I

.field public status:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
