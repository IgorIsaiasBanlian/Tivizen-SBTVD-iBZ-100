.class public Lkr/co/icube/baristar/BNAppDelegate;
.super Landroid/app/Application;
.source "BNAppDelegate.java"


# static fields
.field private static singleton:Lkr/co/icube/baristar/BNAppDelegate;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static getInstance()Lkr/co/icube/baristar/BNAppDelegate;
    .locals 1

    .prologue
    .line 17
    sget-object v0, Lkr/co/icube/baristar/BNAppDelegate;->singleton:Lkr/co/icube/baristar/BNAppDelegate;

    return-object v0
.end method


# virtual methods
.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0
    .param p1, "config"    # Landroid/content/res/Configuration;

    .prologue
    .line 48
    invoke-super {p0, p1}, Landroid/app/Application;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 49
    return-void
.end method

.method public onCreate()V
    .locals 0

    .prologue
    .line 24
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 25
    sput-object p0, Lkr/co/icube/baristar/BNAppDelegate;->singleton:Lkr/co/icube/baristar/BNAppDelegate;

    .line 26
    return-void
.end method

.method public onLowMemory()V
    .locals 0

    .prologue
    .line 41
    invoke-super {p0}, Landroid/app/Application;->onLowMemory()V

    .line 42
    return-void
.end method

.method public onTerminate()V
    .locals 0

    .prologue
    .line 33
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    .line 34
    return-void
.end method
