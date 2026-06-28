.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;
.super Ljava/lang/Object;
.source "SystemUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;
    }
.end annotation


# static fields
.field private static screenHeight:I

.field private static screenWidth:I

.field private static sw:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 14
    const/16 v0, 0x1e0

    sput v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenWidth:I

    .line 15
    const/16 v0, 0x320

    sput v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenHeight:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static formatSize(J)Ljava/lang/String;
    .locals 6
    .param p0, "size"    # J

    .prologue
    const-wide/16 v4, 0x400

    .line 137
    const/4 v2, 0x0

    .line 139
    .local v2, "suffix":Ljava/lang/String;
    cmp-long v3, p0, v4

    if-ltz v3, :cond_0

    .line 140
    const-string v2, "KB"

    .line 141
    div-long/2addr p0, v4

    .line 142
    cmp-long v3, p0, v4

    if-ltz v3, :cond_0

    .line 143
    const-string v2, "MB"

    .line 144
    div-long/2addr p0, v4

    .line 145
    cmp-long v3, p0, v4

    if-ltz v3, :cond_0

    .line 146
    const-string v2, "GB"

    .line 147
    div-long/2addr p0, v4

    .line 152
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 154
    .local v1, "resultBuffer":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v0, v3, -0x3

    .line 155
    .local v0, "commaOffset":I
    :goto_0
    if-gtz v0, :cond_2

    .line 160
    if-eqz v2, :cond_1

    .line 161
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 156
    :cond_2
    const/16 v3, 0x2c

    invoke-virtual {v1, v0, v3}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 157
    add-int/lit8 v0, v0, -0x3

    goto :goto_0
.end method

.method public static getDeviceModel()Ljava/lang/String;
    .locals 1

    .prologue
    .line 211
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static getExternalStorageTotalSize()J
    .locals 6

    .prologue
    .line 108
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 109
    .local v0, "stat":Landroid/os/StatFs;
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCount()I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v2, v4

    return-wide v2
.end method

.method public static getExternalStorateAvailableSize()J
    .locals 6

    .prologue
    .line 99
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 100
    .local v0, "stat":Landroid/os/StatFs;
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v2, v4

    return-wide v2
.end method

.method public static getInternalStorageAvailableSize()J
    .locals 6

    .prologue
    .line 117
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 118
    .local v0, "stat":Landroid/os/StatFs;
    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBlocks()I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v2, v4

    return-wide v2
.end method

.method public static getInternalStorageTotalSize()J
    .locals 6

    .prologue
    .line 126
    new-instance v0, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 127
    .local v0, "stat":Landroid/os/StatFs;
    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockCount()I

    move-result v1

    int-to-long v2, v1

    invoke-virtual {v0}, Landroid/os/StatFs;->getBlockSize()I

    move-result v1

    int-to-long v4, v1

    mul-long/2addr v2, v4

    return-wide v2
.end method

.method public static getScreenHeight()I
    .locals 1

    .prologue
    .line 203
    sget v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenHeight:I

    return v0
.end method

.method public static getScreenHeight(Landroid/view/WindowManager;)I
    .locals 2
    .param p0, "wm"    # Landroid/view/WindowManager;

    .prologue
    .line 180
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 181
    .local v0, "d":Landroid/view/Display;
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v1

    return v1
.end method

.method public static getScreenWidth()I
    .locals 1

    .prologue
    .line 185
    sget v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenWidth:I

    return v0
.end method

.method public static getScreenWidth(Landroid/view/WindowManager;)I
    .locals 2
    .param p0, "wm"    # Landroid/view/WindowManager;

    .prologue
    .line 175
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 176
    .local v0, "d":Landroid/view/Display;
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    return v1
.end method

.method public static isExternalStorageMounted()Z
    .locals 2

    .prologue
    .line 67
    const-string v0, "mounted"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isExternalStorageReadable()Z
    .locals 2

    .prologue
    .line 87
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 88
    .local v0, "state":Ljava/lang/String;
    const-string v1, "mounted_ro"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    const/4 v1, 0x1

    .line 91
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static isExternalStorageWritable()Z
    .locals 2

    .prologue
    .line 75
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    .line 76
    .local v0, "state":Ljava/lang/String;
    const-string v1, "mounted"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 77
    const/4 v1, 0x1

    .line 79
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public static setScreenHeight(I)V
    .locals 0
    .param p0, "height"    # I

    .prologue
    .line 207
    sput p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenHeight:I

    .line 208
    return-void
.end method

.method public static setScreenWidth(I)V
    .locals 0
    .param p0, "width"    # I

    .prologue
    .line 189
    sput p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenWidth:I

    .line 190
    return-void
.end method

.method public static setScreenWidthHeight(II)V
    .locals 0
    .param p0, "width"    # I
    .param p1, "height"    # I

    .prologue
    .line 193
    if-le p0, p1, :cond_0

    .line 194
    sput p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenWidth:I

    .line 195
    sput p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenHeight:I

    .line 200
    :goto_0
    return-void

    .line 197
    :cond_0
    sput p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenWidth:I

    .line 198
    sput p1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->screenHeight:I

    goto :goto_0
.end method

.method public static startTimer()V
    .locals 1

    .prologue
    .line 21
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;

    invoke-direct {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;-><init>()V

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->sw:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;

    .line 22
    return-void
.end method

.method public static stopTimer()J
    .locals 2

    .prologue
    .line 29
    sget-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->sw:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;->stop()J

    move-result-wide v0

    return-wide v0
.end method

.method public static stopTimerAndLog(Ljava/lang/String;Ljava/lang/String;)J
    .locals 3
    .param p0, "TAG"    # Ljava/lang/String;
    .param p1, "format"    # Ljava/lang/String;

    .prologue
    .line 40
    sget-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil;->sw:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/SystemUtil$StopWatch;->stop()J

    move-result-wide v0

    .line 42
    .local v0, "dur":J
    return-wide v0
.end method
