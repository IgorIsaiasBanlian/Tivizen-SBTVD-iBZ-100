.class public Lcom/valups/brengine/channellist/T1ChannelInfo;
.super Ljava/lang/Object;
.source "T1ChannelInfo.java"


# static fields
.field public static final InvalidLogicalChNumber:I = 0x1869f


# instance fields
.field public flagHDChannel:I

.field public isAudioOnly:Z

.field public isCasChannel:Z

.field public isFavorite:Z

.field public isHDChannel:Z

.field public isHidden:Z

.field public key:Lcom/valups/brengine/channellist/T1ChannelKey;

.field public logicalChannelNumber:I

.field public name:Ljava/lang/String;

.field public sequenceNo:I

.field public signalStrength:I

.field public vendorLogicalChannelNumber:I

.field public vendorServiceType:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 3
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const v2, 0x1869f

    const/4 v1, 0x0

    .line 23
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 24
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 25
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 26
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 27
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 28
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 29
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 30
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 31
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 32
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 33
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 34
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 35
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 36
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 38
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;Z)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 3
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z

    .prologue
    const v2, 0x1869f

    const/4 v1, 0x0

    .line 43
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 44
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 45
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 46
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 47
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 48
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 49
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 50
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 51
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 52
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 53
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 54
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 55
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 56
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 58
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;ZI)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 3
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z
    .param p3, "logicalChannelNumber"    # I

    .prologue
    const/4 v2, 0x0

    .line 63
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 64
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 65
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 66
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 67
    iput p3, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 68
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 69
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 70
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 71
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 72
    const v1, 0x1869f

    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 73
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 74
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 75
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 76
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 78
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;ZIZZ)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 3
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z
    .param p3, "logicalChannelNumber"    # I
    .param p4, "isFavorite"    # Z
    .param p5, "isHidden"    # Z

    .prologue
    const/4 v2, 0x0

    .line 83
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 84
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 85
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 86
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 87
    iput p3, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 88
    iput-boolean p4, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 89
    iput-boolean p5, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 90
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 91
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 92
    const v1, 0x1869f

    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 93
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 94
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 95
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 96
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 98
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;ZIZZZ)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 3
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z
    .param p3, "logicalChannelNumber"    # I
    .param p4, "isFavorite"    # Z
    .param p5, "isHidden"    # Z
    .param p6, "isCasChannel"    # Z

    .prologue
    const/4 v2, 0x0

    .line 103
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 104
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 105
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 106
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 107
    iput p3, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 108
    iput-boolean p4, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 109
    iput-boolean p5, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 110
    iput-boolean p6, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 111
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 112
    const v1, 0x1869f

    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 113
    iput-boolean v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 114
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 115
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 116
    iput v2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 118
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;ZIZZZII)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 2
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z
    .param p3, "logicalChannelNumber"    # I
    .param p4, "isFavorite"    # Z
    .param p5, "isHidden"    # Z
    .param p6, "isCasChannel"    # Z
    .param p7, "vendorServiceType"    # I
    .param p8, "vendorLogicalChannelNumber"    # I

    .prologue
    const/4 v1, 0x0

    .line 131
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 132
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 133
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 134
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 135
    iput p3, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 136
    iput-boolean p4, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 137
    iput-boolean p5, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 138
    iput-boolean p6, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 139
    iput p7, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 140
    iput p8, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 141
    iput-boolean v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 142
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 143
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 144
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 146
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;ZIZZZIIZI)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 2
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z
    .param p3, "logicalChannelNumber"    # I
    .param p4, "isFavorite"    # Z
    .param p5, "isHidden"    # Z
    .param p6, "isCasChannel"    # Z
    .param p7, "vendorServiceType"    # I
    .param p8, "vendorLogicalChannelNumber"    # I
    .param p9, "isHDChannel"    # Z
    .param p10, "flagHDChannel"    # I

    .prologue
    const/4 v1, 0x0

    .line 160
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 161
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 162
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 163
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 164
    iput p3, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 165
    iput-boolean p4, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 166
    iput-boolean p5, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 167
    iput-boolean p6, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 168
    iput p7, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 169
    iput p8, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 170
    iput-boolean p9, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 171
    iput p10, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 172
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 173
    iput v1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 175
    return-object v0
.end method

.method public static createChannelInfo(Lcom/valups/brengine/channellist/T1ChannelKey;Ljava/lang/String;ZIZZZIIZIII)Lcom/valups/brengine/channellist/T1ChannelInfo;
    .locals 1
    .param p0, "key"    # Lcom/valups/brengine/channellist/T1ChannelKey;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "isAudioOnly"    # Z
    .param p3, "logicalChannelNumber"    # I
    .param p4, "isFavorite"    # Z
    .param p5, "isHidden"    # Z
    .param p6, "isCasChannel"    # Z
    .param p7, "vendorServiceType"    # I
    .param p8, "vendorLogicalChannelNumber"    # I
    .param p9, "isHDChannel"    # Z
    .param p10, "flagHDChannel"    # I
    .param p11, "sequenceNo"    # I
    .param p12, "signalStrength"    # I

    .prologue
    .line 191
    new-instance v0, Lcom/valups/brengine/channellist/T1ChannelInfo;

    invoke-direct {v0}, Lcom/valups/brengine/channellist/T1ChannelInfo;-><init>()V

    .line 192
    .local v0, "channel":Lcom/valups/brengine/channellist/T1ChannelInfo;
    iput-object p0, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    .line 193
    iput-object p1, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    .line 194
    iput-boolean p2, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isAudioOnly:Z

    .line 195
    iput p3, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->logicalChannelNumber:I

    .line 196
    iput-boolean p4, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isFavorite:Z

    .line 197
    iput-boolean p5, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHidden:Z

    .line 198
    iput-boolean p6, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isCasChannel:Z

    .line 199
    iput p7, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorServiceType:I

    .line 200
    iput p8, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->vendorLogicalChannelNumber:I

    .line 201
    iput-boolean p9, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->isHDChannel:Z

    .line 202
    iput p10, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->flagHDChannel:I

    .line 203
    iput p11, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->sequenceNo:I

    .line 204
    iput p12, v0, Lcom/valups/brengine/channellist/T1ChannelInfo;->signalStrength:I

    .line 206
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .prologue
    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "T1ChannelInfo [key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/valups/brengine/channellist/T1ChannelInfo;->key:Lcom/valups/brengine/channellist/T1ChannelKey;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/valups/brengine/channellist/T1ChannelInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
