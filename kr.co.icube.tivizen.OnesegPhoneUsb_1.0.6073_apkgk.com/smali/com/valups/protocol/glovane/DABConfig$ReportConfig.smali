.class public Lcom/valups/protocol/glovane/DABConfig$ReportConfig;
.super Ljava/lang/Object;
.source "DABConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/DABConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ReportConfig"
.end annotation


# instance fields
.field public enableDlplus:Z

.field public enableDls:Z

.field public enableIntelliText:Z

.field public enableSls:Z

.field public enableTimeInfo:Z

.field public period:I

.field final synthetic this$0:Lcom/valups/protocol/glovane/DABConfig;


# direct methods
.method public constructor <init>(Lcom/valups/protocol/glovane/DABConfig;)V
    .locals 0

    .prologue
    .line 11
    iput-object p1, p0, Lcom/valups/protocol/glovane/DABConfig$ReportConfig;->this$0:Lcom/valups/protocol/glovane/DABConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
