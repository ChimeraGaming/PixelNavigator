.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;
.super Ljava/lang/Object;
.source "DragonWarsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final area:I

.field public final battle:Z

.field public final enemies:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

.field public final facing:I

.field public final height:I

.field public final party:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

.field public final portraitModel:I

.field public final portraitName:I

.field public final ram:[B

.field public final sram:[B

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>([B[BLjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->ram:[B

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->sram:[B

    const/16 v0, 0xa2b

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    const/16 v0, 0xa29

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->x:I

    const/16 v0, 0xa2a

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->y:I

    const/16 v0, 0xa2c

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->facing:I

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->WIDTH:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget v0, v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->width:I

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->HEIGHT:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->area:I

    aget v0, v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->height:I

    const/16 v0, 0x5f2

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0xff

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    const/16 v0, 0x520

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->portraitModel:I

    const/16 v0, 0x540

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->portraitName:I

    new-array p1, v1, [Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    invoke-interface {p3, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->party:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Member;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->battle:Z

    if-eqz p3, :cond_2

    move p3, v1

    :goto_1
    const/4 v0, 0x4

    if-ge p3, v0, :cond_2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    invoke-direct {v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;-><init>([BI)V

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->id:I

    if-eq v3, v2, :cond_1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->count:I

    if-lez v3, :cond_1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->model:I

    const/16 v4, 0x3c

    if-gt v3, v4, :cond_1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;->maxMemberHp:I

    if-lez v3, :cond_1

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_2
    new-array p2, v1, [Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    invoke-interface {p1, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->enemies:[Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Group;

    return-void
.end method


# virtual methods
.method public read(I)I
    .locals 2

    .line 18
    const/16 v0, 0x800

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->ram:[B

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_0
    const/16 v0, 0x6000

    if-lt p1, v0, :cond_1

    const v1, 0x8000

    if-ge p1, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState$Snapshot;->sram:[B

    sub-int/2addr p1, v0

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsState;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
