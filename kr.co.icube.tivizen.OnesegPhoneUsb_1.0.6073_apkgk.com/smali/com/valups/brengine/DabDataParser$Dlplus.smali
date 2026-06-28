.class public Lcom/valups/brengine/DabDataParser$Dlplus;
.super Ljava/lang/Object;
.source "DabDataParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/DabDataParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dlplus"
.end annotation


# instance fields
.field public message:Ljava/lang/String;

.field public runningBit:I

.field public tags:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/valups/brengine/DabDataParser$Tag;",
            ">;"
        }
    .end annotation
.end field

.field public toggleBit:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
