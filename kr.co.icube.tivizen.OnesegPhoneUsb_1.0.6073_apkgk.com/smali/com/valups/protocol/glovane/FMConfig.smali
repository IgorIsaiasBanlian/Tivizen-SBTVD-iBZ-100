.class public Lcom/valups/protocol/glovane/FMConfig;
.super Ljava/lang/Object;
.source "FMConfig.java"


# static fields
.field public static final FREQUENCY_STEP_100KHZ:I = 0x1

.field public static final FREQUENCY_STEP_50KHZ:I


# instance fields
.field public deemphasisTimeConstant:I

.field public forceMono:I

.field public frequencyEnd_kHz:I

.field public frequencyStart_kHz:I

.field public frequencyStep:I

.field public rdsOption:I

.field public signalStatusPeriod_msec:I

.field public softMuteOption:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public parseFrom([BII)Z
    .locals 4
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 45
    new-instance v1, Lcom/valups/io/ByteArrayReader;

    invoke-direct {v1, p1, p2, p3}, Lcom/valups/io/ByteArrayReader;-><init>([BII)V

    .line 47
    .local v1, "reader":Lcom/valups/io/ByteArrayReader;
    :try_start_0
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    mul-int/lit8 v2, v2, 0xa

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->signalStatusPeriod_msec:I

    .line 48
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->frequencyStep:I

    .line 49
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->frequencyStart_kHz:I

    .line 50
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->readInt32()J

    move-result-wide v2

    long-to-int v2, v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->frequencyEnd_kHz:I

    .line 51
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->forceMono:I

    .line 52
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->rdsOption:I

    .line 53
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->deemphasisTimeConstant:I

    .line 54
    invoke-virtual {v1}, Lcom/valups/io/ByteArrayReader;->read()I

    move-result v2

    iput v2, p0, Lcom/valups/protocol/glovane/FMConfig;->softMuteOption:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    const/4 v2, 0x1

    :goto_0
    return v2

    .line 55
    :catch_0
    move-exception v0

    .line 56
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 57
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public toByteArray()[B
    .locals 6

    .prologue
    .line 25
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 26
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    new-instance v2, Lcom/valups/io/ByteWriter;

    invoke-direct {v2, v1}, Lcom/valups/io/ByteWriter;-><init>(Ljava/io/OutputStream;)V

    .line 28
    .local v2, "writer":Lcom/valups/io/ByteWriter;
    :try_start_0
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->signalStatusPeriod_msec:I

    div-int/lit8 v3, v3, 0xa

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 29
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->frequencyStep:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 30
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->frequencyStart_kHz:I

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V

    .line 31
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->frequencyEnd_kHz:I

    int-to-long v4, v3

    invoke-virtual {v2, v4, v5}, Lcom/valups/io/ByteWriter;->writeInt32(J)V

    .line 32
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->forceMono:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 33
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->rdsOption:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 34
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->deemphasisTimeConstant:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V

    .line 35
    iget v3, p0, Lcom/valups/protocol/glovane/FMConfig;->softMuteOption:I

    invoke-virtual {v2, v3}, Lcom/valups/io/ByteWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    :goto_0
    return-object v3

    .line 36
    :catch_0
    move-exception v0

    .line 37
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 38
    const/4 v3, 0x0

    goto :goto_0
.end method
