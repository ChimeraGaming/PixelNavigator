.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;
.super Ljava/lang/Object;
.source "DragonQuestVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Field"
.end annotation


# instance fields
.field private final ambient:[F

.field private final camera:[F

.field private final flags:[B

.field public final meshCount:I

.field public final nativeIdentity:Ljava/lang/String;

.field public final playerX:F

.field public final playerY:F

.field public final playerZ:F

.field public final sceneAddress:I

.field public final sceneId:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;IIFFF[F[F[BLjava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneId:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->meshCount:I

    .line 26
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerX:F

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerY:F

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->playerZ:F

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->ambient:[F

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->camera:[F

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->flags:[B

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->nativeIdentity:Ljava/lang/String;

    .line 27
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IIFFF[F[F[BLjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$1;)V
    .locals 0

    .line 18
    invoke-direct/range {p0 .. p10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;-><init>(Ljava/lang/String;IIFFF[F[F[BLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public ambient()[F
    .locals 1

    .line 28
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->ambient:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public camera()[F
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->camera:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public isClaimed(I)Z
    .locals 2

    .line 30
    if-ltz p1, :cond_0

    const/16 v0, 0x2800

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->flags:[B

    ushr-int/lit8 v1, p1, 0x3

    aget-byte v0, v0, v1

    and-int/lit8 p1, p1, 0x7

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
