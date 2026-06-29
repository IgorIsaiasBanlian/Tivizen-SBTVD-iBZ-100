.class Lcom/elgato/eyetv/ui/bq;
.super Ljava/lang/Thread;


# instance fields
.field a:I

.field b:I

.field protected c:J

.field protected d:S

.field protected e:J

.field protected f:F

.field final synthetic g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

.field private final h:Landroid/graphics/SurfaceTexture;

.field private i:Ljavax/microedition/khronos/egl/EGL10;

.field private j:Ljavax/microedition/khronos/egl/EGLDisplay;

.field private k:Ljavax/microedition/khronos/egl/EGLContext;

.field private l:Ljavax/microedition/khronos/egl/EGLSurface;


# direct methods
.method constructor <init>(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;Landroid/graphics/SurfaceTexture;)V
    .locals 3

    const-wide/16 v1, 0x0

    iput-object p1, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-wide v1, p0, Lcom/elgato/eyetv/ui/bq;->c:J

    const/4 v0, 0x0

    iput-short v0, p0, Lcom/elgato/eyetv/ui/bq;->d:S

    iput-wide v1, p0, Lcom/elgato/eyetv/ui/bq;->e:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    iput-object p2, p0, Lcom/elgato/eyetv/ui/bq;->h:Landroid/graphics/SurfaceTexture;

    return-void
.end method

.method private b()V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->k:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroyContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLContext;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->l:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v0, v1, v2}, Ljavax/microedition/khronos/egl/EGL10;->eglDestroySurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    iput-object v3, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    iput-object v3, p0, Lcom/elgato/eyetv/ui/bq;->k:Ljavax/microedition/khronos/egl/EGLContext;

    iput-object v3, p0, Lcom/elgato/eyetv/ui/bq;->l:Ljavax/microedition/khronos/egl/EGLSurface;

    iput-object v3, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    goto :goto_0
.end method

.method private c()V
    .locals 9

    const/4 v3, 0x5

    const/4 v6, 0x0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->b()V

    invoke-static {}, Ljavax/microedition/khronos/egl/EGLContext;->getEGL()Ljavax/microedition/khronos/egl/EGL;

    move-result-object v0

    check-cast v0, Ljavax/microedition/khronos/egl/EGL10;

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    sget-object v1, Ljavax/microedition/khronos/egl/EGL10;->EGL_DEFAULT_DISPLAY:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglGetDisplay(Ljava/lang/Object;)Ljavax/microedition/khronos/egl/EGLDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->d()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    invoke-interface {v1, v2, v0}, Ljavax/microedition/khronos/egl/EGL10;->eglInitialize(Ljavax/microedition/khronos/egl/EGLDisplay;[I)Z

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->d()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    const/4 v4, 0x6

    move-object v0, p0

    move v5, v3

    move v7, v6

    move v8, v6

    invoke-virtual/range {v0 .. v8}, Lcom/elgato/eyetv/ui/bq;->a(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;IIIIII)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object v0

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->d()V

    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    sget-object v4, Ljavax/microedition/khronos/egl/EGL10;->EGL_NO_CONTEXT:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v2, v3, v0, v4, v1}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateContext(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljavax/microedition/khronos/egl/EGLContext;[I)Ljavax/microedition/khronos/egl/EGLContext;

    move-result-object v1

    iput-object v1, p0, Lcom/elgato/eyetv/ui/bq;->k:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->d()V

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->h:Landroid/graphics/SurfaceTexture;

    const/4 v4, 0x0

    invoke-interface {v1, v2, v0, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglCreateWindowSurface(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;Ljava/lang/Object;[I)Ljavax/microedition/khronos/egl/EGLSurface;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/ui/bq;->l:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->d()V

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->l:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->l:Ljavax/microedition/khronos/egl/EGLSurface;

    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->k:Ljavax/microedition/khronos/egl/EGLContext;

    invoke-interface {v0, v1, v2, v3, v4}, Ljavax/microedition/khronos/egl/EGL10;->eglMakeCurrent(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLSurface;Ljavax/microedition/khronos/egl/EGLContext;)Z

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->d()V

    :cond_0
    return-void

    nop

    :array_0
    .array-data 4
        0x3098
        0x2
        0x3038
    .end array-data
.end method

.method private d()V
    .locals 4

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-eqz v0, :cond_0

    const-string v1, "GLTextureView"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GL error = 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Landroid/opengl/GLUtils;->getEGLErrorString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/elgato/eyetv/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;IIIIII)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 13

    const/16 v0, 0xf

    new-array v2, v0, [I

    const/4 v0, 0x0

    const/16 v1, 0x3040

    aput v1, v2, v0

    const/4 v0, 0x1

    const/4 v1, 0x4

    aput v1, v2, v0

    const/4 v0, 0x2

    const/16 v1, 0x3024

    aput v1, v2, v0

    const/4 v0, 0x3

    aput p3, v2, v0

    const/4 v0, 0x4

    const/16 v1, 0x3023

    aput v1, v2, v0

    const/4 v0, 0x5

    aput p4, v2, v0

    const/4 v0, 0x6

    const/16 v1, 0x3022

    aput v1, v2, v0

    const/4 v0, 0x7

    aput p5, v2, v0

    const/16 v0, 0x8

    const/16 v1, 0x3021

    aput v1, v2, v0

    const/16 v0, 0x9

    aput p6, v2, v0

    const/16 v0, 0xa

    const/16 v1, 0x3025

    aput v1, v2, v0

    const/16 v0, 0xb

    aput p7, v2, v0

    const/16 v0, 0xc

    const/16 v1, 0x3026

    aput v1, v2, v0

    const/16 v0, 0xd

    aput p8, v2, v0

    const/16 v0, 0xe

    const/16 v1, 0x3038

    aput v1, v2, v0

    const/4 v0, 0x1

    new-array v11, v0, [I

    const/4 v0, 0x1

    new-array v5, v0, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    const/4 v0, 0x0

    aget v4, v5, v0

    new-array v3, v4, [Ljavax/microedition/khronos/egl/EGLConfig;

    move-object v0, p1

    move-object v1, p2

    invoke-interface/range {v0 .. v5}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    const/4 v4, 0x0

    const/16 v1, 0x3e8

    array-length v12, v3

    const/4 v0, 0x0

    move v10, v0

    :goto_0
    if-ge v10, v12, :cond_6

    aget-object v2, v3, v10

    const/16 v0, 0x3024

    invoke-interface {p1, p2, v2, v0, v11}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    aget v0, v11, v0

    :goto_1
    const/16 v5, 0x3023

    invoke-interface {p1, p2, v2, v5, v11}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x0

    aget v5, v11, v5

    :goto_2
    const/16 v6, 0x3022

    invoke-interface {p1, p2, v2, v6, v11}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v6

    if-eqz v6, :cond_2

    const/4 v6, 0x0

    aget v6, v11, v6

    :goto_3
    const/16 v7, 0x3021

    invoke-interface {p1, p2, v2, v7, v11}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v7, 0x0

    aget v7, v11, v7

    :goto_4
    const/16 v8, 0x3025

    invoke-interface {p1, p2, v2, v8, v11}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v8

    if-eqz v8, :cond_4

    const/4 v8, 0x0

    aget v8, v11, v8

    :goto_5
    const/16 v9, 0x3026

    invoke-interface {p1, p2, v2, v9, v11}, Ljavax/microedition/khronos/egl/EGL10;->eglGetConfigAttrib(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v9

    if-eqz v9, :cond_5

    const/4 v9, 0x0

    aget v9, v11, v9

    :goto_6
    sub-int v0, v0, p3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    sub-int v5, v5, p4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/2addr v0, v5

    sub-int v5, v6, p5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/2addr v0, v5

    sub-int v5, v7, p6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/2addr v0, v5

    sub-int v5, v8, p7

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/2addr v0, v5

    sub-int v5, v9, p8

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    add-int/2addr v0, v5

    if-ge v0, v1, :cond_7

    move-object v1, v2

    :goto_7
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    move-object v4, v1

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    goto :goto_4

    :cond_4
    const/4 v8, 0x0

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    goto :goto_6

    :cond_6
    return-object v4

    :cond_7
    move v0, v1

    move-object v1, v4

    goto :goto_7
.end method

.method public a()V
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    long-to-float v2, v0

    iget-wide v3, p0, Lcom/elgato/eyetv/ui/bq;->c:J

    long-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    add-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/bq;->c:J

    iget v2, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    iget-short v3, p0, Lcom/elgato/eyetv/ui/bq;->d:S

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    const/4 v2, 0x0

    iput-short v2, p0, Lcom/elgato/eyetv/ui/bq;->d:S

    :cond_0
    long-to-float v2, v0

    iget-wide v3, p0, Lcom/elgato/eyetv/ui/bq;->e:J

    long-to-float v3, v3

    const v4, 0x453b8000    # 3000.0f

    add-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    iput-wide v0, p0, Lcom/elgato/eyetv/ui/bq;->e:J

    iget v0, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr v0, v1

    iput v0, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    const-string v0, "GLTextureView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FPS: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    invoke-static {v2}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/elgato/eyetv/g;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/elgato/eyetv/ui/bq;->f:F

    :cond_1
    iget-short v0, p0, Lcom/elgato/eyetv/ui/bq;->d:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/elgato/eyetv/ui/bq;->d:S

    return-void
.end method

.method public a(II)V
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v1, v0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    iput p1, p0, Lcom/elgato/eyetv/ui/bq;->a:I

    iput p2, p0, Lcom/elgato/eyetv/ui/bq;->b:I

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public run()V
    .locals 10

    const/4 v9, 0x1

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->c()V

    :goto_0
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bq;->isInterrupted()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_6

    iget-object v2, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v2, v2, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->f:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-boolean v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-boolean v4, v4, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    if-ne v9, v4, :cond_0

    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v4, v4, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    const/4 v5, 0x2

    iget v6, p0, Lcom/elgato/eyetv/ui/bq;->a:I

    iget v7, p0, Lcom/elgato/eyetv/ui/bq;->b:I

    invoke-virtual {v4, v5, v6, v7}, Lcom/elgato/eyetv/a/a;->a(III)V

    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v5, 0x0

    iput-boolean v5, v4, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b:Z

    :cond_0
    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-boolean v4, v4, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->c:Z

    if-eq v9, v4, :cond_1

    if-ne v9, v3, :cond_3

    :cond_1
    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v1, v1, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v1}, Lcom/elgato/eyetv/a/a;->m()I

    move-result v1

    if-gtz v1, :cond_2

    if-ne v9, v3, :cond_3

    :cond_2
    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v3}, Lcom/elgato/eyetv/a/a;->l()Z

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->i:Ljavax/microedition/khronos/egl/EGL10;

    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->j:Ljavax/microedition/khronos/egl/EGLDisplay;

    iget-object v5, p0, Lcom/elgato/eyetv/ui/bq;->l:Ljavax/microedition/khronos/egl/EGLSurface;

    invoke-interface {v3, v4, v5}, Ljavax/microedition/khronos/egl/EGL10;->eglSwapBuffers(Ljavax/microedition/khronos/egl/EGLDisplay;Ljavax/microedition/khronos/egl/EGLSurface;)Z

    if-lez v1, :cond_3

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->d:Z

    :cond_3
    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-boolean v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->g:Z

    if-ne v9, v3, :cond_5

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-boolean v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->d:Z

    if-ne v9, v3, :cond_5

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->e:Lcom/elgato/eyetv/a/a;

    invoke-virtual {v3}, Lcom/elgato/eyetv/a/a;->m()I

    move-result v3

    const-string v4, "screenshot"

    const-string v5, "screenshot for frameId=%d. mLastFrameId=%d"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    const/4 v7, 0x1

    iget-object v8, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget v8, v8, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->i:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/elgato/eyetv/g;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iput v3, v4, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->i:I

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->h:Lcom/elgato/eyetv/portablelib/a;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    iget-object v3, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->h:Lcom/elgato/eyetv/portablelib/a;

    iget v4, p0, Lcom/elgato/eyetv/ui/bq;->a:I

    iget v5, p0, Lcom/elgato/eyetv/ui/bq;->b:I

    invoke-virtual {v3, v4, v5}, Lcom/elgato/eyetv/portablelib/a;->a(II)V

    :cond_4
    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->g:Z

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v4, 0x0

    iput-boolean v4, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->d:Z

    iget-object v3, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    const/4 v4, 0x0

    iput-object v4, v3, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->h:Lcom/elgato/eyetv/portablelib/a;

    :cond_5
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_6
    if-nez v0, :cond_7

    if-gtz v1, :cond_7

    const/16 v0, 0xf

    invoke-static {v0}, Lcom/elgato/eyetv/d/p;->a(I)Z

    move-result v0

    :cond_7
    if-ne v9, v0, :cond_8

    invoke-direct {p0}, Lcom/elgato/eyetv/ui/bq;->b()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_8
    if-lez v1, :cond_9

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-virtual {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-static {v0}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/ui/bq;->g:Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;

    invoke-static {v1}, Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;->b(Lcom/elgato/eyetv/ui/PlayViewOpenGLRenderer;)Landroid/os/Handler;

    move-result-object v1

    const/16 v2, 0x4d2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_9
    invoke-virtual {p0}, Lcom/elgato/eyetv/ui/bq;->a()V

    goto/16 :goto_0
.end method
