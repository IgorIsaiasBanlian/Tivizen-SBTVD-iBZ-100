.class public Lcom/valups/protocol/glovane/CommandCallback$DabSignalInfo;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DabSignalInfo"
.end annotation


# instance fields
.field public ber:I

.field public errorCount:I

.field public fic_cer:I

.field public msc_ber:I

.field public rssi:I

.field public snr:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
