.class public Lcom/valups/protocol/glovane/CommandCallback$DabFrequencyInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DabFrequencyInfo"
.end annotation


# instance fields
.field public frequency:I

.field public frequencyIndex:I

.field public frequencyTable:I

.field public idOfFrequency:I

.field public numberOfFrequencies:I

.field public requestType:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
