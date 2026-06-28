.class Lcom/valups/player/AudioTrackPlayer$1;
.super Ljava/lang/Object;
.source "AudioRenderer.java"

# interfaces
.implements Landroid/media/AudioTrack$OnPlaybackPositionUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/valups/player/AudioTrackPlayer;->CreateAudioTrack()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/valups/player/AudioTrackPlayer;


# direct methods
.method constructor <init>(Lcom/valups/player/AudioTrackPlayer;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/valups/player/AudioTrackPlayer$1;->this$0:Lcom/valups/player/AudioTrackPlayer;

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMarkerReached(Landroid/media/AudioTrack;)V
    .locals 0
    .param p1, "track"    # Landroid/media/AudioTrack;

    .prologue
    .line 184
    return-void
.end method

.method public onPeriodicNotification(Landroid/media/AudioTrack;)V
    .locals 4
    .param p1, "track"    # Landroid/media/AudioTrack;

    .prologue
    .line 190
    iget-object v0, p0, Lcom/valups/player/AudioTrackPlayer$1;->this$0:Lcom/valups/player/AudioTrackPlayer;

    invoke-static {v0}, Lcom/valups/player/AudioTrackPlayer;->access$0(Lcom/valups/player/AudioTrackPlayer;)I

    move-result v1

    iget-object v2, p0, Lcom/valups/player/AudioTrackPlayer$1;->this$0:Lcom/valups/player/AudioTrackPlayer;

    invoke-static {v2}, Lcom/valups/player/AudioTrackPlayer;->access$1(Lcom/valups/player/AudioTrackPlayer;)I

    move-result v2

    iget-object v3, p0, Lcom/valups/player/AudioTrackPlayer$1;->this$0:Lcom/valups/player/AudioTrackPlayer;

    invoke-static {v3}, Lcom/valups/player/AudioTrackPlayer;->access$2(Lcom/valups/player/AudioTrackPlayer;)I

    move-result v3

    div-int/2addr v2, v3

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/valups/player/AudioTrackPlayer;->access$3(Lcom/valups/player/AudioTrackPlayer;I)V

    .line 192
    return-void
.end method
