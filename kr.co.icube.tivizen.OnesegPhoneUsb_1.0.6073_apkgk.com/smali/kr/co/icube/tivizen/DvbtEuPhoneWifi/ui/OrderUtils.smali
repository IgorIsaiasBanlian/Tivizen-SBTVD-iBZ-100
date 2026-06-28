.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;
.super Ljava/lang/Object;
.source "OrderUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;,
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private db:Landroid/database/sqlite/SQLiteDatabase;

.field private dbHelper:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->context:Landroid/content/Context;

    .line 24
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->context:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;Landroid/content/Context;)V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->dbHelper:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;

    .line 25
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->dbHelper:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 26
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .prologue
    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 61
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->dbHelper:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;

    if-eqz v0, :cond_1

    .line 62
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->dbHelper:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;

    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;->close()V

    .line 64
    :cond_1
    return-void
.end method

.method public countSameItems(Ljava/util/List;Ljava/lang/String;)I
    .locals 4
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .prologue
    .line 148
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    const/4 v1, 0x0

    .line 149
    .local v1, "cnt":I
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1

    .line 154
    return v1

    .line 149
    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 150
    .local v0, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 151
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method public getSeqInfo(Ljava/util/List;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    .locals 3
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;"
        }
    .end annotation

    .prologue
    .line 129
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 134
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 129
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;

    .line 130
    .local v0, "si":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0
.end method

.method public getSeqInfoAndFlagIt(Ljava/util/List;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    .locals 3
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;"
        }
    .end annotation

    .prologue
    .line 138
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    .line 144
    const/4 v0, 0x0

    :goto_0
    return-object v0

    .line 138
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;

    .line 139
    .local v0, "si":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    iget-object v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-boolean v2, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->flag:Z

    if-nez v2, :cond_0

    .line 140
    const/4 v1, 0x1

    iput-boolean v1, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->flag:Z

    goto :goto_0
.end method

.method public getSeqInfoInType(Ljava/lang/String;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    .locals 12
    .param p1, "type"    # Ljava/lang/String;
    .param p2, "channelName"    # Ljava/lang/String;

    .prologue
    .line 118
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "orders"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "name"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "seq"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "dup_count"

    aput-object v4, v2, v3

    const-string v3, "type=? and name=?"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x1

    aput-object p2, v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 119
    .local v8, "cursor":Landroid/database/Cursor;
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 120
    const/4 v0, 0x0

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 121
    .local v9, "id":I
    const/4 v0, 0x1

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 122
    .local v10, "name":Ljava/lang/String;
    const/4 v0, 0x2

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 123
    .local v11, "seq":I
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;

    invoke-direct {v0, v9, v10, v11, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    .line 125
    .end local v9    # "id":I
    .end local v10    # "name":Ljava/lang/String;
    .end local v11    # "seq":I
    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getSeqListOfType(Ljava/lang/String;)Ljava/util/List;
    .locals 13
    .param p1, "type"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 68
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 70
    .local v10, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;>;"
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "orders"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "name"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "seq"

    aput-object v4, v2, v3

    const-string v3, "type=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "seq asc"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 71
    .local v8, "cursor":Landroid/database/Cursor;
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    :cond_0
    const/4 v0, 0x0

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 75
    .local v9, "id":I
    const/4 v0, 0x1

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 76
    .local v11, "name":Ljava/lang/String;
    const/4 v0, 0x2

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 78
    .local v12, "seq":I
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;

    invoke-direct {v0, v9, v11, v12, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    .end local v9    # "id":I
    .end local v11    # "name":Ljava/lang/String;
    .end local v12    # "seq":I
    :cond_1
    return-object v10
.end method

.method public nextTotalIndex(Ljava/lang/String;)I
    .locals 13
    .param p1, "type"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x0

    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 30
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "total_idx"

    new-array v2, v12, [Ljava/lang/String;

    const-string v3, "idx"

    aput-object v3, v2, v11

    const-string v3, "type=?"

    new-array v4, v12, [Ljava/lang/String;

    aput-object p1, v4, v11

    move-object v6, v5

    move-object v7, v5

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 32
    .local v8, "cursor":Landroid/database/Cursor;
    const/4 v9, -0x1

    .line 34
    .local v9, "idx":I
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-nez v0, :cond_0

    .line 36
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 38
    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    .line 39
    .local v10, "values":Landroid/content/ContentValues;
    const-string v0, "type"

    invoke-virtual {v10, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const-string v0, "idx"

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 41
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "total_idx"

    invoke-virtual {v0, v1, v5, v10}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 42
    const/4 v9, 0x1

    .line 54
    :goto_0
    return v9

    .line 46
    .end local v10    # "values":Landroid/content/ContentValues;
    :cond_0
    invoke-interface {v8, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    add-int/lit8 v9, v0, 0x1

    .line 47
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 49
    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V

    .line 50
    .restart local v10    # "values":Landroid/content/ContentValues;
    const-string v0, "idx"

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 51
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "total_idx"

    const-string v2, "type=?"

    new-array v3, v12, [Ljava/lang/String;

    aput-object p1, v3, v11

    invoke-virtual {v0, v1, v10, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0
.end method

.method public saveSequenceListByType(Ljava/util/List;Ljava/lang/String;)V
    .locals 16
    .param p2, "type"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 88
    .local p1, "channelList":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;>;"
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 89
    .local v6, "t":J
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->getSeqListOfType(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 90
    .local v4, "list":Ljava/util/List;, "Ljava/util/List<Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;>;"
    const-string v9, "DEBUG"

    const-string v10, "getSeqListOfType : %d ms."

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v6

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    aput-object v13, v11, v12

    invoke-static {v9, v10, v11}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 92
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 93
    move-object/from16 v0, p0

    iget-object v9, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v9}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 94
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v9

    if-lt v3, v9, :cond_0

    .line 112
    move-object/from16 v0, p0

    iget-object v9, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v9}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 113
    move-object/from16 v0, p0

    iget-object v9, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v9}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 114
    const-string v9, "DEBUG"

    const-string v10, "insert : %d ms."

    const/4 v11, 0x1

    new-array v11, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    sub-long/2addr v14, v6

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    aput-object v13, v11, v12

    invoke-static {v9, v10, v11}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 115
    return-void

    .line 96
    :cond_0
    move-object/from16 v0, p1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;

    .line 98
    .local v2, "ch":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;
    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v0, p0

    invoke-virtual {v0, v4, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->getSeqInfoAndFlagIt(Ljava/util/List;Ljava/lang/String;)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;

    move-result-object v5

    .line 99
    .local v5, "si":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
    if-nez v5, :cond_1

    .line 100
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 101
    .local v8, "values":Landroid/content/ContentValues;
    const-string v9, "name"

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    const-string v9, "seq"

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v10

    iget v10, v10, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 103
    const-string v9, "type"

    move-object/from16 v0, p2

    invoke-virtual {v8, v9, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    move-object/from16 v0, p0

    iget-object v9, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v10, "orders"

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11, v8}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 94
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 106
    .end local v8    # "values":Landroid/content/ContentValues;
    :cond_1
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 107
    .restart local v8    # "values":Landroid/content/ContentValues;
    const-string v9, "seq"

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getT1ChannelInfo()Lcom/valups/brengine/channellist/T1ChannelInfo;

    move-result-object v10

    iget v10, v10, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 108
    const-string v9, "type"

    move-object/from16 v0, p2

    invoke-virtual {v8, v9, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    move-object/from16 v0, p0

    iget-object v9, v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v10, "orders"

    const-string v11, "name=? and _id=?"

    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/String;

    const/4 v13, 0x0

    invoke-virtual {v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/TvnbChannel;->getName()Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    const/4 v13, 0x1

    iget v14, v5, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->id:I

    invoke-static {v14}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    invoke-virtual {v9, v10, v8, v11, v12}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_1
.end method
