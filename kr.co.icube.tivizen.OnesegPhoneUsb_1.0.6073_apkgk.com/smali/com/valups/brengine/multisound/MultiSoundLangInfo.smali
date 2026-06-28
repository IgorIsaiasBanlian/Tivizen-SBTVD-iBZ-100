.class public Lcom/valups/brengine/multisound/MultiSoundLangInfo;
.super Ljava/lang/Object;
.source "MultiSoundLangInfo.java"


# static fields
.field public static final AUDIO_LANG_TYPE_CleanEffects:I = 0x1

.field public static final AUDIO_LANG_TYPE_HearingImpared:I = 0x2

.field public static final AUDIO_LANG_TYPE_Main:I = 0x0

.field public static final AUDIO_LANG_TYPE_VisualImparedCommentary:I = 0x3


# instance fields
.field public mCurrentLangCode:I

.field public mLangCodeList:[I

.field public mNumberOfLang:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput v0, p0, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mCurrentLangCode:I

    .line 23
    iput v0, p0, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mNumberOfLang:I

    .line 24
    return-void
.end method


# virtual methods
.method public setMultiSoundLangInfo(I[I)V
    .locals 1
    .param p1, "CurrentLangCode"    # I
    .param p2, "langCodeList"    # [I

    .prologue
    .line 27
    iput p1, p0, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mCurrentLangCode:I

    .line 28
    array-length v0, p2

    iput v0, p0, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mNumberOfLang:I

    .line 29
    iput-object p2, p0, Lcom/valups/brengine/multisound/MultiSoundLangInfo;->mLangCodeList:[I

    .line 30
    return-void
.end method
