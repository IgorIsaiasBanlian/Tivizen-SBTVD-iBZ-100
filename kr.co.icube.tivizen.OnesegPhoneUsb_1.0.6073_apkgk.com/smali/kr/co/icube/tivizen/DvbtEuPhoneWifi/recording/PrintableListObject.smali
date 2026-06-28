.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;
.super Ljava/lang/Object;
.source "PrintableListObject.java"


# instance fields
.field private listToPrint:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setListToPrint(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 9
    .local p1, "arg":Ljava/util/List;, "Ljava/util/List<*>;"
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    .line 10
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .prologue
    .line 14
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0xc8

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 16
    .local v2, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    .line 19
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")-["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    iget-object v4, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 23
    .local v1, "objLast":Ljava/lang/Object;
    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;->listToPrint:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_0

    .line 33
    .end local v1    # "objLast":Ljava/lang/Object;
    :goto_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 23
    .restart local v1    # "objLast":Ljava/lang/Object;
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 24
    .local v0, "obj":Ljava/lang/Object;
    if-eq v0, v1, :cond_1

    .line 25
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 27
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 30
    .end local v0    # "obj":Ljava/lang/Object;
    .end local v1    # "objLast":Ljava/lang/Object;
    :cond_2
    const-string v3, "0 or setListToPrint(list) never called before)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1
.end method
