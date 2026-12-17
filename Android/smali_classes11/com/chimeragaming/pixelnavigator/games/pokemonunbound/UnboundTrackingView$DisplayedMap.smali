.class final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
.super Ljava/lang/Object;
.source "UnboundTrackingView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DisplayedMap"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008 \n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u0087\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u0012\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u0012\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0008\u0012\u000c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0008\u0012\u000c\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010\u0012\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u0012\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0008\u0012\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017\u00a2\u0006\u0004\u0008\u0018\u0010\u0019J\t\u0010+\u001a\u00020\u0003H\u00c6\u0003J\t\u0010,\u001a\u00020\u0005H\u00c6\u0003J\t\u0010-\u001a\u00020\u0005H\u00c6\u0003J\u000f\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u00c6\u0003J\u000f\u0010/\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u00c6\u0003J\u000f\u00100\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0008H\u00c6\u0003J\u000f\u00101\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0008H\u00c6\u0003J\u000f\u00102\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010H\u00c6\u0003J\u000b\u00103\u001a\u0004\u0018\u00010\u0013H\u00c6\u0003J\u000f\u00104\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0008H\u00c6\u0003J\u000b\u00105\u001a\u0004\u0018\u00010\u0017H\u00c6\u0003J\u009f\u0001\u00106\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u000e\u0008\u0002\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u000e\u0008\u0002\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u00082\u000e\u0008\u0002\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u00082\u000e\u0008\u0002\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u00082\u000e\u0008\u0002\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u00102\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u000e\u0008\u0002\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u00082\n\u0008\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u00c6\u0001J\u0013\u00107\u001a\u0002082\u0008\u00109\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010:\u001a\u00020\u0011H\u00d6\u0001J\t\u0010;\u001a\u00020<H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001dR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001dR\u0017\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010 R\u0017\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008!\u0010 R\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010 R\u0017\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008#\u0010 R\u0017\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010%R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008&\u0010\'R\u0017\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008(\u0010 R\u0013\u0010\u0016\u001a\u0004\u0018\u00010\u0017\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008)\u0010*\u00a8\u0006="
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "bitmap",
        "Landroid/graphics/Bitmap;",
        "playerBitmap",
        "mapItems",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
        "unclaimedMapItems",
        "mapObjects",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
        "liveMapSprites",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
        "suppressedAuthoredIds",
        "",
        "",
        "flagSnapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
        "encounterSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)V",
        "getLocation",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "getBitmap",
        "()Landroid/graphics/Bitmap;",
        "getPlayerBitmap",
        "getMapItems",
        "()Ljava/util/List;",
        "getUnclaimedMapItems",
        "getMapObjects",
        "getLiveMapSprites",
        "getSuppressedAuthoredIds",
        "()Ljava/util/Set;",
        "getFlagSnapshot",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;",
        "getEncounters",
        "getEncounterSurface",
        "()Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "component11",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final encounters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
            ">;"
        }
    .end annotation
.end field

.field private final flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

.field private final liveMapSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

.field private final mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final mapObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final playerBitmap:Landroid/graphics/Bitmap;

.field private final suppressedAuthoredIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)V
    .locals 1
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "playerBitmap"    # Landroid/graphics/Bitmap;
    .param p4, "mapItems"    # Ljava/util/List;
    .param p5, "unclaimedMapItems"    # Ljava/util/List;
    .param p6, "mapObjects"    # Ljava/util/List;
    .param p7, "liveMapSprites"    # Ljava/util/List;
    .param p8, "suppressedAuthoredIds"    # Ljava/util/Set;
    .param p9, "flagSnapshot"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    .param p10, "encounters"    # Ljava/util/List;
    .param p11, "encounterSurface"    # Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
            ")V"
        }
    .end annotation

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitmap"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playerBitmap"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mapItems"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "unclaimedMapItems"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mapObjects"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "liveMapSprites"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suppressedAuthoredIds"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encounters"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 680
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 681
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    .line 682
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    .line 683
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    .line 684
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    .line 685
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    .line 686
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    .line 687
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    .line 688
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    .line 689
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    .line 690
    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    .line 691
    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 680
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .locals 12

    move-object v0, p0

    move/from16 v1, p12

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_2
    move-object v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_a

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    goto :goto_a

    :cond_a
    move-object/from16 v1, p11

    :goto_a
    move-object p1, v2

    move-object p2, v3

    move-object p3, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p6, v7

    move-object/from16 p7, v8

    move-object/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v1

    invoke-virtual/range {p0 .. p11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->copy(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    return-object v0
.end method

.method public final component10()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    return-object v0
.end method

.method public final component11()Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    return-object v0
.end method

.method public final component2()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component3()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final component4()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    return-object v0
.end method

.method public final component5()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    return-object v0
.end method

.method public final component6()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    return-object v0
.end method

.method public final component7()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    return-object v0
.end method

.method public final component8()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    return-object v0
.end method

.method public final component9()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    return-object v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
            ")",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;"
        }
    .end annotation

    const-string v0, "location"

    move-object/from16 v13, p1

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bitmap"

    move-object/from16 v14, p2

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playerBitmap"

    move-object/from16 v15, p3

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mapItems"

    move-object/from16 v12, p4

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "unclaimedMapItems"

    move-object/from16 v11, p5

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mapObjects"

    move-object/from16 v10, p6

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "liveMapSprites"

    move-object/from16 v9, p7

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suppressedAuthoredIds"

    move-object/from16 v8, p8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "encounters"

    move-object/from16 v7, p10

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    move-object v1, v0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    invoke-direct/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    return v2

    :cond_a
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    return v2

    :cond_b
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-eq v3, v1, :cond_c

    return v2

    :cond_c
    return v0
.end method

.method public final getBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 682
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getEncounterSurface()Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 1

    .line 691
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    return-object v0
.end method

.method public final getEncounters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
            ">;"
        }
    .end annotation

    .line 690
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    return-object v0
.end method

.method public final getFlagSnapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    .locals 1

    .line 689
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    return-object v0
.end method

.method public final getLiveMapSprites()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation

    .line 687
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    return-object v0
.end method

.method public final getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .locals 1

    .line 681
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    return-object v0
.end method

.method public final getMapItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 684
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    return-object v0
.end method

.method public final getMapObjects()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;"
        }
    .end annotation

    .line 686
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    return-object v0
.end method

.method public final getPlayerBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 683
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getSuppressedAuthoredIds()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 688
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    return-object v0
.end method

.method public final getUnclaimedMapItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 685
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 13

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->bitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->playerBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapItems:Ljava/util/List;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->unclaimedMapItems:Ljava/util/List;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->mapObjects:Ljava/util/List;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->liveMapSprites:Ljava/util/List;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->suppressedAuthoredIds:Ljava/util/Set;

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounters:Ljava/util/List;

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "DisplayedMap(location="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v11, ", bitmap="

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", playerBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapItems="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", unclaimedMapItems="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapObjects="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", liveMapSprites="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", suppressedAuthoredIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flagSnapshot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", encounters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", encounterSurface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
