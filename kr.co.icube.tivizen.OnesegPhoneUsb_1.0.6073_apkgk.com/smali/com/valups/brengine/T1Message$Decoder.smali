.class public Lcom/valups/brengine/T1Message$Decoder;
.super Ljava/lang/Object;
.source "T1Message.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/T1Message;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Decoder"
.end annotation


# static fields
.field public static final AUDIO_STARTED:I = 0x4b1

.field public static final AUDIO_STOPPED:I = 0x4b2

.field public static final SURFACE_CHANGED:I = 0x4b5

.field public static final VIDEO_RES_CHANGED:I = 0x4b0

.field public static final VIDEO_STARTED:I = 0x4b3

.field public static final VIDEO_STOPPED:I = 0x4b4


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/T1Message;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/T1Message;)V
    .locals 0

    .prologue
    .line 41
    iput-object p1, p0, Lcom/valups/brengine/T1Message$Decoder;->this$0:Lcom/valups/brengine/T1Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
