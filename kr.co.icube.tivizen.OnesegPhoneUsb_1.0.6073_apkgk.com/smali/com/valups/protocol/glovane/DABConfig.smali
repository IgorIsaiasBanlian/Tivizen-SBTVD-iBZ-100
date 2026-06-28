.class public Lcom/valups/protocol/glovane/DABConfig;
.super Ljava/lang/Object;
.source "DABConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;,
        Lcom/valups/protocol/glovane/DABConfig$ReportConfig;
    }
.end annotation


# static fields
.field public static final FT_BAND3_EU:I = 0x0

.field public static final FT_BAND3_EU_L_BAND:I = 0x1

.field public static final FT_CHINA_BAND3:I = 0x5

.field public static final FT_KOREA_BAND3:I = 0x4

.field public static final FT_L_BAND:I = 0x2

.field public static final FT_UK_BAND3:I = 0x3

.field public static final SF_DAB_2_DAB:I = 0x1

.field public static final SF_DAB_2_DAB_DAB_2_FM:I = 0x3

.field public static final SF_DAB_2_FM:I = 0x2

.field public static final SF_DISABLE:I = 0x0

.field public static final ST_ALPHABETICAL_SORT:I = 0x1

.field public static final ST_ALPHABETICAL_WITH_UNIQUE_CHANNEL:I = 0x2

.field public static final ST_ENSEMBLE_SORT:I


# instance fields
.field public announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

.field public enableDrc:Z

.field public enableSoftMute:Z

.field public frequencyTable:I

.field public reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

.field public serviceFollowing:I

.field public sortTypeChannelList:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    invoke-direct {v0, p0}, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;-><init>(Lcom/valups/protocol/glovane/DABConfig;)V

    iput-object v0, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    .line 46
    new-instance v0, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    invoke-direct {v0, p0}, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;-><init>(Lcom/valups/protocol/glovane/DABConfig;)V

    iput-object v0, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    .line 9
    return-void
.end method

.method public static getDefaultConfig()Lcom/valups/protocol/glovane/DABConfig;
    .locals 4

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 65
    new-instance v0, Lcom/valups/protocol/glovane/DABConfig;

    invoke-direct {v0}, Lcom/valups/protocol/glovane/DABConfig;-><init>()V

    .line 66
    .local v0, "config":Lcom/valups/protocol/glovane/DABConfig;
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iput-boolean v2, v1, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableTimeInfo:Z

    .line 67
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iput-boolean v2, v1, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableDls:Z

    .line 68
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iput-boolean v2, v1, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableDlplus:Z

    .line 69
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iput-boolean v2, v1, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableSls:Z

    .line 70
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iput-boolean v3, v1, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableIntelliText:Z

    .line 71
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    const/16 v2, 0x1f4

    iput v2, v1, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->period:I

    .line 73
    iput v3, v0, Lcom/valups/protocol/glovane/DABConfig;->frequencyTable:I

    .line 75
    iget-object v1, v0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iput-boolean v3, v1, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enable:Z

    .line 77
    iput v3, v0, Lcom/valups/protocol/glovane/DABConfig;->serviceFollowing:I

    .line 79
    iput-boolean v3, v0, Lcom/valups/protocol/glovane/DABConfig;->enableSoftMute:Z

    .line 81
    iput v3, v0, Lcom/valups/protocol/glovane/DABConfig;->sortTypeChannelList:I

    .line 83
    return-object v0
.end method


# virtual methods
.method public parseFrom([BII)Z
    .locals 8
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 163
    new-instance v3, Lcom/valups/io/ByteArrayReader;

    invoke-direct {v3, p1, p2, p3}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 166
    .local v3, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    .line 167
    .local v2, "flag8":I
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    and-int/lit8 v6, v2, 0x1

    if-eqz v6, :cond_0

    move v6, v4

    :goto_0
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableTimeInfo:Z

    .line 168
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    and-int/lit8 v6, v2, 0x8

    if-eqz v6, :cond_1

    move v6, v4

    :goto_1
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableDls:Z

    .line 169
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    and-int/lit8 v6, v2, 0x10

    if-eqz v6, :cond_2

    move v6, v4

    :goto_2
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableDlplus:Z

    .line 170
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    and-int/lit8 v6, v2, 0x20

    if-eqz v6, :cond_3

    move v6, v4

    :goto_3
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableSls:Z

    .line 171
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    and-int/lit8 v6, v2, 0x40

    if-eqz v6, :cond_4

    move v6, v4

    :goto_4
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableIntelliText:Z

    .line 172
    iget-object v6, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v7

    mul-int/lit8 v7, v7, 0xa

    iput v7, v6, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->period:I

    .line 174
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v6

    iput v6, p0, Lcom/valups/protocol/glovane/DABConfig;->frequencyTable:I

    .line 176
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->readInt16()J

    move-result-wide v6

    long-to-int v1, v6

    .line 177
    .local v1, "flag16":I
    if-eqz v1, :cond_11

    .line 179
    iget-object v6, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    const/4 v7, 0x1

    iput-boolean v7, v6, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enable:Z

    .line 180
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x1

    if-eqz v6, :cond_5

    move v6, v4

    :goto_5
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableAlarm:Z

    .line 181
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x2

    if-eqz v6, :cond_6

    move v6, v4

    :goto_6
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableTraffic:Z

    .line 182
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x4

    if-eqz v6, :cond_7

    move v6, v4

    :goto_7
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enablePublicTransport:Z

    .line 183
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_8

    move v6, v4

    :goto_8
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableWarning:Z

    .line 184
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_9

    move v6, v4

    :goto_9
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableNews:Z

    .line 185
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x20

    if-eqz v6, :cond_a

    move v6, v4

    :goto_a
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableWeather:Z

    .line 186
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit8 v6, v1, 0x40

    if-eqz v6, :cond_b

    move v6, v4

    :goto_b
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableEvent:Z

    .line 187
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit16 v6, v1, 0x80

    if-eqz v6, :cond_c

    move v6, v4

    :goto_c
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableSpecialEvent:Z

    .line 188
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit16 v6, v1, 0x100

    if-eqz v6, :cond_d

    move v6, v4

    :goto_d
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableProgramInfo:Z

    .line 189
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit16 v6, v1, 0x200

    if-eqz v6, :cond_e

    move v6, v4

    :goto_e
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableSport:Z

    .line 190
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    and-int/lit16 v6, v1, 0x400

    if-eqz v6, :cond_f

    move v6, v4

    :goto_f
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableFinancial:Z

    .line 191
    iget-object v7, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    const v6, 0x8000

    and-int/2addr v6, v1

    if-eqz v6, :cond_10

    move v6, v4

    :goto_10
    iput-boolean v6, v7, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableAutomaticPlay:Z

    .line 196
    :goto_11
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v6

    iput v6, p0, Lcom/valups/protocol/glovane/DABConfig;->serviceFollowing:I

    .line 198
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v6

    if-eqz v6, :cond_12

    move v6, v4

    :goto_12
    iput-boolean v6, p0, Lcom/valups/protocol/glovane/DABConfig;->enableSoftMute:Z

    .line 200
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v6

    iput v6, p0, Lcom/valups/protocol/glovane/DABConfig;->sortTypeChannelList:I

    .line 202
    invoke-virtual {v3}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v6

    if-eqz v6, :cond_13

    move v6, v4

    :goto_13
    iput-boolean v6, p0, Lcom/valups/protocol/glovane/DABConfig;->enableDrc:Z

    .line 208
    .end local v1    # "flag16":I
    .end local v2    # "flag8":I
    :goto_14
    return v4

    .restart local v2    # "flag8":I
    :cond_0
    move v6, v5

    .line 167
    goto/16 :goto_0

    :cond_1
    move v6, v5

    .line 168
    goto/16 :goto_1

    :cond_2
    move v6, v5

    .line 169
    goto/16 :goto_2

    :cond_3
    move v6, v5

    .line 170
    goto/16 :goto_3

    :cond_4
    move v6, v5

    .line 171
    goto/16 :goto_4

    .restart local v1    # "flag16":I
    :cond_5
    move v6, v5

    .line 180
    goto/16 :goto_5

    :cond_6
    move v6, v5

    .line 181
    goto/16 :goto_6

    :cond_7
    move v6, v5

    .line 182
    goto/16 :goto_7

    :cond_8
    move v6, v5

    .line 183
    goto/16 :goto_8

    :cond_9
    move v6, v5

    .line 184
    goto :goto_9

    :cond_a
    move v6, v5

    .line 185
    goto :goto_a

    :cond_b
    move v6, v5

    .line 186
    goto :goto_b

    :cond_c
    move v6, v5

    .line 187
    goto :goto_c

    :cond_d
    move v6, v5

    .line 188
    goto :goto_d

    :cond_e
    move v6, v5

    .line 189
    goto :goto_e

    :cond_f
    move v6, v5

    .line 190
    goto :goto_f

    :cond_10
    move v6, v5

    .line 191
    goto :goto_10

    .line 194
    :cond_11
    iget-object v6, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    const/4 v7, 0x0

    iput-boolean v7, v6, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enable:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_11

    .line 204
    .end local v1    # "flag16":I
    .end local v2    # "flag8":I
    :catch_0
    move-exception v0

    .line 205
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    move v4, v5

    .line 206
    goto :goto_14

    .end local v0    # "e":Ljava/io/IOException;
    .restart local v1    # "flag16":I
    .restart local v2    # "flag8":I
    :cond_12
    move v6, v5

    .line 198
    goto :goto_12

    :cond_13
    move v6, v5

    .line 202
    goto :goto_13
.end method

.method public toByteString()[B
    .locals 8

    .prologue
    const/4 v6, 0x1

    .line 88
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 89
    .local v3, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v4, Lcom/valups/io/ByteWriter;

    invoke-direct {v4, v3}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 92
    .local v4, "writer":Lcom/valups/io/ByteWriter;
    const/4 v2, 0x0

    .line 93
    .local v2, "flag8":B
    :try_start_0
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableTimeInfo:Z

    if-eqz v5, :cond_0

    .line 94
    int-to-byte v2, v6

    .line 95
    :cond_0
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableDls:Z

    if-eqz v5, :cond_1

    .line 96
    or-int/lit8 v5, v2, 0x8

    int-to-byte v2, v5

    .line 97
    :cond_1
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableDlplus:Z

    if-eqz v5, :cond_2

    .line 98
    or-int/lit8 v5, v2, 0x10

    int-to-byte v2, v5

    .line 99
    :cond_2
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableSls:Z

    if-eqz v5, :cond_3

    .line 100
    or-int/lit8 v5, v2, 0x20

    int-to-byte v2, v5

    .line 101
    :cond_3
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->enableIntelliText:Z

    if-eqz v5, :cond_4

    .line 102
    or-int/lit8 v5, v2, 0x40

    int-to-byte v2, v5

    .line 103
    :cond_4
    invoke-virtual {v4, v2}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 105
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->reportConfig:Lcom/valups/protocol/glovane/DABConfig$ReportConfig;

    iget v5, v5, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->period:I

    div-int/lit8 v5, v5, 0xa

    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 107
    iget v5, p0, Lcom/valups/protocol/glovane/DABConfig;->frequencyTable:I

    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 109
    const/4 v1, 0x0

    .line 110
    .local v1, "flag16":I
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enable:Z

    if-eqz v5, :cond_10

    .line 112
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableAlarm:Z

    if-eqz v5, :cond_5

    .line 113
    or-int/lit8 v1, v1, 0x1

    .line 114
    :cond_5
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableTraffic:Z

    if-eqz v5, :cond_6

    .line 115
    or-int/lit8 v1, v1, 0x2

    .line 116
    :cond_6
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enablePublicTransport:Z

    if-eqz v5, :cond_7

    .line 117
    or-int/lit8 v1, v1, 0x4

    .line 118
    :cond_7
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableWarning:Z

    if-eqz v5, :cond_8

    .line 119
    or-int/lit8 v1, v1, 0x8

    .line 120
    :cond_8
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableNews:Z

    if-eqz v5, :cond_9

    .line 121
    or-int/lit8 v1, v1, 0x10

    .line 122
    :cond_9
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableWeather:Z

    if-eqz v5, :cond_a

    .line 123
    or-int/lit8 v1, v1, 0x20

    .line 124
    :cond_a
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableEvent:Z

    if-eqz v5, :cond_b

    .line 125
    or-int/lit8 v1, v1, 0x40

    .line 126
    :cond_b
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableSpecialEvent:Z

    if-eqz v5, :cond_c

    .line 127
    or-int/lit16 v1, v1, 0x80

    .line 128
    :cond_c
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableProgramInfo:Z

    if-eqz v5, :cond_d

    .line 129
    or-int/lit16 v1, v1, 0x100

    .line 130
    :cond_d
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableSport:Z

    if-eqz v5, :cond_e

    .line 131
    or-int/lit16 v1, v1, 0x200

    .line 132
    :cond_e
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableFinancial:Z

    if-eqz v5, :cond_f

    .line 133
    or-int/lit16 v1, v1, 0x400

    .line 134
    :cond_f
    iget-object v5, p0, Lcom/valups/protocol/glovane/DABConfig;->announcementsConfig:Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;

    iget-boolean v5, v5, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->enableAutomaticPlay:Z

    if-eqz v5, :cond_10

    .line 135
    const v5, 0x8000

    or-int/2addr v1, v5

    .line 137
    :cond_10
    int-to-long v6, v1

    invoke-virtual {v4, v6, v7}, Lcom/valups/io/ByteWriter;->writeInt16(J)V

    .line 139
    iget v5, p0, Lcom/valups/protocol/glovane/DABConfig;->serviceFollowing:I

    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 141
    iget-boolean v5, p0, Lcom/valups/protocol/glovane/DABConfig;->enableSoftMute:Z

    if-eqz v5, :cond_11

    .line 142
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 146
    :goto_0
    iget v5, p0, Lcom/valups/protocol/glovane/DABConfig;->sortTypeChannelList:I

    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 148
    iget-boolean v5, p0, Lcom/valups/protocol/glovane/DABConfig;->enableDrc:Z

    if-eqz v5, :cond_12

    .line 149
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    :goto_1
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    .end local v1    # "flag16":I
    :goto_2
    return-object v5

    .line 144
    .restart local v1    # "flag16":I
    :cond_11
    const/4 v5, 0x0

    :try_start_1
    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 153
    .end local v1    # "flag16":I
    :catch_0
    move-exception v0

    .line 154
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 155
    const/4 v5, 0x0

    goto :goto_2

    .line 151
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v1    # "flag16":I
    :cond_12
    const/4 v5, 0x0

    :try_start_2
    invoke-virtual {v4, v5}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1
.end method
