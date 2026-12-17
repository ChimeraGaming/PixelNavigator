.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;
.super Ljava/lang/Object;
.source "PoolScript.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Param"
.end annotation


# instance fields
.field public address:I

.field public end:I

.field public start:I

.field public text:[B

.field public type:I

.field public value:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    return-void
.end method
