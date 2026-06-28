.class public Lcom/valups/brengine/T1Message$Writer;
.super Ljava/lang/Object;
.source "T1Message.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/T1Message;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Writer"
.end annotation


# static fields
.field public static final FILE_TOO_LARGE:I = 0xfa1

.field public static final STORAGE_LACK:I = 0xfa0


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/T1Message;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/T1Message;)V
    .locals 0

    .prologue
    .line 5
    iput-object p1, p0, Lcom/valups/brengine/T1Message$Writer;->this$0:Lcom/valups/brengine/T1Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
