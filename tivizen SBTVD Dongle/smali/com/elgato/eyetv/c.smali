.class public Lcom/elgato/eyetv/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field final synthetic a:Lcom/elgato/eyetv/b;

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/elgato/eyetv/b;Ljava/lang/String;I)V
    .locals 2

    iput-object p1, p0, Lcom/elgato/eyetv/c;->a:Lcom/elgato/eyetv/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p3, p0, Lcom/elgato/eyetv/c;->b:I

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/c;->c:Ljava/lang/String;

    new-instance v0, Ljava/util/Locale;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayCountry()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/elgato/eyetv/c;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(Lcom/elgato/eyetv/c;)I
    .locals 3

    iget-object v0, p0, Lcom/elgato/eyetv/c;->a:Lcom/elgato/eyetv/b;

    invoke-static {v0}, Lcom/elgato/eyetv/b;->a(Lcom/elgato/eyetv/b;)Ljava/text/Collator;

    move-result-object v0

    iget-object v1, p0, Lcom/elgato/eyetv/c;->d:Ljava/lang/String;

    iget-object v2, p1, Lcom/elgato/eyetv/c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/c;->c:Ljava/lang/String;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/elgato/eyetv/c;->d:Ljava/lang/String;

    return-object v0
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lcom/elgato/eyetv/c;->b:I

    return v0
.end method

.method public synthetic compareTo(Ljava/lang/Object;)I
    .locals 1

    check-cast p1, Lcom/elgato/eyetv/c;

    invoke-virtual {p0, p1}, Lcom/elgato/eyetv/c;->a(Lcom/elgato/eyetv/c;)I

    move-result v0

    return v0
.end method
