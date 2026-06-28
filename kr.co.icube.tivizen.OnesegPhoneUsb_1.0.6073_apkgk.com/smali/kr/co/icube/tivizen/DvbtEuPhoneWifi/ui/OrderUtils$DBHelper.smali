.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "OrderUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DBHelper"
.end annotation


# static fields
.field public static final DB_NAME:Ljava/lang/String; = "OL"

.field public static final DB_VERSION:I = 0x1


# instance fields
.field public context:Landroid/content/Context;

.field final synthetic this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;


# direct methods
.method public constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;Landroid/content/Context;)V
    .locals 3
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 186
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;->this$0:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;

    .line 187
    const-string v0, "OL"

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, p2, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 188
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$DBHelper;->context:Landroid/content/Context;

    .line 189
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 193
    const-string v0, "create table orders (_id integer primary key autoincrement, name text, seq integer,type text);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 197
    const-string v0, "create table total_idx(_id integer primary key autoincrement, type text,idx integer);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 200
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 204
    const-string v0, "drop table if exists orders;"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 205
    const-string v0, "drop table if exists total_idx;"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 206
    return-void
.end method
