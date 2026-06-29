.class final Lb/a/a/b;
.super Lorg/xml/sax/helpers/DefaultHandler;


# instance fields
.field a:Ljava/lang/String;

.field b:Lb/a/a/c;

.field c:Lb/a/a/b/a;

.field final synthetic d:Lb/a/a/a;


# direct methods
.method constructor <init>(Lb/a/a/a;)V
    .locals 1

    iput-object p1, p0, Lb/a/a/b;->d:Lb/a/a/a;

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lb/a/a/b;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lb/a/a/b;->a:Ljava/lang/String;

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "deviceType"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->a:Ljava/lang/String;

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "friendlyName"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->b:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v0, "manufacturer"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->c:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const-string v0, "manufacturerURL"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->d:Ljava/lang/String;

    goto :goto_0

    :cond_4
    const-string v0, "modelDescription"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->e:Ljava/lang/String;

    goto :goto_0

    :cond_5
    const-string v0, "modelName"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->f:Ljava/lang/String;

    goto :goto_0

    :cond_6
    const-string v0, "modelNumber"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->g:Ljava/lang/String;

    goto :goto_0

    :cond_7
    const-string v0, "modelURL"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->h:Ljava/lang/String;

    goto :goto_0

    :cond_8
    const-string v0, "serialNumber"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->i:Ljava/lang/String;

    goto :goto_0

    :cond_9
    const-string v0, "UDN"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->j:Ljava/lang/String;

    goto/16 :goto_0

    :cond_a
    const-string v0, "UPC"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/a;->k:Ljava/lang/String;

    goto/16 :goto_0

    :cond_b
    const-string v0, "mimetype"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lb/a/a/b;->b:Lb/a/a/c;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/c;->a:Ljava/lang/String;

    goto/16 :goto_0

    :cond_c
    const-string v0, "width"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lb/a/a/b;->b:Lb/a/a/c;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/c;->b:Ljava/lang/String;

    goto/16 :goto_0

    :cond_d
    const-string v0, "height"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lb/a/a/b;->b:Lb/a/a/c;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/c;->c:Ljava/lang/String;

    goto/16 :goto_0

    :cond_e
    const-string v0, "depth"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lb/a/a/b;->b:Lb/a/a/c;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/c;->d:Ljava/lang/String;

    goto/16 :goto_0

    :cond_f
    const-string v0, "url"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lb/a/a/b;->b:Lb/a/a/c;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/c;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_10
    const-string v0, "icon"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v0, v0, Lb/a/a/a;->l:Ljava/util/List;

    iget-object v1, p0, Lb/a/a/b;->b:Lb/a/a/c;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_11
    const-string v0, "serviceType"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/b/a;->a:Ljava/lang/String;

    goto/16 :goto_0

    :cond_12
    const-string v0, "serviceId"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/b/a;->b:Ljava/lang/String;

    goto/16 :goto_0

    :cond_13
    const-string v0, "SCPDURL"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/b/a;->c:Ljava/lang/String;

    goto/16 :goto_0

    :cond_14
    const-string v0, "controlURL"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/b/a;->d:Ljava/lang/String;

    goto/16 :goto_0

    :cond_15
    const-string v0, "eventSubURL"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    iget-object v1, p0, Lb/a/a/b;->a:Ljava/lang/String;

    iput-object v1, v0, Lb/a/a/b/a;->e:Ljava/lang/String;

    goto/16 :goto_0

    :cond_16
    const-string v0, "service"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lb/a/a/b;->d:Lb/a/a/a;

    iget-object v0, v0, Lb/a/a/a;->m:Ljava/util/List;

    iget-object v1, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 1

    const-string v0, ""

    iput-object v0, p0, Lb/a/a/b;->a:Ljava/lang/String;

    const-string v0, "icon"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lb/a/a/c;

    invoke-direct {v0}, Lb/a/a/c;-><init>()V

    iput-object v0, p0, Lb/a/a/b;->b:Lb/a/a/c;

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "service"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lb/a/a/b/a;

    invoke-direct {v0}, Lb/a/a/b/a;-><init>()V

    iput-object v0, p0, Lb/a/a/b;->c:Lb/a/a/b/a;

    goto :goto_0
.end method
