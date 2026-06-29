.class Lcom/elgato/eyetv/ui/ec;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/eb;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/eb;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ec;->a:Lcom/elgato/eyetv/ui/eb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ec;->a:Lcom/elgato/eyetv/ui/eb;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/eb;->a(Lcom/elgato/eyetv/ui/eb;)V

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
