.class public Lcom/valups/oneseg/caption/CommonCaptionRenderer;
.super Ljava/lang/Object;
.source "CommonCaptionRenderer.java"


# static fields
.field static final TAG:Ljava/lang/String; = "CommonCaptionRenderer"


# instance fields
.field private autoClearTime:I

.field private captionClear:Ljava/lang/Runnable;

.field private captionHandler:Landroid/os/Handler;

.field private captionString:Ljava/lang/String;

.field private captionView:Landroid/widget/TextView;

.field private isPaused:Z

.field private lastRenderCounter:I

.field private parentView:Landroid/view/ViewGroup;

.field private secondCounter:I

.field private terminateClear:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/Object;)V
    .locals 5
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "parent"    # Landroid/view/ViewGroup;
    .param p3, "viewTag"    # Ljava/lang/Object;

    .prologue
    const/4 v4, -0x1

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v1, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;

    invoke-direct {v1, p0}, Lcom/valups/oneseg/caption/CommonCaptionRenderer$1;-><init>(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)V

    iput-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionHandler:Landroid/os/Handler;

    .line 38
    new-instance v1, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;

    invoke-direct {v1, p0}, Lcom/valups/oneseg/caption/CommonCaptionRenderer$2;-><init>(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)V

    iput-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionClear:Ljava/lang/Runnable;

    .line 69
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    .line 70
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setCursorVisible(Z)V

    .line 71
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 72
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    const/4 v2, 0x1

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 73
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 77
    .local v0, "tvParams":Landroid/widget/FrameLayout$LayoutParams;
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    const/16 v2, 0x31

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 79
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 81
    iput-object p2, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->parentView:Landroid/view/ViewGroup;

    .line 82
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->parentView:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 84
    const/16 v1, 0x14

    iput v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->autoClearTime:I

    .line 85
    return-void
.end method

.method static synthetic access$0(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Landroid/widget/TextView;
    .locals 1

    .prologue
    .line 17
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionString:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)I
    .locals 1

    .prologue
    .line 19
    iget v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->autoClearTime:I

    return v0
.end method

.method static synthetic access$3(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V
    .locals 0

    .prologue
    .line 20
    iput p1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->lastRenderCounter:I

    return-void
.end method

.method static synthetic access$4(Lcom/valups/oneseg/caption/CommonCaptionRenderer;I)V
    .locals 0

    .prologue
    .line 21
    iput p1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->secondCounter:I

    return-void
.end method

.method static synthetic access$5(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Z
    .locals 1

    .prologue
    .line 22
    iget-boolean v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->terminateClear:Z

    return v0
.end method

.method static synthetic access$6(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)I
    .locals 1

    .prologue
    .line 21
    iget v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->secondCounter:I

    return v0
.end method

.method static synthetic access$7(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)Z
    .locals 1

    .prologue
    .line 23
    iget-boolean v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->isPaused:Z

    return v0
.end method

.method static synthetic access$8(Lcom/valups/oneseg/caption/CommonCaptionRenderer;)I
    .locals 1

    .prologue
    .line 20
    iget v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->lastRenderCounter:I

    return v0
.end method


# virtual methods
.method public Destroy()V
    .locals 2

    .prologue
    .line 88
    invoke-virtual {p0}, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->stop()V

    .line 89
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->parentView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 90
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    .line 91
    return-void
.end method

.method public clearCaption()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 125
    const-string v1, ""

    iput-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionString:Ljava/lang/String;

    .line 126
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 127
    .local v0, "msg":Landroid/os/Message;
    iput v2, v0, Landroid/os/Message;->what:I

    .line 128
    iput v2, v0, Landroid/os/Message;->arg1:I

    .line 129
    iput v2, v0, Landroid/os/Message;->arg2:I

    .line 130
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 131
    return-void
.end method

.method public getAutoClearTime()I
    .locals 1

    .prologue
    .line 138
    iget v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->autoClearTime:I

    return v0
.end method

.method public pause()V
    .locals 1

    .prologue
    .line 107
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->isPaused:Z

    .line 108
    return-void
.end method

.method public resume()V
    .locals 1

    .prologue
    .line 111
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->isPaused:Z

    .line 112
    return-void
.end method

.method public setAutoClearTime(I)V
    .locals 0
    .param p1, "second"    # I

    .prologue
    .line 134
    iput p1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->autoClearTime:I

    .line 135
    return-void
.end method

.method public showCaption([B)V
    .locals 3
    .param p1, "caption"    # [B

    .prologue
    const/4 v2, 0x0

    .line 115
    invoke-static {p1}, Lcom/valups/util/StringConvert;->byteToString([B)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionString:Ljava/lang/String;

    .line 116
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionHandler:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 117
    .local v0, "msg":Landroid/os/Message;
    iput v2, v0, Landroid/os/Message;->what:I

    .line 118
    iput v2, v0, Landroid/os/Message;->arg1:I

    .line 119
    iput v2, v0, Landroid/os/Message;->arg2:I

    .line 120
    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 121
    return-void
.end method

.method public start()V
    .locals 2

    .prologue
    .line 94
    const-string v0, ""

    iput-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionString:Ljava/lang/String;

    .line 95
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->terminateClear:Z

    .line 97
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionClear:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 98
    return-void
.end method

.method public stop()V
    .locals 2

    .prologue
    .line 101
    const-string v0, ""

    iput-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionString:Ljava/lang/String;

    .line 102
    iget-object v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->captionView:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/valups/oneseg/caption/CommonCaptionRenderer;->terminateClear:Z

    .line 104
    return-void
.end method
