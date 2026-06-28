.class public interface abstract Lcom/valups/transport/AbstractReceiver;
.super Ljava/lang/Object;
.source "AbstractReceiver.java"


# virtual methods
.method public abstract connectReceiver()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract finalizeIO()V
.end method

.method public abstract initializeIO()V
.end method

.method public abstract readCommandPacket()Lcom/valups/protocol/siano/CommandPacket;
.end method

.method public abstract releaseCommandPacket(Lcom/valups/protocol/siano/CommandPacket;)V
.end method

.method public abstract resetIO()V
.end method

.method public abstract writeOutput([B)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
