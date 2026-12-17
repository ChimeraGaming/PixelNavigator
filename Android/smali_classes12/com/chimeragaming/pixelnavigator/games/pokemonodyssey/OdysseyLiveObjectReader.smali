.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;
.super Ljava/lang/Object;
.source "OdysseyLiveObjectReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOdysseyLiveObjectReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OdysseyLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,292:1\n1611#2,9:293\n1863#2:302\n1864#2:304\n1620#2:305\n295#2,2:306\n1611#2,9:310\n1863#2:319\n1864#2:321\n1620#2:322\n295#2,2:323\n1628#2,3:325\n1863#2:328\n1864#2:330\n1611#2,9:331\n1863#2:340\n1864#2:342\n1620#2:343\n774#2:344\n865#2,2:345\n295#2,2:347\n1863#2:349\n1864#2:365\n1557#2:366\n1628#2,3:367\n1863#2,2:370\n1557#2:372\n1628#2,3:373\n1#3:303\n1#3:320\n1#3:329\n1#3:341\n1#3:364\n1251#4,2:308\n1843#4,14:350\n*S KotlinDebug\n*F\n+ 1 OdysseyLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader\n*L\n29#1:293,9\n29#1:302\n29#1:304\n29#1:305\n30#1:306,2\n60#1:310,9\n60#1:319\n60#1:321\n60#1:322\n61#1:323,2\n69#1:325,3\n71#1:328\n71#1:330\n84#1:331,9\n84#1:340\n84#1:342\n84#1:343\n85#1:344\n85#1:345,2\n87#1:347,2\n90#1:349\n90#1:365\n112#1:366\n112#1:367,3\n116#1:370,2\n123#1:372\n123#1:373,3\n29#1:303\n60#1:320\n84#1:341\n42#1:308,2\n100#1:350,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 ;2\u00020\u0001:\u000489:;B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\"\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00112\u0006\u0010\u000e\u001a\u00020\u000f2\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0014J\u001c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00112\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00170\u0011H\u0002J\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0008H\u0002J\u0006\u0010\u001d\u001a\u00020\u001eJ(\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020\u00192\u0006\u0010#\u001a\u00020 2\u0006\u0010$\u001a\u00020 H\u0002J\u001a\u0010%\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\u0008H\u0002J$\u0010\'\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\u00082\u0008\u0008\u0002\u0010(\u001a\u00020\u0008H\u0002J\u0012\u0010)\u001a\u0004\u0018\u00010*2\u0006\u0010!\u001a\u00020\u0019H\u0002J0\u0010+\u001a\u00020\u001e2\u0006\u0010,\u001a\u00020-2\u0006\u0010!\u001a\u00020\u00192\u0006\u0010.\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u0008H\u0002J&\u00101\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001022\u0006\u00103\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u0008H\u0002J\u0010\u00105\u001a\u00020\u00082\u0006\u00106\u001a\u00020\u0008H\u0002J\u0018\u00107\u001a\u00020\u00082\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006<"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "liveSprites",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;",
        "cachedMapKey",
        "",
        "hasActivePlayerEvent",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;",
        "characterLocalIds",
        "",
        "retainedSprites",
        "events",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;",
        "softwareObject",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;",
        "bytes",
        "",
        "spriteId",
        "close",
        "",
        "matchError",
        "",
        "objectEvent",
        "playerObject",
        "expectedX",
        "expectedY",
        "readEvent",
        "offset",
        "readObject",
        "oamSlot",
        "decodeObject",
        "Landroid/graphics/Bitmap;",
        "setPixel",
        "pixels",
        "",
        "x",
        "y",
        "color",
        "dimensions",
        "Lkotlin/Pair;",
        "attribute0",
        "attribute1",
        "gbaColor",
        "value",
        "littleEndianShort",
        "ActiveObjectEvent",
        "ObjectAttributes",
        "CachedLiveSprite",
        "Companion",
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


# static fields
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$Companion;

.field public static final MAX_ACTOR_MATCH_ERROR:F = 196.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_HEIGHT:I = 0xa0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_WIDTH:I = 0xf0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private cachedMapKey:Ljava/lang/String;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final liveSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$8VKHYJAu3BMiCZr493S-otLDb2Y(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->hasActivePlayerEvent$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$BIWC65vWncw1RP8pCmea3eEFsM4(Lkotlin/Pair;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read$lambda$20$lambda$17(Lkotlin/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$CIT22XW-8x2q0W_Uav6AjQ4DQys(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read$lambda$20$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Fof5m9V8d2gvEhJPZBT_JjPMyaA(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read$lambda$20$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OjdYnFVQ1eTJaObgSfQ1YGFtqT4(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$fiBhiO5nWoJjn1hKFfI1VXvaIXg(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read$lambda$7(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$lkzMK_pzBMx-u4xfsXQ9BKkV6vc(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read$lambda$20$lambda$14(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$Companion;

    .line 286
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x20

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 20
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    .line 19
    return-void
.end method

.method public static final synthetic access$getSUPPORTED_ACTOR_WIDTHS$cp()Ljava/util/Set;
    .locals 1

    .line 19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-object v0
.end method

.method private final decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;
    .locals 23
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    .line 190
    move-object/from16 v6, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v7, 0x8

    div-int/lit8 v8, v0, 0x8

    .line 191
    .local v8, "tileColumns":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    div-int/lit8 v9, v0, 0x8

    .line 192
    .local v9, "tileRows":I
    mul-int v0, v8, v9

    const/16 v10, 0x20

    mul-int/lit8 v11, v0, 0x20

    .line 193
    .local v11, "tileBytes":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 194
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getTileIndex()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x20

    mul-long/2addr v1, v3

    const-wide/32 v12, 0x6010000

    add-long/2addr v1, v12

    .line 195
    nop

    .line 193
    invoke-virtual {v0, v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 196
    return-object v1

    .line 193
    :cond_0
    move-object v12, v0

    .line 197
    .local v12, "graphics":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 198
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getPaletteIndex()I

    move-result v2

    int-to-long v13, v2

    mul-long/2addr v13, v3

    const-wide/32 v2, 0x5000200

    add-long/2addr v13, v2

    .line 199
    nop

    .line 197
    invoke-virtual {v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 200
    return-object v1

    .line 197
    :cond_1
    move-object v13, v0

    .line 201
    .local v13, "paletteBytes":[B
    array-length v0, v12

    if-lt v0, v11, :cond_9

    array-length v0, v13

    if-ge v0, v10, :cond_2

    goto/16 :goto_6

    .line 203
    :cond_2
    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_4

    .line 204
    if-nez v3, :cond_3

    move v4, v2

    goto :goto_1

    :cond_3
    mul-int/lit8 v4, v3, 0x2

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->littleEndianShort([BI)I

    move-result v4

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->gbaColor(I)I

    move-result v4

    :goto_1
    aput v4, v1, v3

    .line 203
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move-object v14, v1

    .line 206
    .local v14, "palette":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v15, v0, [I

    .line 207
    .local v15, "pixels":[I
    const/4 v0, 0x0

    move v5, v0

    .local v5, "tileY":I
    :goto_2
    if-ge v5, v9, :cond_8

    .line 208
    const/4 v0, 0x0

    move v4, v0

    .local v4, "tileX":I
    :goto_3
    if-ge v4, v8, :cond_7

    .line 209
    mul-int v0, v5, v8

    add-int/2addr v0, v4

    mul-int/lit8 v16, v0, 0x20

    .line 210
    .local v16, "tileOffset":I
    const/4 v0, 0x0

    move v3, v0

    .local v3, "row":I
    :goto_4
    if-ge v3, v7, :cond_6

    .line 211
    const/4 v0, 0x0

    move v2, v0

    .local v2, "columnPair":I
    :goto_5
    const/4 v0, 0x4

    if-ge v2, v0, :cond_5

    .line 212
    mul-int/lit8 v0, v3, 0x4

    add-int v0, v16, v0

    add-int/2addr v0, v2

    aget-byte v0, v12, v0

    and-int/lit16 v1, v0, 0xff

    .line 213
    .local v1, "packed":I
    mul-int/lit8 v0, v4, 0x8

    mul-int/lit8 v17, v2, 0x2

    add-int v17, v0, v17

    mul-int/lit8 v0, v5, 0x8

    add-int v18, v0, v3

    and-int/lit8 v0, v1, 0xf

    aget v19, v14, v0

    move-object/from16 v0, p0

    move/from16 v20, v1

    .end local v1    # "packed":I
    .local v20, "packed":I
    move-object v1, v15

    move/from16 v21, v2

    .end local v2    # "columnPair":I
    .local v21, "columnPair":I
    move-object/from16 v2, p1

    move/from16 v22, v3

    .end local v3    # "row":I
    .local v22, "row":I
    move/from16 v3, v17

    move/from16 v17, v4

    .end local v4    # "tileX":I
    .local v17, "tileX":I
    move/from16 v4, v18

    move/from16 v18, v5

    .end local v5    # "tileY":I
    .local v18, "tileY":I
    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;III)V

    .line 214
    mul-int/lit8 v4, v17, 0x8

    mul-int/lit8 v2, v21, 0x2

    add-int/2addr v4, v2

    add-int/lit8 v3, v4, 0x1

    mul-int/lit8 v5, v18, 0x8

    add-int v4, v5, v22

    ushr-int/lit8 v0, v20, 0x4

    aget v5, v14, v0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;III)V

    .line 211
    .end local v20    # "packed":I
    add-int/lit8 v2, v21, 0x1

    move/from16 v4, v17

    move/from16 v5, v18

    move/from16 v3, v22

    .end local v21    # "columnPair":I
    .restart local v2    # "columnPair":I
    goto :goto_5

    .end local v17    # "tileX":I
    .end local v18    # "tileY":I
    .end local v22    # "row":I
    .restart local v3    # "row":I
    .restart local v4    # "tileX":I
    .restart local v5    # "tileY":I
    :cond_5
    move/from16 v21, v2

    move/from16 v22, v3

    move/from16 v17, v4

    move/from16 v18, v5

    .line 210
    .end local v2    # "columnPair":I
    .end local v3    # "row":I
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v17    # "tileX":I
    .restart local v18    # "tileY":I
    .restart local v22    # "row":I
    add-int/lit8 v3, v22, 0x1

    .end local v22    # "row":I
    .restart local v3    # "row":I
    goto :goto_4

    .end local v17    # "tileX":I
    .end local v18    # "tileY":I
    .restart local v4    # "tileX":I
    .restart local v5    # "tileY":I
    :cond_6
    move/from16 v22, v3

    move/from16 v17, v4

    move/from16 v18, v5

    .line 208
    .end local v3    # "row":I
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .end local v16    # "tileOffset":I
    .restart local v17    # "tileX":I
    .restart local v18    # "tileY":I
    add-int/lit8 v4, v17, 0x1

    .end local v17    # "tileX":I
    .restart local v4    # "tileX":I
    goto :goto_3

    .end local v18    # "tileY":I
    .restart local v5    # "tileY":I
    :cond_7
    move/from16 v17, v4

    move/from16 v18, v5

    .line 207
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v18    # "tileY":I
    add-int/lit8 v5, v18, 0x1

    .end local v18    # "tileY":I
    .restart local v5    # "tileY":I
    goto :goto_2

    .line 219
    .end local v5    # "tileY":I
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v15, v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 201
    .end local v14    # "palette":[I
    .end local v15    # "pixels":[I
    :cond_9
    :goto_6
    return-object v1
.end method

.method private final dimensions(II)Lkotlin/Pair;
    .locals 14
    .param p1, "attribute0"    # I
    .param p2, "attribute1"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 229
    ushr-int/lit8 v0, p1, 0xe

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 230
    .local v0, "shape":I
    ushr-int/lit8 v2, p2, 0xe

    and-int/2addr v2, v1

    .line 235
    .local v2, "size":I
    nop

    .line 232
    new-array v3, v1, [[Lkotlin/Pair;

    const/4 v4, 0x4

    new-array v5, v4, [Lkotlin/Pair;

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v5, v8

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v5, v10

    const/16 v9, 0x20

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    const/4 v12, 0x2

    aput-object v11, v5, v12

    const/16 v11, 0x40

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v1

    aput-object v5, v3, v8

    .line 233
    new-array v5, v4, [Lkotlin/Pair;

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v8

    invoke-static {v9, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v10

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v12

    invoke-static {v11, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v1

    aput-object v5, v3, v10

    .line 232
    nop

    .line 234
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v8

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v10

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v12

    invoke-static {v9, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v1

    aput-object v4, v3, v12

    .line 232
    check-cast v3, [Ljava/lang/Object;

    .line 235
    invoke-static {v3, v0}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lkotlin/Pair;

    if-eqz v1, :cond_0

    .line 231
    nop

    .line 235
    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 231
    :goto_0
    return-object v1
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 239
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 240
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 241
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 238
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 242
    return v0
.end method

.method private static final hasActivePlayerEvent$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .locals 6
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;
    .param p1, "$hardwareBytes"    # [B
    .param p2, "it"    # I

    .line 41
    mul-int/lit8 v2, p2, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 245
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final matchError(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;FF)F
    .locals 4
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .param p2, "playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .param p3, "expectedX"    # F
    .param p4, "expectedY"    # F

    .line 141
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 142
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 141
    sub-float/2addr v0, v1

    .line 142
    nop

    .line 141
    sub-float/2addr v0, p3

    .line 143
    .local v0, "errorX":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    .line 144
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 143
    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 144
    nop

    .line 143
    sub-float/2addr v1, p4

    .line 145
    .local v1, "errorY":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    return v2
.end method

.method private static final read$lambda$20$lambda$14(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$matchedSlots"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$20$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$softwareObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    invoke-virtual {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$20$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;
    .param p1, "$playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .param p2, "$expectedX"    # F
    .param p3, "$expectedY"    # F
    .param p4, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->matchError(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static final read$lambda$20$lambda$17(Lkotlin/Pair;)Z
    .locals 1

    const-string v0, "<destruct>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    invoke-virtual {p0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    .local p0, "error":F
    const/high16 v0, 0x43440000    # 196.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;)Z
    .locals 2
    .param p0, "$location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapGroup()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapGroup()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapNumber()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapNumber()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$7(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;)Z
    .locals 1
    .param p0, "$characterLocalIds"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private final readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .locals 12
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 149
    add-int/lit8 v0, p2, 0x24

    array-length v1, p1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return-object v2

    .line 150
    :cond_0
    aget-byte v0, p1, p2

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-object v2

    .line 151
    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .line 152
    add-int/lit8 v2, p2, 0x2

    aget-byte v2, p1, v2

    and-int/2addr v2, v1

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    move v4, v1

    .line 153
    add-int/lit8 v1, p2, 0x4

    aget-byte v1, p1, v1

    and-int/lit16 v5, v1, 0xff

    .line 154
    add-int/lit8 v1, p2, 0x5

    aget-byte v1, p1, v1

    and-int/lit16 v6, v1, 0xff

    .line 155
    add-int/lit8 v1, p2, 0x8

    aget-byte v1, p1, v1

    and-int/lit16 v7, v1, 0xff

    .line 156
    add-int/lit8 v1, p2, 0x9

    aget-byte v1, p1, v1

    and-int/lit16 v8, v1, 0xff

    .line 157
    add-int/lit8 v1, p2, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v9, v1, 0xff

    .line 158
    add-int/lit8 v1, p2, 0x10

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v10, v1, -0x7

    .line 159
    add-int/lit8 v1, p2, 0x12

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v11, v1, -0x7

    .line 151
    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;-><init>(ZIIIIIII)V

    return-object v0
.end method

.method private final readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .locals 25
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "oamSlot"    # I

    .line 164
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    add-int/lit8 v2, p2, 0x5

    array-length v3, v1

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    return-object v4

    .line 165
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->littleEndianShort([BI)I

    move-result v2

    .line 166
    .local v2, "attribute0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->littleEndianShort([BI)I

    move-result v3

    .line 167
    .local v3, "attribute1":I
    add-int/lit8 v5, p2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->littleEndianShort([BI)I

    move-result v15

    .line 168
    .local v15, "attribute2":I
    and-int/lit16 v5, v2, 0x100

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v7

    :goto_0
    move/from16 v18, v5

    .line 169
    .local v18, "usesAffineMatrix":Z
    if-nez v18, :cond_2

    and-int/lit16 v5, v2, 0x200

    if-eqz v5, :cond_2

    return-object v4

    .line 170
    :cond_2
    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v5

    if-nez v5, :cond_3

    return-object v4

    :cond_3
    move-object v4, v5

    .line 171
    .local v4, "dimensions":Lkotlin/Pair;
    and-int/lit16 v14, v3, 0x1ff

    .line 172
    .local v14, "rawX":I
    and-int/lit16 v13, v2, 0xff

    .line 173
    .local v13, "rawY":I
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    .line 174
    nop

    .line 175
    nop

    .line 176
    nop

    .line 177
    nop

    .line 178
    const/16 v5, 0x100

    if-lt v14, v5, :cond_4

    add-int/lit16 v5, v14, -0x200

    move v10, v5

    goto :goto_1

    :cond_4
    move v10, v14

    .line 179
    :goto_1
    const/16 v5, 0xa0

    if-lt v13, v5, :cond_5

    add-int/lit16 v5, v13, -0x100

    move v11, v5

    goto :goto_2

    :cond_5
    move v11, v13

    .line 180
    :goto_2
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 181
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 182
    and-int/lit16 v9, v15, 0x3ff

    .line 183
    ushr-int/lit8 v5, v15, 0xc

    and-int/lit8 v17, v5, 0xf

    .line 184
    if-nez v18, :cond_6

    and-int/lit16 v5, v3, 0x1000

    if-eqz v5, :cond_6

    move/from16 v20, v6

    goto :goto_3

    :cond_6
    move/from16 v20, v7

    .line 185
    :goto_3
    if-nez v18, :cond_7

    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_7

    move/from16 v21, v6

    goto :goto_4

    :cond_7
    move/from16 v21, v7

    .line 173
    :goto_4
    move-object/from16 v5, v19

    move/from16 v6, p3

    move v7, v2

    move v8, v3

    move/from16 v22, v9

    move v9, v15

    move/from16 v23, v13

    .end local v13    # "rawY":I
    .local v23, "rawY":I
    move/from16 v13, v16

    move/from16 v24, v14

    .end local v14    # "rawX":I
    .local v24, "rawX":I
    move/from16 v14, v22

    move/from16 v22, v15

    .end local v15    # "attribute2":I
    .local v22, "attribute2":I
    move/from16 v15, v17

    move/from16 v16, v20

    move/from16 v17, v21

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;-><init>(IIIIIIIIIIZZ)V

    return-object v19
.end method

.method static synthetic readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .locals 0

    .line 163
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    div-int/lit8 p3, p2, 0x8

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method private final retainedSprites(Ljava/util/List;)Ljava/util/List;
    .locals 23
    .param p1, "events"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;",
            ">;"
        }
    .end annotation

    .line 116
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 370
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .local v5, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    const/4 v6, 0x0

    .line 117
    .local v6, "$i$a$-forEach-OdysseyLiveObjectReader$retainedSprites$1":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    if-eqz v8, :cond_0

    .local v8, "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    const/4 v7, 0x0

    .line 118
    .local v7, "$i$a$-let-OdysseyLiveObjectReader$retainedSprites$1$1":I
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 119
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    move-result-object v16

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v18

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v19

    const/16 v21, 0x9

    const/16 v22, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;IIILandroid/graphics/Bitmap;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    move-result-object v11

    .line 118
    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;IILcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    move-result-object v9

    invoke-interface {v14, v15, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    nop

    .line 117
    .end local v7    # "$i$a$-let-OdysseyLiveObjectReader$retainedSprites$1$1":I
    .end local v8    # "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    nop

    .line 122
    :cond_0
    nop

    .line 370
    .end local v5    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .end local v6    # "$i$a$-forEach-OdysseyLiveObjectReader$retainedSprites$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 371
    :cond_1
    nop

    .line 123
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 372
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 373
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 374
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .local v9, "$i$f$retainedSprites$stub_for_inlining$24":I
    const/4 v10, 0x0

    .line 123
    .local v10, "$i$a$-map-OdysseyLiveObjectReader$retainedSprites$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    move-result-object v8

    .line 374
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    .end local v9    # "$i$f$retainedSprites$stub_for_inlining$24":I
    .end local v10    # "$i$a$-map-OdysseyLiveObjectReader$retainedSprites$2":I
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 375
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 372
    nop

    .line 123
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    return-object v3
.end method

.method private final setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;III)V
    .locals 3
    .param p1, "pixels"    # [I
    .param p2, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "color"    # I

    .line 223
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getFlipHorizontally()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 224
    .local v0, "destinationX":I
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getFlipVertically()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 225
    .local v1, "destinationY":I
    :goto_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v2

    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    aput p5, p1, v2

    .line 226
    return-void
.end method

.method private final softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "spriteId"    # I

    .line 127
    const/4 v0, 0x0

    if-ltz p2, :cond_0

    const/16 v1, 0x80

    if-ge p2, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 128
    :cond_1
    mul-int/lit8 v0, p2, 0x44

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 133
    return-void
.end method

.method public final hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)Z
    .locals 18
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    move-object/from16 v0, p0

    const-string v1, "location"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 25
    nop

    .line 26
    nop

    .line 24
    const-wide/32 v3, 0x2036e38

    const/16 v5, 0x240

    invoke-virtual {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 27
    return v3

    .line 28
    .local v1, "eventBytes":[B
    :cond_0
    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 29
    nop

    .local v4, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 293
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 301
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 302
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv$iv$iv":I
    move v13, v12

    .local v13, "element$iv$iv":I
    const/4 v14, 0x0

    .line 301
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v15, v13

    .local v15, "it":I
    const/16 v16, 0x0

    .line 29
    .local v16, "$i$a$-mapNotNull-OdysseyLiveObjectReader$hasActivePlayerEvent$playerEvent$1":I
    mul-int/lit8 v3, v15, 0x24

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    move-result-object v3

    .line 301
    .end local v15    # "it":I
    .end local v16    # "$i$a$-mapNotNull-OdysseyLiveObjectReader$hasActivePlayerEvent$playerEvent$1":I
    if-eqz v3, :cond_1

    .line 303
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 301
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 302
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    .end local v12    # "element$iv$iv$iv":I
    goto :goto_0

    .line 304
    :cond_2
    nop

    .line 305
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 293
    nop

    .line 29
    .end local v4    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 30
    nop

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 306
    .local v4, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    const/4 v9, 0x0

    .line 30
    .local v9, "$i$a$-firstOrNull-OdysseyLiveObjectReader$hasActivePlayerEvent$playerEvent$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v11

    if-ne v10, v11, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v11

    if-ne v10, v11, :cond_4

    move v8, v7

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    .line 306
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .end local v9    # "$i$a$-firstOrNull-OdysseyLiveObjectReader$hasActivePlayerEvent$playerEvent$2":I
    :goto_1
    if-eqz v8, :cond_3

    goto :goto_2

    .line 307
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_5
    const/4 v6, 0x0

    .line 30
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .line 28
    if-nez v6, :cond_6

    .line 31
    const/4 v3, 0x0

    return v3

    .line 28
    :cond_6
    move-object v3, v6

    .line 32
    .local v3, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v4

    const/16 v5, 0x80

    if-ltz v4, :cond_7

    if-ge v4, v5, :cond_7

    move v4, v7

    goto :goto_3

    :cond_7
    const/4 v4, 0x0

    :goto_3
    if-nez v4, :cond_8

    const/4 v4, 0x0

    return v4

    .line 33
    :cond_8
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 34
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v6

    int-to-long v8, v6

    const-wide/16 v10, 0x44

    mul-long/2addr v8, v10

    const-wide/32 v10, 0x202063c

    add-long/2addr v8, v10

    .line 35
    nop

    .line 33
    const/16 v6, 0x8

    invoke-virtual {v4, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-nez v4, :cond_9

    .line 36
    const/4 v6, 0x0

    return v6

    .line 33
    :cond_9
    const/4 v6, 0x0

    .line 37
    .local v4, "softwareBytes":[B
    const/4 v8, -0x1

    invoke-direct {v0, v4, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object v8

    if-nez v8, :cond_a

    return v6

    :cond_a
    move-object v6, v8

    .line 38
    .local v6, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_10

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_6

    .line 39
    :cond_b
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v9, 0x7000000

    const/16 v11, 0x400

    invoke-virtual {v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-nez v8, :cond_c

    const/4 v9, 0x0

    return v9

    :cond_c
    const/4 v9, 0x0

    .line 40
    .local v8, "hardwareBytes":[B
    invoke-static {v9, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 41
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda0;

    invoke-direct {v9, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[B)V

    invoke-static {v5, v9}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 42
    nop

    .local v5, "$this$any$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 308
    .local v9, "$i$f$any":I
    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    const/4 v13, 0x0

    .line 42
    .local v13, "$i$a$-any-OdysseyLiveObjectReader$hasActivePlayerEvent$2":I
    invoke-virtual {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->isVisible()Z

    move-result v14

    if-eqz v14, :cond_e

    move v12, v7

    goto :goto_4

    :cond_e
    const/4 v12, 0x0

    .line 308
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v13    # "$i$a$-any-OdysseyLiveObjectReader$hasActivePlayerEvent$2":I
    :goto_4
    if-eqz v12, :cond_d

    move/from16 v17, v7

    goto :goto_5

    .line 309
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_f
    const/16 v17, 0x0

    .line 40
    .end local v5    # "$this$any$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$any":I
    :goto_5
    return v17

    .line 38
    .end local v8    # "hardwareBytes":[B
    :cond_10
    :goto_6
    const/4 v5, 0x0

    return v5
.end method

.method public final read(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Ljava/util/Set;)Ljava/util/List;
    .locals 37
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .param p2, "characterLocalIds"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;",
            ">;"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    const-string v0, "location"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "characterLocalIds"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 47
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 48
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    .line 50
    :cond_0
    invoke-interface/range {p2 .. p2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 51
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 52
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 55
    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 56
    nop

    .line 57
    nop

    .line 55
    const-wide/32 v1, 0x2036e38

    const/16 v3, 0x240

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_2

    .line 58
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 55
    :cond_2
    move-object v9, v0

    .line 59
    .local v9, "eventBytes":[B
    const/16 v0, 0x10

    const/4 v10, 0x0

    invoke-static {v10, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 60
    nop

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 310
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 318
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 319
    .local v11, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_4

    move-object v13, v12

    check-cast v13, Lkotlin/collections/IntIterator;

    invoke-virtual {v13}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v13

    .local v13, "element$iv$iv$iv":I
    move v14, v13

    .local v14, "element$iv$iv":I
    const/4 v15, 0x0

    .line 318
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v16, v14

    .local v16, "it":I
    const/16 v17, 0x0

    .line 60
    .local v17, "$i$a$-mapNotNull-OdysseyLiveObjectReader$read$events$1":I
    mul-int/lit8 v10, v16, 0x24

    invoke-direct {v6, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    move-result-object v10

    .line 318
    .end local v16    # "it":I
    .end local v17    # "$i$a$-mapNotNull-OdysseyLiveObjectReader$read$events$1":I
    if-eqz v10, :cond_3

    .line 320
    .local v10, "it$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 318
    .local v16, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 319
    .end local v10    # "it$iv$iv":Ljava/lang/Object;
    .end local v14    # "element$iv$iv":I
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v16    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_3
    const/4 v10, 0x0

    .end local v13    # "element$iv$iv$iv":I
    goto :goto_0

    .line 321
    :cond_4
    nop

    .line 322
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach":I
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    check-cast v2, Ljava/util/List;

    .line 310
    nop

    .line 60
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    nop

    .line 59
    move-object v10, v2

    .line 61
    .local v10, "events":Ljava/util/List;
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 323
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    const/4 v5, 0x0

    .line 62
    .local v5, "$i$a$-firstOrNull-OdysseyLiveObjectReader$read$playerEvent$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v14

    if-ne v13, v14, :cond_6

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v14

    if-ne v13, v14, :cond_6

    const/4 v4, 0x1

    goto :goto_1

    :cond_6
    const/4 v4, 0x0

    .line 323
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .end local v5    # "$i$a$-firstOrNull-OdysseyLiveObjectReader$read$playerEvent$1":I
    :goto_1
    if-eqz v4, :cond_5

    goto :goto_2

    .line 324
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_7
    const/4 v3, 0x0

    .line 61
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    if-nez v3, :cond_8

    .line 63
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 61
    :cond_8
    move-object v13, v3

    .line 64
    .local v13, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 65
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$read$actorEvents$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$read$actorEvents$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 66
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda1;

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 67
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda2;

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda2;-><init>(Ljava/util/Set;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 68
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 64
    move-object v14, v0

    .line 69
    .local v14, "actorEvents":Ljava/util/List;
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapTo$iv":Ljava/lang/Iterable;
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v1, Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv":Ljava/util/Collection;
    const/4 v2, 0x0

    .line 325
    .local v2, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 326
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .local v5, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    const/4 v15, 0x0

    .local v15, "$i$f$read$stub_for_inlining":I
    const/16 v16, 0x0

    .line 69
    .local v16, "$i$a$-mapTo-OdysseyLiveObjectReader$read$activeIds$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v5

    .end local v5    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .end local v15    # "$i$f$read$stub_for_inlining":I
    .end local v16    # "$i$a$-mapTo-OdysseyLiveObjectReader$read$activeIds$1":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 326
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 327
    .end local v4    # "item$iv":Ljava/lang/Object;
    :cond_9
    nop

    .line 69
    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv":Ljava/util/Collection;
    .end local v2    # "$i$f$mapTo":I
    move-object v15, v1

    check-cast v15, Ljava/util/Set;

    .line 70
    .local v15, "activeIds":Ljava/util/Set;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    move-object v1, v15

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 71
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 328
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .local v4, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    const/4 v5, 0x0

    .line 72
    .local v5, "$i$a$-forEach-OdysseyLiveObjectReader$read$1":I
    nop

    .line 74
    nop

    .line 72
    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    if-eqz v11, :cond_c

    move-object v12, v11

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    const/16 v17, 0x0

    .line 73
    .local v17, "$i$a$-takeUnless-OdysseyLiveObjectReader$read$1$1":I
    move-object/from16 v20, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v20, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->getSpriteId()I

    move-result v0

    move/from16 v21, v1

    .end local v1    # "$i$f$forEach":I
    .local v21, "$i$f$forEach":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v1

    if-ne v0, v1, :cond_a

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->getGraphicsId()I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_5

    :cond_a
    const/4 v0, 0x0

    .line 72
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    .end local v17    # "$i$a$-takeUnless-OdysseyLiveObjectReader$read$1$1":I
    :goto_5
    if-nez v0, :cond_b

    goto :goto_6

    :cond_b
    const/4 v11, 0x0

    .line 74
    :goto_6
    if-eqz v11, :cond_d

    .line 72
    nop

    .line 74
    move-object v0, v11

    .line 329
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    const/4 v1, 0x0

    .line 74
    .local v1, "$i$a$-let-OdysseyLiveObjectReader$read$1$2":I
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    .end local v1    # "$i$a$-let-OdysseyLiveObjectReader$read$1$2":I
    goto :goto_7

    .line 72
    .end local v20    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$forEach":I
    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$forEach":I
    :cond_c
    move-object/from16 v20, v0

    move/from16 v21, v1

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    .restart local v20    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v21    # "$i$f$forEach":I
    :cond_d
    nop

    .line 75
    :goto_7
    nop

    .line 328
    .end local v4    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .end local v5    # "$i$a$-forEach-OdysseyLiveObjectReader$read$1":I
    move-object/from16 v0, v20

    move/from16 v1, v21

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 330
    .end local v20    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$forEach":I
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$forEach":I
    :cond_e
    move-object/from16 v20, v0

    move/from16 v21, v1

    .line 77
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 78
    nop

    .line 79
    nop

    .line 77
    const-wide/32 v1, 0x202063c

    const/16 v3, 0x2200

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_f

    .line 80
    invoke-direct {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->retainedSprites(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 77
    :cond_f
    move-object v11, v0

    .line 81
    .local v11, "spriteBytes":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x7000000

    const/16 v3, 0x400

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_10

    .line 82
    invoke-direct {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->retainedSprites(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 83
    .local v1, "oamBytes":[B
    :cond_10
    const/16 v0, 0x80

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 84
    move-object v12, v0

    .local v12, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 331
    .local v17, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v20, v12

    .local v20, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 339
    .local v21, "$i$f$mapNotNullTo":I
    move-object/from16 v22, v20

    .local v22, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 340
    .local v23, "$i$f$forEach":I
    invoke-interface/range {v22 .. v22}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_8
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    move-object/from16 v0, v24

    check-cast v0, Lkotlin/collections/IntIterator;

    invoke-virtual {v0}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v25

    .local v25, "element$iv$iv$iv":I
    move/from16 v26, v25

    .local v26, "element$iv$iv":I
    const/16 v27, 0x0

    .line 339
    .local v27, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v28, v26

    .local v28, "it":I
    const/16 v29, 0x0

    .line 84
    .local v29, "$i$a$-mapNotNull-OdysseyLiveObjectReader$read$oamObjects$1":I
    mul-int/lit8 v2, v28, 0x8

    const/4 v4, 0x4

    const/16 v30, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object v7, v5

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v5, v30

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object v0

    .line 339
    .end local v28    # "it":I
    .end local v29    # "$i$a$-mapNotNull-OdysseyLiveObjectReader$read$oamObjects$1":I
    if-eqz v0, :cond_11

    .line 341
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 339
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 340
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v26    # "element$iv$iv":I
    .end local v27    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_11
    move-object v5, v7

    move-object/from16 v7, p1

    .end local v25    # "element$iv$iv$iv":I
    goto :goto_8

    .line 342
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    :cond_12
    move-object v7, v5

    .line 343
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v22    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v20    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$mapNotNullTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 331
    nop

    .end local v12    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 85
    nop

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 344
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 345
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    move-object/from16 v17, v0

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v17, "$this$filter$iv":Ljava/lang/Iterable;
    const/16 v0, 0x20

    if-eqz v12, :cond_15

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v12

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    .local v20, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    const/16 v21, 0x0

    .line 85
    .local v21, "$i$a$-filter-OdysseyLiveObjectReader$read$oamObjects$2":I
    move-object/from16 v22, v1

    .end local v1    # "oamBytes":[B
    .local v22, "oamBytes":[B
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    if-gt v1, v0, :cond_13

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    if-ne v1, v0, :cond_13

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_a

    :cond_13
    const/4 v0, 0x0

    .line 345
    .end local v20    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v21    # "$i$a$-filter-OdysseyLiveObjectReader$read$oamObjects$2":I
    :goto_a
    if-eqz v0, :cond_14

    invoke-interface {v3, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_14
    move-object/from16 v0, v17

    move-object/from16 v1, v22

    goto :goto_9

    .line 346
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "oamBytes":[B
    .restart local v1    # "oamBytes":[B
    :cond_15
    move-object/from16 v22, v1

    .end local v1    # "oamBytes":[B
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    .restart local v22    # "oamBytes":[B
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 344
    nop

    .line 85
    .end local v2    # "$i$f$filter":I
    .end local v17    # "$this$filter$iv":Ljava/lang/Iterable;
    nop

    .line 83
    nop

    .line 86
    .local v1, "oamObjects":Ljava/util/List;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v2

    invoke-direct {v6, v11, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object v2

    if-nez v2, :cond_16

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 87
    .local v2, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    :cond_16
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 347
    .local v4, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_17
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_18

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v12, v7

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    const/16 v17, 0x0

    .line 87
    .local v17, "$i$a$-firstOrNull-OdysseyLiveObjectReader$read$playerObject$1":I
    invoke-virtual {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Z

    move-result v12

    .line 347
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v17    # "$i$a$-firstOrNull-OdysseyLiveObjectReader$read$playerObject$1":I
    if-eqz v12, :cond_17

    goto :goto_b

    .line 348
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_18
    const/4 v7, 0x0

    .line 87
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull":I
    :goto_b
    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    if-nez v7, :cond_19

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_19
    move-object v3, v7

    .line 88
    .local v3, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Integer;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v4, v7

    invoke-static {v4}, Lkotlin/collections/SetsKt;->mutableSetOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    .line 90
    .local v4, "matchedSlots":Ljava/util/Set;
    move-object v5, v14

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 349
    .local v7, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_c
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_27

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;

    .local v18, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    const/16 v19, 0x0

    .line 91
    .local v19, "$i$a$-forEach-OdysseyLiveObjectReader$read$2":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v0

    invoke-direct {v6, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    move-result-object v0

    if-nez v0, :cond_1a

    move-object/from16 v20, v1

    move-object/from16 v21, v2

    move-object/from16 v31, v3

    move-object/from16 v32, v4

    move-object/from16 v23, v5

    move/from16 v26, v7

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    goto/16 :goto_12

    .line 92
    .local v0, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    :cond_1a
    move-object/from16 v21, v2

    .end local v2    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .local v21, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v2

    move-object/from16 v23, v5

    const/16 v5, 0x20

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v23, "$this$forEach$iv":Ljava/lang/Iterable;
    if-ne v2, v5, :cond_26

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1b

    move-object/from16 v20, v1

    move-object/from16 v31, v3

    move-object/from16 v32, v4

    move/from16 v26, v7

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    goto/16 :goto_12

    .line 93
    :cond_1b
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v2

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v5

    sub-int/2addr v2, v5

    int-to-float v2, v2

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v2, v5

    .line 94
    .local v2, "expectedX":F
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v20

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v25

    move/from16 v26, v7

    .end local v7    # "$i$f$forEach":I
    .local v26, "$i$f$forEach":I
    sub-int v7, v20, v25

    int-to-float v7, v7

    mul-float/2addr v7, v5

    .line 101
    .local v7, "expectedY":F
    nop

    .line 95
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 96
    move-object/from16 v20, v1

    .end local v1    # "oamObjects":Ljava/util/List;
    .local v20, "oamObjects":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda3;

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda3;-><init>(Ljava/util/Set;)V

    invoke-static {v5, v1}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 97
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda4;

    invoke-direct {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)V

    invoke-static {v1, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 98
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda5;

    invoke-direct {v5, v6, v3, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;FF)V

    invoke-static {v1, v5}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda6;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$$ExternalSyntheticLambda6;-><init>()V

    .line 99
    invoke-static {v1, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 100
    nop

    .local v1, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    const/4 v5, 0x0

    .line 350
    .local v5, "$i$f$minByOrNull":I
    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v25

    .line 351
    .local v25, "iterator$iv":Ljava/util/Iterator;
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-nez v27, :cond_1c

    move-object/from16 v28, v0

    const/16 v27, 0x0

    goto :goto_e

    .line 352
    :cond_1c
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    .line 353
    .local v27, "minElem$iv":Ljava/lang/Object;
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-nez v28, :cond_1d

    move-object/from16 v28, v0

    goto :goto_e

    .line 354
    :cond_1d
    move-object/from16 v28, v27

    check-cast v28, Lkotlin/Pair;

    const/16 v29, 0x0

    .line 100
    .local v29, "$i$a$-minByOrNull-OdysseyLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v28 .. v28}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/lang/Number;

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->floatValue()F

    move-result v28

    .line 354
    .end local v29    # "$i$a$-minByOrNull-OdysseyLiveObjectReader$read$2$candidate$5":I
    move/from16 v36, v28

    move-object/from16 v28, v0

    move/from16 v0, v36

    .line 356
    .local v0, "minValue$iv":F
    .local v28, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    :goto_d
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .line 357
    .local v29, "e$iv":Ljava/lang/Object;
    move-object/from16 v30, v29

    check-cast v30, Lkotlin/Pair;

    const/16 v31, 0x0

    .line 100
    .local v31, "$i$a$-minByOrNull-OdysseyLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v30 .. v30}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v30

    check-cast v30, Ljava/lang/Number;

    invoke-virtual/range {v30 .. v30}, Ljava/lang/Number;->floatValue()F

    move-result v30

    .line 357
    .end local v31    # "$i$a$-minByOrNull-OdysseyLiveObjectReader$read$2$candidate$5":I
    move/from16 v31, v30

    .line 358
    .local v31, "v$iv":F
    move-object/from16 v30, v1

    move/from16 v1, v31

    .end local v31    # "v$iv":F
    .local v1, "v$iv":F
    .local v30, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v31

    if-lez v31, :cond_1e

    .line 359
    move-object/from16 v27, v29

    .line 360
    move v0, v1

    .line 362
    .end local v1    # "v$iv":F
    .end local v29    # "e$iv":Ljava/lang/Object;
    :cond_1e
    invoke-interface/range {v25 .. v25}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_25

    .line 363
    nop

    .line 100
    .end local v0    # "minValue$iv":F
    .end local v5    # "$i$f$minByOrNull":I
    .end local v25    # "iterator$iv":Ljava/util/Iterator;
    .end local v27    # "minElem$iv":Ljava/lang/Object;
    .end local v30    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_e
    check-cast v27, Lkotlin/Pair;

    .line 101
    if-eqz v27, :cond_1f

    .line 95
    nop

    .line 101
    invoke-virtual/range {v27 .. v27}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;

    goto :goto_f

    :cond_1f
    const/4 v0, 0x0

    .line 95
    :goto_f
    nop

    .line 102
    .local v0, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    if-eqz v0, :cond_20

    move-object v1, v4

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 103
    :cond_20
    if-eqz v0, :cond_21

    move-object v1, v0

    .line 364
    .local v1, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    const/4 v5, 0x0

    .local v5, "$i$a$-let-OdysseyLiveObjectReader$read$2$bitmap$1":I
    const/16 v25, 0x0

    .line 103
    .local v25, "$i$f$read$lambda$20$stub_for_inlining$19":I
    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v1

    .end local v1    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v5    # "$i$a$-let-OdysseyLiveObjectReader$read$2$bitmap$1":I
    .end local v25    # "$i$f$read$lambda$20$stub_for_inlining$19":I
    if-nez v1, :cond_23

    :cond_21
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_10

    :cond_22
    const/4 v1, 0x0

    .line 104
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    :cond_23
    :goto_10
    if-eqz v1, :cond_24

    .line 105
    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v25

    move-object/from16 v27, v0

    .end local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .local v27, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move/from16 v29, v2

    .end local v2    # "expectedX":F
    .local v29, "expectedX":F
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    .line 106
    move-object/from16 v31, v3

    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .local v31, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v3

    .line 107
    move-object/from16 v32, v4

    .end local v4    # "matchedSlots":Ljava/util/Set;
    .local v32, "matchedSlots":Ljava/util/Set;
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v4

    .line 108
    move/from16 v33, v7

    .end local v7    # "expectedY":F
    .local v33, "expectedY":F
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v8

    move-object/from16 v34, v9

    .end local v9    # "eventBytes":[B
    .local v34, "eventBytes":[B
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v9

    move-object/from16 v35, v10

    .end local v10    # "events":Ljava/util/List;
    .local v35, "events":Ljava/util/List;
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    invoke-direct {v7, v8, v9, v10, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 105
    invoke-direct {v2, v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;-><init>(IILcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;)V

    invoke-interface {v5, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 104
    .end local v27    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v29    # "expectedX":F
    .end local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v32    # "matchedSlots":Ljava/util/Set;
    .end local v33    # "expectedY":F
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .restart local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v2    # "expectedX":F
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v7    # "expectedY":F
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    :cond_24
    move-object/from16 v27, v0

    move/from16 v29, v2

    move-object/from16 v31, v3

    move-object/from16 v32, v4

    move/from16 v33, v7

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    .line 111
    .end local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v2    # "expectedX":F
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v7    # "expectedY":F
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .restart local v27    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v29    # "expectedX":F
    .restart local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v32    # "matchedSlots":Ljava/util/Set;
    .restart local v33    # "expectedY":F
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    :goto_11
    goto :goto_12

    .line 362
    .end local v1    # "bitmap":Landroid/graphics/Bitmap;
    .end local v29    # "expectedX":F
    .end local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v32    # "matchedSlots":Ljava/util/Set;
    .end local v33    # "expectedY":F
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .local v0, "minValue$iv":F
    .restart local v2    # "expectedX":F
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .local v5, "$i$f$minByOrNull":I
    .restart local v7    # "expectedY":F
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    .local v25, "iterator$iv":Ljava/util/Iterator;
    .local v27, "minElem$iv":Ljava/lang/Object;
    .restart local v30    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :cond_25
    move/from16 v29, v2

    move-object/from16 v31, v3

    move-object/from16 v32, v4

    move/from16 v33, v7

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    .end local v2    # "expectedX":F
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v7    # "expectedY":F
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .restart local v29    # "expectedX":F
    .restart local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v32    # "matchedSlots":Ljava/util/Set;
    .restart local v33    # "expectedY":F
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    move-object/from16 v8, p2

    move-object/from16 v1, v30

    goto/16 :goto_d

    .line 92
    .end local v5    # "$i$f$minByOrNull":I
    .end local v20    # "oamObjects":Ljava/util/List;
    .end local v25    # "iterator$iv":Ljava/util/Iterator;
    .end local v26    # "$i$f$forEach":I
    .end local v27    # "minElem$iv":Ljava/lang/Object;
    .end local v28    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v29    # "expectedX":F
    .end local v30    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    .end local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v32    # "matchedSlots":Ljava/util/Set;
    .end local v33    # "expectedY":F
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .local v0, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .local v1, "oamObjects":Ljava/util/List;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .local v7, "$i$f$forEach":I
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    :cond_26
    move-object/from16 v28, v0

    move-object/from16 v20, v1

    move-object/from16 v31, v3

    move-object/from16 v32, v4

    move/from16 v26, v7

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    .line 349
    .end local v0    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v1    # "oamObjects":Ljava/util/List;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v7    # "$i$f$forEach":I
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .end local v18    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ActiveObjectEvent;
    .end local v19    # "$i$a$-forEach-OdysseyLiveObjectReader$read$2":I
    .restart local v20    # "oamObjects":Ljava/util/List;
    .restart local v26    # "$i$f$forEach":I
    .restart local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v32    # "matchedSlots":Ljava/util/Set;
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    :goto_12
    move-object/from16 v8, p2

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v5, v23

    move/from16 v7, v26

    move-object/from16 v3, v31

    move-object/from16 v4, v32

    move-object/from16 v9, v34

    move-object/from16 v10, v35

    const/16 v0, 0x20

    .end local v17    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_c

    .line 365
    .end local v20    # "oamObjects":Ljava/util/List;
    .end local v21    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEach":I
    .end local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v32    # "matchedSlots":Ljava/util/Set;
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .restart local v1    # "oamObjects":Ljava/util/List;
    .local v2, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v7    # "$i$f$forEach":I
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    :cond_27
    move-object/from16 v20, v1

    move-object/from16 v21, v2

    move-object/from16 v31, v3

    move-object/from16 v32, v4

    move-object/from16 v23, v5

    move/from16 v26, v7

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    .line 112
    .end local v1    # "oamObjects":Ljava/util/List;
    .end local v2    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .restart local v20    # "oamObjects":Ljava/util/List;
    .restart local v21    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v31    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$ObjectAttributes;
    .restart local v32    # "matchedSlots":Ljava/util/Set;
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 366
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 367
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_13
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_28

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 368
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .local v9, "$i$f$read$stub_for_inlining$21":I
    const/4 v10, 0x0

    .line 112
    .local v10, "$i$a$-map-OdysseyLiveObjectReader$read$3":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    move-result-object v8

    .line 368
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader$CachedLiveSprite;
    .end local v9    # "$i$f$read$stub_for_inlining$21":I
    .end local v10    # "$i$a$-map-OdysseyLiveObjectReader$read$3":I
    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 369
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_28
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 366
    nop

    .line 112
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    return-object v2
.end method
