.class public Lcom/valups/brengine/BREngine$DeviceFinder;
.super Ljava/lang/Object;
.source "BREngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/valups/brengine/BREngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DeviceFinder"
.end annotation


# static fields
.field public static final DF_SATIP_SSDP:I = 0x10

.field public static final DF_TIVIZEN_BROADCAST:I = 0x2

.field public static final DF_TIVIZEN_HTTP:I = 0x1

.field public static final DF_TIVIZEN_SSDP:I = 0x4

.field public static final DT_SATIP_DVBS:I = 0x2

.field public static final DT_SATIP_DVBT:I = 0x3

.field public static final DT_TIVIZEN:I = 0x1


# instance fields
.field final synthetic this$0:Lcom/valups/brengine/BREngine;


# direct methods
.method public constructor <init>(Lcom/valups/brengine/BREngine;)V
    .locals 0

    .prologue
    .line 1314
    iput-object p1, p0, Lcom/valups/brengine/BREngine$DeviceFinder;->this$0:Lcom/valups/brengine/BREngine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
