.class public Lcom/valups/util/StringConvert;
.super Ljava/lang/Object;
.source "StringConvert.java"


# static fields
.field static charSet:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 8
    const-string v0, "ISO-8859-1"

    sput-object v0, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static DabByteToString(I[B)Ljava/lang/String;
    .locals 1
    .param p0, "characterSet"    # I
    .param p1, "byteData"    # [B

    .prologue
    .line 40
    invoke-static {p0, p1}, Lcom/valups/util/DabStringConvert;->convertDabToUtf8(I[B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static ISO6937ToString([B)Ljava/lang/String;
    .locals 1
    .param p0, "byteData"    # [B

    .prologue
    .line 47
    invoke-static {p0}, Lcom/valups/util/StringConvert;->ndkISO6937ToString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static Iso8859_1ToUtf([B)Ljava/lang/String;
    .locals 9
    .param p0, "byteData"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    .line 62
    array-length v6, p0

    new-array v3, v6, [B

    .line 65
    .local v3, "tmp":[B
    const/4 v4, 0x0

    .local v4, "w":I
    move v1, v4

    .line 66
    .local v1, "r":I
    :goto_0
    array-length v6, p0

    if-ge v1, v6, :cond_0

    aget-byte v6, p0, v1

    if-nez v6, :cond_1

    .line 74
    :cond_0
    new-instance v6, Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "ISO-8859-1"

    invoke-direct {v6, v3, v7, v4, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v6

    .line 67
    :cond_1
    aget-byte v6, p0, v1

    invoke-static {v6}, Lcom/valups/util/StringConvert;->getUnsignedNum(B)I

    move-result v0

    .line 68
    .local v0, "n":I
    const/16 v6, 0x20

    if-lt v0, v6, :cond_2

    const/16 v6, 0x7e

    if-le v0, v6, :cond_3

    :cond_2
    const/16 v6, 0xa0

    if-lt v0, v6, :cond_4

    .line 69
    :cond_3
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "w":I
    .local v5, "w":I
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "r":I
    .local v2, "r":I
    aget-byte v6, p0, v1

    aput-byte v6, v3, v4

    move v4, v5

    .end local v5    # "w":I
    .restart local v4    # "w":I
    move v1, v2

    .line 70
    .end local v2    # "r":I
    .restart local v1    # "r":I
    goto :goto_0

    .line 71
    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static Iso8859_2ToUtf([B)Ljava/lang/String;
    .locals 9
    .param p0, "byteData"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    const/16 v7, 0xa

    .line 79
    array-length v6, p0

    new-array v3, v6, [B

    .line 82
    .local v3, "tmp":[B
    const/4 v4, 0x0

    .local v4, "w":I
    move v1, v4

    .line 83
    .local v1, "r":I
    :goto_0
    array-length v6, p0

    if-ge v1, v6, :cond_0

    aget-byte v6, p0, v1

    if-nez v6, :cond_1

    .line 94
    :cond_0
    new-instance v6, Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "ISO-8859-2"

    invoke-direct {v6, v3, v7, v4, v8}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v6

    .line 84
    :cond_1
    aget-byte v6, p0, v1

    invoke-static {v6}, Lcom/valups/util/StringConvert;->getUnsignedNum(B)I

    move-result v0

    .line 85
    .local v0, "n":I
    const/16 v6, 0x20

    if-lt v0, v6, :cond_2

    const/16 v6, 0x7e

    if-le v0, v6, :cond_3

    :cond_2
    const/16 v6, 0xa0

    if-lt v0, v6, :cond_4

    .line 86
    :cond_3
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "w":I
    .local v5, "w":I
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "r":I
    .local v2, "r":I
    aget-byte v6, p0, v1

    aput-byte v6, v3, v4

    move v4, v5

    .end local v5    # "w":I
    .restart local v4    # "w":I
    move v1, v2

    .line 87
    .end local v2    # "r":I
    .restart local v1    # "r":I
    goto :goto_0

    :cond_4
    if-eq v0, v7, :cond_5

    const/16 v6, 0x8a

    if-ne v0, v6, :cond_6

    .line 88
    :cond_5
    add-int/lit8 v5, v4, 0x1

    .end local v4    # "w":I
    .restart local v5    # "w":I
    aput-byte v7, v3, v4

    .line 89
    add-int/lit8 v1, v1, 0x1

    move v4, v5

    .line 90
    .end local v5    # "w":I
    .restart local v4    # "w":I
    goto :goto_0

    .line 91
    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private static TaiwanToUtf([B)Ljava/lang/String;
    .locals 9
    .param p0, "byteData"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .prologue
    const/16 v8, 0x20

    const/4 v7, 0x0

    .line 99
    array-length v5, p0

    new-array v2, v5, [B

    .line 103
    .local v2, "tmp":[B
    const/4 v3, 0x0

    .local v3, "w":I
    move v1, v3

    .line 104
    .local v1, "r":I
    const/4 v0, 0x1

    .line 106
    .local v0, "even":I
    :goto_0
    array-length v5, p0

    if-ge v1, v5, :cond_0

    array-length v5, v2

    if-ge v3, v5, :cond_0

    aget-byte v5, p0, v1

    if-nez v5, :cond_1

    .line 126
    :cond_0
    new-instance v5, Ljava/lang/String;

    const-string v6, "UTF-16"

    invoke-direct {v5, v2, v7, v3, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v5

    .line 107
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 108
    rem-int/lit8 v5, v0, 0x2

    if-nez v5, :cond_2

    aget-byte v5, p0, v1

    if-ne v5, v8, :cond_2

    .line 109
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "w":I
    .local v4, "w":I
    aput-byte v7, v2, v3

    move v3, v4

    .line 123
    .end local v4    # "w":I
    .restart local v3    # "w":I
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 110
    :cond_2
    rem-int/lit8 v5, v0, 0x2

    if-nez v5, :cond_3

    aget-byte v5, p0, v1

    const/16 v6, -0x10

    if-ne v5, v6, :cond_3

    .line 111
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "w":I
    .restart local v4    # "w":I
    aput-byte v7, v2, v3

    .line 112
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "w":I
    .restart local v3    # "w":I
    aput-byte v8, v2, v4

    .line 113
    add-int/lit8 v1, v1, 0x1

    .line 114
    add-int/lit8 v0, v0, 0x1

    .line 115
    goto :goto_1

    :cond_3
    rem-int/lit8 v5, v0, 0x2

    if-nez v5, :cond_4

    aget-byte v5, p0, v1

    const/16 v6, -0x20

    if-ne v5, v6, :cond_4

    add-int/lit8 v5, v1, 0x1

    aget-byte v5, p0, v5

    const/16 v6, -0x76

    if-ne v5, v6, :cond_4

    .line 116
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "w":I
    .restart local v4    # "w":I
    aput-byte v7, v2, v3

    .line 117
    add-int/lit8 v3, v4, 0x1

    .end local v4    # "w":I
    .restart local v3    # "w":I
    const/16 v5, 0xd

    aput-byte v5, v2, v4

    .line 118
    add-int/lit8 v1, v1, 0x1

    .line 119
    add-int/lit8 v0, v0, 0x1

    .line 120
    goto :goto_1

    .line 121
    :cond_4
    add-int/lit8 v4, v3, 0x1

    .end local v3    # "w":I
    .restart local v4    # "w":I
    aget-byte v5, p0, v1

    aput-byte v5, v2, v3

    move v3, v4

    .end local v4    # "w":I
    .restart local v3    # "w":I
    goto :goto_1
.end method

.method public static byteToString([B)Ljava/lang/String;
    .locals 4
    .param p0, "byteData"    # [B

    .prologue
    .line 18
    :try_start_0
    sget-object v1, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    const-string v2, "ISO-8859-1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 19
    invoke-static {p0}, Lcom/valups/util/StringConvert;->Iso8859_1ToUtf([B)Ljava/lang/String;

    move-result-object v1

    .line 35
    :goto_0
    return-object v1

    .line 20
    :cond_0
    sget-object v1, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    const-string v2, "ISO-8859-2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 21
    invoke-static {p0}, Lcom/valups/util/StringConvert;->Iso8859_2ToUtf([B)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 22
    :cond_1
    sget-object v1, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    const-string v2, "ARIB"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 23
    invoke-static {p0}, Lcom/valups/brengine/ARIBString;->aribToUtf([B)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 24
    :cond_2
    sget-object v1, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    const-string v2, "UTF-16-Taiwan"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 25
    invoke-static {p0}, Lcom/valups/util/StringConvert;->TaiwanToUtf([B)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 26
    :cond_3
    sget-object v1, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    const-string v2, "ISO-6937"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 27
    invoke-static {p0}, Lcom/valups/util/StringConvert;->ISO6937ToString([B)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 29
    :cond_4
    new-instance v1, Ljava/lang/String;

    sget-object v2, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 31
    :catch_0
    move-exception v0

    .line 32
    .local v0, "e":Ljava/io/UnsupportedEncodingException;
    const-string v1, "StringConvert"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UnsupportedEncoding: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/valups/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 35
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1}, Ljava/lang/String;-><init>()V

    goto :goto_0
.end method

.method private static getUnsignedNum(B)I
    .locals 0
    .param p0, "b"    # B

    .prologue
    .line 54
    if-ltz p0, :cond_0

    .line 57
    .end local p0    # "b":B
    :goto_0
    return p0

    .restart local p0    # "b":B
    :cond_0
    add-int/lit16 p0, p0, 0x100

    goto :goto_0
.end method

.method private static native ndkDabByteToString(I[B)Ljava/lang/String;
.end method

.method private static native ndkISO6937ToString([B)Ljava/lang/String;
.end method

.method public static setCharacterSet(Ljava/lang/String;)V
    .locals 0
    .param p0, "cs"    # Ljava/lang/String;

    .prologue
    .line 12
    sput-object p0, Lcom/valups/util/StringConvert;->charSet:Ljava/lang/String;

    .line 13
    return-void
.end method
