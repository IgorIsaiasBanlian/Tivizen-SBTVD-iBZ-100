.class public Lcom/valups/brengine/T1Message$Demux;
.super Ljava/lang/Object;
.source "T1Message.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/T1Message;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Demux"
.end annotation


# static fields
.field public static final EIT_UPDATED:I = 0x7d8

.field public static final NIT_COMPLETED:I = 0x7d6

.field public static final PAT_COMPLETED:I = 0x7d3

.field public static final PMT_COMPLETED:I = 0x7d4

.field public static final PMT_UPDATED:I = 0x7d7

.field public static final POLSAT_DELETE_MESSAGE:I = 0xb56

.field public static final POLSAT_POPUP_MESSAGE:I = 0xb54

.field public static final POLSAT_SAVE_MESSAGE:I = 0xb57

.field public static final POLSAT_SCROLL_MESSAGE:I = 0xb55

.field public static final PROGRAM_CHANGED:I = 0x7d2

.field public static final PSI_UPDATED:I = 0x7da

.field public static final SDT_COMPLETED:I = 0x7d5

.field public static final START:I = 0x7d0

.field public static final STOP:I = 0x7d1


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/T1Message;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/T1Message;)V
    .locals 0

    .prologue
    .line 50
    iput-object p1, p0, Lcom/valups/brengine/T1Message$Demux;->this$0:Lcom/valups/brengine/T1Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
