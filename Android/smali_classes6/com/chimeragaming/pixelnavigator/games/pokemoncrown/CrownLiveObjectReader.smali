.class public final Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;
.super Ljava/lang/Object;
.source "CrownLiveObjectReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;,
        Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;,
        Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrownLiveObjectReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrownLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,329:1\n1611#2,9:330\n1863#2:339\n1864#2:341\n1620#2:342\n295#2,2:343\n1611#2,9:347\n1863#2:356\n1864#2:358\n1620#2:359\n295#2,2:360\n1628#2,3:362\n1863#2:365\n1864#2:367\n1611#2,9:368\n1863#2:377\n1864#2:379\n1620#2:380\n774#2:381\n865#2,2:382\n774#2:384\n865#2,2:385\n774#2:387\n865#2,2:388\n295#2,2:390\n1863#2:392\n774#2:408\n865#2,2:409\n2341#2,14:411\n1864#2:425\n1557#2:426\n1628#2,3:427\n1863#2,2:430\n1557#2:432\n1628#2,3:433\n1#3:340\n1#3:357\n1#3:366\n1#3:378\n1#3:407\n1251#4,2:345\n1843#4,14:393\n*S KotlinDebug\n*F\n+ 1 CrownLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader\n*L\n36#1:330,9\n36#1:339\n36#1:341\n36#1:342\n37#1:343,2\n63#1:347,9\n63#1:356\n63#1:358\n63#1:359\n64#1:360,2\n71#1:362,3\n73#1:365\n73#1:367\n86#1:368,9\n86#1:377\n86#1:379\n86#1:380\n87#1:381\n87#1:382,2\n88#1:384\n88#1:385,2\n89#1:387\n89#1:388,2\n91#1:390,2\n94#1:392\n111#1:408\n111#1:409,2\n112#1:411,14\n94#1:425\n130#1:426\n130#1:427,3\n134#1:430,2\n141#1:432\n141#1:433,3\n36#1:340\n63#1:357\n86#1:378\n49#1:345,2\n104#1:393,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000x\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 @2\u00020\u0001:\u0004=>?@B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00112\u0006\u0010\u000e\u001a\u00020\u000fJ\u001c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u00112\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00150\u0011H\u0002J\u001a\u0010\u0016\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0008H\u0002J\u0006\u0010\u001b\u001a\u00020\u001cJ(\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u00172\u0006\u0010 \u001a\u00020\u00172\u0006\u0010!\u001a\u00020\u001e2\u0006\u0010\"\u001a\u00020\u001eH\u0002J\u0018\u0010#\u001a\u00020\r2\u0006\u0010$\u001a\u00020\u00172\u0006\u0010%\u001a\u00020\u0017H\u0002J\u0018\u0010&\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u00172\u0006\u0010%\u001a\u00020\u0017H\u0002J\u0010\u0010\'\u001a\u00020\u001e2\u0006\u0010(\u001a\u00020\u0017H\u0002J\u0010\u0010)\u001a\u00020\u001e2\u0006\u0010(\u001a\u00020\u0017H\u0002J\u001a\u0010*\u001a\u0004\u0018\u00010\u00152\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010+\u001a\u00020\u0008H\u0002J$\u0010,\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010+\u001a\u00020\u00082\u0008\u0008\u0002\u0010-\u001a\u00020\u0008H\u0002J\u0012\u0010.\u001a\u0004\u0018\u00010/2\u0006\u0010\u001f\u001a\u00020\u0017H\u0002J0\u00100\u001a\u00020\u001c2\u0006\u00101\u001a\u0002022\u0006\u0010\u001f\u001a\u00020\u00172\u0006\u00103\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u00082\u0006\u00105\u001a\u00020\u0008H\u0002J&\u00106\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001072\u0006\u00108\u001a\u00020\u00082\u0006\u00109\u001a\u00020\u0008H\u0002J\u0010\u0010:\u001a\u00020\u00082\u0006\u0010;\u001a\u00020\u0008H\u0002J\u0018\u0010<\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010+\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006A"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "liveSprites",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;",
        "cachedMapKey",
        "",
        "hasActivePlayerEvent",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;",
        "read",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;",
        "retainedSprites",
        "events",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;",
        "softwareObject",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;",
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
        "isMarkerAbove",
        "marker",
        "character",
        "markerDistance",
        "centerX",
        "objectAttributes",
        "bottom",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$Companion;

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
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0uOmZ96nuCYWJV123y5CoRs3AVc(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->hasActivePlayerEvent$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1qpDNleErSuxzzi2MIVxe1Jzun0(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->read$lambda$26$lambda$15(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$KhZaDB_i7sieHjPDXQQ59Ak7mhA(Lkotlin/Pair;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->read$lambda$26$lambda$18(Lkotlin/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$MpAvH8FVOSeVivL2crhSeTuJ5NA(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->read$lambda$26$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OroPLLzeJr7rHIG_XwDwWFYW4Ow(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->read$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$dpIhiByB1vA8giBQ5jQNABnVzsc(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->read$lambda$26$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$Companion;

    .line 323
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

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    .line 26
    return-void
.end method

.method public static final synthetic access$getSUPPORTED_ACTOR_WIDTHS$cp()Ljava/util/Set;
    .locals 1

    .line 26
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-object v0
.end method

.method private final bottom(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F
    .locals 2
    .param p1, "objectAttributes"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 183
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    return v0
.end method

.method private final centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F
    .locals 3
    .param p1, "objectAttributes"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 180
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private final decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;
    .locals 23
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 227
    move-object/from16 v6, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v7, 0x8

    div-int/lit8 v8, v0, 0x8

    .line 228
    .local v8, "tileColumns":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    div-int/lit8 v9, v0, 0x8

    .line 229
    .local v9, "tileRows":I
    mul-int v0, v8, v9

    const/16 v10, 0x20

    mul-int/lit8 v11, v0, 0x20

    .line 230
    .local v11, "tileBytes":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 231
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getTileIndex()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x20

    mul-long/2addr v1, v3

    const-wide/32 v12, 0x6010000

    add-long/2addr v1, v12

    .line 232
    nop

    .line 230
    invoke-virtual {v0, v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 233
    return-object v1

    .line 230
    :cond_0
    move-object v12, v0

    .line 234
    .local v12, "graphics":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 235
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getPaletteIndex()I

    move-result v2

    int-to-long v13, v2

    mul-long/2addr v13, v3

    const-wide/32 v2, 0x5000200

    add-long/2addr v13, v2

    .line 236
    nop

    .line 234
    invoke-virtual {v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 237
    return-object v1

    .line 234
    :cond_1
    move-object v13, v0

    .line 238
    .local v13, "paletteBytes":[B
    array-length v0, v12

    if-lt v0, v11, :cond_9

    array-length v0, v13

    if-ge v0, v10, :cond_2

    goto/16 :goto_6

    .line 240
    :cond_2
    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_4

    .line 241
    if-nez v3, :cond_3

    move v4, v2

    goto :goto_1

    :cond_3
    mul-int/lit8 v4, v3, 0x2

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->littleEndianShort([BI)I

    move-result v4

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->gbaColor(I)I

    move-result v4

    :goto_1
    aput v4, v1, v3

    .line 240
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move-object v14, v1

    .line 243
    .local v14, "palette":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v15, v0, [I

    .line 244
    .local v15, "pixels":[I
    const/4 v0, 0x0

    move v5, v0

    .local v5, "tileY":I
    :goto_2
    if-ge v5, v9, :cond_8

    .line 245
    const/4 v0, 0x0

    move v4, v0

    .local v4, "tileX":I
    :goto_3
    if-ge v4, v8, :cond_7

    .line 246
    mul-int v0, v5, v8

    add-int/2addr v0, v4

    mul-int/lit8 v16, v0, 0x20

    .line 247
    .local v16, "tileOffset":I
    const/4 v0, 0x0

    move v3, v0

    .local v3, "row":I
    :goto_4
    if-ge v3, v7, :cond_6

    .line 248
    const/4 v0, 0x0

    move v2, v0

    .local v2, "columnPair":I
    :goto_5
    const/4 v0, 0x4

    if-ge v2, v0, :cond_5

    .line 249
    mul-int/lit8 v0, v3, 0x4

    add-int v0, v16, v0

    add-int/2addr v0, v2

    aget-byte v0, v12, v0

    and-int/lit16 v1, v0, 0xff

    .line 250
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

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;III)V

    .line 251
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

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;III)V

    .line 248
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

    .line 247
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

    .line 245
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

    .line 244
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v18    # "tileY":I
    add-int/lit8 v5, v18, 0x1

    .end local v18    # "tileY":I
    .restart local v5    # "tileY":I
    goto :goto_2

    .line 256
    .end local v5    # "tileY":I
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v15, v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 238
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

    .line 266
    ushr-int/lit8 v0, p1, 0xe

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 267
    .local v0, "shape":I
    ushr-int/lit8 v2, p2, 0xe

    and-int/2addr v2, v1

    .line 272
    .local v2, "size":I
    nop

    .line 269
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

    .line 270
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

    .line 269
    nop

    .line 271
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

    .line 269
    check-cast v3, [Ljava/lang/Object;

    .line 272
    invoke-static {v3, v0}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lkotlin/Pair;

    if-eqz v1, :cond_0

    .line 268
    nop

    .line 272
    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 268
    :goto_0
    return-object v1
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 276
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 277
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 278
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 275
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 279
    return v0
.end method

.method private static final hasActivePlayerEvent$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .locals 6
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;
    .param p1, "$hardwareBytes"    # [B
    .param p2, "it"    # I

    .line 48
    mul-int/lit8 v2, p2, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method

.method private final isMarkerAbove(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z
    .locals 4
    .param p1, "marker"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p2, "character"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 167
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v0

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 168
    .local v0, "horizontalDistance":F
    const/high16 v1, 0x41900000    # 18.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    .line 169
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41000000    # 8.0f

    add-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_0

    .line 170
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->bottom(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    sub-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 168
    :goto_0
    return v1
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 282
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final markerDistance(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F
    .locals 4
    .param p1, "marker"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p2, "character"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 174
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v0

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v1

    sub-float/2addr v0, v1

    .line 175
    .local v0, "dx":F
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->bottom(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    .line 176
    .local v1, "dy":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    return v2
.end method

.method private final matchError(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;FF)F
    .locals 4
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p2, "playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p3, "expectedX"    # F
    .param p4, "expectedY"    # F

    .line 159
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 160
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 159
    sub-float/2addr v0, v1

    .line 160
    nop

    .line 159
    sub-float/2addr v0, p3

    .line 161
    .local v0, "errorX":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    .line 162
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 161
    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 162
    nop

    .line 161
    sub-float/2addr v1, p4

    .line 163
    .local v1, "errorY":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    return v2
.end method

.method private static final read$lambda$26$lambda$15(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$matchedSlots"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$26$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$softwareObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    invoke-virtual {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$26$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;
    .param p1, "$playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p2, "$expectedX"    # F
    .param p3, "$expectedY"    # F
    .param p4, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->matchError(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static final read$lambda$26$lambda$18(Lkotlin/Pair;)Z
    .locals 1

    const-string v0, "<destruct>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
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

.method private static final read$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;)Z
    .locals 2
    .param p0, "$location"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapGroup()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapGroup()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapNumber()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapNumber()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .locals 12
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 186
    add-int/lit8 v0, p2, 0x24

    array-length v1, p1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return-object v2

    .line 187
    :cond_0
    aget-byte v0, p1, p2

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-object v2

    .line 188
    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .line 189
    add-int/lit8 v2, p2, 0x2

    aget-byte v2, p1, v2

    and-int/2addr v2, v1

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    move v4, v1

    .line 190
    add-int/lit8 v1, p2, 0x4

    aget-byte v1, p1, v1

    and-int/lit16 v5, v1, 0xff

    .line 191
    add-int/lit8 v1, p2, 0x5

    aget-byte v1, p1, v1

    and-int/lit16 v6, v1, 0xff

    .line 192
    add-int/lit8 v1, p2, 0x8

    aget-byte v1, p1, v1

    and-int/lit16 v7, v1, 0xff

    .line 193
    add-int/lit8 v1, p2, 0x9

    aget-byte v1, p1, v1

    and-int/lit16 v8, v1, 0xff

    .line 194
    add-int/lit8 v1, p2, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v9, v1, 0xff

    .line 195
    add-int/lit8 v1, p2, 0x10

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v10, v1, -0x7

    .line 196
    add-int/lit8 v1, p2, 0x12

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v11, v1, -0x7

    .line 188
    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;-><init>(ZIIIIIII)V

    return-object v0
.end method

.method private final readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .locals 25
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "oamSlot"    # I

    .line 201
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    add-int/lit8 v2, p2, 0x5

    array-length v3, v1

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    return-object v4

    .line 202
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->littleEndianShort([BI)I

    move-result v2

    .line 203
    .local v2, "attribute0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->littleEndianShort([BI)I

    move-result v3

    .line 204
    .local v3, "attribute1":I
    add-int/lit8 v5, p2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->littleEndianShort([BI)I

    move-result v15

    .line 205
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

    .line 206
    .local v18, "usesAffineMatrix":Z
    if-nez v18, :cond_2

    and-int/lit16 v5, v2, 0x200

    if-eqz v5, :cond_2

    return-object v4

    .line 207
    :cond_2
    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v5

    if-nez v5, :cond_3

    return-object v4

    :cond_3
    move-object v4, v5

    .line 208
    .local v4, "dimensions":Lkotlin/Pair;
    and-int/lit16 v14, v3, 0x1ff

    .line 209
    .local v14, "rawX":I
    and-int/lit16 v13, v2, 0xff

    .line 210
    .local v13, "rawY":I
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 211
    nop

    .line 212
    nop

    .line 213
    nop

    .line 214
    nop

    .line 215
    const/16 v5, 0x100

    if-lt v14, v5, :cond_4

    add-int/lit16 v5, v14, -0x200

    move v10, v5

    goto :goto_1

    :cond_4
    move v10, v14

    .line 216
    :goto_1
    const/16 v5, 0xa0

    if-lt v13, v5, :cond_5

    add-int/lit16 v5, v13, -0x100

    move v11, v5

    goto :goto_2

    :cond_5
    move v11, v13

    .line 217
    :goto_2
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 218
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 219
    and-int/lit16 v9, v15, 0x3ff

    .line 220
    ushr-int/lit8 v5, v15, 0xc

    and-int/lit8 v17, v5, 0xf

    .line 221
    if-nez v18, :cond_6

    and-int/lit16 v5, v3, 0x1000

    if-eqz v5, :cond_6

    move/from16 v20, v6

    goto :goto_3

    :cond_6
    move/from16 v20, v7

    .line 222
    :goto_3
    if-nez v18, :cond_7

    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_7

    move/from16 v21, v6

    goto :goto_4

    :cond_7
    move/from16 v21, v7

    .line 210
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

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;-><init>(IIIIIIIIIIZZ)V

    return-object v19
.end method

.method static synthetic readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .locals 0

    .line 200
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    div-int/lit8 p3, p2, 0x8

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method private final retainedSprites(Ljava/util/List;)Ljava/util/List;
    .locals 24
    .param p1, "events"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;",
            ">;"
        }
    .end annotation

    .line 134
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 430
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

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .local v5, "event":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    const/4 v6, 0x0

    .line 135
    .local v6, "$i$a$-forEach-CrownLiveObjectReader$retainedSprites$1":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    if-eqz v8, :cond_0

    .local v8, "cached":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    const/4 v7, 0x0

    .line 136
    .local v7, "$i$a$-let-CrownLiveObjectReader$retainedSprites$1$1":I
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 137
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    move-result-object v16

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v18

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v19

    const/16 v22, 0x19

    const/16 v23, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v16 .. v23}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;IIILandroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    move-result-object v11

    .line 136
    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;IILcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    move-result-object v9

    invoke-interface {v14, v15, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    nop

    .line 135
    .end local v7    # "$i$a$-let-CrownLiveObjectReader$retainedSprites$1$1":I
    .end local v8    # "cached":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    nop

    .line 140
    :cond_0
    nop

    .line 430
    .end local v5    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .end local v6    # "$i$a$-forEach-CrownLiveObjectReader$retainedSprites$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 431
    :cond_1
    nop

    .line 141
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 432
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

    .line 433
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 434
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .local v9, "$i$f$retainedSprites$stub_for_inlining$30":I
    const/4 v10, 0x0

    .line 141
    .local v10, "$i$a$-map-CrownLiveObjectReader$retainedSprites$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    move-result-object v8

    .line 434
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    .end local v9    # "$i$f$retainedSprites$stub_for_inlining$30":I
    .end local v10    # "$i$a$-map-CrownLiveObjectReader$retainedSprites$2":I
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 435
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 432
    nop

    .line 141
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    return-object v3
.end method

.method private final setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;III)V
    .locals 3
    .param p1, "pixels"    # [I
    .param p2, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "color"    # I

    .line 260
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getFlipHorizontally()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 261
    .local v0, "destinationX":I
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getFlipVertically()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 262
    .local v1, "destinationY":I
    :goto_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v2

    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    aput p5, p1, v2

    .line 263
    return-void
.end method

.method private final softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "spriteId"    # I

    .line 145
    const/4 v0, 0x0

    if-ltz p2, :cond_0

    const/16 v1, 0x80

    if-ge p2, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 146
    :cond_1
    mul-int/lit8 v0, p2, 0x44

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 151
    return-void
.end method

.method public final hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Z
    .locals 18
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    move-object/from16 v0, p0

    const-string v1, "location"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 32
    nop

    .line 33
    nop

    .line 31
    const-wide/32 v3, 0x2036e38

    const/16 v5, 0x240

    invoke-virtual {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 34
    return v3

    .line 35
    .local v1, "eventBytes":[B
    :cond_0
    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 36
    nop

    .local v4, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 330
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 338
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 339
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

    .line 338
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v15, v13

    .local v15, "it":I
    const/16 v16, 0x0

    .line 36
    .local v16, "$i$a$-mapNotNull-CrownLiveObjectReader$hasActivePlayerEvent$playerEvent$1":I
    mul-int/lit8 v3, v15, 0x24

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    move-result-object v3

    .line 338
    .end local v15    # "it":I
    .end local v16    # "$i$a$-mapNotNull-CrownLiveObjectReader$hasActivePlayerEvent$playerEvent$1":I
    if-eqz v3, :cond_1

    .line 340
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 338
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 339
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    .end local v12    # "element$iv$iv$iv":I
    goto :goto_0

    .line 341
    :cond_2
    nop

    .line 342
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 330
    nop

    .line 36
    .end local v4    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 37
    nop

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 343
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

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    const/4 v9, 0x0

    .line 37
    .local v9, "$i$a$-firstOrNull-CrownLiveObjectReader$hasActivePlayerEvent$playerEvent$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v11

    if-ne v10, v11, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v11

    if-ne v10, v11, :cond_4

    move v8, v7

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    .line 343
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .end local v9    # "$i$a$-firstOrNull-CrownLiveObjectReader$hasActivePlayerEvent$playerEvent$2":I
    :goto_1
    if-eqz v8, :cond_3

    goto :goto_2

    .line 344
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_5
    const/4 v6, 0x0

    .line 37
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .line 35
    if-nez v6, :cond_6

    .line 38
    const/4 v3, 0x0

    return v3

    .line 35
    :cond_6
    move-object v3, v6

    .line 39
    .local v3, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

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

    .line 40
    :cond_8
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 41
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v6

    int-to-long v8, v6

    const-wide/16 v10, 0x44

    mul-long/2addr v8, v10

    const-wide/32 v10, 0x202063c

    add-long/2addr v8, v10

    .line 42
    nop

    .line 40
    const/16 v6, 0x8

    invoke-virtual {v4, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-nez v4, :cond_9

    .line 43
    const/4 v6, 0x0

    return v6

    .line 40
    :cond_9
    const/4 v6, 0x0

    .line 44
    .local v4, "softwareBytes":[B
    const/4 v8, -0x1

    invoke-direct {v0, v4, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object v8

    if-nez v8, :cond_a

    return v6

    :cond_a
    move-object v6, v8

    .line 45
    .local v6, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_10

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_6

    .line 46
    :cond_b
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v9, 0x7000000

    const/16 v11, 0x400

    invoke-virtual {v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-nez v8, :cond_c

    const/4 v9, 0x0

    return v9

    :cond_c
    const/4 v9, 0x0

    .line 47
    .local v8, "hardwareBytes":[B
    invoke-static {v9, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 48
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[B)V

    invoke-static {v5, v9}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 49
    nop

    .local v5, "$this$any$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 345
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

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/4 v13, 0x0

    .line 49
    .local v13, "$i$a$-any-CrownLiveObjectReader$hasActivePlayerEvent$2":I
    invoke-virtual {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->isVisible()Z

    move-result v14

    if-eqz v14, :cond_e

    move v12, v7

    goto :goto_4

    :cond_e
    const/4 v12, 0x0

    .line 345
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v13    # "$i$a$-any-CrownLiveObjectReader$hasActivePlayerEvent$2":I
    :goto_4
    if-eqz v12, :cond_d

    move/from16 v17, v7

    goto :goto_5

    .line 346
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_f
    const/16 v17, 0x0

    .line 47
    .end local v5    # "$this$any$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$any":I
    :goto_5
    return v17

    .line 45
    .end local v8    # "hardwareBytes":[B
    :cond_10
    :goto_6
    const/4 v5, 0x0

    return v5
.end method

.method public final read(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Ljava/util/List;
    .locals 43
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;",
            ">;"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v0, "location"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 54
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 55
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    .line 58
    :cond_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 59
    nop

    .line 60
    nop

    .line 58
    const-wide/32 v1, 0x2036e38

    const/16 v3, 0x240

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 61
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 58
    :cond_1
    move-object v8, v0

    .line 62
    .local v8, "eventBytes":[B
    const/4 v9, 0x0

    const/16 v10, 0x10

    invoke-static {v9, v10}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 63
    nop

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 347
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 355
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 356
    .local v11, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_3

    move-object v13, v12

    check-cast v13, Lkotlin/collections/IntIterator;

    invoke-virtual {v13}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v13

    .local v13, "element$iv$iv$iv":I
    move v14, v13

    .local v14, "element$iv$iv":I
    const/4 v15, 0x0

    .line 355
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v16, v14

    .local v16, "it":I
    const/16 v17, 0x0

    .line 63
    .local v17, "$i$a$-mapNotNull-CrownLiveObjectReader$read$events$1":I
    mul-int/lit8 v10, v16, 0x24

    invoke-direct {v6, v8, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    move-result-object v10

    .line 355
    .end local v16    # "it":I
    .end local v17    # "$i$a$-mapNotNull-CrownLiveObjectReader$read$events$1":I
    if-eqz v10, :cond_2

    .line 357
    .local v10, "it$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 355
    .local v16, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 356
    .end local v10    # "it$iv$iv":Ljava/lang/Object;
    .end local v14    # "element$iv$iv":I
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v16    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_2
    const/16 v10, 0x10

    .end local v13    # "element$iv$iv$iv":I
    goto :goto_0

    .line 358
    :cond_3
    nop

    .line 359
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach":I
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    check-cast v2, Ljava/util/List;

    .line 347
    nop

    .line 63
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    nop

    .line 62
    move-object v10, v2

    .line 64
    .local v10, "events":Ljava/util/List;
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 360
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    const/4 v5, 0x0

    .line 65
    .local v5, "$i$a$-firstOrNull-CrownLiveObjectReader$read$playerEvent$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v14

    if-ne v13, v14, :cond_5

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v14

    if-ne v13, v14, :cond_5

    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    move v4, v9

    .line 360
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .end local v5    # "$i$a$-firstOrNull-CrownLiveObjectReader$read$playerEvent$1":I
    :goto_1
    if-eqz v4, :cond_4

    goto :goto_2

    .line 361
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_6
    const/4 v3, 0x0

    .line 64
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    if-nez v3, :cond_7

    .line 66
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 64
    :cond_7
    move-object v13, v3

    .line 67
    .local v13, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 68
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$read$actorEvents$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$read$actorEvents$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 69
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda0;

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 70
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 67
    move-object v14, v0

    .line 71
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

    .line 362
    .local v2, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 363
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .local v5, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    const/4 v15, 0x0

    .local v15, "$i$f$read$stub_for_inlining":I
    const/16 v16, 0x0

    .line 71
    .local v16, "$i$a$-mapTo-CrownLiveObjectReader$read$activeIds$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v5

    .end local v5    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .end local v15    # "$i$f$read$stub_for_inlining":I
    .end local v16    # "$i$a$-mapTo-CrownLiveObjectReader$read$activeIds$1":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 363
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 364
    .end local v4    # "item$iv":Ljava/lang/Object;
    :cond_8
    nop

    .line 71
    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv":Ljava/util/Collection;
    .end local v2    # "$i$f$mapTo":I
    move-object v15, v1

    check-cast v15, Ljava/util/Set;

    .line 72
    .local v15, "activeIds":Ljava/util/Set;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    move-object v1, v15

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 73
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 365
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .restart local v3    # "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .local v4, "event":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    const/4 v5, 0x0

    .line 74
    .local v5, "$i$a$-forEach-CrownLiveObjectReader$read$1":I
    nop

    .line 76
    nop

    .line 74
    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    if-eqz v11, :cond_b

    move-object v12, v11

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    const/16 v17, 0x0

    .line 75
    .local v17, "$i$a$-takeUnless-CrownLiveObjectReader$read$1$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->getSpriteId()I

    move-result v9

    move-object/from16 v21, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v21, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v0

    if-ne v9, v0, :cond_9

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->getGraphicsId()I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v9

    if-ne v0, v9, :cond_9

    const/4 v0, 0x1

    goto :goto_5

    :cond_9
    const/4 v0, 0x0

    .line 74
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    .end local v17    # "$i$a$-takeUnless-CrownLiveObjectReader$read$1$1":I
    :goto_5
    if-nez v0, :cond_a

    goto :goto_6

    :cond_a
    const/4 v11, 0x0

    .line 76
    :goto_6
    if-eqz v11, :cond_c

    .line 74
    nop

    .line 76
    move-object v0, v11

    .line 366
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .line 76
    .local v9, "$i$a$-let-CrownLiveObjectReader$read$1$2":I
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    .end local v9    # "$i$a$-let-CrownLiveObjectReader$read$1$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_7

    .line 74
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_b
    move-object/from16 v21, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_c
    nop

    .line 77
    :goto_7
    nop

    .line 365
    .end local v4    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .end local v5    # "$i$a$-forEach-CrownLiveObjectReader$read$1":I
    move-object/from16 v0, v21

    const/4 v9, 0x0

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 367
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_d
    move-object/from16 v21, v0

    .line 79
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 80
    nop

    .line 81
    nop

    .line 79
    const-wide/32 v1, 0x202063c

    const/16 v3, 0x2200

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_e

    .line 82
    invoke-direct {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->retainedSprites(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 79
    :cond_e
    move-object v9, v0

    .line 83
    .local v9, "spriteBytes":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x7000000

    const/16 v3, 0x400

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_f

    .line 84
    invoke-direct {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->retainedSprites(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 85
    .local v1, "oamBytes":[B
    :cond_f
    const/16 v0, 0x80

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 86
    move-object v11, v0

    .local v11, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 368
    .local v12, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v17, v11

    .local v17, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    move-object v5, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .local v5, "destination$iv$iv":Ljava/util/Collection;
    const/16 v21, 0x0

    .line 376
    .local v21, "$i$f$mapNotNullTo":I
    move-object/from16 v22, v17

    .local v22, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 377
    .local v23, "$i$f$forEach":I
    invoke-interface/range {v22 .. v22}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_8
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    move-object/from16 v0, v24

    check-cast v0, Lkotlin/collections/IntIterator;

    invoke-virtual {v0}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v25

    .local v25, "element$iv$iv$iv":I
    move/from16 v26, v25

    .local v26, "element$iv$iv":I
    const/16 v27, 0x0

    .line 376
    .local v27, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v28, v26

    .local v28, "it":I
    const/16 v29, 0x0

    .line 86
    .local v29, "$i$a$-mapNotNull-CrownLiveObjectReader$read$allOamObjects$1":I
    mul-int/lit8 v2, v28, 0x8

    const/4 v4, 0x4

    const/16 v30, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object v7, v5

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v5, v30

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object v0

    .line 376
    .end local v28    # "it":I
    .end local v29    # "$i$a$-mapNotNull-CrownLiveObjectReader$read$allOamObjects$1":I
    if-eqz v0, :cond_10

    .line 378
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 376
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 377
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v26    # "element$iv$iv":I
    .end local v27    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_10
    move-object v5, v7

    move-object/from16 v7, p1

    .end local v25    # "element$iv$iv$iv":I
    goto :goto_8

    .line 379
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    :cond_11
    move-object v7, v5

    .line 380
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v22    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v7    # "destination$iv$iv":Ljava/util/Collection;
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v17    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$mapNotNullTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 368
    nop

    .end local v11    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 87
    nop

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 381
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 382
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/16 v12, 0x20

    if-eqz v11, :cond_14

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v11

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v17, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v21, 0x0

    .line 87
    .local v21, "$i$a$-filter-CrownLiveObjectReader$read$allOamObjects$2":I
    move-object/from16 v22, v0

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v22, "$this$filter$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    if-gt v0, v12, :cond_12

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    if-gt v0, v12, :cond_12

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_a

    :cond_12
    const/4 v0, 0x0

    .line 382
    .end local v17    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v21    # "$i$a$-filter-CrownLiveObjectReader$read$allOamObjects$2":I
    :goto_a
    if-eqz v0, :cond_13

    invoke-interface {v3, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_13
    move-object/from16 v0, v22

    goto :goto_9

    .line 383
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    :cond_14
    move-object/from16 v22, v0

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    .restart local v22    # "$this$filter$iv":Ljava/lang/Iterable;
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 381
    nop

    .line 87
    .end local v2    # "$i$f$filter":I
    .end local v22    # "$this$filter$iv":Ljava/lang/Iterable;
    nop

    .line 85
    nop

    .line 88
    .local v0, "allOamObjects":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 384
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 385
    .local v7, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_b
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_17

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v21, v12

    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v21, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v22, 0x0

    .line 88
    .local v22, "$i$a$-filter-CrownLiveObjectReader$read$oamObjects$1":I
    move-object/from16 v23, v1

    .end local v1    # "oamBytes":[B
    .local v23, "oamBytes":[B
    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    move-object/from16 v24, v2

    const/16 v2, 0x20

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v24, "$this$filter$iv":Ljava/lang/Iterable;
    if-ne v1, v2, :cond_15

    const/4 v2, 0x1

    goto :goto_c

    :cond_15
    const/4 v2, 0x0

    .line 385
    .end local v21    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v22    # "$i$a$-filter-CrownLiveObjectReader$read$oamObjects$1":I
    :goto_c
    if-eqz v2, :cond_16

    invoke-interface {v4, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_16
    move-object/from16 v1, v23

    move-object/from16 v2, v24

    const/16 v12, 0x20

    goto :goto_b

    .line 386
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v23    # "oamBytes":[B
    .end local v24    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v1    # "oamBytes":[B
    .restart local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    :cond_17
    move-object/from16 v23, v1

    move-object/from16 v24, v2

    .end local v1    # "oamBytes":[B
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    .restart local v23    # "oamBytes":[B
    .restart local v24    # "$this$filter$iv":Ljava/lang/Iterable;
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 384
    nop

    .line 88
    .end local v3    # "$i$f$filter":I
    .end local v24    # "$this$filter$iv":Ljava/lang/Iterable;
    nop

    .line 89
    .local v1, "oamObjects":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .restart local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 387
    .restart local v3    # "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .restart local v4    # "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .restart local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 388
    .restart local v7    # "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1a

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .restart local v12    # "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v21, v12

    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .restart local v21    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v22, 0x0

    .line 89
    .local v22, "$i$a$-filter-CrownLiveObjectReader$read$markerObjects$1":I
    move-object/from16 v24, v0

    .end local v0    # "allOamObjects":Ljava/util/List;
    .local v24, "allOamObjects":Ljava/util/List;
    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    move-object/from16 v25, v2

    const/16 v2, 0x10

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v25, "$this$filter$iv":Ljava/lang/Iterable;
    if-gt v0, v2, :cond_18

    const/4 v0, 0x1

    goto :goto_e

    :cond_18
    const/4 v0, 0x0

    .line 388
    .end local v21    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v22    # "$i$a$-filter-CrownLiveObjectReader$read$markerObjects$1":I
    :goto_e
    if-eqz v0, :cond_19

    invoke-interface {v4, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_19
    move-object/from16 v0, v24

    move-object/from16 v2, v25

    goto :goto_d

    .line 389
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v24    # "allOamObjects":Ljava/util/List;
    .end local v25    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v0    # "allOamObjects":Ljava/util/List;
    .restart local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    :cond_1a
    move-object/from16 v24, v0

    move-object/from16 v25, v2

    .end local v0    # "allOamObjects":Ljava/util/List;
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    .restart local v24    # "allOamObjects":Ljava/util/List;
    .restart local v25    # "$this$filter$iv":Ljava/lang/Iterable;
    move-object v0, v4

    check-cast v0, Ljava/util/List;

    .line 387
    nop

    .line 89
    .end local v3    # "$i$f$filter":I
    .end local v25    # "$this$filter$iv":Ljava/lang/Iterable;
    nop

    .line 90
    .local v0, "markerObjects":Ljava/util/List;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v2

    invoke-direct {v6, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object v2

    if-nez v2, :cond_1b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 91
    .local v2, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    :cond_1b
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 390
    .local v4, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v11, v7

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/4 v12, 0x0

    .line 91
    .local v12, "$i$a$-firstOrNull-CrownLiveObjectReader$read$playerObject$1":I
    invoke-virtual {v11, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z

    move-result v11

    .line 390
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v12    # "$i$a$-firstOrNull-CrownLiveObjectReader$read$playerObject$1":I
    if-eqz v11, :cond_1c

    goto :goto_f

    .line 391
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_1d
    const/4 v7, 0x0

    .line 91
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull":I
    :goto_f
    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    if-nez v7, :cond_1e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    :cond_1e
    move-object v3, v7

    .line 92
    .local v3, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Integer;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v4, v7

    invoke-static {v4}, Lkotlin/collections/SetsKt;->mutableSetOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    .line 94
    .local v4, "matchedSlots":Ljava/util/Set;
    move-object v5, v14

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 392
    .local v7, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_10
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_35

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v12

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;

    .local v18, "event":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    const/16 v19, 0x0

    .line 95
    .local v19, "$i$a$-forEach-CrownLiveObjectReader$read$2":I
    move-object/from16 v20, v2

    .end local v2    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .local v20, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v2

    invoke-direct {v6, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    move-result-object v2

    if-nez v2, :cond_1f

    move-object/from16 v38, v0

    move-object/from16 v17, v1

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v21, v5

    move/from16 v22, v7

    move-object/from16 v27, v8

    goto/16 :goto_1d

    .line 96
    .local v2, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    :cond_1f
    move-object/from16 v21, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v21, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v5

    move/from16 v22, v7

    const/16 v7, 0x20

    .end local v7    # "$i$f$forEach":I
    .local v22, "$i$f$forEach":I
    if-ne v5, v7, :cond_34

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_20

    move-object/from16 v38, v0

    move-object/from16 v17, v1

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v27, v8

    goto/16 :goto_1d

    .line 97
    :cond_20
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v5

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v7

    sub-int/2addr v5, v7

    int-to-float v5, v5

    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v5, v7

    .line 98
    .local v5, "expectedX":F
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v17

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v26

    move-object/from16 v27, v8

    .end local v8    # "eventBytes":[B
    .local v27, "eventBytes":[B
    sub-int v8, v17, v26

    int-to-float v8, v8

    mul-float/2addr v8, v7

    .line 105
    .local v8, "expectedY":F
    nop

    .line 99
    move-object v7, v1

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v7

    .line 100
    move-object/from16 v17, v1

    .end local v1    # "oamObjects":Ljava/util/List;
    .local v17, "oamObjects":Ljava/util/List;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda1;

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-static {v7, v1}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 101
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda2;

    invoke-direct {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)V

    invoke-static {v1, v7}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 102
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda3;

    invoke-direct {v7, v6, v3, v5, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;FF)V

    invoke-static {v1, v7}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda4;

    invoke-direct {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$$ExternalSyntheticLambda4;-><init>()V

    .line 103
    invoke-static {v1, v7}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 104
    nop

    .local v1, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    const/4 v7, 0x0

    .line 393
    .local v7, "$i$f$minByOrNull":I
    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v26

    .line 394
    .local v26, "iterator$iv":Ljava/util/Iterator;
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-nez v28, :cond_21

    move-object/from16 v31, v2

    const/16 v28, 0x0

    goto :goto_12

    .line 395
    :cond_21
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    .line 396
    .local v28, "minElem$iv":Ljava/lang/Object;
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-nez v29, :cond_22

    move-object/from16 v31, v2

    goto :goto_12

    .line 397
    :cond_22
    move-object/from16 v29, v28

    check-cast v29, Lkotlin/Pair;

    const/16 v30, 0x0

    .line 104
    .local v30, "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v29 .. v29}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v29

    check-cast v29, Ljava/lang/Number;

    invoke-virtual/range {v29 .. v29}, Ljava/lang/Number;->floatValue()F

    move-result v29

    .line 397
    .end local v30    # "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$candidate$5":I
    move/from16 v42, v29

    move-object/from16 v29, v1

    move/from16 v1, v42

    .line 399
    .local v1, "minValue$iv":F
    .local v29, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_11
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v30

    .line 400
    .local v30, "e$iv":Ljava/lang/Object;
    move-object/from16 v31, v30

    check-cast v31, Lkotlin/Pair;

    const/16 v32, 0x0

    .line 104
    .local v32, "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v31 .. v31}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v31

    check-cast v31, Ljava/lang/Number;

    invoke-virtual/range {v31 .. v31}, Ljava/lang/Number;->floatValue()F

    move-result v31

    .line 400
    .end local v32    # "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$candidate$5":I
    move/from16 v32, v31

    .line 401
    .local v32, "v$iv":F
    move-object/from16 v31, v2

    move/from16 v2, v32

    .end local v32    # "v$iv":F
    .local v2, "v$iv":F
    .local v31, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v32

    if-lez v32, :cond_23

    .line 402
    move-object/from16 v28, v30

    .line 403
    move v1, v2

    .line 405
    .end local v2    # "v$iv":F
    .end local v30    # "e$iv":Ljava/lang/Object;
    :cond_23
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_33

    .line 406
    nop

    .line 104
    .end local v1    # "minValue$iv":F
    .end local v7    # "$i$f$minByOrNull":I
    .end local v26    # "iterator$iv":Ljava/util/Iterator;
    .end local v28    # "minElem$iv":Ljava/lang/Object;
    .end local v29    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_12
    check-cast v28, Lkotlin/Pair;

    .line 105
    if-eqz v28, :cond_24

    .line 99
    nop

    .line 105
    invoke-virtual/range {v28 .. v28}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    goto :goto_13

    :cond_24
    const/4 v1, 0x0

    .line 99
    :goto_13
    nop

    .line 106
    .local v1, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    if-eqz v1, :cond_25

    move-object v2, v4

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_25
    if-eqz v1, :cond_26

    move-object v2, v1

    .line 407
    .local v2, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/4 v7, 0x0

    .local v7, "$i$a$-let-CrownLiveObjectReader$read$2$bitmap$1":I
    const/16 v26, 0x0

    .line 107
    .local v26, "$i$f$read$lambda$26$stub_for_inlining$20":I
    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v2

    .end local v2    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v7    # "$i$a$-let-CrownLiveObjectReader$read$2$bitmap$1":I
    .end local v26    # "$i$f$read$lambda$26$stub_for_inlining$20":I
    if-nez v2, :cond_28

    :cond_26
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    if-eqz v2, :cond_27

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    move-result-object v2

    if-eqz v2, :cond_27

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_14

    :cond_27
    const/4 v2, 0x0

    .line 108
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    :cond_28
    :goto_14
    if-eqz v2, :cond_32

    .line 109
    if-eqz v1, :cond_31

    move-object v7, v1

    .local v7, "linkedActor":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v26, 0x0

    .line 113
    .local v26, "$i$a$-let-CrownLiveObjectReader$read$2$marker$1":I
    nop

    .line 110
    move-object/from16 v28, v0

    check-cast v28, Ljava/lang/Iterable;

    .line 111
    nop

    .local v28, "$this$filter$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 408
    .local v29, "$i$f$filter":I
    new-instance v30, Ljava/util/ArrayList;

    invoke-direct/range {v30 .. v30}, Ljava/util/ArrayList;-><init>()V

    check-cast v30, Ljava/util/Collection;

    .local v30, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v32, v28

    .local v32, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    move-object/from16 v33, v30

    .end local v30    # "destination$iv$iv":Ljava/util/Collection;
    .local v33, "destination$iv$iv":Ljava/util/Collection;
    const/16 v30, 0x0

    .line 409
    .local v30, "$i$f$filterTo":I
    invoke-interface/range {v32 .. v32}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v34

    :goto_15
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v35

    if-eqz v35, :cond_2a

    move-object/from16 v38, v0

    .end local v0    # "markerObjects":Ljava/util/List;
    .local v38, "markerObjects":Ljava/util/List;
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v39, v1

    .end local v1    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .local v0, "element$iv$iv":Ljava/lang/Object;
    .local v39, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v1, "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v35, 0x0

    .line 111
    .local v35, "$i$a$-filter-CrownLiveObjectReader$read$2$marker$1$1":I
    invoke-direct {v6, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->isMarkerAbove(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Z

    move-result v1

    .line 409
    .end local v1    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v35    # "$i$a$-filter-CrownLiveObjectReader$read$2$marker$1$1":I
    if-eqz v1, :cond_29

    move-object/from16 v1, v33

    .end local v33    # "destination$iv$iv":Ljava/util/Collection;
    .local v1, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v33    # "destination$iv$iv":Ljava/util/Collection;
    :cond_29
    move-object/from16 v1, v33

    .end local v33    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v1    # "destination$iv$iv":Ljava/util/Collection;
    :goto_16
    move-object/from16 v0, v38

    move-object/from16 v1, v39

    goto :goto_15

    .line 410
    .end local v38    # "markerObjects":Ljava/util/List;
    .end local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .local v0, "markerObjects":Ljava/util/List;
    .local v1, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v33    # "destination$iv$iv":Ljava/util/Collection;
    :cond_2a
    move-object/from16 v38, v0

    move-object/from16 v39, v1

    move-object/from16 v1, v33

    .end local v0    # "markerObjects":Ljava/util/List;
    .end local v1    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v30    # "$i$f$filterTo":I
    .end local v32    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v33    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v38    # "markerObjects":Ljava/util/List;
    .restart local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 408
    nop

    .line 111
    .end local v28    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$filter":I
    check-cast v0, Ljava/lang/Iterable;

    .line 112
    nop

    .local v0, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 411
    .local v1, "$i$f$minByOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    .line 412
    .local v28, "iterator$iv":Ljava/util/Iterator;
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-nez v29, :cond_2b

    const/16 v29, 0x0

    goto :goto_18

    .line 413
    :cond_2b
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .line 414
    .local v29, "minElem$iv":Ljava/lang/Object;
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v30

    if-nez v30, :cond_2c

    goto :goto_18

    .line 415
    :cond_2c
    move-object/from16 v30, v0

    .end local v0    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .local v30, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    move-object/from16 v0, v29

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v0, "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v32, 0x0

    .line 112
    .local v32, "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$marker$1$2":I
    invoke-direct {v6, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->markerDistance(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v0

    .line 415
    .end local v0    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v32    # "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$marker$1$2":I
    nop

    .line 417
    .local v0, "minValue$iv":F
    :goto_17
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v32

    .line 418
    .local v32, "e$iv":Ljava/lang/Object;
    move/from16 v33, v1

    .end local v1    # "$i$f$minByOrNull":I
    .local v33, "$i$f$minByOrNull":I
    move-object/from16 v1, v32

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .local v1, "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/16 v34, 0x0

    .line 112
    .local v34, "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$marker$1$2":I
    invoke-direct {v6, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->markerDistance(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v1

    .line 418
    .end local v1    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v34    # "$i$a$-minByOrNull-CrownLiveObjectReader$read$2$marker$1$2":I
    nop

    .line 419
    .local v1, "v$iv":F
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v34

    if-lez v34, :cond_2d

    .line 420
    move-object/from16 v29, v32

    .line 421
    move v0, v1

    .line 423
    .end local v1    # "v$iv":F
    .end local v32    # "e$iv":Ljava/lang/Object;
    :cond_2d
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_30

    .line 424
    nop

    .line 112
    .end local v0    # "minValue$iv":F
    .end local v28    # "iterator$iv":Ljava/util/Iterator;
    .end local v29    # "minElem$iv":Ljava/lang/Object;
    .end local v30    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$f$minByOrNull":I
    :goto_18
    check-cast v29, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;

    .line 113
    if-eqz v29, :cond_2f

    .line 110
    nop

    .line 113
    move-object/from16 v0, v29

    .local v0, "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    const/4 v1, 0x0

    .line 114
    .local v1, "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v28

    if-eqz v28, :cond_2e

    move-object/from16 v29, v28

    .local v29, "markerBitmap":Landroid/graphics/Bitmap;
    const/16 v28, 0x0

    .line 115
    .local v28, "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3$1":I
    move/from16 v30, v1

    .end local v1    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    .local v30, "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;

    .line 116
    nop

    .line 117
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v32

    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->centerX(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v33

    move-object/from16 v40, v3

    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .local v40, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    sub-float v3, v32, v33

    .line 118
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->bottom(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v32

    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->bottom(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;)F

    move-result v33

    move-object/from16 v34, v0

    .end local v0    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .local v34, "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    sub-float v0, v32, v33

    .line 115
    move-object/from16 v41, v4

    move-object/from16 v4, v29

    .end local v29    # "markerBitmap":Landroid/graphics/Bitmap;
    .local v4, "markerBitmap":Landroid/graphics/Bitmap;
    .local v41, "matchedSlots":Ljava/util/Set;
    invoke-direct {v1, v4, v3, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;-><init>(Landroid/graphics/Bitmap;FF)V

    .line 119
    nop

    .line 114
    .end local v4    # "markerBitmap":Landroid/graphics/Bitmap;
    .end local v28    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3$1":I
    goto :goto_19

    .end local v30    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    .end local v34    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .restart local v0    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v1    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .local v4, "matchedSlots":Ljava/util/Set;
    :cond_2e
    move-object/from16 v34, v0

    move/from16 v30, v1

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    .end local v0    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v1    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v30    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    .restart local v34    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    const/4 v1, 0x0

    .line 120
    :goto_19
    nop

    .line 113
    .end local v30    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1$3":I
    .end local v34    # "markerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    goto :goto_1a

    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    :cond_2f
    move-object/from16 v40, v3

    move-object/from16 v41, v4

    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    const/4 v1, 0x0

    .line 121
    :goto_1a
    nop

    .line 109
    .end local v7    # "linkedActor":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v26    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1":I
    move-object/from16 v37, v1

    goto :goto_1b

    .line 423
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .local v0, "minValue$iv":F
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v7    # "linkedActor":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v26    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1":I
    .local v28, "iterator$iv":Ljava/util/Iterator;
    .local v29, "minElem$iv":Ljava/lang/Object;
    .local v30, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .restart local v33    # "$i$f$minByOrNull":I
    :cond_30
    move-object/from16 v40, v3

    move-object/from16 v41, v4

    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    move/from16 v1, v33

    goto :goto_17

    .line 109
    .end local v7    # "linkedActor":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v26    # "$i$a$-let-CrownLiveObjectReader$read$2$marker$1":I
    .end local v28    # "iterator$iv":Ljava/util/Iterator;
    .end local v29    # "minElem$iv":Ljava/lang/Object;
    .end local v30    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$f$minByOrNull":I
    .end local v38    # "markerObjects":Ljava/util/List;
    .end local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .local v0, "markerObjects":Ljava/util/List;
    .local v1, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    :cond_31
    move-object/from16 v38, v0

    move-object/from16 v39, v1

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    .end local v0    # "markerObjects":Ljava/util/List;
    .end local v1    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v38    # "markerObjects":Ljava/util/List;
    .restart local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    const/16 v37, 0x0

    .line 123
    .local v37, "marker":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;
    :goto_1b
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    .line 124
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v4

    .line 125
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v7

    .line 126
    move/from16 v30, v5

    .end local v5    # "expectedX":F
    .local v30, "expectedX":F
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v33

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v34

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v35

    move-object/from16 v32, v5

    move-object/from16 v36, v2

    invoke-direct/range {v32 .. v37}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;)V

    .line 123
    invoke-direct {v3, v4, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;-><init>(IILcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;)V

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c

    .line 108
    .end local v30    # "expectedX":F
    .end local v37    # "marker":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;
    .end local v38    # "markerObjects":Ljava/util/List;
    .end local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .restart local v0    # "markerObjects":Ljava/util/List;
    .restart local v1    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v5    # "expectedX":F
    :cond_32
    move-object/from16 v38, v0

    move-object/from16 v39, v1

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    .line 129
    .end local v0    # "markerObjects":Ljava/util/List;
    .end local v1    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v5    # "expectedX":F
    .restart local v30    # "expectedX":F
    .restart local v38    # "markerObjects":Ljava/util/List;
    .restart local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    :goto_1c
    goto :goto_1d

    .line 405
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .end local v30    # "expectedX":F
    .end local v38    # "markerObjects":Ljava/util/List;
    .end local v39    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .restart local v0    # "markerObjects":Ljava/util/List;
    .local v1, "minValue$iv":F
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .restart local v5    # "expectedX":F
    .local v7, "$i$f$minByOrNull":I
    .local v26, "iterator$iv":Ljava/util/Iterator;
    .local v28, "minElem$iv":Ljava/lang/Object;
    .local v29, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :cond_33
    move-object/from16 v38, v0

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    .end local v0    # "markerObjects":Ljava/util/List;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v5    # "expectedX":F
    .restart local v30    # "expectedX":F
    .restart local v38    # "markerObjects":Ljava/util/List;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    move-object/from16 v2, v31

    goto/16 :goto_11

    .line 96
    .end local v7    # "$i$f$minByOrNull":I
    .end local v17    # "oamObjects":Ljava/util/List;
    .end local v26    # "iterator$iv":Ljava/util/Iterator;
    .end local v27    # "eventBytes":[B
    .end local v28    # "minElem$iv":Ljava/lang/Object;
    .end local v29    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    .end local v30    # "expectedX":F
    .end local v31    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v38    # "markerObjects":Ljava/util/List;
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .restart local v0    # "markerObjects":Ljava/util/List;
    .local v1, "oamObjects":Ljava/util/List;
    .local v2, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .local v8, "eventBytes":[B
    :cond_34
    move-object/from16 v38, v0

    move-object/from16 v17, v1

    move-object/from16 v31, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v27, v8

    .line 392
    .end local v0    # "markerObjects":Ljava/util/List;
    .end local v1    # "oamObjects":Ljava/util/List;
    .end local v2    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v8    # "eventBytes":[B
    .end local v18    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ActiveObjectEvent;
    .end local v19    # "$i$a$-forEach-CrownLiveObjectReader$read$2":I
    .restart local v17    # "oamObjects":Ljava/util/List;
    .restart local v27    # "eventBytes":[B
    .restart local v38    # "markerObjects":Ljava/util/List;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    :goto_1d
    move-object/from16 v1, v17

    move-object/from16 v2, v20

    move-object/from16 v5, v21

    move/from16 v7, v22

    move-object/from16 v8, v27

    move-object/from16 v0, v38

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    .end local v12    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_10

    .line 425
    .end local v17    # "oamObjects":Ljava/util/List;
    .end local v20    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$forEach":I
    .end local v27    # "eventBytes":[B
    .end local v38    # "markerObjects":Ljava/util/List;
    .end local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v41    # "matchedSlots":Ljava/util/Set;
    .restart local v0    # "markerObjects":Ljava/util/List;
    .restart local v1    # "oamObjects":Ljava/util/List;
    .local v2, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v4    # "matchedSlots":Ljava/util/Set;
    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v7, "$i$f$forEach":I
    .restart local v8    # "eventBytes":[B
    :cond_35
    move-object/from16 v38, v0

    move-object/from16 v17, v1

    move-object/from16 v20, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v21, v5

    move/from16 v22, v7

    move-object/from16 v27, v8

    .line 130
    .end local v0    # "markerObjects":Ljava/util/List;
    .end local v1    # "oamObjects":Ljava/util/List;
    .end local v2    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v3    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .end local v4    # "matchedSlots":Ljava/util/Set;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    .end local v8    # "eventBytes":[B
    .restart local v17    # "oamObjects":Ljava/util/List;
    .restart local v20    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v27    # "eventBytes":[B
    .restart local v38    # "markerObjects":Ljava/util/List;
    .restart local v40    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$ObjectAttributes;
    .restart local v41    # "matchedSlots":Ljava/util/Set;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 426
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

    .line 427
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_36

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 428
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    const/4 v11, 0x0

    .local v11, "$i$f$read$stub_for_inlining$27":I
    const/4 v12, 0x0

    .line 130
    .local v12, "$i$a$-map-CrownLiveObjectReader$read$3":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    move-result-object v8

    .line 428
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader$CachedLiveSprite;
    .end local v11    # "$i$f$read$stub_for_inlining$27":I
    .end local v12    # "$i$a$-map-CrownLiveObjectReader$read$3":I
    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    .line 429
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_36
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 426
    nop

    .line 130
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    return-object v2
.end method
