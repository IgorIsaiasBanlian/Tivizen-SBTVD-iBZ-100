.class Lcom/elgato/eyetv/ui/dv;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/SplashScreen;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/SplashScreen;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/dv;->a:Lcom/elgato/eyetv/ui/SplashScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/dv;->a:Lcom/elgato/eyetv/ui/SplashScreen;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/SplashScreen;->i()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
