.class public Lcom/elgato/eyetv/portablelib/PLObjectFactory;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native _createFileDev(Ljava/lang/String;Ljava/lang/String;I)J
.end method

.method private static native _createNetstreamDev(Ljava/lang/String;Ljava/lang/String;)J
.end method

.method private static native _createSATIPDev(Ljava/lang/String;Ljava/lang/String;IBBBB)J
.end method

.method private static native _createTivizenDev(Ljava/lang/String;Ljava/lang/String;IBBBB)J
.end method

.method private static native _setGenericDeviceJavaDelegate(JLjava/lang/Object;)V
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)J
    .locals 2

    invoke-static {p0, p1}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->_createNetstreamDev(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;I)J
    .locals 2

    invoke-static {p0, p1, p2}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->_createFileDev(Ljava/lang/String;Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;IBBBB)J
    .locals 2

    invoke-static/range {p0 .. p6}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->_createTivizenDev(Ljava/lang/String;Ljava/lang/String;IBBBB)J

    move-result-wide v0

    return-wide v0
.end method

.method public static a(JLjava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->_setGenericDeviceJavaDelegate(JLjava/lang/Object;)V

    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;IBBBB)J
    .locals 2

    invoke-static/range {p0 .. p6}, Lcom/elgato/eyetv/portablelib/PLObjectFactory;->_createSATIPDev(Ljava/lang/String;Ljava/lang/String;IBBBB)J

    move-result-wide v0

    return-wide v0
.end method
