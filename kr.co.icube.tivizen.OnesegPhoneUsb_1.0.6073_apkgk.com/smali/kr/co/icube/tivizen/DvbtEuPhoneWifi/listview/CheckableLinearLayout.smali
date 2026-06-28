.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;
.super Landroid/widget/LinearLayout;
.source "CheckableLinearLayout.java"

# interfaces
.implements Landroid/widget/Checkable;


# instance fields
.field final ATTR:Ljava/lang/String;

.field NS:Ljava/lang/String;

.field public checkable:Landroid/widget/Checkable;

.field private checkableId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 35
    const-string v0, "http://schemas.android.com/apk/res/"

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->NS:Ljava/lang/String;

    .line 37
    const-string v0, "checkable"

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->ATTR:Ljava/lang/String;

    .line 45
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->NS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->NS:Ljava/lang/String;

    .line 46
    const-string v0, "PACKAGE"

    const-string v1, "name = %s"

    new-array v2, v5, [Ljava/lang/Object;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->NS:Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 48
    const v0, 0x1020017

    iput v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkableId:I

    .line 49
    const-string v0, "PACKAGE"

    const-string v1, "checkableId = %d"

    new-array v2, v5, [Ljava/lang/Object;

    iget v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkableId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 50
    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 54
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkableId:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Checkable;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    .line 56
    const-string v0, "DEBUG"

    const-string v1, "checkable: %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 58
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    invoke-interface {v0}, Landroid/widget/Checkable;->isChecked()Z

    .line 62
    :cond_0
    return v4
.end method

.method public setChecked(Z)V
    .locals 1
    .param p1, "checked"    # Z

    .prologue
    .line 67
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkableId:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Checkable;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    .line 69
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    if-eqz v0, :cond_0

    .line 70
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    invoke-interface {v0, p1}, Landroid/widget/Checkable;->setChecked(Z)V

    .line 72
    :cond_0
    return-void
.end method

.method public toggle()V
    .locals 1

    .prologue
    .line 76
    iget v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkableId:I

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Checkable;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    .line 78
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/listview/CheckableLinearLayout;->checkable:Landroid/widget/Checkable;

    invoke-interface {v0}, Landroid/widget/Checkable;->toggle()V

    .line 81
    :cond_0
    return-void
.end method
