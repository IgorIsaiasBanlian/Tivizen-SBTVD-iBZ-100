.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;
.super Landroid/widget/FrameLayout;
.source "CustomFrameLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;
    }
.end annotation


# instance fields
.field private onSizeChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 21
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 22
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 17
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 13
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 14
    return-void
.end method


# virtual methods
.method public getOnSizeChangedListener()Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;
    .locals 1

    .prologue
    .line 40
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->onSizeChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;

    return-object v0
.end method

.method protected onSizeChanged(IIII)V
    .locals 6
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    const/4 v5, 0x0

    .line 26
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 28
    const-string v0, "DEBUG"

    const-string v1, "onSizeChanged/w:%d h:%d ow:%d oh:%d"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 30
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->onSizeChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;

    if-eqz v0, :cond_0

    .line 31
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->onSizeChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;

    invoke-interface {v0, p1, p2, p3, p4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;->onSizeChanged(IIII)V

    .line 33
    :cond_0
    return-void
.end method

.method public setOnSizeChangedListener(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;)V
    .locals 0
    .param p1, "onSizeChangedListener"    # Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;

    .prologue
    .line 44
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout;->onSizeChangedListener:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/CustomFrameLayout$OnSizeChangedListener;

    .line 45
    return-void
.end method
