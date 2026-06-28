.class public Lcom/valups/brengine/T1Message$Engine;
.super Ljava/lang/Object;
.source "T1Message.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/T1Message;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Engine"
.end annotation


# static fields
.field public static final SCAN_DONE:I = 0xbb9

.field public static final SCAN_PAUSE:I = 0xbbb

.field public static final SCAN_PROBE:I = 0xbba

.field public static final SCAN_PROGRESS:I = 0xbb8

.field public static final SETPARAM_RESULT:I = 0xbbc


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/T1Message;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/T1Message;)V
    .locals 0

    .prologue
    .line 67
    iput-object p1, p0, Lcom/valups/brengine/T1Message$Engine;->this$0:Lcom/valups/brengine/T1Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
