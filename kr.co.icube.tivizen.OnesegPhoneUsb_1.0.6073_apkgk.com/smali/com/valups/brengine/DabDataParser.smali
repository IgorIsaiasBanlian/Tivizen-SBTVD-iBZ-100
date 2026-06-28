.class public Lcom/valups/brengine/DabDataParser;
.super Ljava/lang/Object;
.source "DabDataParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/brengine/DabDataParser$Dlplus;,
        Lcom/valups/brengine/DabDataParser$Tag;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parseDlplus([B)Lcom/valups/brengine/DabDataParser$Dlplus;
    .locals 10
    .param p0, "data"    # [B

    .prologue
    .line 30
    new-instance v1, Lcom/valups/brengine/DabDataParser$Dlplus;

    invoke-direct {v1}, Lcom/valups/brengine/DabDataParser$Dlplus;-><init>()V

    .line 32
    .local v1, "dlplus":Lcom/valups/brengine/DabDataParser$Dlplus;
    const/4 v9, 0x0

    aget-byte v9, p0, v9

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v8

    .line 33
    .local v8, "total_length":I
    const/4 v9, 0x1

    aget-byte v9, p0, v9

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v0

    .line 34
    .local v0, "charset":I
    const/4 v9, 0x2

    aget-byte v9, p0, v9

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v3

    .line 35
    .local v3, "message_length":I
    const/4 v9, 0x3

    invoke-static {v0, p0, v9, v3}, Lcom/valups/util/DabStringConvert;->convertDabToUtf8(I[BII)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v1, Lcom/valups/brengine/DabDataParser$Dlplus;->message:Ljava/lang/String;

    .line 36
    add-int/lit8 v9, v3, 0x3

    aget-byte v9, p0, v9

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v9

    iput v9, v1, Lcom/valups/brengine/DabDataParser$Dlplus;->toggleBit:I

    .line 37
    add-int/lit8 v9, v3, 0x3

    add-int/lit8 v9, v9, 0x1

    aget-byte v9, p0, v9

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v9

    iput v9, v1, Lcom/valups/brengine/DabDataParser$Dlplus;->runningBit:I

    .line 38
    add-int/lit8 v9, v3, 0x3

    add-int/lit8 v9, v9, 0x2

    aget-byte v9, p0, v9

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v4

    .line 39
    .local v4, "numTags":I
    add-int/lit8 v9, v3, 0x3

    add-int/lit8 v5, v9, 0x3

    .line 40
    .local v5, "p":I
    const/4 v2, 0x0

    .local v2, "i":I
    move v6, v5

    .end local v5    # "p":I
    .local v6, "p":I
    :goto_0
    if-lt v2, v4, :cond_0

    .line 48
    return-object v1

    .line 42
    :cond_0
    new-instance v7, Lcom/valups/brengine/DabDataParser$Tag;

    invoke-direct {v7}, Lcom/valups/brengine/DabDataParser$Tag;-><init>()V

    .line 43
    .local v7, "tag":Lcom/valups/brengine/DabDataParser$Tag;
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "p":I
    .restart local v5    # "p":I
    aget-byte v9, p0, v6

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v9

    iput v9, v7, Lcom/valups/brengine/DabDataParser$Tag;->contentType:I

    .line 44
    add-int/lit8 v6, v5, 0x1

    .end local v5    # "p":I
    .restart local v6    # "p":I
    aget-byte v9, p0, v5

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v9

    iput v9, v7, Lcom/valups/brengine/DabDataParser$Tag;->startMarker:I

    .line 45
    add-int/lit8 v5, v6, 0x1

    .end local v6    # "p":I
    .restart local v5    # "p":I
    aget-byte v9, p0, v6

    invoke-static {v9}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v9

    iput v9, v7, Lcom/valups/brengine/DabDataParser$Tag;->lengthMarker:I

    .line 46
    iget-object v9, v1, Lcom/valups/brengine/DabDataParser$Dlplus;->tags:Ljava/util/Vector;

    invoke-virtual {v9, v7}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 40
    add-int/lit8 v2, v2, 0x1

    move v6, v5

    .end local v5    # "p":I
    .restart local v6    # "p":I
    goto :goto_0
.end method

.method public static parseDls([B)Ljava/lang/String;
    .locals 3
    .param p0, "data"    # [B

    .prologue
    .line 11
    const/4 v2, 0x0

    aget-byte v2, p0, v2

    invoke-static {v2}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v0

    .line 12
    .local v0, "charset":I
    const/4 v2, 0x1

    aget-byte v2, p0, v2

    invoke-static {v2}, Lcom/valups/util/ByteUtil;->unsignedByte(B)I

    move-result v1

    .line 13
    .local v1, "length":I
    const/4 v2, 0x2

    invoke-static {v0, p0, v2, v1}, Lcom/valups/util/DabStringConvert;->convertDabToUtf8(I[BII)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method
