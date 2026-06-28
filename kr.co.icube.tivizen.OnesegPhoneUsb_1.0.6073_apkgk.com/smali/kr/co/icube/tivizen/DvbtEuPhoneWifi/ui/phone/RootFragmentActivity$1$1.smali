.class Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1$1;
.super Ljava/lang/Object;
.source "RootFragmentActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator",
        "<",
        "Lcom/valups/brengine/TvnbAPInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1;


# direct methods
.method constructor <init>(Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1$1;->this$1:Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1;

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/valups/brengine/TvnbAPInfo;Lcom/valups/brengine/TvnbAPInfo;)I
    .locals 2
    .param p1, "lhs"    # Lcom/valups/brengine/TvnbAPInfo;
    .param p2, "rhs"    # Lcom/valups/brengine/TvnbAPInfo;

    .prologue
    .line 174
    iget-object v0, p1, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p2, Lcom/valups/brengine/TvnbAPInfo;->Ssid:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .prologue
    .line 1
    check-cast p1, Lcom/valups/brengine/TvnbAPInfo;

    check-cast p2, Lcom/valups/brengine/TvnbAPInfo;

    invoke-virtual {p0, p1, p2}, Lkr/co/icube/tivizen/DvbtEuPhoneWifi/ui/phone/RootFragmentActivity$1$1;->compare(Lcom/valups/brengine/TvnbAPInfo;Lcom/valups/brengine/TvnbAPInfo;)I

    move-result v0

    return v0
.end method
