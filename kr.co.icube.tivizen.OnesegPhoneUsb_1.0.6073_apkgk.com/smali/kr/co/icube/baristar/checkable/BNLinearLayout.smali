.class public Lkr/co/icube/baristar/checkable/BNLinearLayout;
.super Landroid/widget/LinearLayout;
.source "BNLinearLayout.java"

# interfaces
.implements Landroid/widget/Checkable;


# instance fields
.field final ATTR:Ljava/lang/String;

.field final NS:Ljava/lang/String;

.field public checkable:Landroid/widget/Checkable;

.field private checkableId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 20
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 11
    const-string v0, "http://schemas.android.com/apk/res/kr.co.icube.tvnb.oneseg1"

    iput-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->NS:Ljava/lang/String;

    .line 12
    const-string v0, "checkable"

    iput-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->ATTR:Ljava/lang/String;

    .line 22
    const-string v0, "http://schemas.android.com/apk/res/kr.co.icube.tvnb.oneseg1"

    const-string v1, "checkable"

    const/4 v2, 0x0

    invoke-interface {p2, v0, v1, v2}, Landroid/util/AttributeSet;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkableId:I

    .line 23
    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 1

    .prologue
    .line 28
    iget v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkableId:I

    invoke-virtual {p0, v0}, Lkr/co/icube/baristar/checkable/BNLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Checkable;

    iput-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    .line 30
    iget-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    if-eqz v0, :cond_0

    .line 32
    iget-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    invoke-interface {v0}, Landroid/widget/Checkable;->isChecked()Z

    .line 35
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setChecked(Z)V
    .locals 1
    .param p1, "checked"    # Z

    .prologue
    .line 41
    iget v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkableId:I

    invoke-virtual {p0, v0}, Lkr/co/icube/baristar/checkable/BNLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Checkable;

    iput-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    .line 43
    iget-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    if-eqz v0, :cond_0

    .line 45
    iget-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    invoke-interface {v0, p1}, Landroid/widget/Checkable;->setChecked(Z)V

    .line 47
    :cond_0
    return-void
.end method

.method public toggle()V
    .locals 1

    .prologue
    .line 52
    iget v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkableId:I

    invoke-virtual {p0, v0}, Lkr/co/icube/baristar/checkable/BNLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Checkable;

    iput-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    .line 54
    iget-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lkr/co/icube/baristar/checkable/BNLinearLayout;->checkable:Landroid/widget/Checkable;

    invoke-interface {v0}, Landroid/widget/Checkable;->toggle()V

    .line 58
    :cond_0
    return-void
.end method
