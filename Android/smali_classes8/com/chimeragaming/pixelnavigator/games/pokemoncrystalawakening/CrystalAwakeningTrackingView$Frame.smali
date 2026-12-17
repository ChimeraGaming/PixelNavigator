.class final Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;
.super Ljava/lang/Object;
.source "CrystalAwakeningTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final badges:[Z

.field final battle:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Battle;

.field final encounters:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Item;",
            ">;"
        }
    .end annotation
.end field

.field final key:Ljava/lang/String;

.field final map:Landroid/graphics/Bitmap;

.field final metadata:Lorg/json/JSONObject;

.field final name:Ljava/lang/String;

.field final party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Battle;[ZLjava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Battle;",
            "[Z",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 415
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->key:Ljava/lang/String;

    :goto_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->key:Ljava/lang/String;

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->name:Ljava/lang/String;

    :goto_1
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->name:Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_2

    move-object v1, v0

    goto :goto_2

    :cond_2
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->map:Landroid/graphics/Bitmap;

    :goto_2
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->map:Landroid/graphics/Bitmap;

    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->metadata:Lorg/json/JSONObject;

    :goto_3
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->metadata:Lorg/json/JSONObject;

    if-nez p1, :cond_4

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_4

    :cond_4
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->actors:Ljava/util/List;

    :goto_4
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->actors:Ljava/util/List;

    if-nez p1, :cond_5

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_5

    :cond_5
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->items:Ljava/util/List;

    :goto_5
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->items:Ljava/util/List;

    const/4 v0, 0x0

    if-nez p1, :cond_6

    move v1, v0

    goto :goto_6

    :cond_6
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->x:F

    :goto_6
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->x:F

    if-nez p1, :cond_7

    goto :goto_7

    :cond_7
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->y:F

    :goto_7
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->y:F

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->badges:[Z

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->party:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->battle:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Battle;

    if-nez p1, :cond_8

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;-><init>()V

    goto :goto_8

    :cond_8
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->encounters:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;

    :goto_8
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->encounters:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Lorg/json/JSONObject;Ljava/util/List;Ljava/util/List;FF[ZLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Item;",
            ">;FF[Z",
            "Ljava/util/List<",
            "*>;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;",
            ")V"
        }
    .end annotation

    .line 414
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->map:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->metadata:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->actors:Ljava/util/List;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->items:Ljava/util/List;

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->x:F

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->y:F

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->badges:[Z

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->party:Ljava/util/List;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->battle:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Battle;

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$Frame;->encounters:Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAwakeningTrackingView$CatchList;

    return-void
.end method
