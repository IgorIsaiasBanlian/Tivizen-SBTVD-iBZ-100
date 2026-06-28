.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;
.super Landroid/app/Dialog;
.source "ThemeProgressDialog.java"


# instance fields
.field private btn_cancel:Landroid/widget/Button;

.field private btn_submit:Landroid/widget/Button;

.field private cancelBtnClickListener:Landroid/view/View$OnClickListener;

.field private mProgressBar:Landroid/widget/ProgressBar;

.field private mStatusLabel:Landroid/widget/TextView;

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

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 18
    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->okBtnClickListener:Landroid/view/View$OnClickListener;

    .line 19
    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->cancelBtnClickListener:Landroid/view/View$OnClickListener;

    .line 24
    invoke-virtual {p0, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->requestWindowFeature(I)Z

    .line 25
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setFormat(I)V

    .line 26
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x201080

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 32
    const-string v0, "dlg_progress"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->setContentView(I)V

    .line 33
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->initComponents()V

    .line 34
    return-void
.end method

.method static synthetic access$0(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)Landroid/view/View$OnClickListener;
    .locals 1

    .prologue
    .line 18
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->okBtnClickListener:Landroid/view/View$OnClickListener;

    return-object v0
.end method

.method static synthetic access$1(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)Landroid/view/View$OnClickListener;
    .locals 1

    .prologue
    .line 19
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->cancelBtnClickListener:Landroid/view/View$OnClickListener;

    return-object v0
.end method


# virtual methods
.method public getThemeProgress()I
    .locals 1

    .prologue
    .line 109
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v0

    return v0
.end method

.method public initComponents()V
    .locals 2

    .prologue
    .line 38
    const-string v0, "text_title"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->text_title:Landroid/widget/TextView;

    .line 39
    const-string v0, "text_message"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->text_message:Landroid/widget/TextView;

    .line 40
    const-string v0, "progress_bar"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    .line 41
    const-string v0, "lbl_progress_status"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mStatusLabel:Landroid/widget/TextView;

    .line 42
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mStatusLabel:Landroid/widget/TextView;

    const-string v1, "0%"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    const-string v0, "btn_submit"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_submit:Landroid/widget/Button;

    .line 44
    const-string v0, "btn_cancel"

    invoke-static {v0}, Lkr/co/icube/baristar/util/BNResourceManager;->getId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_cancel:Landroid/widget/Button;

    .line 45
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_submit:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$1;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_cancel:Landroid/widget/Button;

    new-instance v1, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$2;

    invoke-direct {v1, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    return-void
.end method

.method public setCancelButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 72
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->cancelBtnClickListener:Landroid/view/View$OnClickListener;

    .line 73
    return-void
.end method

.method public setOKButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 0
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .prologue
    .line 68
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->okBtnClickListener:Landroid/view/View$OnClickListener;

    .line 69
    return-void
.end method

.method public setThemeCancelBtnVisible(Z)V
    .locals 2
    .param p1, "visible"    # Z

    .prologue
    .line 88
    if-eqz p1, :cond_0

    .line 89
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_cancel:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 92
    :goto_0
    return-void

    .line 91
    :cond_0
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_cancel:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0
.end method

.method public setThemeMax(I)V
    .locals 1
    .param p1, "max"    # I

    .prologue
    .line 100
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 101
    return-void
.end method

.method public setThemeMessage(Ljava/lang/String;)V
    .locals 1
    .param p1, "message"    # Ljava/lang/String;

    .prologue
    .line 80
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->text_message:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    return-void
.end method

.method public setThemeOKBtnEnable(Z)V
    .locals 1
    .param p1, "enable"    # Z

    .prologue
    .line 84
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->btn_submit:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 85
    return-void
.end method

.method public setThemeProgress(I)V
    .locals 3
    .param p1, "progress"    # I

    .prologue
    .line 95
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 96
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mStatusLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    return-void
.end method

.method public setThemeTitle(Ljava/lang/String;)V
    .locals 1
    .param p1, "title"    # Ljava/lang/String;

    .prologue
    .line 76
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->text_title:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    return-void
.end method

.method public themeIncrementProgressBy(I)V
    .locals 3
    .param p1, "diff"    # I

    .prologue
    .line 104
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->incrementProgressBy(I)V

    .line 105
    iget-object v0, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mStatusLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeProgressDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2}, Landroid/widget/ProgressBar;->getProgress()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 106
    return-void
.end method
