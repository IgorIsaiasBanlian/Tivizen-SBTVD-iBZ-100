.class public Lcom/valups/cdcacm/CdcAcmReceiver;
.super Ljava/lang/Object;
.source "CdcAcmReceiver.java"


# static fields
.field static final TAG:Ljava/lang/String; = "CDC/ACM Device"


# instance fields
.field private devicename:Ljava/lang/String;

.field public in:Lcom/valups/cdcacm/AcmInputStream;

.field public out:Lcom/valups/cdcacm/AcmOutputStream;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    const-string v0, "/dev/ttyACM0"

    iput-object v0, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->devicename:Ljava/lang/String;

    .line 8
    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .prologue
    .line 35
    :try_start_0
    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->in:Lcom/valups/cdcacm/AcmInputStream;

    if-eqz v1, :cond_0

    .line 36
    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->in:Lcom/valups/cdcacm/AcmInputStream;

    invoke-virtual {v1}, Lcom/valups/cdcacm/AcmInputStream;->close()V

    .line 37
    :cond_0
    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->out:Lcom/valups/cdcacm/AcmOutputStream;

    if-eqz v1, :cond_1

    .line 38
    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->out:Lcom/valups/cdcacm/AcmOutputStream;

    invoke-virtual {v1}, Lcom/valups/cdcacm/AcmOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :cond_1
    :goto_0
    return-void

    .line 39
    :catch_0
    move-exception v0

    .line 40
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0
.end method

.method public connect()Z
    .locals 1

    .prologue
    .line 29
    const/4 v0, 0x1

    return v0
.end method

.method public initialize(Landroid/content/Context;)Z
    .locals 2
    .param p1, "c"    # Landroid/content/Context;

    .prologue
    .line 18
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->devicename:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 19
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 21
    new-instance v1, Lcom/valups/cdcacm/AcmInputStream;

    invoke-direct {v1}, Lcom/valups/cdcacm/AcmInputStream;-><init>()V

    iput-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->in:Lcom/valups/cdcacm/AcmInputStream;

    .line 22
    new-instance v1, Lcom/valups/cdcacm/AcmOutputStream;

    invoke-direct {v1}, Lcom/valups/cdcacm/AcmOutputStream;-><init>()V

    iput-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->out:Lcom/valups/cdcacm/AcmOutputStream;

    .line 24
    :cond_0
    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->in:Lcom/valups/cdcacm/AcmInputStream;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/valups/cdcacm/CdcAcmReceiver;->out:Lcom/valups/cdcacm/AcmOutputStream;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method
