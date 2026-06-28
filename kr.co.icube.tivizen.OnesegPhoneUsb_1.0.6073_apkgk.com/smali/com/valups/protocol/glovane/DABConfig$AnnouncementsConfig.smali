.class public Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;
.super Ljava/lang/Object;
.source "DABConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/protocol/glovane/DABConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AnnouncementsConfig"
.end annotation


# instance fields
.field public enable:Z

.field public enableAlarm:Z

.field public enableAutomaticPlay:Z

.field public enableEvent:Z

.field public enableFinancial:Z

.field public enableNews:Z

.field public enableProgramInfo:Z

.field public enablePublicTransport:Z

.field public enableSpecialEvent:Z

.field public enableSport:Z

.field public enableTraffic:Z

.field public enableWarning:Z

.field public enableWeather:Z

.field final synthetic this$0:Lcom/valups/protocol/glovane/DABConfig;


# direct methods
.method public constructor <init>(Lcom/valups/protocol/glovane/DABConfig;)V
    .locals 0

    .prologue
    .line 30
    iput-object p1, p0, Lcom/valups/protocol/glovane/DABConfig$AnnouncementsConfig;->this$0:Lcom/valups/protocol/glovane/DABConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
