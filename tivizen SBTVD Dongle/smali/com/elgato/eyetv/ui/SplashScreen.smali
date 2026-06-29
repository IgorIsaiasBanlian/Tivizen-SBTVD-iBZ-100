.class public Lcom/elgato/eyetv/ui/SplashScreen;
.super Lcom/elgato/eyetv/ui/p;


# instance fields
.field public m:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/p;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/elgato/eyetv/ui/SplashScreen;->m:I

    return-void
.end method


# virtual methods
.method protected i()V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v1, Lcom/elgato/eyetv/ui/EyeTVMain;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SplashScreen;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/SplashScreen;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/SplashScreen;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-static {}, Lcom/elgato/eyetv/e;->a()Z

    move-result v0

    invoke-super {p0, p1}, Lcom/elgato/eyetv/ui/p;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/elgato/eyetv/a;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "http://www.elgato.com/"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SplashScreen;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/SplashScreen;->finish()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/elgato/eyetv/a;->b()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/SplashScreen;->i()V

    goto :goto_0

    :cond_2
    sget v0, Lcom/elgato/eyetv/n;->splashscreen:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SplashScreen;->setContentView(I)V

    sget v0, Lcom/elgato/eyetv/m;->button_ok:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-eqz v0, :cond_3

    new-instance v1, Lcom/elgato/eyetv/ui/ds;

    invoke-direct {v1, p0}, Lcom/elgato/eyetv/ui/ds;-><init>(Lcom/elgato/eyetv/ui/SplashScreen;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    sget v0, Lcom/elgato/eyetv/m;->button_tell_us:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/elgato/eyetv/ui/dt;

    invoke-direct {v1, p0, v0}, Lcom/elgato/eyetv/ui/dt;-><init>(Lcom/elgato/eyetv/ui/SplashScreen;Landroid/widget/Button;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 3

    const/4 v2, 0x1

    invoke-super {p0}, Lcom/elgato/eyetv/ui/p;->onResume()V

    invoke-static {}, Lcom/elgato/eyetv/a;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/elgato/eyetv/m;->splash_screen_inner:I

    invoke-virtual {p0, v0}, Lcom/elgato/eyetv/ui/SplashScreen;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    sget v1, Lcom/elgato/eyetv/i;->hyperspace_jump:I

    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    new-instance v2, Lcom/elgato/eyetv/ui/dv;

    invoke-direct {v2, p0}, Lcom/elgato/eyetv/ui/dv;-><init>(Lcom/elgato/eyetv/ui/SplashScreen;)V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :goto_0
    return-void

    :cond_0
    sget v0, Lcom/elgato/eyetv/m;->device_welcome:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;IZ)V

    sget v0, Lcom/elgato/eyetv/m;->device_not_supported:I

    invoke-static {p0, v0, v2}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;IZ)V

    sget v0, Lcom/elgato/eyetv/m;->device_not_supported_buttons:I

    invoke-static {p0, v0, v2}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;IZ)V

    sget v0, Lcom/elgato/eyetv/m;->button_tell_us:I

    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/SplashScreen;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/elgato/eyetv/d/i;->a(Landroid/content/Context;)Z

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/elgato/eyetv/d/a;->a(Landroid/app/Activity;IZ)V

    goto :goto_0
.end method
