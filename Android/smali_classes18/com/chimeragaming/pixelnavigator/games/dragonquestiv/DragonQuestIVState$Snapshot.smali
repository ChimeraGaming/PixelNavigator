.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;
.super Ljava/lang/Object;
.source "DragonQuestIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

.field public effectSource:J

.field public effects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;",
            ">;"
        }
    .end annotation
.end field

.field public final fieldKey:Ljava/lang/String;

.field private flags:[B

.field public hasPickups:Z

.field public pickups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Pickup;",
            ">;"
        }
    .end annotation
.end field

.field public final player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

.field public readNanos:J

.field public final sampledAt:J

.field public final scriptId:I

.field public textureFrames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureFrame;",
            ">;"
        }
    .end annotation
.end field

.field public textureSource:J

.field public tiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;",
            ">;"
        }
    .end annotation
.end field

.field public world:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;


# direct methods
.method constructor <init>(ILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Ljava/util/List;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;",
            ">;J)V"
        }
    .end annotation

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effects:Ljava/util/List;

    .line 222
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->textureFrames:Ljava/util/List;

    .line 223
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->tiles:Ljava/util/List;

    .line 234
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->pickups:Ljava/util/List;

    .line 235
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->scriptId:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->fieldKey:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->actors:Ljava/util/List;

    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->sampledAt:J

    return-void
.end method

.method static synthetic access$002(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;[B)[B
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->flags:[B

    return-object p1
.end method


# virtual methods
.method public hasFlags()Z
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->flags:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->flags:[B

    array-length v0, v0

    const/16 v1, 0x3a0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isClaimed(I)Z
    .locals 5

    .line 230
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->hasFlags()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    ushr-int/lit8 v0, p1, 0x1d

    and-int/lit8 v0, v0, 0x3

    const v2, 0xffff

    and-int/2addr p1, v2

    .line 231
    const/4 v2, 0x1

    if-nez v0, :cond_1

    const/16 v3, 0x1800

    goto :goto_0

    :cond_1
    if-ne v0, v2, :cond_2

    const/16 v3, 0x400

    goto :goto_0

    :cond_2
    const/4 v3, 0x2

    if-ne v0, v3, :cond_3

    const/16 v3, 0x100

    goto :goto_0

    :cond_3
    move v3, v1

    :goto_0
    if-nez v0, :cond_4

    move v0, v1

    goto :goto_1

    :cond_4
    if-ne v0, v2, :cond_5

    const/16 v0, 0x300

    goto :goto_1

    :cond_5
    const/16 v0, 0x380

    .line 232
    :goto_1
    if-ge p1, v3, :cond_6

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->flags:[B

    ushr-int/lit8 v4, p1, 0x3

    add-int/2addr v0, v4

    aget-byte v0, v3, v0

    and-int/lit8 p1, p1, 0x7

    shl-int p1, v2, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_6

    move v1, v2

    :cond_6
    return v1

    .line 230
    :cond_7
    :goto_2
    return v1
.end method
