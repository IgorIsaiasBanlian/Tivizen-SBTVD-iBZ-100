.class Lcom/mediagram/demuxplayer/ARIBString$ARIBTable;
.super Ljava/lang/Object;
.source "ARIBString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediagram/demuxplayer/ARIBString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ARIBTable"
.end annotation


# instance fields
.field public alt_utf8:[B

.field public ku:B

.field public ten:B


# direct methods
.method varargs constructor <init>(BB[B)V
    .locals 0
    .param p1, "k"    # B
    .param p2, "t"    # B
    .param p3, "a"    # [B

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-byte p1, p0, Lcom/mediagram/demuxplayer/ARIBString$ARIBTable;->ku:B

    iput-byte p2, p0, Lcom/mediagram/demuxplayer/ARIBString$ARIBTable;->ten:B

    iput-object p3, p0, Lcom/mediagram/demuxplayer/ARIBString$ARIBTable;->alt_utf8:[B

    return-void
.end method
