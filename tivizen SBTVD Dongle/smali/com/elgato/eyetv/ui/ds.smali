.class Lcom/elgato/eyetv/ui/ds;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/ui/SplashScreen;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/SplashScreen;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/ds;->a:Lcom/elgato/eyetv/ui/SplashScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/ds;->a:Lcom/elgato/eyetv/ui/SplashScreen;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/SplashScreen;->finish()V

    return-void
.end method
