.class public Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;
.super Ljava/lang/Object;
.source "AndroidUsbSonyReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MutableInteger"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

.field public value:I


# direct methods
.method public constructor <init>(Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;I)V
    .locals 0
    .param p2, "i"    # I

    .prologue
    .line 298
    iput-object p1, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;->this$0:Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;->value:I

    return-void
.end method


# virtual methods
.method public intValue()I
    .locals 1

    .prologue
    .line 300
    iget v0, p0, Lcom/valups/brengine/receiver/AndroidUsbSonyReceiver$MutableInteger;->value:I

    return v0
.end method
