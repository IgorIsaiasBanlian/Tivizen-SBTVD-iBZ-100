.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;
.super Landroid/telephony/PhoneStateListener;
.source "AppDelegate.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private muted:Z

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)V
    .locals 1

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .line 554
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    .line 556
    const/4 v0, 0x0

    iput-boolean v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->muted:Z

    return-void
.end method


# virtual methods
.method public onCallStateChanged(ILjava/lang/String;)V
    .locals 7
    .param p1, "state"    # I
    .param p2, "incomingNumber"    # Ljava/lang/String;

    .prologue
    const/4 v6, 0x3

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 559
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 561
    .local v0, "audioManager":Landroid/media/AudioManager;
    const-string v1, "CALL STATE CHANGED"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "call state [state : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 563
    if-nez v0, :cond_1

    .line 589
    :cond_0
    :goto_0
    return-void

    .line 567
    :cond_1
    if-nez p1, :cond_2

    .line 568
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->muted:Z

    if-eqz v1, :cond_2

    .line 570
    invoke-virtual {v0, v6, v4}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    .line 571
    iput-boolean v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->muted:Z

    .line 581
    :cond_2
    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    .line 582
    iget-boolean v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->muted:Z

    if-nez v1, :cond_0

    .line 584
    invoke-virtual {v0, v6, v5}, Landroid/media/AudioManager;->setStreamMute(IZ)V

    .line 585
    iput-boolean v5, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate$4;->muted:Z

    goto :goto_0
.end method
