.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;
.super Ljava/lang/Object;
.source "PoolScript.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Node"
.end annotation


# instance fields
.field public address:I

.field public next:I

.field public opcode:I

.field public parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
