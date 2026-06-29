.class public La/a/a/be;
.super Ljava/lang/Object;


# static fields
.field private static volatile a:La/a/a/bb;


# direct methods
.method public static a()La/a/a/bb;
    .locals 1

    sget-object v0, La/a/a/be;->a:La/a/a/bb;

    if-nez v0, :cond_0

    new-instance v0, La/a/a/bg;

    invoke-direct {v0}, La/a/a/bg;-><init>()V

    sput-object v0, La/a/a/be;->a:La/a/a/bb;

    :cond_0
    sget-object v0, La/a/a/be;->a:La/a/a/bb;

    return-object v0
.end method
