.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Selection"
.end annotation


# instance fields
.field final bytes:[[B

.field public final model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

.field final offsets:[I


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[I[[B)V
    .locals 3

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    array-length v0, p2

    array-length v1, p3

    if-ne v0, v1, :cond_2

    array-length v0, p2

    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->offsets:[I

    array-length p1, p3

    new-array p1, p1, [[B

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->bytes:[[B

    const/4 p1, 0x0

    :goto_0
    array-length v0, p3

    if-ge p1, v0, :cond_1

    aget v0, p2, p1

    if-lt v0, v1, :cond_0

    aget-object v0, p3, p1

    if-eqz v0, :cond_0

    aget-object v0, p3, p1

    array-length v0, v0

    const/4 v2, 0x1

    if-lt v0, v2, :cond_0

    aget-object v0, p3, p1

    array-length v0, v0

    const/16 v2, 0x40

    if-gt v0, v2, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;->bytes:[[B

    aget-object v2, p3, p1

    invoke-virtual {v2}, [B->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    aput-object v2, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native model signature"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native model signature bounds"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
