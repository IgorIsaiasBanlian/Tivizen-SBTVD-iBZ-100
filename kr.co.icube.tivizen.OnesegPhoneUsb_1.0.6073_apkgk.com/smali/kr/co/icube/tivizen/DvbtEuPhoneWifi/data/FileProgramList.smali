.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;
.super Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;
.source "FileProgramList.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/io/Serializable;
.implements Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;",
        "Ljava/lang/Iterable",
        "<",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
        ">;",
        "Ljava/io/Serializable;",
        "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x3bd9a4d0eaea3edbL


# instance fields
.field protected list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
            ">;"
        }
    .end annotation
.end field

.field protected transient selectedIdx:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 13
    invoke-direct {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/PrintableListObject;-><init>()V

    .line 11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    .line 41
    const/4 v0, -0x1

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    .line 14
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->setListToPrint(Ljava/util/List;)V

    .line 15
    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 3
    .param p1, "aInputStream"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 132
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 135
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 137
    return-void

    .line 135
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 136
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    invoke-virtual {v0, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setOnSelectionChanged(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;)V

    goto :goto_0
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 0
    .param p1, "aOutputStream"    # Ljava/io/ObjectOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 142
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 143
    return-void
.end method


# virtual methods
.method public add(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 1
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    .line 72
    if-nez p1, :cond_0

    .line 77
    :goto_0
    return-void

    .line 75
    :cond_0
    invoke-virtual {p1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setOnSelectionChanged(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;)V

    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0
.end method

.method public addToFirst(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 2
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    .line 80
    if-nez p1, :cond_0

    .line 85
    :goto_0
    return-void

    .line 83
    :cond_0
    invoke-virtual {p1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setOnSelectionChanged(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;)V

    .line 84
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0
.end method

.method public clear()V
    .locals 1

    .prologue
    .line 123
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 124
    return-void
.end method

.method public clearSelected()V
    .locals 3

    .prologue
    .line 48
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_1

    .line 55
    :cond_0
    :goto_0
    return-void

    .line 51
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2

    .line 54
    const/4 v1, -0x1

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    goto :goto_0

    .line 51
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 52
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setSelected(Z)V

    goto :goto_1
.end method

.method public get(I)Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .locals 1
    .param p1, "index"    # I

    .prologue
    .line 65
    if-gez p1, :cond_0

    .line 66
    const/4 v0, 0x0

    .line 68
    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    goto :goto_0
.end method

.method public getList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
            ">;"
        }
    .end annotation

    .prologue
    .line 38
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    return-object v0
.end method

.method public getSelected()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    .locals 2

    .prologue
    .line 58
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    if-ltz v0, :cond_0

    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    if-gt v0, v1, :cond_1

    .line 59
    :cond_0
    const/4 v0, 0x0

    .line 61
    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    goto :goto_0
.end method

.method public getSelectedIdx()I
    .locals 1

    .prologue
    .line 44
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator",
            "<",
            "Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;",
            ">;"
        }
    .end annotation

    .prologue
    .line 19
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public onSelected(Ljava/lang/Object;)V
    .locals 4
    .param p1, "arg"    # Ljava/lang/Object;

    .prologue
    .line 24
    move-object v0, p1

    check-cast v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 26
    .local v0, "pgm":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    iput v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    .line 27
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 28
    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_2

    .line 35
    :cond_1
    return-void

    .line 28
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .line 29
    .local v1, "pgmList":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;
    if-eq v0, v1, :cond_0

    .line 32
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setSelected(Z)V

    goto :goto_0
.end method

.method public remove(I)V
    .locals 2
    .param p1, "idx"    # I

    .prologue
    .line 97
    if-ltz p1, :cond_0

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, p1, :cond_1

    .line 110
    :cond_0
    return-void

    .line 100
    :cond_1
    iget v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    if-ne p1, v1, :cond_2

    .line 101
    const/4 v1, -0x1

    iput v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    .line 103
    :cond_2
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 106
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 107
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    invoke-virtual {v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 108
    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->selectedIdx:I

    .line 106
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public remove(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 2
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    .line 113
    if-nez p1, :cond_1

    .line 120
    :cond_0
    :goto_0
    return-void

    .line 116
    :cond_1
    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 118
    .local v0, "idx":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 119
    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->remove(I)V

    goto :goto_0
.end method

.method public replaceFirst(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;)V
    .locals 2
    .param p1, "arg"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;

    .prologue
    const/4 v1, 0x0

    .line 88
    if-nez p1, :cond_0

    .line 94
    :goto_0
    return-void

    .line 91
    :cond_0
    invoke-virtual {p1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgram;->setOnSelectionChanged(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/recording/ListItemSelectedListener;)V

    .line 92
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 93
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_0
.end method

.method public size()I
    .locals 1

    .prologue
    .line 127
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/data/FileProgramList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
