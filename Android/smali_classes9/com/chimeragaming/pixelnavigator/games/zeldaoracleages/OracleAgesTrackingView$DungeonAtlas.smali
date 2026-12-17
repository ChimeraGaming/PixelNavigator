.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;
.super Ljava/lang/Object;
.source "OracleAgesTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DungeonAtlas"
.end annotation


# instance fields
.field final dungeon:I

.field final group:I

.field final image:Landroid/graphics/Bitmap;

.field final positions:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "[I>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(IILandroid/graphics/Bitmap;)V
    .locals 1

    .line 1435
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1434
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    .line 1436
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->group:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->dungeon:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->image:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method roomPosition(I)[I
    .locals 3

    .line 1438
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1439
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    if-ne v2, p1, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    return-object p1

    .line 1440
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
