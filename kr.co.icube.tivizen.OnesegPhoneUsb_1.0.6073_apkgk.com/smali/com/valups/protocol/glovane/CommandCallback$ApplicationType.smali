.class public Lcom/valups/protocol/glovane/CommandCallback$ApplicationType;
.super Ljava/lang/Object;
.source "CommandCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/CommandCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ApplicationType"
.end annotation


# static fields
.field public static final EPG:I = 0x5

.field public static final JOURNALINE:I = 0x6

.field public static final MOT_BWS:I = 0x2

.field public static final MOT_SLS:I = 0x1

.field public static final TMC:I = 0x4

.field public static final TPEG:I = 0x3

.field public static final UNKNOWN:I = 0xff


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
