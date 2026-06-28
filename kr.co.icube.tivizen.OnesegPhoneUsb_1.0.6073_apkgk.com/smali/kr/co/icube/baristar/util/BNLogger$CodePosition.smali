.class public Lkr/co/icube/baristar/util/BNLogger$CodePosition;
.super Ljava/lang/Object;
.source "BNLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/baristar/util/BNLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CodePosition"
.end annotation


# instance fields
.field public className:Ljava/lang/String;

.field public fileName:Ljava/lang/String;

.field public lineNumber:I

.field public methodName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
