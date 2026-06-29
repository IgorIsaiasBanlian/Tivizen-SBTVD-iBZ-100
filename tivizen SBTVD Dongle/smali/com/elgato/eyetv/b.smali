.class public Lcom/elgato/eyetv/b;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/util/ArrayList;

.field private b:Ljava/text/Collator;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/b;->b:Ljava/text/Collator;

    iget-object v0, p0, Lcom/elgato/eyetv/b;->b:Ljava/text/Collator;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/text/Collator;->setStrength(I)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/elgato/eyetv/b;->d()V

    return-void
.end method

.method static synthetic a(Lcom/elgato/eyetv/b;)Ljava/text/Collator;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b;->b:Ljava/text/Collator;

    return-object v0
.end method

.method private d()V
    .locals 4

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "AE"

    sget v3, Lcom/elgato/eyetv/l;->country_ae:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "AR"

    sget v3, Lcom/elgato/eyetv/l;->country_ar:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "AT"

    sget v3, Lcom/elgato/eyetv/l;->country_at:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "AU"

    sget v3, Lcom/elgato/eyetv/l;->country_au:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "BE"

    sget v3, Lcom/elgato/eyetv/l;->country_be:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "BR"

    sget v3, Lcom/elgato/eyetv/l;->country_br:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "CH"

    sget v3, Lcom/elgato/eyetv/l;->country_ch:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "CL"

    sget v3, Lcom/elgato/eyetv/l;->country_cl:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "CZ"

    sget v3, Lcom/elgato/eyetv/l;->country_cz:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "DE"

    sget v3, Lcom/elgato/eyetv/l;->country_de:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "DK"

    sget v3, Lcom/elgato/eyetv/l;->country_dk:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "ES"

    sget v3, Lcom/elgato/eyetv/l;->country_es:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "FI"

    sget v3, Lcom/elgato/eyetv/l;->country_fi:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "FR"

    sget v3, Lcom/elgato/eyetv/l;->country_fr:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "GR"

    sget v3, Lcom/elgato/eyetv/l;->country_gr:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "HR"

    sget v3, Lcom/elgato/eyetv/l;->country_hr:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "HU"

    sget v3, Lcom/elgato/eyetv/l;->country_hu:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "IS"

    sget v3, Lcom/elgato/eyetv/l;->country_is:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "IE"

    sget v3, Lcom/elgato/eyetv/l;->country_ie:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "IL"

    sget v3, Lcom/elgato/eyetv/l;->country_il:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "IT"

    sget v3, Lcom/elgato/eyetv/l;->country_it:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "JP"

    sget v3, Lcom/elgato/eyetv/l;->country_jp:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "LU"

    sget v3, Lcom/elgato/eyetv/l;->country_lu:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "NL"

    sget v3, Lcom/elgato/eyetv/l;->country_nl:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "NO"

    sget v3, Lcom/elgato/eyetv/l;->country_no:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "PE"

    sget v3, Lcom/elgato/eyetv/l;->country_pe:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "PL"

    sget v3, Lcom/elgato/eyetv/l;->country_pl:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "PT"

    sget v3, Lcom/elgato/eyetv/l;->country_pt:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "SE"

    sget v3, Lcom/elgato/eyetv/l;->country_se:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "SI"

    sget v3, Lcom/elgato/eyetv/l;->country_si:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "SK"

    sget v3, Lcom/elgato/eyetv/l;->country_sk:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "SM"

    sget v3, Lcom/elgato/eyetv/l;->country_sm:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "TR"

    sget v3, Lcom/elgato/eyetv/l;->country_tr:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "GB"

    sget v3, Lcom/elgato/eyetv/l;->country_gb:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "UA"

    sget v3, Lcom/elgato/eyetv/l;->country_ua:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "US"

    sget v3, Lcom/elgato/eyetv/l;->country_us:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "HK"

    sget v3, Lcom/elgato/eyetv/l;->country_hk:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "IN"

    sget v3, Lcom/elgato/eyetv/l;->country_in:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "ID"

    sget v3, Lcom/elgato/eyetv/l;->country_id:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "MO"

    sget v3, Lcom/elgato/eyetv/l;->country_mo:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "MY"

    sget v3, Lcom/elgato/eyetv/l;->country_my:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "NZ"

    sget v3, Lcom/elgato/eyetv/l;->country_nz:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "CN"

    sget v3, Lcom/elgato/eyetv/l;->country_cn:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "RU"

    sget v3, Lcom/elgato/eyetv/l;->country_ru:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "SG"

    sget v3, Lcom/elgato/eyetv/l;->country_sg:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "TH"

    sget v3, Lcom/elgato/eyetv/l;->country_th:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "TW"

    sget v3, Lcom/elgato/eyetv/l;->country_tw:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "VE"

    sget v3, Lcom/elgato/eyetv/l;->country_ve:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/elgato/eyetv/c;

    const-string v2, "ZA"

    sget v3, Lcom/elgato/eyetv/l;->country_za:I

    invoke-direct {v1, p0, v2, v3}, Lcom/elgato/eyetv/c;-><init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public a()I
    .locals 4

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/elgato/eyetv/b;->b()Ljava/lang/String;

    move-result-object v3

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/c;

    invoke-virtual {v0}, Lcom/elgato/eyetv/c;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    :goto_1
    return v1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public a(I)Lcom/elgato/eyetv/c;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/elgato/eyetv/c;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c()I
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method
