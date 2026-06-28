.class public Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;
.super Ljava/lang/Object;
.source "AndroidUsbGlovaneReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MutableInteger"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

.field public value:I


# direct methods
.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;I)V
    .locals 0
    .param p2, "i"    # I

    .prologue
    .line 1416
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;->this$0:Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;->value:I

    return-void
.end method


# virtual methods
.method public intValue()I
    .locals 1

    .prologue
    .line 1418
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbGlovaneReceiver$MutableInteger;->value:I

    return v0
.end method
