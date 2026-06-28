.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
.super Ljava/lang/Object;
.source "TvnbChannel.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TvnbEpgProgramList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "EpgProgramList"


# instance fields
.field private fastestEndTimeInMilli:J

.field protected list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;)V
    .locals 2

    .prologue
    .line 173
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    .line 170
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 175
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 177
    .local p2, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    .line 170
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 179
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Ljava/util/List;)V

    .line 180
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;)V
    .locals 2
    .param p2, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .prologue
    .line 182
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    .line 170
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 184
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;)V

    .line 185
    return-void
.end method


# virtual methods
.method public add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V
    .locals 4
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .prologue
    .line 264
    if-nez p1, :cond_1

    .line 275
    :cond_0
    :goto_0
    return-void

    .line 269
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    iget-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 273
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    goto :goto_0
.end method

.method public cleanUpPastProgram(J)I
    .locals 9
    .param p1, "airTimeMilli"    # J

    .prologue
    const/4 v2, 0x0

    .line 305
    const-wide/16 v4, 0x0

    cmp-long v3, p1, v4

    if-lez v3, :cond_0

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-gtz v3, :cond_2

    .line 307
    :cond_0
    const-string v3, "EpgProgramList"

    const-string v4, "@@ Invalid airtime or program count is 0"

    invoke-static {v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v2

    .line 341
    :cond_1
    :goto_0
    return v1

    .line 311
    :cond_2
    const/4 v1, 0x0

    .line 315
    .local v1, "eraseCount":I
    :cond_3
    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    move-result-object v0

    .line 316
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {v0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->isFinishedProgram(J)Z

    move-result v3

    if-nez v3, :cond_5

    .line 328
    :goto_1
    if-lez v1, :cond_4

    .line 330
    const-string v3, "EpgProgramList"

    const-string v4, "@@ cleanupPastProgram() - %d Program left in the List, %d Programs erased."

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v2

    const/4 v6, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    :cond_4
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 336
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v2

    iput-wide v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    goto :goto_0

    .line 324
    :cond_5
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 325
    add-int/lit8 v1, v1, 0x1

    .line 326
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 313
    if-gtz v3, :cond_3

    goto :goto_1
.end method

.method public clear()V
    .locals 2

    .prologue
    .line 253
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 254
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 255
    return-void
.end method

.method public copyFrom(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 204
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Ljava/util/List;Z)V

    .line 205
    return-void
.end method

.method public copyFrom(Ljava/util/List;Z)V
    .locals 3
    .param p2, "isDuplicated"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 189
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 191
    if-nez p1, :cond_1

    .line 200
    :cond_0
    return-void

    .line 196
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/valups/brengine/epg/T1EventInfo;

    .line 198
    .local v0, "t1EventInfo":Lcom/valups/brengine/epg/T1EventInfo;
    new-instance v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-direct {v2, v0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;-><init>(Lcom/valups/brengine/epg/T1EventInfo;Z)V

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    goto :goto_0
.end method

.method public copyFrom(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;)V
    .locals 1
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .prologue
    .line 224
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;Z)V

    .line 225
    return-void
.end method

.method public copyFrom(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;Z)V
    .locals 3
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    .param p2, "isDuplicated"    # Z

    .prologue
    .line 209
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->clear()V

    .line 211
    if-nez p1, :cond_1

    .line 220
    :cond_0
    return-void

    .line 216
    :cond_1
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 218
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    goto :goto_0
.end method

.method public get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 243
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    return-object v0
.end method

.method public getCurrentProgram(J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    const/4 v1, 0x0

    .line 346
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_1

    .line 348
    :cond_0
    const-string v2, "EpgProgramList"

    const-string v3, "Invalid airtime or program count is 0"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 364
    :goto_0
    return-object v0

    .line 353
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3

    move-object v0, v1

    .line 364
    goto :goto_0

    .line 353
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 354
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {v0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->isCurrentlyAirProgram(J)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0
.end method

.method public getList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
            ">;"
        }
    .end annotation

    .prologue
    .line 248
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    return-object v0
.end method

.method public getNextProgram(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;J)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .locals 8
    .param p1, "currentEpgProgram"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .param p2, "airTimeMilli"    # J

    .prologue
    .line 371
    if-nez p1, :cond_3

    .line 373
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2

    .line 375
    :cond_0
    const-string v2, "EpgProgramList"

    const-string v3, "getNextProgram() - empty list."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    const/4 v0, 0x0

    .line 405
    :cond_1
    :goto_0
    return-object v0

    .line 379
    :cond_2
    const/4 v1, 0x0

    .line 386
    .local v1, "nextIdx":I
    :goto_1
    const/4 v0, 0x0

    .line 388
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 390
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 393
    .restart local v0    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    const-wide/32 v2, 0x5265c00

    add-long/2addr v2, p2

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gtz v2, :cond_1

    .line 394
    const-string v2, "EpgProgramList"

    const-string v3, "getNextProgram() - Next item start 24hrs after. : %d, %s, (%d) %s"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x3

    .line 395
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 394
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    const/4 v0, 0x0

    .line 400
    goto :goto_0

    .line 383
    .end local v0    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    .end local v1    # "nextIdx":I
    :cond_3
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    add-int/lit8 v1, v2, 0x1

    .restart local v1    # "nextIdx":I
    goto :goto_1

    .line 402
    .restart local v0    # "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public insert(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V
    .locals 9
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .prologue
    const/4 v8, 0x0

    .line 279
    if-nez p1, :cond_0

    .line 280
    const-string v2, "EpgProgramList"

    const-string v3, "@@ EPG Insert: NO EVENT"

    new-array v4, v8, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 295
    :goto_0
    return-void

    .line 284
    :cond_0
    const/4 v1, 0x0

    .line 285
    .local v1, "nIndex":I
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 294
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 285
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    .line 286
    .local v0, "epgProgram":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v4

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v6

    cmp-long v3, v4, v6

    if-gez v3, :cond_2

    .line 287
    const-string v2, "EpgProgramList"

    const-string v3, "@@ EPG Insert: inserted %d"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v8

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 288
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0

    .line 291
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public insertFrom(Ljava/util/List;Z)V
    .locals 7
    .param p2, "isDuplicated"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/valups/brengine/epg/T1EventInfo;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 229
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    if-nez p1, :cond_0

    .line 239
    :goto_0
    return-void

    .line 233
    :cond_0
    const/4 v0, 0x0

    .line 234
    .local v0, "nCount":I
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 238
    const-string v2, "EpgProgramList"

    const-string v3, "@@ EPG Insert: Inserting %d entries"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v2, v3, v4}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 234
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/valups/brengine/epg/T1EventInfo;

    .line 235
    .local v1, "t1EventInfo":Lcom/valups/brengine/epg/T1EventInfo;
    add-int/lit8 v0, v0, 0x1

    .line 236
    new-instance v3, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;

    invoke-direct {v3, v1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;-><init>(Lcom/valups/brengine/epg/T1EventInfo;Z)V

    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->insert(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;)V

    goto :goto_1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbEpgProgram;",
            ">;"
        }
    .end annotation

    .prologue
    .line 300
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public size()I
    .locals 1

    .prologue
    .line 259
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
