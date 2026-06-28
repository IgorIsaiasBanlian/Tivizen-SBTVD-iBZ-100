.class public Lkr/co/icube/baristar/util/BNResourceManager;
.super Ljava/lang/Object;
.source "BNResourceManager.java"


# static fields
.field private static mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getColor(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 23
    const-string v0, "color"

    .line 24
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 26
    .local v1, "res":I
    return v1
.end method

.method public static getDrawable(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 31
    const-string v0, "drawable"

    .line 32
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 34
    .local v1, "res":I
    return v1
.end method

.method public static getId(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 39
    const-string v0, "id"

    .line 40
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 42
    .local v1, "res":I
    return v1
.end method

.method public static getLayout(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 47
    const-string v0, "layout"

    .line 48
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 50
    .local v1, "res":I
    return v1
.end method

.method public static getMenu(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 55
    const-string v0, "menu"

    .line 56
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 58
    .local v1, "res":I
    return v1
.end method

.method public static getRaw(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 99
    const-string v0, "raw"

    .line 100
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 102
    .local v1, "res":I
    return v1
.end method

.method public static getResouce(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "defType"    # Ljava/lang/String;

    .prologue
    .line 16
    sget-object v1, Lkr/co/icube/baristar/util/BNResourceManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lkr/co/icube/baristar/util/BNResourceManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p0, p1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 18
    .local v0, "res":I
    return v0
.end method

.method public static getString(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 63
    const-string v0, "string"

    .line 64
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 66
    .local v1, "res":I
    return v1
.end method

.method public static getStyle(Ljava/lang/String;)I
    .locals 2
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 71
    const-string v0, "style"

    .line 72
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 74
    .local v1, "res":I
    return v1
.end method

.method public static localizedString(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 79
    const-string v1, "TAG"

    const-string v2, "\t error=%s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 81
    invoke-static {p0}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v0

    .line 83
    .local v0, "res":I
    sget-object v1, Lkr/co/icube/baristar/util/BNResourceManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method public static localizedStringArray(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 88
    const-string v2, "TAG"

    const-string v3, "\t error=%s"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    const-string v0, "array"

    .line 91
    .local v0, "defType":Ljava/lang/String;
    invoke-static {p0, v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getResouce(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 93
    .local v1, "res":I
    sget-object v2, Lkr/co/icube/baristar/util/BNResourceManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 11
    sput-object p0, Lkr/co/icube/baristar/util/BNResourceManager;->mContext:Landroid/content/Context;

    .line 12
    return-void
.end method
