.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
.super Landroid/app/Dialog;
.source "ThemeAlertDialog.java"


# instance fields
.field private btn_cancel:Landroid/widget/Button;

.field private btn_submit:Landroid/widget/Button;

.field private buttonsLayout:Landroid/widget/LinearLayout;

.field private cancelBtnClickListener:Landroid/view/View$OnClickListener;

.field private chk_Option:Landroid/widget/CheckBox;

.field private contentLayout:Landroid/widget/RelativeLayout;

.field private okBtnClickListener:Landroid/view/View$OnClickListener;

.field private text_message:Landroid/widget/TextView;

.field private text_title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "theme"    # I

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 21
    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->okBtnClickListener:Landroid/view/View$OnClickListener;

    .line 22
    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->cancelBtnClickListener:Landroid/view/View$OnClickListener;

    .line 27
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->requestWindowFeature(I)Z

    .line 28
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setFormat(I)V

    .line 29
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x201080

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 35
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 37
    const-string v0, "dlg_alert"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setContentView(I)V

    .line 38
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->initComponents()V

    .line 39
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)Landroid/view/View$OnClickListener;
    .locals 1

    .prologue
    .line 21
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->okBtnClickListener:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)Landroid/view/View$OnClickListener;
    .locals 1

    .prologue
    .line 22
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->cancelBtnClickListener:Landroid/view/View$OnClickListener;

    return-object v0
.end method


# virtual methods
.method public getCancelButton()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 152
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_cancel:Landroid/widget/Button;

    return-object v0
.end method

.method public getSubmitButton()Landroid/widget/Button;
    .locals 1

    .prologue
    .line 148
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_submit:Landroid/widget/Button;

    return-object v0
.end method

.method public initComponents()V
    .locals 2

    .prologue
    .line 43
    const-string v0, "text_title"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->text_title:Landroid/widget/TextView;

    .line 44
    const-string v0, "text_message"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->text_message:Landroid/widget/TextView;

    .line 45
    const-string v0, "btn_submit"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_submit:Landroid/widget/Button;

    .line 46
    const-string v0, "btn_cancel"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_cancel:Landroid/widget/Button;

    .line 47
    const-string v0, "chkBlueToothMsgDisable"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->chk_Option:Landroid/widget/CheckBox;

    .line 48
    const-string v0, "content"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->contentLayout:Landroid/widget/RelativeLayout;

    .line 49
    const-string v0, "buttons"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->buttonsLayout:Landroid/widget/LinearLayout;

    .line 51
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_submit:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_cancel:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    return-void
.end method

.method public isShowAgainOptionChecked()Z
    .locals 1

    .prologue
    .line 102
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->chk_Option:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    return v0
.end method

.method public removeCancelButton()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 143
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->buttonsLayout:Landroid/widget/LinearLayout;

    const-string v1, "line"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 144
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->buttonsLayout:Landroid/widget/LinearLayout;

    const-string v1, "btn_cancel"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 145
    return-void
.end method

.method public removeSubmitButton()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 138
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_submit:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 139
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->buttonsLayout:Landroid/widget/LinearLayout;

    const-string v1, "line"

    invoke-static {v1}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 140
    return-void
.end method

.method public setAdjustLayoutWidth(I)V
    .locals 4
    .param p1, "orientation"    # I

    .prologue
    const/4 v2, 0x0

    const/4 v3, -0x2

    .line 122
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 123
    const-string v0, "Dialog"

    const-string v1, "SCREEN: setLayout with PSW"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 124
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getPortraitScreenWidth()I

    move-result v1

    invoke-virtual {v0, v1, v3}, Landroid/view/Window;->setLayout(II)V

    .line 130
    :goto_0
    return-void

    .line 126
    :cond_0
    const-string v0, "Dialog"

    const-string v1, "SCREEN: setLayout with LSW"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lkr/co/icube/baristar/util/BNLogger;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/Util;->getLandscapeScreenWidth()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    div-int/lit8 v1, v1, 0x3

    invoke-virtual {v0, v1, v3}, Landroid/view/Window;->setLayout(II)V

    goto :goto_0
.end method

.method public setBtn_submitText(Ljava/lang/String;)V
    .locals 1
    .param p1, "value"    # Ljava/lang/String;

    .prologue
    .line 117
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_submit:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 118
    return-void
.end method

.method public setCancelButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 78
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->cancelBtnClickListener:Landroid/view/View$OnClickListener;

    .line 79
    return-void
.end method

.method public setOKButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 74
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->okBtnClickListener:Landroid/view/View$OnClickListener;

    .line 75
    return-void
.end method

.method public setThemeCancelBtnSettext(Ljava/lang/String;)V
    .locals 1
    .param p1, "str"    # Ljava/lang/String;

    .prologue
    .line 113
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_cancel:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 114
    return-void
.end method

.method public setThemeCancelBtnVisible(Z)V
    .locals 2
    .param p1, "visible"    # Z

    .prologue
    .line 106
    if-eqz p1, :cond_0

    .line 107
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_cancel:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 110
    :goto_0
    return-void

    .line 109
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->btn_cancel:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0
.end method

.method public setThemeMessage(Ljava/lang/String;)V
    .locals 2
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 90
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->contentLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 92
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->contentLayout:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->text_message:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 93
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->contentLayout:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->chk_Option:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 94
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->text_message:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    return-void
.end method

.method public setThemeTitle(I)V
    .locals 1
    .param p1, "titleResId"    # I

    .prologue
    .line 82
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->text_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 83
    return-void
.end method

.method public setThemeTitle(Ljava/lang/String;)V
    .locals 1
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 86
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->text_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    return-void
.end method

.method public setView(Landroid/view/View;)V
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 133
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->contentLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->removeAllViews()V

    .line 134
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->contentLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 135
    return-void
.end method

.method public setVisibleShowAgainOption(I)V
    .locals 1
    .param p1, "visible"    # I

    .prologue
    .line 98
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->chk_Option:Landroid/widget/CheckBox;

    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 99
    return-void
.end method
