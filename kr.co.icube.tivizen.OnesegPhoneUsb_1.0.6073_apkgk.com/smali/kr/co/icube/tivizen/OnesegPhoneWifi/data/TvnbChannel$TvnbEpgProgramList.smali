.class public Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
.super Ljava/lang/Object;
.source "TvnbChannel.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;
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
        "Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;",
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
            "Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;)V
    .locals 2

    .prologue
    .line 140
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->this$0:Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    .line 137
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 142
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;Ljava/util/List;)V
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
    .line 144
    .local p2, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->this$0:Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    .line 137
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 146
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Ljava/util/List;)V

    .line 147
    return-void
.end method

.method public constructor <init>(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;)V
    .locals 2
    .param p2, "arg"    # Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .prologue
    .line 149
    iput-object p1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->this$0:Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    .line 137
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 151
    invoke-virtual {p0, p2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;)V

    .line 152
    return-void
.end method


# virtual methods
.method public add(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;)V
    .locals 4
    .param p1, "arg"    # Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    .prologue
    .line 217
    if-nez p1, :cond_1

    .line 228
    :cond_0
    :goto_0
    return-void

    .line 222
    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    invoke-virtual {p1}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    iget-wide v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 226
    invoke-virtual {p1}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    goto :goto_0
.end method

.method public cleanUpPastProgram(J)I
    .locals 9
    .param p1, "airTimeMilli"    # J

    .prologue
    const/4 v7, 0x1

    const/4 v3, 0x0

    .line 238
    const-wide/16 v4, 0x0

    cmp-long v2, p1, v4

    if-lez v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_2

    .line 240
    :cond_0
    const-string v2, "EpgProgramList"

    const-string v4, "@@ Invalid airtime or program count is 0"

    invoke-static {v2, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v3

    .line 274
    :cond_1
    :goto_0
    return v1

    .line 244
    :cond_2
    const/4 v1, 0x0

    .line 248
    .local v1, "eraseCount":I
    :cond_3
    invoke-virtual {p0, v3}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->get(I)Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    move-result-object v0

    .line 249
    .local v0, "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {v0, p1, p2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->isFinishedProgram(J)Z

    move-result v2

    if-nez v2, :cond_5

    .line 261
    :goto_1
    if-lez v1, :cond_4

    .line 263
    const-string v2, "EpgProgramList"

    const-string v4, "@@ cleanupPastProgram() - %d Program left in the List, %d Programs erased."

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    :cond_4
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 269
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    invoke-virtual {v2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getEndTimeInMilli()J

    move-result-wide v4

    iput-wide v4, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 270
    const-string v2, "EpgProgramList"

    const-string v4, "cleanupPastProgram() - Next fastest EndTime in Milli : %d"

    new-array v5, v7, [Ljava/lang/Object;

    iget-wide v6, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v3

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 257
    :cond_5
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 258
    add-int/lit8 v1, v1, 0x1

    .line 259
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 246
    if-gtz v2, :cond_3

    goto :goto_1
.end method

.method public clear()V
    .locals 2

    .prologue
    .line 206
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->fastestEndTimeInMilli:J

    .line 207
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 208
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
    .line 171
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Ljava/util/List;Z)V

    .line 172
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
    .line 156
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<Lcom/valups/brengine/epg/T1EventInfo;>;"
    iget-object v1, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 158
    if-nez p1, :cond_1

    .line 167
    :cond_0
    return-void

    .line 163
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

    .line 165
    .local v0, "t1EventInfo":Lcom/valups/brengine/epg/T1EventInfo;
    new-instance v2, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    invoke-direct {v2, v0, p2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;-><init>(Lcom/valups/brengine/epg/T1EventInfo;Z)V

    invoke-virtual {p0, v2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->add(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;)V

    goto :goto_0
.end method

.method public copyFrom(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;)V
    .locals 1
    .param p1, "arg"    # Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;

    .prologue
    .line 191
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->copyFrom(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;Z)V

    .line 192
    return-void
.end method

.method public copyFrom(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;Z)V
    .locals 3
    .param p1, "arg"    # Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;
    .param p2, "isDuplicated"    # Z

    .prologue
    .line 176
    invoke-virtual {p0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->clear()V

    .line 178
    if-nez p1, :cond_1

    .line 187
    :cond_0
    return-void

    .line 183
    :cond_1
    invoke-virtual {p1}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    .line 185
    .local v0, "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->add(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;)V

    goto :goto_0
.end method

.method public get(I)Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 196
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    return-object v0
.end method

.method public getCurrentProgram(J)Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    .locals 5
    .param p1, "airTimeMilli"    # J

    .prologue
    const/4 v1, 0x0

    .line 279
    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gtz v2, :cond_1

    .line 281
    :cond_0
    const-string v2, "EpgProgramList"

    const-string v3, "Invalid airtime or program count is 0"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 297
    :goto_0
    return-object v0

    .line 286
    :cond_1
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3

    move-object v0, v1

    .line 297
    goto :goto_0

    .line 286
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    .line 287
    .local v0, "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    invoke-virtual {v0, p1, p2}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->isCurrentlyAirProgram(J)Z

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
            "Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;",
            ">;"
        }
    .end annotation

    .prologue
    .line 201
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    return-object v0
.end method

.method public getNextProgram(Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;J)Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    .locals 8
    .param p1, "currentEpgProgram"    # Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    .param p2, "airTimeMilli"    # J

    .prologue
    .line 304
    if-nez p1, :cond_3

    .line 306
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2

    .line 308
    :cond_0
    const-string v2, "EpgProgramList"

    const-string v3, "getNextProgram() - empty list."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    const/4 v0, 0x0

    .line 338
    :cond_1
    :goto_0
    return-object v0

    .line 312
    :cond_2
    const/4 v1, 0x0

    .line 319
    .local v1, "nextIdx":I
    :goto_1
    const/4 v0, 0x0

    .line 321
    .local v0, "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 323
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    check-cast v0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;

    .line 326
    .restart local v0    # "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    const-wide/32 v2, 0x5265c00

    add-long/2addr v2, p2

    invoke-virtual {v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v4

    cmp-long v2, v2, v4

    if-gtz v2, :cond_1

    .line 327
    const-string v2, "EpgProgramList"

    const-string v3, "getNextProgram() - Next item start 24hrs after. : %d, %s, (%d) %s"

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    invoke-virtual {v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTimeInMilli()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x3

    .line 328
    invoke-virtual {v0}, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;->getStartTime()Ljava/util/Date;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Date;->toLocaleString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 327
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    const/4 v0, 0x0

    .line 333
    goto :goto_0

    .line 316
    .end local v0    # "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    .end local v1    # "nextIdx":I
    :cond_3
    iget-object v2, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    add-int/lit8 v1, v2, 0x1

    .restart local v1    # "nextIdx":I
    goto :goto_1

    .line 335
    .restart local v0    # "epgProgram":Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;
    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbEpgProgram;",
            ">;"
        }
    .end annotation

    .prologue
    .line 233
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public size()I
    .locals 1

    .prologue
    .line 212
    iget-object v0, p0, Lkr/co/icube/tivizen/OnesegPhoneWifi/data/TvnbChannel$TvnbEpgProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
