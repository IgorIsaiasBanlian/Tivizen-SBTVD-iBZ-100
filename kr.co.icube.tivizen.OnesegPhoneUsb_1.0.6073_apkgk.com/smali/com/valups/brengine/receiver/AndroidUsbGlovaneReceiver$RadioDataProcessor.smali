.class public Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;
.super Ljava/lang/Object;
.source "AndroidUsbGlovaneReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RadioDataProcessor"
.end annotation


# instance fields
.field public TAG:Ljava/lang/String;

.field private buffer:Ljava/io/ByteArrayOutputStream;

.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;Ljava/lang/String;)V
    .locals 1
    .param p2, "tag"    # Ljava/lang/String;

    .prologue
    .line 1190
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1194
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->buffer:Ljava/io/ByteArrayOutputStream;

    .line 1191
    iput-object p2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->TAG:Ljava/lang/String;

    .line 1192
    return-void
.end method


# virtual methods
.method public addData([BII)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 1201
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 1202
    return-void
.end method

.method public reset()V
    .locals 1

    .prologue
    .line 1197
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 1198
    return-void
.end method

.method public toByteArray()[B
    .locals 1

    .prologue
    .line 1205
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$RadioDataProcessor;->buffer:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method
