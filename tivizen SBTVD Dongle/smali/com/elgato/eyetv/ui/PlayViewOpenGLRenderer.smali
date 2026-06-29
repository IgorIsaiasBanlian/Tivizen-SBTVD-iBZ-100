.class public Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;
.super Landroid/view/TextureView;

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# instance fields
.field protected a:Lcom/elgato/eyetv/ui/bq;

.field protected b:Z

.field protected c:Z

.field protected d:Z

.field protected e:Lcom/elgato/eyetv/a/a;

.field protected f:Ljava/lang/Object;

.field protected g:Z

.field protected h:Lcom/elgato/eyetv/portablelib/a;

.field protected i:I

.field private j:Lcom/elgato/eyetv/ui/bk;

.field private k:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    iput-object v2, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->k:Landroid/os/Handler;

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->c:Z

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->d:Z

    iput-object v2, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f:Ljava/lang/Object;

    iput-boolean v1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->g:Z

    iput-object v2, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->h:Lcom/elgato/eyetv/portablelib/a;

    const/4 v0, -0x1

    iput v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->i:I

    invoke-virtual {p0, p0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    new-instance v0, Lcom/elgato/eyetv/ui/bp;

    invoke-direct {v0, p0}, Lcom/elgato/eyetv/ui/bp;-><init>(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->k:Landroid/os/Handler;

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)Lcom/elgato/eyetv/ui/bk;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->j:Lcom/elgato/eyetv/ui/bk;

    return-object v0
.end method

.method static synthetic b(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->k:Landroid/os/Handler;

    return-object v0
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public a(Lcom/elgato/eyetv/portablelib/a;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object p1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->h:Lcom/elgato/eyetv/portablelib/a;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->g:Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public b()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->c:Z

    return-void
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->c:Z

    return-void
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->c:Z

    return v0
.end method

.method public e()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->g:Z

    return-void
.end method

.method public f()Z
    .locals 1

    iget-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->g:Z

    return v0
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 1

    new-instance v0, Lcom/elgato/eyetv/ui/bq;

    invoke-direct {v0, p0, p1}, Lcom/elgato/eyetv/ui/bq;-><init>(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;Landroid/graphics/SurfaceTexture;)V

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a:Lcom/elgato/eyetv/ui/bq;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a:Lcom/elgato/eyetv/ui/bq;

    invoke-virtual {v0, p2, p3}, Lcom/elgato/eyetv/ui/bq;->a(II)V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a:Lcom/elgato/eyetv/ui/bq;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bq;->start()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a:Lcom/elgato/eyetv/ui/bq;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/bq;->interrupt()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a:Lcom/elgato/eyetv/ui/bq;

    const/4 v0, 0x0

    return v0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->a:Lcom/elgato/eyetv/ui/bq;

    invoke-virtual {v0, p2, p3}, Lcom/elgato/eyetv/ui/bq;->a(II)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public setDevice(Lcom/elgato/eyetv/a/a;)V
    .locals 2

    iget-object v1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object p1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setFragment(Lcom/elgato/eyetv/ui/bk;)V
    .locals 0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->j:Lcom/elgato/eyetv/ui/bk;

    return-void
.end method
