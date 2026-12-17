.class final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;
.super Ljava/lang/Object;
.source "CotmCoordinates.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field hasPosition:Z

.field playerX:F

.field room:I

.field final x:[[I

.field final y:[[I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    const/16 v0, 0xf

    new-array v1, v0, [[I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->x:[[I

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->y:[[I

    .line 125
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;->room:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$1;)V
    .locals 0

    .line 123
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmCoordinates$Session;-><init>()V

    return-void
.end method
