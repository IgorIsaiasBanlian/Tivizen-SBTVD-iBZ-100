.class Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;
.super Ljava/io/OutputStream;
.source "AndroidAtscmhUsbReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StreamBufferOutputStream"
.end annotation


# instance fields
.field private streamBuffer:Lcom/valups/util/StreamBuffer;

.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;)V
    .locals 0

    .prologue
    .line 44
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;->this$0:Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 46
    return-void
.end method

.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;Lcom/valups/util/StreamBuffer;)V
    .locals 0
    .param p2, "buffer"    # Lcom/valups/util/StreamBuffer;

    .prologue
    .line 48
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;->this$0:Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 49
    iput-object p2, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;->streamBuffer:Lcom/valups/util/StreamBuffer;

    .line 50
    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 4
    .param p1, "oneByte"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 59
    new-array v0, v3, [B

    .line 60
    .local v0, "byte1":[B
    int-to-byte v1, p1

    aput-byte v1, v0, v2

    .line 61
    iget-object v1, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;->streamBuffer:Lcom/valups/util/StreamBuffer;

    invoke-virtual {v1, v0, v2, v3}, Lcom/valups/util/StreamBuffer;->write([BII)I

    .line 62
    return-void
.end method

.method public write([BII)V
    .locals 1
    .param p1, "data"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .prologue
    .line 54
    iget-object v0, p0, Lcom/valups/brengine/receiver/AndroidAtscmhUsbReceiver$StreamBufferOutputStream;->streamBuffer:Lcom/valups/util/StreamBuffer;

    invoke-virtual {v0, p1, p2, p3}, Lcom/valups/util/StreamBuffer;->write([BII)I

    .line 55
    return-void
.end method
