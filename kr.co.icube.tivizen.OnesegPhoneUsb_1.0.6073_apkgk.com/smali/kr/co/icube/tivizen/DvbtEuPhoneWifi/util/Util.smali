.class public final Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;
.super Ljava/lang/Object;
.source "Util.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static landscapeScreenHeight:I

.field private static landscapeScreenWidth:I

.field private static portraitScreenHeight:I

.field private static portraitScreenWidth:I

.field private static prepareActivity:Lkr/co/icube/baristar/ui/BNPrepareActivity;

.field private static resource:Landroid/content/res/Resources;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 20
    const-class v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->TAG:Ljava/lang/String;

    .line 21
    sput-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->prepareActivity:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    .line 22
    sput-object v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->resource:Landroid/content/res/Resources;

    .line 23
    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenWidth:I

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenHeight:I

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenWidth:I

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenHeight:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Sleep(J)V
    .locals 2
    .param p0, "sleepInterval"    # J

    .prologue
    .line 83
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    :goto_0
    return-void

    .line 84
    :catch_0
    move-exception v0

    .line 86
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0
.end method

.method public static clientTypeSafer(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "org"    # Ljava/lang/String;

    .prologue
    .line 156
    const-string v0, "_"

    const-string v1, "-"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static disableScreenOff(Landroid/app/Activity;)V
    .locals 3
    .param p0, "arg"    # Landroid/app/Activity;

    .prologue
    const/16 v2, 0x400

    .line 71
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x1000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 72
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 73
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 74
    return-void
.end method

.method public static dpToPixelConverter(I)F
    .locals 4
    .param p0, "dp"    # I

    .prologue
    .line 181
    :try_start_0
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->resource:Landroid/content/res/Resources;

    if-nez v1, :cond_0

    .line 182
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->prepareActivity:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    invoke-virtual {v1}, Lkr/co/icube/baristar/ui/BNPrepareActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sput-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->resource:Landroid/content/res/Resources;

    .line 184
    :cond_0
    const/4 v1, 0x1

    int-to-float v2, p0

    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->resource:Landroid/content/res/Resources;

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-static {v1, v2, v3}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    .line 187
    :goto_0
    return v1

    .line 185
    :catch_0
    move-exception v0

    .line 186
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 187
    int-to-float v1, p0

    goto :goto_0
.end method

.method public static getAllFieldValueString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 10
    .param p0, "arg"    # Ljava/lang/Object;

    .prologue
    const/4 v6, 0x0

    .line 196
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 197
    .local v0, "argClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    .line 199
    .local v4, "methods":[Ljava/lang/reflect/Method;
    new-instance v5, Ljava/lang/StringBuffer;

    const/16 v7, 0xc8

    invoke-direct {v5, v7}, Ljava/lang/StringBuffer;-><init>(I)V

    .line 200
    .local v5, "sb":Ljava/lang/StringBuffer;
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v7

    const-string v8, "("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 203
    const/4 v2, 0x1

    .line 204
    .local v2, "first":Z
    :try_start_0
    array-length v7, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-lt v6, v7, :cond_0

    .line 229
    :goto_1
    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 204
    :cond_0
    :try_start_1
    aget-object v3, v4, v6

    .line 205
    .local v3, "m":Ljava/lang/reflect/Method;
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "getClass"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 206
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "get"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 207
    if-eqz v2, :cond_2

    .line 208
    const/4 v2, 0x0

    .line 212
    :goto_2
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x3

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    .line 204
    :cond_1
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 210
    :cond_2
    const-string v8, ", "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 225
    .end local v3    # "m":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v1

    .line 226
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 213
    .end local v1    # "e":Ljava/lang/Exception;
    .restart local v3    # "m":Ljava/lang/reflect/Method;
    :cond_3
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "is"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 216
    if-eqz v2, :cond_4

    .line 217
    const/4 v2, 0x0

    .line 221
    :goto_4
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const/4 v9, 0x0

    new-array v9, v9, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 219
    :cond_4
    const-string v8, ", "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4
.end method

.method public static getBase64EncodedString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "val"    # Ljava/lang/String;

    .prologue
    .line 175
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getClientType(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;)Ljava/lang/String;
    .locals 6
    .param p0, "appDelegate"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;

    .prologue
    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 130
    .local v0, "builder":Ljava/lang/StringBuilder;
    const-string v3, "clientType="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPhoneType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->clientTypeSafer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->clientTypeSafer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/AppDelegate;->getAppVersionName()Ljava/lang/String;

    move-result-object v2

    .line 142
    .local v2, "clientVersion":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ";"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 145
    .local v1, "clientType":Ljava/lang/String;
    sget-object v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->TAG:Ljava/lang/String;

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {v3, v4, v5}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 146
    const-string v3, " "

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 148
    return-object v1
.end method

.method public static getDateFormatString(Ljava/util/Date;[Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "date"    # Ljava/util/Date;
    .param p1, "day_of_week"    # [Ljava/lang/String;
    .param p2, "month"    # [Ljava/lang/String;

    .prologue
    const/4 v9, 0x2

    .line 268
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 269
    .local v0, "calendar":Ljava/util/Calendar;
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    .line 271
    const/4 v7, 0x5

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v1

    .line 272
    .local v1, "day_":I
    invoke-virtual {v0, v9}, Ljava/util/Calendar;->get(I)I

    move-result v7

    aget-object v3, p2, v7

    .line 273
    .local v3, "month_":Ljava/lang/String;
    const/4 v7, 0x7

    invoke-virtual {v0, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    aget-object v6, p1, v7

    .line 274
    .local v6, "week_":Ljava/lang/String;
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getHMString(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    .line 276
    .local v5, "time_":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, ", "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 277
    .local v2, "day_n_time":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 279
    .local v4, "month_n_day":Ljava/lang/String;
    const-string v7, "%s   |   %s"

    new-array v8, v9, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v2, v8, v9

    const/4 v9, 0x1

    aput-object v4, v8, v9

    invoke-static {v7, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    return-object v7
.end method

.method public static getDurationHMSString(J)Ljava/lang/String;
    .locals 16
    .param p0, "time"    # J

    .prologue
    .line 233
    const-wide/32 v2, 0x36ee80

    .line 234
    .local v2, "HourUnit":J
    const-wide/32 v6, 0xea60

    .line 235
    .local v6, "MinuteUnit":J
    const-wide/16 v10, 0x3e8

    .line 239
    .local v10, "SecondUnit":J
    const-wide/32 v12, 0x36ee80

    div-long v0, p0, v12

    .line 240
    .local v0, "Hour":J
    const-wide/32 v12, 0x36ee80

    rem-long p0, p0, v12

    .line 242
    const-wide/32 v12, 0xea60

    div-long v4, p0, v12

    .line 243
    .local v4, "Minute":J
    const-wide/32 v12, 0xea60

    rem-long p0, p0, v12

    .line 245
    const-wide/16 v12, 0x3e8

    div-long v8, p0, v12

    .line 247
    .local v8, "Second":J
    const-wide/16 v12, 0x63

    cmp-long v12, v12, v0

    if-gez v12, :cond_0

    .line 248
    const-string v12, "%03d:%02d:%02d"

    const/4 v13, 0x3

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x2

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v12, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 250
    :goto_0
    return-object v12

    :cond_0
    const-string v12, "%02d:%02d:%02d"

    const/4 v13, 0x3

    new-array v13, v13, [Ljava/lang/Object;

    const/4 v14, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    const/4 v14, 0x2

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    aput-object v15, v13, v14

    invoke-static {v12, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    goto :goto_0
.end method

.method public static getDurationHMString(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p0, "time"    # J
    .param p2, "min"    # Ljava/lang/String;
    .param p3, "sec"    # Ljava/lang/String;

    .prologue
    .line 254
    const-wide/16 v6, 0x3e8

    div-long v4, p0, v6

    .line 255
    .local v4, "timeSecond":J
    const-wide/16 v6, 0x3c

    div-long v0, v4, v6

    .line 256
    .local v0, "minutes":J
    const-wide/16 v6, 0x3c

    rem-long v2, v4, v6

    .line 258
    .local v2, "seconds":J
    const-wide/16 v6, 0x0

    cmp-long v6, v0, v6

    if-nez v6, :cond_0

    .line 259
    const-string v6, "%d%s"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    aput-object p3, v7, v8

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 263
    :goto_0
    return-object v6

    .line 260
    :cond_0
    const-wide/16 v6, 0x0

    cmp-long v6, v2, v6

    if-nez v6, :cond_1

    .line 261
    const-string v6, "%d%s"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    aput-object p2, v7, v8

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 263
    :cond_1
    const-string v6, "%d%s %d%s"

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x1

    aput-object p2, v7, v8

    const/4 v8, 0x2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x3

    aput-object p3, v7, v8

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0
.end method

.method public static getHMString(Ljava/util/Date;)Ljava/lang/String;
    .locals 4
    .param p0, "date"    # Ljava/util/Date;

    .prologue
    .line 91
    if-nez p0, :cond_0

    .line 92
    const-string v0, "00:00"

    .line 94
    :goto_0
    return-object v0

    :cond_0
    const-string v0, "%02d:%02d"

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/util/Date;->getHours()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/util/Date;->getMinutes()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getLandscapeScreenHeight()I
    .locals 1

    .prologue
    .line 38
    sget v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenHeight:I

    return v0
.end method

.method public static getLandscapeScreenWidth()I
    .locals 1

    .prologue
    .line 34
    sget v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenWidth:I

    return v0
.end method

.method public static getMicroSDCardDirectory()Ljava/lang/String;
    .locals 13

    .prologue
    .line 283
    const/4 v6, 0x0

    .line 284
    .local v6, "readFile":Ljava/io/FileInputStream;
    const/4 v4, 0x0

    .line 285
    .local v4, "inStream":Ljava/io/InputStreamReader;
    const/4 v0, 0x0

    .line 287
    .local v0, "buffReader":Ljava/io/BufferedReader;
    const/4 v8, 0x0

    .line 289
    .local v8, "strLine":Ljava/lang/String;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 290
    .local v3, "externalPath":Ljava/lang/String;
    const-string v2, "/mnt"

    .line 291
    .local v2, "defultPath":Ljava/lang/String;
    const/4 v9, 0x0

    .line 294
    .local v9, "strPath":Ljava/lang/String;
    :try_start_0
    new-instance v7, Ljava/io/FileInputStream;

    const-string v11, "/proc/mounts"

    invoke-direct {v7, v11}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .local v7, "readFile":Ljava/io/FileInputStream;
    :try_start_1
    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_6
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 296
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .local v5, "inStream":Ljava/io/InputStreamReader;
    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_a
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 298
    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .local v1, "buffReader":Ljava/io/BufferedReader;
    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_b
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_8
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-result-object v8

    if-nez v8, :cond_4

    .line 328
    :goto_0
    if-eqz v1, :cond_1

    .line 329
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 331
    :cond_1
    if-eqz v5, :cond_2

    .line 332
    invoke-virtual {v5}, Ljava/io/InputStreamReader;->close()V

    .line 334
    :cond_2
    if-eqz v7, :cond_c

    .line 335
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    move-object v0, v1

    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .line 342
    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    :cond_3
    :goto_1
    return-object v9

    .line 299
    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :cond_4
    :try_start_5
    const-string v11, " |,"

    invoke-virtual {v8, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 301
    .local v10, "strSplit":[Ljava/lang/String;
    const/4 v11, 0x2

    aget-object v11, v10, v11

    const-string v12, "tmpfs"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    .line 305
    const/4 v11, 0x0

    aget-object v11, v10, v11

    const-string v12, "/dev/block/vold"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 307
    const/4 v11, 0x1

    aget-object v11, v10, v11

    const-string v12, "/mnt"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 309
    const/4 v11, 0x3

    aget-object v11, v10, v11

    const-string v12, "rw"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    .line 311
    const/4 v11, 0x1

    aget-object v11, v10, v11

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    .line 315
    const/4 v11, 0x1

    aget-object v11, v10, v11

    const-string v12, "/mnt"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_0

    const/4 v11, 0x1

    aget-object v11, v10, v11

    const-string v12, "asec"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_0

    .line 316
    const/4 v11, 0x1

    aget-object v9, v10, v11
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_b
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_8
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 317
    goto :goto_0

    .line 322
    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .end local v10    # "strSplit":[Ljava/lang/String;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    :catch_0
    move-exception v11

    .line 328
    :goto_2
    if-eqz v0, :cond_5

    .line 329
    :try_start_6
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 331
    :cond_5
    if-eqz v4, :cond_6

    .line 332
    invoke-virtual {v4}, Ljava/io/InputStreamReader;->close()V

    .line 334
    :cond_6
    if-eqz v6, :cond_3

    .line 335
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_1

    .line 337
    :catch_1
    move-exception v11

    goto :goto_1

    .line 324
    :catch_2
    move-exception v11

    .line 328
    :goto_3
    if-eqz v0, :cond_7

    .line 329
    :try_start_7
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 331
    :cond_7
    if-eqz v4, :cond_8

    .line 332
    invoke-virtual {v4}, Ljava/io/InputStreamReader;->close()V

    .line 334
    :cond_8
    if-eqz v6, :cond_3

    .line 335
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_1

    .line 337
    :catch_3
    move-exception v11

    goto :goto_1

    .line 326
    :catchall_0
    move-exception v11

    .line 328
    :goto_4
    if-eqz v0, :cond_9

    .line 329
    :try_start_8
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 331
    :cond_9
    if-eqz v4, :cond_a

    .line 332
    invoke-virtual {v4}, Ljava/io/InputStreamReader;->close()V

    .line 334
    :cond_a
    if-eqz v6, :cond_b

    .line 335
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    .line 340
    :cond_b
    :goto_5
    throw v11

    .line 337
    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_4
    move-exception v11

    move-object v0, v1

    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto/16 :goto_1

    :catch_5
    move-exception v12

    goto :goto_5

    .line 326
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catchall_1
    move-exception v11

    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_4

    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catchall_2
    move-exception v11

    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_4

    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catchall_3
    move-exception v11

    move-object v0, v1

    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_4

    .line 324
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_6
    move-exception v11

    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_3

    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_7
    move-exception v11

    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_3

    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_8
    move-exception v11

    move-object v0, v1

    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_3

    .line 322
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_9
    move-exception v11

    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_2

    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_a
    move-exception v11

    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_2

    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :catch_b
    move-exception v11

    move-object v0, v1

    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto :goto_2

    .end local v0    # "buffReader":Ljava/io/BufferedReader;
    .end local v4    # "inStream":Ljava/io/InputStreamReader;
    .end local v6    # "readFile":Ljava/io/FileInputStream;
    .restart local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v7    # "readFile":Ljava/io/FileInputStream;
    :cond_c
    move-object v0, v1

    .end local v1    # "buffReader":Ljava/io/BufferedReader;
    .restart local v0    # "buffReader":Ljava/io/BufferedReader;
    move-object v4, v5

    .end local v5    # "inStream":Ljava/io/InputStreamReader;
    .restart local v4    # "inStream":Ljava/io/InputStreamReader;
    move-object v6, v7

    .end local v7    # "readFile":Ljava/io/FileInputStream;
    .restart local v6    # "readFile":Ljava/io/FileInputStream;
    goto/16 :goto_1
.end method

.method public static getPhoneType()Ljava/lang/String;
    .locals 1

    .prologue
    .line 152
    const-string v0, "Android"

    return-object v0
.end method

.method public static getPortraitScreenHeight()I
    .locals 1

    .prologue
    .line 30
    sget v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenHeight:I

    return v0
.end method

.method public static getPortraitScreenWidth()I
    .locals 1

    .prologue
    .line 26
    sget v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenWidth:I

    return v0
.end method

.method public static isBluetoothAdapterEnabled()Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    .line 160
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 164
    .local v0, "bluetoothAdapter":Landroid/bluetooth/BluetoothAdapter;
    :try_start_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    if-eqz v3, :cond_0

    .line 165
    const/4 v2, 0x1

    .line 170
    :cond_0
    :goto_0
    return v2

    .line 169
    :catch_0
    move-exception v1

    .line 170
    .local v1, "e":Ljava/lang/Exception;
    goto :goto_0
.end method

.method public static isSamsungDevice()Z
    .locals 2

    .prologue
    .line 119
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "samsung"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "samsung"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 120
    :cond_0
    const/4 v0, 0x1

    .line 122
    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static setCheckedSafe(Landroid/widget/CompoundButton;Z)V
    .locals 0
    .param p0, "btn"    # Landroid/widget/CompoundButton;
    .param p1, "val"    # Z

    .prologue
    .line 112
    if-nez p0, :cond_0

    .line 116
    :goto_0
    return-void

    .line 115
    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    goto :goto_0
.end method

.method public static setClickableSafe(Landroid/view/View;Z)V
    .locals 0
    .param p0, "view"    # Landroid/view/View;
    .param p1, "val"    # Z

    .prologue
    .line 105
    if-nez p0, :cond_0

    .line 109
    :goto_0
    return-void

    .line 108
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    goto :goto_0
.end method

.method public static setPrepareActivity(Lkr/co/icube/baristar/ui/BNPrepareActivity;)V
    .locals 0
    .param p0, "prepareActivity"    # Lkr/co/icube/baristar/ui/BNPrepareActivity;

    .prologue
    .line 66
    sput-object p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->prepareActivity:Lkr/co/icube/baristar/ui/BNPrepareActivity;

    .line 68
    return-void
.end method

.method public static setSystemDisplayScreenSize(Landroid/app/Activity;)V
    .locals 7
    .param p0, "activity"    # Landroid/app/Activity;

    .prologue
    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 51
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 53
    .local v0, "display":Landroid/view/Display;
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenWidth:I

    .line 55
    sget v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenWidth:I

    int-to-float v1, v1

    const/high16 v2, 0x41100000    # 9.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x41800000    # 16.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenHeight:I

    .line 56
    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v1

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenWidth:I

    .line 57
    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v1

    sput v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenHeight:I

    .line 59
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->TAG:Ljava/lang/String;

    const-string v2, "SCREEN PW = %d"

    new-array v3, v6, [Ljava/lang/Object;

    sget v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenWidth:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->TAG:Ljava/lang/String;

    const-string v2, "SCREEN PH = %d"

    new-array v3, v6, [Ljava/lang/Object;

    sget v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->portraitScreenHeight:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 61
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->TAG:Ljava/lang/String;

    const-string v2, "SCREEN LW = %d"

    new-array v3, v6, [Ljava/lang/Object;

    sget v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenWidth:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 62
    sget-object v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->TAG:Ljava/lang/String;

    const-string v2, "SCREEN LH = %d"

    new-array v3, v6, [Ljava/lang/Object;

    sget v4, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->landscapeScreenHeight:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v2, v3}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 63
    return-void
.end method

.method public static setTextSafe(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    .param p0, "view"    # Landroid/widget/TextView;
    .param p1, "text"    # Ljava/lang/String;

    .prologue
    .line 98
    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    .line 102
    :cond_0
    :goto_0
    return-void

    .line 101
    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public static setViewVisibility(Landroid/view/View;I)V
    .locals 0
    .param p0, "view"    # Landroid/view/View;
    .param p1, "visibility"    # I

    .prologue
    .line 192
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 193
    return-void
.end method

.method public static throwWithErrorLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0, "TAG"    # Ljava/lang/String;
    .param p1, "Msg"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 77
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method
