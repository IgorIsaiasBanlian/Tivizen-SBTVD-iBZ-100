.class Lcom/elgato/eyetv/ui/cb;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/bv;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/bv;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/cb;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 5

    const/4 v4, 0x0

    const/4 v0, 0x1

    if-ne v0, p3, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cb;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/bv;->d(Lcom/elgato/eyetv/ui/bv;)Landroid/media/AudioManager;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/cb;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/bv;->b(Lcom/elgato/eyetv/ui/bv;)I

    move-result v1

    iget-object v2, p0, Lcom/elgato/eyetv/ui/cb;->a:Lcom/elgato/eyetv/ui/bv;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/cb;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-static {v3}, Lcom/elgato/eyetv/ui/bv;->c(Lcom/elgato/eyetv/ui/bv;)Landroid/widget/SeekBar;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getProgress()I

    move-result v3

    invoke-static {v2, v3}, Lcom/elgato/eyetv/ui/bv;->a(Lcom/elgato/eyetv/ui/bv;I)I

    move-result v2

    invoke-virtual {v0, v1, v2, v4}, Landroid/media/AudioManager;->setStreamVolume(III)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/cb;->a:Lcom/elgato/eyetv/ui/bv;

    invoke-virtual {v0, v4}, Lcom/elgato/eyetv/ui/bv;->a(Z)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
