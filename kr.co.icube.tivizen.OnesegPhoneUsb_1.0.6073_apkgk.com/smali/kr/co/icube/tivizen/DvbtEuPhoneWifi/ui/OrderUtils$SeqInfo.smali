.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;
.super Ljava/lang/Object;
.source "OrderUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SeqInfo"
.end annotation


# instance fields
.field public flag:Z

.field public id:I

.field public name:Ljava/lang/String;

.field public seq:I

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p1, "id"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "seq"    # I
    .param p4, "type"    # Ljava/lang/String;

    .prologue
    .line 172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    iput p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->id:I

    .line 174
    iput-object p2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->name:Ljava/lang/String;

    .line 175
    iput p3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->seq:I

    .line 176
    iput-object p4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->type:Ljava/lang/String;

    .line 177
    return-void
.end method

.method public constructor <init>(Landroid/database/Cursor;)V
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;

    .prologue
    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    const-string v0, "_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->id:I

    .line 167
    const-string v0, "name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->name:Ljava/lang/String;

    .line 168
    const-string v0, "seq"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->seq:I

    .line 169
    const-string v0, "type"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/OrderUtils$SeqInfo;->type:Ljava/lang/String;

    .line 170
    return-void
.end method
