.class public Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;
.super Ljava/lang/Object;
.source "AndroidUsbSianoReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/usbhost/AndroidUsbSianoReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MutableInteger"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

.field public value:I


# direct methods
.method public constructor <init>(Lcom/valups/usbhost/AndroidUsbSianoReceiver;I)V
    .locals 0
    .param p2, "i"    # I

    .prologue
    .line 841
    iput-object p1, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->this$0:Lcom/valups/usbhost/AndroidUsbSianoReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    return-void
.end method


# virtual methods
.method public intValue()I
    .locals 1

    .prologue
    .line 843
    iget v0, p0, Lcom/valups/usbhost/AndroidUsbSianoReceiver$MutableInteger;->value:I

    return v0
.end method
