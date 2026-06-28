.class public Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;
.super Lkr/co/icube/baristar/ui/BNFragmentActivity;
.source "TestActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;
    }
.end annotation


# static fields
.field public static final DLG_INTERNAL_EXPORTER:I = 0x1

.field public static final DLG_TEST:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public copy(Ljava/io/File;Ljava/io/File;)V
    .locals 13
    .param p1, "src"    # Ljava/io/File;
    .param p2, "dest"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 192
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 194
    const-string v8, "DEBUG"

    const-string v9, "copy directory [%s] -> [%s]"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x1

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 196
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 198
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    .line 200
    .local v3, "files":[Ljava/lang/String;
    const-string v8, "DEBUG"

    const-string v9, "list:{%s}"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    array-length v9, v3

    const/4 v8, 0x0

    :goto_0
    if-lt v8, v9, :cond_0

    .line 226
    .end local v3    # "files":[Ljava/lang/String;
    :goto_1
    return-void

    .line 202
    .restart local v3    # "files":[Ljava/lang/String;
    :cond_0
    aget-object v2, v3, v8

    .line 204
    .local v2, "file":Ljava/lang/String;
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 205
    .local v7, "srcFile":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 207
    .local v1, "destFile":Ljava/io/File;
    invoke-virtual {p0, v7, v1}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 202
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 212
    .end local v1    # "destFile":Ljava/io/File;
    .end local v2    # "file":Ljava/lang/String;
    .end local v3    # "files":[Ljava/lang/String;
    .end local v7    # "srcFile":Ljava/io/File;
    :cond_1
    const-string v8, "DEBUG"

    const-string v9, "copy file [%s] -> [%s]"

    const/4 v10, 0x2

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x1

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    invoke-static {v8, v9, v10}, Lkr/co/icube/baristar/util/BNLogger;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 214
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 215
    .local v4, "in":Ljava/io/InputStream;
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 217
    .local v6, "out":Ljava/io/OutputStream;
    const/16 v8, 0x1000

    new-array v0, v8, [B

    .line 219
    .local v0, "buffer":[B
    :goto_2
    invoke-virtual {v4, v0}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .local v5, "len":I
    if-gez v5, :cond_2

    .line 223
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 224
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    goto :goto_1

    .line 220
    :cond_2
    const/4 v8, 0x0

    invoke-virtual {v6, v0, v8, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1
    .param p1, "arg0"    # Landroid/os/Bundle;

    .prologue
    .line 50
    invoke-super {p0, p1}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->openDialog(I)V

    .line 67
    return-void
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 71
    invoke-super {p0, p1, p2, p3}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 76
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onDestroy()V

    .line 77
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 45
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onPause()V

    .line 46
    return-void
.end method

.method protected onResume()V
    .locals 0

    .prologue
    .line 40
    invoke-super {p0}, Lkr/co/icube/baristar/ui/BNFragmentActivity;->onResume()V

    .line 41
    return-void
.end method

.method public openDialog(I)V
    .locals 14
    .param p1, "dlgId"    # I

    .prologue
    const/4 v13, 0x0

    const v10, 0x1020014

    const/4 v12, 0x1

    const/4 v11, 0x0

    .line 80
    packed-switch p1, :pswitch_data_0

    .line 189
    :goto_0
    return-void

    .line 83
    :pswitch_0
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v8, "Theme.Dialog"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v0, p0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 85
    .local v0, "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    invoke-virtual {v0, v11}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelable(Z)V

    .line 87
    const-string v8, "Home Network Mode"

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v8

    const-string v9, "dlg_aplist"

    invoke-static {v9}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9, v13}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    .line 91
    .local v7, "view":Landroid/view/View;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 92
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v8, "item1"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    const-string v8, "item2"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    const-string v8, "item3"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    const-string v8, "item4"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    const-string v8, "item5"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    const-string v8, "item6"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    const-string v8, "item7"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    const-string v8, "item8"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    const-string v8, "item9"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    const-string v8, "item10"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    const-string v8, "item11"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    const-string v8, "item12"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    const-string v8, "item13"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    const-string v8, "item14"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    const-string v8, "item15"

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 109
    .local v5, "tv":Landroid/widget/TextView;
    const-string v8, "msg_ap_found"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getString(Ljava/lang/String;)I

    move-result v8

    new-array v9, v12, [Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v11

    invoke-virtual {p0, v8, v9}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    const v8, 0x102000a

    invoke-virtual {v7, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 112
    .local v2, "lv":Landroid/widget/ListView;
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;

    invoke-direct {v8, p0, p0, v1, v2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$TestAdapter;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Landroid/content/Context;Ljava/util/List;Landroid/widget/ListView;)V

    invoke-virtual {v2, v8}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 113
    invoke-virtual {v2, v12}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 114
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$1;

    invoke-direct {v8, p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$1;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 124
    invoke-virtual {v0, v7}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 126
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$2;

    invoke-direct {v8, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$2;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 136
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$3;

    invoke-direct {v8, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$3;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 143
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .line 148
    .end local v0    # "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "lv":Landroid/widget/ListView;
    .end local v5    # "tv":Landroid/widget/TextView;
    .end local v7    # "view":Landroid/view/View;
    :pswitch_1
    new-instance v0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;

    const-string v8, "Theme.Dialog"

    invoke-static {v8}, Lkr/co/icube/baristar/util/BNResourceManager;->getStyle(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v0, p0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;-><init>(Landroid/content/Context;I)V

    .line 150
    .restart local v0    # "dlg":Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;
    const-string v8, "Export internal storage"

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setThemeTitle(Ljava/lang/String;)V

    .line 152
    invoke-virtual {p0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v8

    const-string v9, "dlg_channelscan_name"

    invoke-static {v9}, Lkr/co/icube/baristar/util/BNResourceManager;->getLayout(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9, v13}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v6

    .line 153
    .local v6, "v":Landroid/view/View;
    invoke-virtual {v6, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 154
    .restart local v5    # "tv":Landroid/widget/TextView;
    const-string v8, "Destination path:"

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    const v8, 0x1020003

    invoke-virtual {v6, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 156
    .local v4, "pw":Landroid/widget/EditText;
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 157
    .local v3, "path":Ljava/lang/String;
    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 158
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setSelection(I)V

    .line 160
    invoke-virtual {v0, v6}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setView(Landroid/view/View;)V

    .line 162
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;

    invoke-direct {v8, p0, v0, v4}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$4;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;Landroid/widget/EditText;)V

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setOKButtonListener(Landroid/view/View$OnClickListener;)V

    .line 178
    new-instance v8, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$5;

    invoke-direct {v8, p0, v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity$5;-><init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/TestActivity;Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;)V

    invoke-virtual {v0, v8}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->setCancelButtonListener(Landroid/view/View$OnClickListener;)V

    .line 185
    invoke-virtual {v0}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/util/ThemeAlertDialog;->show()V

    goto/16 :goto_0

    .line 80
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
