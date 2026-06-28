.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;
.super Ljava/lang/Object;
.source "FileUtil.java"


# static fields
.field public static final ONE_GB:J = 0x40000000L

.field public static final ONE_KB:J = 0x400L

.field public static final ONE_MB:J = 0x100000L

.field public static final SEPARATOR_CHAR:C = '/'


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static AlaphabetFileSort(Ljava/util/List;Z)V
    .locals 1
    .param p1, "descent"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/io/File;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .line 170
    .local p0, "fileList":Ljava/util/List;, "Ljava/util/List<Ljava/io/File;>;"
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil$2;

    invoke-direct {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil$2;-><init>(Z)V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 180
    return-void
.end method

.method public static AlphabetFileSort([Ljava/io/File;Z)V
    .locals 1
    .param p0, "files"    # [Ljava/io/File;
    .param p1, "descent"    # Z

    .prologue
    .line 151
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil$1;

    invoke-direct {v0, p1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil$1;-><init>(Z)V

    invoke-static {p0, v0}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 161
    return-void
.end method

.method public static byteCountToDisplaySize(J)Ljava/lang/String;
    .locals 12
    .param p0, "size"    # J

    .prologue
    const-wide/32 v10, 0x40000000

    const-wide/32 v8, 0x100000

    const-wide/16 v6, 0x400

    const-wide/16 v4, 0x0

    .line 240
    div-long v2, p0, v10

    cmp-long v1, v2, v4

    if-lez v1, :cond_0

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    div-long v2, p0, v10

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " GB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 250
    .local v0, "displaySize":Ljava/lang/String;
    :goto_0
    return-object v0

    .line 242
    .end local v0    # "displaySize":Ljava/lang/String;
    :cond_0
    div-long v2, p0, v8

    cmp-long v1, v2, v4

    if-lez v1, :cond_1

    .line 243
    new-instance v1, Ljava/lang/StringBuilder;

    div-long v2, p0, v8

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " MB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 244
    .restart local v0    # "displaySize":Ljava/lang/String;
    goto :goto_0

    .end local v0    # "displaySize":Ljava/lang/String;
    :cond_1
    div-long v2, p0, v6

    cmp-long v1, v2, v4

    if-lez v1, :cond_2

    .line 245
    new-instance v1, Ljava/lang/StringBuilder;

    div-long v2, p0, v6

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " KB"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 246
    .restart local v0    # "displaySize":Ljava/lang/String;
    goto :goto_0

    .line 247
    .end local v0    # "displaySize":Ljava/lang/String;
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " bytes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "displaySize":Ljava/lang/String;
    goto :goto_0
.end method

.method public static countFilesInDirectory(Ljava/io/File;Z[Ljava/lang/String;)J
    .locals 10
    .param p0, "directory"    # Ljava/io/File;
    .param p1, "recursive"    # Z
    .param p2, "exts"    # [Ljava/lang/String;

    .prologue
    .line 259
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_0

    .line 260
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " does not exist"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 261
    .local v4, "message":Ljava/lang/String;
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-direct {v5, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 264
    .end local v4    # "message":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_1

    .line 265
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " is not a directory"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 266
    .restart local v4    # "message":Ljava/lang/String;
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-direct {v5, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 269
    .end local v4    # "message":Ljava/lang/String;
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 271
    .local v3, "files":[Ljava/io/File;
    const-wide/16 v0, 0x0

    .line 273
    .local v0, "count":J
    array-length v6, v3

    const/4 v5, 0x0

    :goto_0
    if-lt v5, v6, :cond_2

    .line 282
    return-wide v0

    .line 273
    :cond_2
    aget-object v2, v3, v5

    .line 275
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_4

    if-eqz p1, :cond_4

    .line 276
    const/4 v7, 0x1

    invoke-static {v2, v7, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->countFilesInDirectory(Ljava/io/File;Z[Ljava/lang/String;)J

    move-result-wide v8

    add-long/2addr v0, v8

    .line 273
    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 277
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_3

    if-eqz p2, :cond_5

    invoke-static {v2, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->inExtention(Ljava/io/File;[Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 278
    :cond_5
    const-wide/16 v8, 0x1

    add-long/2addr v0, v8

    goto :goto_1
.end method

.method public static doesExist(Ljava/io/File;)Z
    .locals 1
    .param p0, "file"    # Ljava/io/File;

    .prologue
    .line 354
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method public static doesExist(Ljava/lang/String;)Z
    .locals 1
    .param p0, "filepath"    # Ljava/lang/String;

    .prologue
    .line 345
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->doesExist(Ljava/io/File;)Z

    move-result v0

    return v0
.end method

.method public static formatSize(J)Ljava/lang/String;
    .locals 6
    .param p0, "size"    # J

    .prologue
    const-wide/16 v4, 0x400

    .line 292
    const/4 v2, 0x0

    .line 294
    .local v2, "suffix":Ljava/lang/String;
    cmp-long v3, p0, v4

    if-ltz v3, :cond_0

    .line 295
    const-string v2, "KB"

    .line 296
    div-long/2addr p0, v4

    .line 297
    cmp-long v3, p0, v4

    if-ltz v3, :cond_0

    .line 298
    const-string v2, "MB"

    .line 299
    div-long/2addr p0, v4

    .line 300
    cmp-long v3, p0, v4

    if-ltz v3, :cond_0

    .line 301
    const-string v2, "GB"

    .line 302
    div-long/2addr p0, v4

    .line 307
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 309
    .local v1, "resultBuffer":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    add-int/lit8 v0, v3, -0x3

    .line 310
    .local v0, "commaOffset":I
    :goto_0
    if-gtz v0, :cond_2

    .line 315
    if-eqz v2, :cond_1

    .line 316
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 311
    :cond_2
    const/16 v3, 0x2c

    invoke-virtual {v1, v0, v3}, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;

    .line 312
    add-int/lit8 v0, v0, -0x3

    goto :goto_0
.end method

.method public static getBaseName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "path"    # Ljava/lang/String;

    .prologue
    .line 326
    const/4 v0, 0x0

    .line 327
    .local v0, "baseName":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 328
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 329
    .local v1, "idx":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    .line 330
    move-object v0, p0

    .line 336
    .end local v1    # "idx":I
    :cond_0
    :goto_0
    return-object v0

    .line 332
    .restart local v1    # "idx":I
    :cond_1
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getExtention(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 31
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 32
    .local v0, "pos":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    .line 33
    :cond_0
    const/4 v1, 0x0

    .line 36
    :goto_0
    return-object v1

    :cond_1
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0
.end method

.method public static getExtentions(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .param p0, "file"    # Ljava/io/File;

    .prologue
    .line 45
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->getExtention(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static hasExtention(Ljava/lang/String;)Z
    .locals 2
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 21
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 22
    .local v0, "pos":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x1

    goto :goto_0
.end method

.method public static inExtention(Ljava/io/File;[Ljava/lang/String;)Z
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .param p1, "extentions"    # [Ljava/lang/String;

    .prologue
    .line 108
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->inExtention(Ljava/io/File;[Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static inExtention(Ljava/io/File;[Ljava/lang/String;Z)Z
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .param p1, "extentions"    # [Ljava/lang/String;
    .param p2, "ignoreCase"    # Z

    .prologue
    .line 119
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->inExtention(Ljava/lang/String;[Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static inExtention(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 1
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "extentions"    # [Ljava/lang/String;

    .prologue
    .line 82
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->inExtention(Ljava/lang/String;[Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static inExtention(Ljava/lang/String;[Ljava/lang/String;Z)Z
    .locals 5
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "extentions"    # [Ljava/lang/String;
    .param p2, "ignoreCase"    # Z

    .prologue
    const/4 v1, 0x0

    .line 93
    array-length v3, p1

    move v2, v1

    :goto_0
    if-lt v2, v3, :cond_0

    .line 98
    :goto_1
    return v1

    .line 93
    :cond_0
    aget-object v0, p1, v2

    .line 94
    .local v0, "extention":Ljava/lang/String;
    invoke-static {p0, v0, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->isExtention(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 95
    const/4 v1, 0x1

    goto :goto_1

    .line 93
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method public static isExtention(Ljava/io/File;Ljava/lang/String;Z)Z
    .locals 1
    .param p0, "file"    # Ljava/io/File;
    .param p1, "extention"    # Ljava/lang/String;
    .param p2, "ignoreCase"    # Z

    .prologue
    .line 72
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->isExtention(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static isExtention(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 4
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "extention"    # Ljava/lang/String;
    .param p2, "ignoreCase"    # Z

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 56
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->getExtention(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 57
    .local v0, "fileExtention":Ljava/lang/String;
    if-eqz p2, :cond_2

    .line 58
    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 60
    :cond_0
    :goto_0
    return v1

    :cond_1
    move v1, v2

    .line 58
    goto :goto_0

    .line 60
    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    :cond_3
    move v1, v2

    goto :goto_0
.end method

.method public static sizeOfDirectory(Ljava/io/File;)J
    .locals 8
    .param p0, "directory"    # Ljava/io/File;

    .prologue
    .line 188
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    .line 189
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " does not exist"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 190
    .local v3, "message":Ljava/lang/String;
    new-instance v6, Ljava/lang/IllegalArgumentException;

    invoke-direct {v6, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 193
    .end local v3    # "message":Ljava/lang/String;
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_1

    .line 194
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is not a directory"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 195
    .restart local v3    # "message":Ljava/lang/String;
    new-instance v6, Ljava/lang/IllegalArgumentException;

    invoke-direct {v6, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 198
    .end local v3    # "message":Ljava/lang/String;
    :cond_1
    const-wide/16 v4, 0x0

    .line 200
    .local v4, "size":J
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 201
    .local v1, "files":[Ljava/io/File;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v6, v1

    if-lt v2, v6, :cond_2

    .line 211
    return-wide v4

    .line 202
    :cond_2
    aget-object v0, v1, v2

    .line 204
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 205
    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->sizeOfDirectory(Ljava/io/File;)J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 201
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 207
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v6

    add-long/2addr v4, v6

    goto :goto_1
.end method

.method public static withoutExtention(Ljava/io/File;)Ljava/lang/String;
    .locals 1
    .param p0, "file"    # Ljava/io/File;

    .prologue
    .line 141
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->withoutExtention(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static withoutExtention(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0, "filename"    # Ljava/lang/String;

    .prologue
    .line 128
    invoke-static {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/FileUtil;->hasExtention(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 129
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 130
    .local v0, "pos":I
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 132
    .end local v0    # "pos":I
    .end local p0    # "filename":Ljava/lang/String;
    :cond_0
    return-object p0
.end method
