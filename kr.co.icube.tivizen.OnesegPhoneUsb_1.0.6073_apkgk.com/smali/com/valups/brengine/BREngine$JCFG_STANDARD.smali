.class public final enum Lcom/valups/brengine/BREngine$JCFG_STANDARD;
.super Ljava/lang/Enum;
.source "BREngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/BREngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "JCFG_STANDARD"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/valups/brengine/BREngine$JCFG_STANDARD;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum ATSC_MH:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field public static final enum DAB:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field public static final enum DVBS:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field public static final enum DVBT:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field private static final synthetic ENUM$VALUES:[Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field public static final enum OneSeg_Brazil:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field public static final enum OneSeg_Japan:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

.field public static final enum Unknown:Lcom/valups/brengine/BREngine$JCFG_STANDARD;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1451
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "Unknown"

    invoke-direct {v0, v1, v4, v4}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->Unknown:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1452
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "DVBT"

    invoke-direct {v0, v1, v5, v5}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DVBT:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1453
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "OneSeg_Japan"

    invoke-direct {v0, v1, v6, v6}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Japan:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1454
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "OneSeg_Brazil"

    invoke-direct {v0, v1, v7, v7}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Brazil:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1455
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "ATSC_MH"

    invoke-direct {v0, v1, v8, v8}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->ATSC_MH:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1456
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "DAB"

    const/4 v2, 0x5

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DAB:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1457
    new-instance v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    const-string v1, "DVBS"

    const/4 v2, 0x6

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2, v3}, Lcom/valups/brengine/BREngine$JCFG_STANDARD;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DVBS:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    .line 1449
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->Unknown:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v1, v0, v4

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DVBT:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v1, v0, v5

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Japan:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v1, v0, v6

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->OneSeg_Brazil:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v1, v0, v7

    sget-object v1, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->ATSC_MH:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DAB:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->DVBS:Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    aput-object v2, v0, v1

    sput-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->ENUM$VALUES:[Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .param p3, "val"    # I

    .prologue
    .line 1461
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 1462
    iput p3, p0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->value:I

    .line 1463
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/valups/brengine/BREngine$JCFG_STANDARD;
    .locals 1

    .prologue
    .line 1
    const-class v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    return-object v0
.end method

.method public static values()[Lcom/valups/brengine/BREngine$JCFG_STANDARD;
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1
    sget-object v0, Lcom/valups/brengine/BREngine$JCFG_STANDARD;->ENUM$VALUES:[Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    array-length v1, v0

    new-array v2, v1, [Lcom/valups/brengine/BREngine$JCFG_STANDARD;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
