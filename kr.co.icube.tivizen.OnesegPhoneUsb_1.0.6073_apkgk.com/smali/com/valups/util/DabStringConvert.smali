.class public Lcom/valups/util/DabStringConvert;
.super Ljava/lang/Object;
.source "DabStringConvert.java"


# static fields
.field public static final EBU_LATIN_BASED_COMMON_CORE_CYRILLIC_GREEK:I = 0x1

.field public static final EBU_LATIN_BASED_CORE_ARABIC_HEBREW:I = 0x2

.field public static final EBU_LATIN_BASED_REPERTOIRE:I = 0x0

.field public static final ISO_LATIN_ALPHABET_NO2:I = 0x3

.field public static final UTF_8:I = 0xf

.field private static table_dab_charset0:[I

.field private static table_dab_charset1:[I

.field private static table_dab_charset2:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/16 v1, 0x7f

    .line 108
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/valups/util/DabStringConvert;->table_dab_charset0:[I

    .line 239
    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/valups/util/DabStringConvert;->table_dab_charset1:[I

    .line 370
    new-array v0, v1, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/valups/util/DabStringConvert;->table_dab_charset2:[I

    .line 499
    return-void

    .line 108
    :array_0
    .array-data 4
        0xe1
        0xe0
        0xe9
        0xe8
        0xed
        0xec
        0xf3
        0xf2
        0xfa
        0xf9
        0xd1
        0xc7
        0x15e
        0xdf
        0x130
        0x132
        0xe2
        0xe4
        0xea
        0xeb
        0xee
        0xef
        0xf4
        0xf6
        0xfb
        0xfc
        0xf1
        0xe7
        0x15f
        0x1e7
        0x131
        0x133
        0xaa
        0x3b1
        0xa9
        0x2030
        0x1e6
        0x11b
        0x148
        0x151
        0x3c0
        0x20
        0xa3
        0x24
        0x2190
        0x2191
        0x2192
        0x2193
        0xba
        0xb9
        0xb2
        0xb3
        0xb1
        0x130
        0x144
        0xfc
        0x3bc
        0xbf
        0xf7
        0xb0
        0xbc
        0xbd
        0xbe
        0xa7
        0xc1
        0xc0
        0xc9
        0xc8
        0xcd
        0xcc
        0xd3
        0xd2
        0xda
        0xd9
        0x158
        0x10c
        0x160
        0x17d
        0x110
        0x13f
        0xc2
        0xc4
        0xca
        0xcb
        0xce
        0xcf
        0xd4
        0xd6
        0xdb
        0xdc
        0x159
        0x10d
        0x161
        0x17e
        0x111
        0x140
        0xc3
        0xc5
        0x4d4
        0x152
        0x177
        0xdd
        0xd5
        0xd8
        0xde
        0x14a
        0x154
        0x106
        0x15a
        0x179
        0x166
        0xf0
        0xe3
        0xe5
        0x4d5
        0x153
        0x175
        0xfd
        0xf5
        0xf8
        0xfe
        0x14b
        0x155
        0x107
        0x15b
        0x17a
        0x2c66
    .end array-data

    .line 239
    :array_1
    .array-data 4
        0xe1
        0xe0
        0xe9
        0xe8
        0xed
        0xec
        0xf3
        0xf2
        0xfa
        0xf9
        0xd1
        0xc7
        0x15e
        0xdf
        0x130
        0x132
        0xe2
        0xe4
        0xea
        0xeb
        0xee
        0xef
        0xf4
        0xf6
        0xfb
        0xfc
        0xf1
        0xe7
        0x15f
        0x1e7
        0x131
        0x133
        0xaa
        0x140
        0xa9
        0x2030
        0x1ce
        0x11b
        0x148
        0x151
        0x1e6b
        0x20
        0xa3
        0x24
        0x2190
        0x2191
        0x2192
        0x2193
        0xba
        0xb9
        0xb2
        0xb3
        0xb1
        0x130
        0x144
        0xfc
        0x21b
        0xbf
        0xf7
        0xb0
        0xbc
        0xbd
        0xbe
        0xa7
        0x404
        0x42f
        0x1e03
        0x427
        0x414
        0x42d
        0x424
        0x403
        0x42a
        0x418
        0x416
        0x40c
        0x41b
        0x452
        0x402
        0x44b
        0xfd
        0x409
        0x257
        0x428
        0x426
        0x42e
        0x429
        0x40a
        0x40f
        0x419
        0x417
        0x10d
        0x161
        0x17e
        0x111
        0x107
        0x3a0
        0x3b1
        0x431
        0x3c8
        0x3b4
        0x3b5
        0x3c6
        0x3b3
        0x3b7
        0x3b9
        0x3a3
        0x3c7
        0x3bb
        0x3bc
        0x3bd
        0x3c9
        0x3c0
        0x3a9
        0x3c1
        0x3c3
        0x3c4
        0x3be
        0x398
        0x393
        0x39e
        0x3c5
        0x3b6
        0x3c2
        0x39b
        0x3a8
        0x394
    .end array-data

    .line 370
    :array_2
    .array-data 4
        0x628
        0x62a
        0x629
        0x62b
        0x62c
        0x62d
        0x62e
        0x62f
        0x630
        0x631
        0x632
        0x633
        0x634
        0x635
        0x636
        0x637
        0x638
        0x639
        0x63a
        0x641
        0x642
        0x643
        0x644
        0x645
        0x646
        0x647
        0x648
        0x64a
        0x2190
        0x2191
        0x2192
        0x2193
        0x5d0
        0x5d1
        0x5d2
        0x5d3
        0x5d4
        0x5d5
        0x5d6
        0x5d7
        0x5d8
        0x5d9
        0x5db
        0x5da
        0x5dc
        0x5de
        0x5dd
        0x5e0
        0x5df
        0x5e1
        0x5e2
        0x5e4
        0x5e3
        0x5e6
        0x5e5
        0x5e7
        0x5e8
        0x5e9
        0x5ea
        0xb0
        0xbc
        0xbd
        0xbe
        0xa7
        0x404
        0x42f
        0x1e03
        0x427
        0x414
        0x42d
        0x424
        0x403
        0x42a
        0x418
        0x416
        0x40c
        0x41b
        0x452
        0x402
        0x44b
        0xfd
        0x409
        0x257
        0x428
        0x426
        0x42e
        0x429
        0x40a
        0x40f
        0x419
        0x417
        0x10d
        0x161
        0x17e
        0x111
        0x107
        0x3a0
        0x3b1
        0x431
        0x3c8
        0x3b4
        0x3b5
        0x3c6
        0x3b3
        0x3b7
        0x3b9
        0x3a3
        0x3c7
        0x3bb
        0x3bc
        0x3bd
        0x3c9
        0x3c0
        0x3a9
        0x3c1
        0x3c3
        0x3c4
        0x3be
        0x398
        0x393
        0x39e
        0x3c5
        0x3b6
        0x3c2
        0x39b
        0x3a8
        0x394
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertDabToUtf8(I[B)Ljava/lang/String;
    .locals 2
    .param p0, "charset"    # I
    .param p1, "data"    # [B

    .prologue
    .line 105
    const/4 v0, 0x0

    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lcom/valups/util/DabStringConvert;->convertDabToUtf8(I[BII)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static convertDabToUtf8(I[BII)Ljava/lang/String;
    .locals 7
    .param p0, "charset"    # I
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 18
    if-nez p0, :cond_3

    .line 20
    mul-int/lit8 v4, p3, 0x2

    :try_start_0
    new-array v3, v4, [B

    .line 21
    .local v3, "ucsBuffer":[B
    move v2, p2

    .local v2, "i":I
    :goto_0
    if-lt v2, p3, :cond_0

    .line 36
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-16"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 100
    .end local v2    # "i":I
    .end local v3    # "ucsBuffer":[B
    :goto_1
    return-object v4

    .line 23
    .restart local v2    # "i":I
    .restart local v3    # "ucsBuffer":[B
    :cond_0
    aget-byte v0, p1, v2

    .line 24
    .local v0, "b":B
    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_1

    .line 26
    mul-int/lit8 v4, v2, 0x2

    sget-object v5, Lcom/valups/util/DabStringConvert;->table_dab_charset0:[I

    and-int/lit8 v6, v0, 0x7f

    aget v5, v5, v6

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 27
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    sget-object v5, Lcom/valups/util/DabStringConvert;->table_dab_charset0:[I

    and-int/lit8 v6, v0, 0x7f

    aget v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 21
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 31
    :cond_1
    mul-int/lit8 v4, v2, 0x2

    const/4 v5, 0x0

    aput-byte v5, v3, v4

    .line 32
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    aput-byte v0, v3, v4
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 97
    .end local v0    # "b":B
    .end local v2    # "i":I
    .end local v3    # "ucsBuffer":[B
    :catch_0
    move-exception v1

    .line 98
    .local v1, "e":Ljava/io/UnsupportedEncodingException;
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 100
    .end local v1    # "e":Ljava/io/UnsupportedEncodingException;
    :cond_2
    const/4 v4, 0x0

    goto :goto_1

    .line 38
    :cond_3
    const/4 v4, 0x1

    if-ne p0, v4, :cond_6

    .line 40
    mul-int/lit8 v4, p3, 0x2

    :try_start_1
    new-array v3, v4, [B

    .line 41
    .restart local v3    # "ucsBuffer":[B
    move v2, p2

    .restart local v2    # "i":I
    :goto_3
    if-lt v2, p3, :cond_4

    .line 56
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-16"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_1

    .line 43
    :cond_4
    aget-byte v0, p1, v2

    .line 44
    .restart local v0    # "b":B
    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_5

    .line 46
    mul-int/lit8 v4, v2, 0x2

    sget-object v5, Lcom/valups/util/DabStringConvert;->table_dab_charset1:[I

    and-int/lit8 v6, v0, 0x7f

    aget v5, v5, v6

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 47
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    sget-object v5, Lcom/valups/util/DabStringConvert;->table_dab_charset1:[I

    and-int/lit8 v6, v0, 0x7f

    aget v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 41
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 51
    :cond_5
    mul-int/lit8 v4, v2, 0x2

    const/4 v5, 0x0

    aput-byte v5, v3, v4

    .line 52
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    aput-byte v0, v3, v4

    goto :goto_4

    .line 58
    .end local v0    # "b":B
    .end local v2    # "i":I
    .end local v3    # "ucsBuffer":[B
    :cond_6
    const/4 v4, 0x2

    if-ne p0, v4, :cond_b

    .line 60
    mul-int/lit8 v4, p3, 0x2

    new-array v3, v4, [B

    .line 61
    .restart local v3    # "ucsBuffer":[B
    move v2, p2

    .restart local v2    # "i":I
    :goto_5
    if-lt v2, p3, :cond_7

    .line 86
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-16"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto/16 :goto_1

    .line 63
    :cond_7
    aget-byte v0, p1, v2

    .line 64
    .restart local v0    # "b":B
    and-int/lit16 v4, v0, 0x80

    if-eqz v4, :cond_8

    .line 66
    mul-int/lit8 v4, v2, 0x2

    sget-object v5, Lcom/valups/util/DabStringConvert;->table_dab_charset2:[I

    and-int/lit8 v6, v0, 0x7f

    aget v5, v5, v6

    shr-int/lit8 v5, v5, 0x8

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 67
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    sget-object v5, Lcom/valups/util/DabStringConvert;->table_dab_charset2:[I

    and-int/lit8 v6, v0, 0x7f

    aget v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, v3, v4

    .line 61
    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 69
    :cond_8
    const/16 v4, 0x7e

    if-ne v0, v4, :cond_9

    .line 71
    mul-int/lit8 v4, v2, 0x2

    const/4 v5, 0x6

    aput-byte v5, v3, v4

    .line 72
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0x21

    aput-byte v5, v3, v4

    goto :goto_6

    .line 74
    :cond_9
    const/16 v4, 0x7f

    if-ne v0, v4, :cond_a

    .line 76
    mul-int/lit8 v4, v2, 0x2

    const/4 v5, 0x6

    aput-byte v5, v3, v4

    .line 77
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0x27

    aput-byte v5, v3, v4

    goto :goto_6

    .line 81
    :cond_a
    mul-int/lit8 v4, v2, 0x2

    const/4 v5, 0x0

    aput-byte v5, v3, v4

    .line 82
    mul-int/lit8 v4, v2, 0x2

    add-int/lit8 v4, v4, 0x1

    aput-byte v0, v3, v4

    goto :goto_6

    .line 89
    .end local v0    # "b":B
    .end local v2    # "i":I
    .end local v3    # "ucsBuffer":[B
    :cond_b
    const/4 v4, 0x3

    if-ne p0, v4, :cond_c

    .line 91
    new-instance v4, Ljava/lang/String;

    const-string v5, "ISO-8859-2"

    invoke-direct {v4, p1, p2, p3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    goto/16 :goto_1

    .line 93
    :cond_c
    const/16 v4, 0xf

    if-ne p0, v4, :cond_2

    .line 95
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, p1, p2, p3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_1
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1
.end method
