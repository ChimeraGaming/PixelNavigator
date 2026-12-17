.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;
.super Ljava/lang/Object;
.source "SoulGoldLiveObjectReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldLiveObjectReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,300:1\n1611#2,9:301\n1863#2:310\n1864#2:312\n1620#2:313\n295#2,2:314\n1611#2,9:318\n1863#2:327\n1864#2:329\n1620#2:330\n295#2,2:331\n1628#2,3:333\n1863#2:336\n1864#2:338\n1611#2,9:339\n1863#2:348\n1864#2:350\n1620#2:351\n774#2:352\n865#2,2:353\n295#2,2:355\n1863#2:357\n1864#2:373\n1557#2:374\n1628#2,3:375\n1863#2,2:378\n1557#2:380\n1628#2,3:381\n1#3:311\n1#3:328\n1#3:337\n1#3:349\n1#3:372\n1251#4,2:316\n1843#4,14:358\n*S KotlinDebug\n*F\n+ 1 SoulGoldLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader\n*L\n34#1:301,9\n34#1:310\n34#1:312\n34#1:313\n35#1:314,2\n60#1:318,9\n60#1:327\n60#1:329\n60#1:330\n61#1:331,2\n75#1:333,3\n77#1:336\n77#1:338\n90#1:339,9\n90#1:348\n90#1:350\n90#1:351\n91#1:352\n91#1:353,2\n94#1:355,2\n98#1:357\n98#1:373\n120#1:374\n120#1:375,3\n124#1:378,2\n131#1:380\n131#1:381,3\n34#1:311\n60#1:328\n90#1:349\n47#1:316,2\n108#1:358,14\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0080\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\n\u0018\u0000 <2\u00020\u0001:\u00049:;<B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fJ\u001c\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u000e\u001a\u00020\u000f2\u000c\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0013J$\u0010\u0014\u001a\u00020\u00112\u000c\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00170\u00162\u000c\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0013H\u0002J\u001a\u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u0008H\u0002J\u0006\u0010\u001e\u001a\u00020\u001fJ(\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\u001a2\u0006\u0010$\u001a\u00020!2\u0006\u0010%\u001a\u00020!H\u0002J\u001a\u0010&\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020\u0008H\u0002J$\u0010(\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020\u00082\u0008\u0008\u0002\u0010)\u001a\u00020\u0008H\u0002J\u0012\u0010*\u001a\u0004\u0018\u00010+2\u0006\u0010\"\u001a\u00020\u001aH\u0002J0\u0010,\u001a\u00020\u001f2\u0006\u0010-\u001a\u00020.2\u0006\u0010\"\u001a\u00020\u001a2\u0006\u0010/\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u00082\u0006\u00101\u001a\u00020\u0008H\u0002J&\u00102\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001032\u0006\u00104\u001a\u00020\u00082\u0006\u00105\u001a\u00020\u0008H\u0002J\u0010\u00106\u001a\u00020\u00082\u0006\u00107\u001a\u00020\u0008H\u0002J\u0018\u00108\u001a\u00020\u00082\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\'\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006="
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "liveSprites",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;",
        "cachedMapKey",
        "",
        "hasActivePlayerEvent",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;",
        "characterLocalIds",
        "",
        "scene",
        "events",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;",
        "activeIds",
        "softwareObject",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;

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
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$4fPEkxAcZhUSTg6dSgMyBIoEUQo(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read$lambda$7(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6S2_5ftTwUM4EPUjAboXv372xco(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read$lambda$20$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$8ABUtaMHzO2tG0naI1JaoFdrudY(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->hasActivePlayerEvent$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9Ium7VmmAlfIpmajpMTJzL3LV_o(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read$lambda$20$lambda$14(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$AVMIOaNxfx54RUhYgaamqAqm0TM(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read$lambda$20$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$L_fohqT6LXtoHu9UuBytupRFMao(Lkotlin/Pair;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read$lambda$20$lambda$17(Lkotlin/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$rFEeE4s4bMd4cBGBPfOkuuO-AtU(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$Companion;

    .line 294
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

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 25
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    .line 24
    return-void
.end method

.method public static final synthetic access$getSUPPORTED_ACTOR_WIDTHS$cp()Ljava/util/Set;
    .locals 1

    .line 24
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-object v0
.end method

.method private final decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;
    .locals 23
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    .line 198
    move-object/from16 v6, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v7, 0x8

    div-int/lit8 v8, v0, 0x8

    .line 199
    .local v8, "tileColumns":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    div-int/lit8 v9, v0, 0x8

    .line 200
    .local v9, "tileRows":I
    mul-int v0, v8, v9

    const/16 v10, 0x20

    mul-int/lit8 v11, v0, 0x20

    .line 201
    .local v11, "tileBytes":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 202
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getTileIndex()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x20

    mul-long/2addr v1, v3

    const-wide/32 v12, 0x6010000

    add-long/2addr v1, v12

    .line 203
    nop

    .line 201
    invoke-virtual {v0, v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 204
    return-object v1

    .line 201
    :cond_0
    move-object v12, v0

    .line 205
    .local v12, "graphics":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 206
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getPaletteIndex()I

    move-result v2

    int-to-long v13, v2

    mul-long/2addr v13, v3

    const-wide/32 v2, 0x5000200

    add-long/2addr v13, v2

    .line 207
    nop

    .line 205
    invoke-virtual {v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 208
    return-object v1

    .line 205
    :cond_1
    move-object v13, v0

    .line 209
    .local v13, "paletteBytes":[B
    array-length v0, v12

    if-lt v0, v11, :cond_9

    array-length v0, v13

    if-ge v0, v10, :cond_2

    goto/16 :goto_6

    .line 211
    :cond_2
    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_4

    .line 212
    if-nez v3, :cond_3

    move v4, v2

    goto :goto_1

    :cond_3
    mul-int/lit8 v4, v3, 0x2

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v4

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->gbaColor(I)I

    move-result v4

    :goto_1
    aput v4, v1, v3

    .line 211
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move-object v14, v1

    .line 214
    .local v14, "palette":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v15, v0, [I

    .line 215
    .local v15, "pixels":[I
    const/4 v0, 0x0

    move v5, v0

    .local v5, "tileY":I
    :goto_2
    if-ge v5, v9, :cond_8

    .line 216
    const/4 v0, 0x0

    move v4, v0

    .local v4, "tileX":I
    :goto_3
    if-ge v4, v8, :cond_7

    .line 217
    mul-int v0, v5, v8

    add-int/2addr v0, v4

    mul-int/lit8 v16, v0, 0x20

    .line 218
    .local v16, "tileOffset":I
    const/4 v0, 0x0

    move v3, v0

    .local v3, "row":I
    :goto_4
    if-ge v3, v7, :cond_6

    .line 219
    const/4 v0, 0x0

    move v2, v0

    .local v2, "columnPair":I
    :goto_5
    const/4 v0, 0x4

    if-ge v2, v0, :cond_5

    .line 220
    mul-int/lit8 v0, v3, 0x4

    add-int v0, v16, v0

    add-int/2addr v0, v2

    aget-byte v0, v12, v0

    and-int/lit16 v1, v0, 0xff

    .line 221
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

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;III)V

    .line 222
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

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;III)V

    .line 219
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

    .line 218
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

    .line 216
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

    .line 215
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v18    # "tileY":I
    add-int/lit8 v5, v18, 0x1

    .end local v18    # "tileY":I
    .restart local v5    # "tileY":I
    goto :goto_2

    .line 227
    .end local v5    # "tileY":I
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v15, v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 209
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

    .line 237
    ushr-int/lit8 v0, p1, 0xe

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 238
    .local v0, "shape":I
    ushr-int/lit8 v2, p2, 0xe

    and-int/2addr v2, v1

    .line 243
    .local v2, "size":I
    nop

    .line 240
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

    .line 241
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

    .line 240
    nop

    .line 242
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

    .line 240
    check-cast v3, [Ljava/lang/Object;

    .line 243
    invoke-static {v3, v0}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lkotlin/Pair;

    if-eqz v1, :cond_0

    .line 239
    nop

    .line 243
    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 239
    :goto_0
    return-object v1
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 247
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 248
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 249
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 246
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 250
    return v0
.end method

.method private static final hasActivePlayerEvent$lambda$2(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .locals 6
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;
    .param p1, "$hardwareBytes"    # [B
    .param p2, "it"    # I

    .line 46
    mul-int/lit8 v2, p2, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 253
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final matchError(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;FF)F
    .locals 4
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .param p2, "playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .param p3, "expectedX"    # F
    .param p4, "expectedY"    # F

    .line 149
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 150
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 149
    sub-float/2addr v0, v1

    .line 150
    nop

    .line 149
    sub-float/2addr v0, p3

    .line 151
    .local v0, "errorX":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    .line 152
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 151
    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 152
    nop

    .line 151
    sub-float/2addr v1, p4

    .line 153
    .local v1, "errorY":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    return v2
.end method

.method private static final read$lambda$20$lambda$14(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$matchedSlots"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$20$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$softwareObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-virtual {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$20$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;
    .param p1, "$playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .param p2, "$expectedX"    # F
    .param p3, "$expectedY"    # F
    .param p4, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->matchError(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;FF)F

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

    .line 107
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

.method private static final read$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z
    .locals 2
    .param p0, "$location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapGroup()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapNumber()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$7(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;)Z
    .locals 1
    .param p0, "$characterLocalIds"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private final readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .locals 12
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 157
    add-int/lit8 v0, p2, 0x24

    array-length v1, p1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return-object v2

    .line 158
    :cond_0
    aget-byte v0, p1, p2

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-object v2

    .line 159
    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .line 160
    add-int/lit8 v2, p2, 0x2

    aget-byte v2, p1, v2

    and-int/2addr v2, v1

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    move v4, v1

    .line 161
    add-int/lit8 v1, p2, 0x23

    aget-byte v1, p1, v1

    and-int/lit16 v5, v1, 0xff

    .line 162
    add-int/lit8 v1, p2, 0x4

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v6

    .line 163
    add-int/lit8 v1, p2, 0x8

    aget-byte v1, p1, v1

    and-int/lit16 v7, v1, 0xff

    .line 164
    add-int/lit8 v1, p2, 0x9

    aget-byte v1, p1, v1

    and-int/lit16 v8, v1, 0xff

    .line 165
    add-int/lit8 v1, p2, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v9, v1, 0xff

    .line 166
    add-int/lit8 v1, p2, 0x10

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v10, v1, -0x7

    .line 167
    add-int/lit8 v1, p2, 0x12

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v11, v1, -0x7

    .line 159
    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;-><init>(ZIIIIIII)V

    return-object v0
.end method

.method private final readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .locals 25
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "oamSlot"    # I

    .line 172
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    add-int/lit8 v2, p2, 0x5

    array-length v3, v1

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    return-object v4

    .line 173
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v2

    .line 174
    .local v2, "attribute0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v3

    .line 175
    .local v3, "attribute1":I
    add-int/lit8 v5, p2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->littleEndianShort([BI)I

    move-result v15

    .line 176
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

    .line 177
    .local v18, "usesAffineMatrix":Z
    if-nez v18, :cond_2

    and-int/lit16 v5, v2, 0x200

    if-eqz v5, :cond_2

    return-object v4

    .line 178
    :cond_2
    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v5

    if-nez v5, :cond_3

    return-object v4

    :cond_3
    move-object v4, v5

    .line 179
    .local v4, "dimensions":Lkotlin/Pair;
    and-int/lit16 v14, v3, 0x1ff

    .line 180
    .local v14, "rawX":I
    and-int/lit16 v13, v2, 0xff

    .line 181
    .local v13, "rawY":I
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    .line 182
    nop

    .line 183
    nop

    .line 184
    nop

    .line 185
    nop

    .line 186
    const/16 v5, 0x100

    if-lt v14, v5, :cond_4

    add-int/lit16 v5, v14, -0x200

    move v10, v5

    goto :goto_1

    :cond_4
    move v10, v14

    .line 187
    :goto_1
    const/16 v5, 0xa0

    if-lt v13, v5, :cond_5

    add-int/lit16 v5, v13, -0x100

    move v11, v5

    goto :goto_2

    :cond_5
    move v11, v13

    .line 188
    :goto_2
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 189
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 190
    and-int/lit16 v9, v15, 0x3ff

    .line 191
    ushr-int/lit8 v5, v15, 0xc

    and-int/lit8 v17, v5, 0xf

    .line 192
    if-nez v18, :cond_6

    and-int/lit16 v5, v3, 0x1000

    if-eqz v5, :cond_6

    move/from16 v20, v6

    goto :goto_3

    :cond_6
    move/from16 v20, v7

    .line 193
    :goto_3
    if-nez v18, :cond_7

    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_7

    move/from16 v21, v6

    goto :goto_4

    :cond_7
    move/from16 v21, v7

    .line 181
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

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;-><init>(IIIIIIIIIIZZ)V

    return-object v19
.end method

.method static synthetic readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .locals 0

    .line 171
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    div-int/lit8 p3, p2, 0x8

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method private final scene(Ljava/util/List;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
    .locals 23
    .param p1, "events"    # Ljava/util/List;
    .param p2, "activeIds"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;"
        }
    .end annotation

    .line 124
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 378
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

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .local v5, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    const/4 v6, 0x0

    .line 125
    .local v6, "$i$a$-forEach-SoulGoldLiveObjectReader$scene$1":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    if-eqz v8, :cond_0

    .local v8, "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    const/4 v7, 0x0

    .line 126
    .local v7, "$i$a$-let-SoulGoldLiveObjectReader$scene$1$1":I
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 127
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    move-result-object v16

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v18

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v19

    const/16 v21, 0x9

    const/16 v22, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    invoke-static/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;IIILandroid/graphics/Bitmap;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    move-result-object v11

    .line 126
    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;IILcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    move-result-object v9

    invoke-interface {v14, v15, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    nop

    .line 125
    .end local v7    # "$i$a$-let-SoulGoldLiveObjectReader$scene$1$1":I
    .end local v8    # "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    nop

    .line 130
    :cond_0
    nop

    .line 378
    .end local v5    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .end local v6    # "$i$a$-forEach-SoulGoldLiveObjectReader$scene$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 379
    :cond_1
    nop

    .line 131
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 380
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

    .line 381
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 382
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .local v9, "$i$f$scene$stub_for_inlining$24":I
    const/4 v10, 0x0

    .line 131
    .local v10, "$i$a$-map-SoulGoldLiveObjectReader$scene$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    move-result-object v8

    .line 382
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    .end local v9    # "$i$f$scene$stub_for_inlining$24":I
    .end local v10    # "$i$a$-map-SoulGoldLiveObjectReader$scene$2":I
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 383
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 380
    nop

    .line 131
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    move-object/from16 v2, p2

    invoke-direct {v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v1
.end method

.method private final setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;III)V
    .locals 3
    .param p1, "pixels"    # [I
    .param p2, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "color"    # I

    .line 231
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getFlipHorizontally()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 232
    .local v0, "destinationX":I
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getFlipVertically()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 233
    .local v1, "destinationY":I
    :goto_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v2

    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    aput p5, p1, v2

    .line 234
    return-void
.end method

.method private final softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "spriteId"    # I

    .line 135
    const/4 v0, 0x0

    if-ltz p2, :cond_0

    const/16 v1, 0x80

    if-ge p2, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 136
    :cond_1
    mul-int/lit8 v0, p2, 0x44

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 141
    return-void
.end method

.method public final hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Z
    .locals 18
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    move-object/from16 v0, p0

    const-string v1, "location"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 30
    nop

    .line 31
    nop

    .line 29
    const-wide/32 v3, 0x2003314

    const/16 v5, 0x240

    invoke-virtual {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 32
    return v3

    .line 33
    .local v1, "eventBytes":[B
    :cond_0
    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 34
    nop

    .local v4, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 301
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 309
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 310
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

    .line 309
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v15, v13

    .local v15, "it":I
    const/16 v16, 0x0

    .line 34
    .local v16, "$i$a$-mapNotNull-SoulGoldLiveObjectReader$hasActivePlayerEvent$playerEvent$1":I
    mul-int/lit8 v3, v15, 0x24

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    move-result-object v3

    .line 309
    .end local v15    # "it":I
    .end local v16    # "$i$a$-mapNotNull-SoulGoldLiveObjectReader$hasActivePlayerEvent$playerEvent$1":I
    if-eqz v3, :cond_1

    .line 311
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 309
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 310
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    .end local v12    # "element$iv$iv$iv":I
    goto :goto_0

    .line 312
    :cond_2
    nop

    .line 313
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 301
    nop

    .line 34
    .end local v4    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 35
    nop

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 314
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

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    const/4 v9, 0x0

    .line 35
    .local v9, "$i$a$-firstOrNull-SoulGoldLiveObjectReader$hasActivePlayerEvent$playerEvent$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v11

    if-ne v10, v11, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v11

    if-ne v10, v11, :cond_4

    move v8, v7

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    .line 314
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .end local v9    # "$i$a$-firstOrNull-SoulGoldLiveObjectReader$hasActivePlayerEvent$playerEvent$2":I
    :goto_1
    if-eqz v8, :cond_3

    goto :goto_2

    .line 315
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_5
    const/4 v6, 0x0

    .line 35
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .line 33
    if-nez v6, :cond_6

    .line 36
    const/4 v3, 0x0

    return v3

    .line 33
    :cond_6
    move-object v3, v6

    .line 37
    .local v3, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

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

    .line 38
    :cond_8
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 39
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v6

    int-to-long v8, v6

    const-wide/16 v10, 0x44

    mul-long/2addr v8, v10

    const-wide/32 v10, 0x203bf38

    add-long/2addr v8, v10

    .line 40
    nop

    .line 38
    const/16 v6, 0x8

    invoke-virtual {v4, v8, v9, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-nez v4, :cond_9

    .line 41
    const/4 v6, 0x0

    return v6

    .line 38
    :cond_9
    const/4 v6, 0x0

    .line 42
    .local v4, "softwareBytes":[B
    const/4 v8, -0x1

    invoke-direct {v0, v4, v6, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object v8

    if-nez v8, :cond_a

    return v6

    :cond_a
    move-object v6, v8

    .line 43
    .local v6, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_10

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    goto :goto_6

    .line 44
    :cond_b
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v9, 0x7000000

    const/16 v11, 0x400

    invoke-virtual {v8, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-nez v8, :cond_c

    const/4 v9, 0x0

    return v9

    :cond_c
    const/4 v9, 0x0

    .line 45
    .local v8, "hardwareBytes":[B
    invoke-static {v9, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 46
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda6;

    invoke-direct {v9, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[B)V

    invoke-static {v5, v9}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 47
    nop

    .local v5, "$this$any$iv":Lkotlin/sequences/Sequence;
    const/4 v9, 0x0

    .line 316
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

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    const/4 v13, 0x0

    .line 47
    .local v13, "$i$a$-any-SoulGoldLiveObjectReader$hasActivePlayerEvent$2":I
    invoke-virtual {v12, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->isVisible()Z

    move-result v14

    if-eqz v14, :cond_e

    move v12, v7

    goto :goto_4

    :cond_e
    const/4 v12, 0x0

    .line 316
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v13    # "$i$a$-any-SoulGoldLiveObjectReader$hasActivePlayerEvent$2":I
    :goto_4
    if-eqz v12, :cond_d

    move/from16 v17, v7

    goto :goto_5

    .line 317
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_f
    const/16 v17, 0x0

    .line 45
    .end local v5    # "$this$any$iv":Lkotlin/sequences/Sequence;
    .end local v9    # "$i$f$any":I
    :goto_5
    return v17

    .line 43
    .end local v8    # "hardwareBytes":[B
    :cond_10
    :goto_6
    const/4 v5, 0x0

    return v5
.end method

.method public final read(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
    .locals 38
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .param p2, "characterLocalIds"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    const-string v0, "location"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "characterLocalIds"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 53
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    .line 55
    :cond_0
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 56
    nop

    .line 57
    nop

    .line 55
    const-wide/32 v1, 0x2003314

    const/16 v3, 0x240

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 58
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v0

    .line 55
    :cond_1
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

    .line 318
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 326
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 327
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

    .line 326
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v16, v14

    .local v16, "it":I
    const/16 v17, 0x0

    .line 60
    .local v17, "$i$a$-mapNotNull-SoulGoldLiveObjectReader$read$events$1":I
    mul-int/lit8 v10, v16, 0x24

    invoke-direct {v6, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    move-result-object v10

    .line 326
    .end local v16    # "it":I
    .end local v17    # "$i$a$-mapNotNull-SoulGoldLiveObjectReader$read$events$1":I
    if-eqz v10, :cond_2

    .line 328
    .local v10, "it$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 326
    .local v16, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 327
    .end local v10    # "it$iv$iv":Ljava/lang/Object;
    .end local v14    # "element$iv$iv":I
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v16    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_2
    const/4 v10, 0x0

    .end local v13    # "element$iv$iv$iv":I
    goto :goto_0

    .line 329
    :cond_3
    nop

    .line 330
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach":I
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    check-cast v2, Ljava/util/List;

    .line 318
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

    .line 331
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

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    const/4 v5, 0x0

    .line 62
    .local v5, "$i$a$-firstOrNull-SoulGoldLiveObjectReader$read$playerEvent$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v14

    if-ne v13, v14, :cond_5

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v14

    if-ne v13, v14, :cond_5

    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    .line 331
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .end local v5    # "$i$a$-firstOrNull-SoulGoldLiveObjectReader$read$playerEvent$1":I
    :goto_1
    if-eqz v4, :cond_4

    goto :goto_2

    .line 332
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_6
    const/4 v3, 0x0

    .line 61
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    if-nez v3, :cond_7

    .line 63
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v0

    .line 61
    :cond_7
    move-object v13, v3

    .line 64
    .local v13, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    move-object v0, v10

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 65
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$read$mapEvents$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$read$mapEvents$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 66
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda0;

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 67
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 64
    move-object v14, v0

    .line 68
    .local v14, "mapEvents":Ljava/util/List;
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 69
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda1;

    invoke-direct {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda1;-><init>(Ljava/util/Set;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 70
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 68
    move-object v15, v0

    .line 75
    .local v15, "actorEvents":Ljava/util/List;
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapTo$iv":Ljava/lang/Iterable;
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v1, Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv":Ljava/util/Collection;
    const/4 v2, 0x0

    .line 333
    .local v2, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 334
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .local v5, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    const/16 v16, 0x0

    .local v16, "$i$f$read$stub_for_inlining":I
    const/16 v17, 0x0

    .line 75
    .local v17, "$i$a$-mapTo-SoulGoldLiveObjectReader$read$activeIds$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v5

    .end local v5    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .end local v16    # "$i$f$read$stub_for_inlining":I
    .end local v17    # "$i$a$-mapTo-SoulGoldLiveObjectReader$read$activeIds$1":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 334
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 335
    .end local v4    # "item$iv":Ljava/lang/Object;
    :cond_8
    nop

    .line 75
    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv":Ljava/util/Collection;
    .end local v2    # "$i$f$mapTo":I
    move-object v5, v1

    check-cast v5, Ljava/util/Set;

    .line 76
    .local v5, "activeIds":Ljava/util/Set;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    move-object v1, v5

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 77
    move-object v0, v15

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 336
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

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .local v4, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    const/16 v16, 0x0

    .line 78
    .local v16, "$i$a$-forEach-SoulGoldLiveObjectReader$read$1":I
    nop

    .line 80
    nop

    .line 78
    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    if-eqz v11, :cond_b

    move-object v12, v11

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    const/16 v19, 0x0

    .line 79
    .local v19, "$i$a$-takeUnless-SoulGoldLiveObjectReader$read$1$1":I
    move-object/from16 v21, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v21, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->getSpriteId()I

    move-result v0

    move/from16 v22, v1

    .end local v1    # "$i$f$forEach":I
    .local v22, "$i$f$forEach":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v1

    if-ne v0, v1, :cond_9

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->getGraphicsId()I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v1

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_5

    :cond_9
    const/4 v0, 0x0

    .line 78
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    .end local v19    # "$i$a$-takeUnless-SoulGoldLiveObjectReader$read$1$1":I
    :goto_5
    if-nez v0, :cond_a

    goto :goto_6

    :cond_a
    const/4 v11, 0x0

    .line 80
    :goto_6
    if-eqz v11, :cond_c

    .line 78
    nop

    .line 80
    move-object v0, v11

    .line 337
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    const/4 v1, 0x0

    .line 80
    .local v1, "$i$a$-let-SoulGoldLiveObjectReader$read$1$2":I
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    .end local v1    # "$i$a$-let-SoulGoldLiveObjectReader$read$1$2":I
    goto :goto_7

    .line 78
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$forEach":I
    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$forEach":I
    :cond_b
    move-object/from16 v21, v0

    move/from16 v22, v1

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    .restart local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v22    # "$i$f$forEach":I
    :cond_c
    nop

    .line 81
    :goto_7
    nop

    .line 336
    .end local v4    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .end local v16    # "$i$a$-forEach-SoulGoldLiveObjectReader$read$1":I
    move-object/from16 v0, v21

    move/from16 v1, v22

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 338
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$forEach":I
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$forEach":I
    :cond_d
    move-object/from16 v21, v0

    move/from16 v22, v1

    .line 83
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 84
    nop

    .line 85
    nop

    .line 83
    const-wide/32 v1, 0x203bf38

    const/16 v3, 0x2200

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_e

    .line 86
    invoke-direct {v6, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->scene(Ljava/util/List;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    move-result-object v0

    return-object v0

    .line 83
    :cond_e
    move-object v11, v0

    .line 87
    .local v11, "spriteBytes":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x7000000

    const/16 v3, 0x400

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_f

    .line 88
    invoke-direct {v6, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->scene(Ljava/util/List;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    move-result-object v0

    return-object v0

    .line 89
    .local v1, "oamBytes":[B
    :cond_f
    const/16 v0, 0x80

    const/4 v2, 0x0

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 90
    move-object v12, v0

    .local v12, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 339
    .local v16, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v19, v12

    .local v19, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 347
    .local v21, "$i$f$mapNotNullTo":I
    move-object/from16 v22, v19

    .local v22, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 348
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

    .line 347
    .local v27, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v28, v26

    .local v28, "it":I
    const/16 v29, 0x0

    .line 90
    .local v29, "$i$a$-mapNotNull-SoulGoldLiveObjectReader$read$oamObjects$1":I
    mul-int/lit8 v2, v28, 0x8

    const/16 v30, 0x4

    const/16 v31, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v32, v4

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .local v32, "destination$iv$iv":Ljava/util/Collection;
    move/from16 v4, v30

    move-object v7, v5

    .end local v5    # "activeIds":Ljava/util/Set;
    .local v7, "activeIds":Ljava/util/Set;
    move-object/from16 v5, v31

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object v0

    .line 347
    .end local v28    # "it":I
    .end local v29    # "$i$a$-mapNotNull-SoulGoldLiveObjectReader$read$oamObjects$1":I
    if-eqz v0, :cond_10

    .line 349
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 347
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move-object/from16 v3, v32

    .end local v32    # "destination$iv$iv":Ljava/util/Collection;
    .local v3, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    goto :goto_9

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v32    # "destination$iv$iv":Ljava/util/Collection;
    :cond_10
    move-object/from16 v3, v32

    .line 348
    .end local v26    # "element$iv$iv":I
    .end local v27    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v32    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    :goto_9
    move-object v4, v3

    move-object v5, v7

    move-object/from16 v7, p1

    .end local v25    # "element$iv$iv$iv":I
    goto :goto_8

    .line 350
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "activeIds":Ljava/util/Set;
    .restart local v4    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v5    # "activeIds":Ljava/util/Set;
    :cond_11
    move-object v3, v4

    move-object v7, v5

    .line 351
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "activeIds":Ljava/util/Set;
    .end local v22    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v7    # "activeIds":Ljava/util/Set;
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v19    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$mapNotNullTo":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 339
    nop

    .end local v12    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 91
    nop

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 352
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 353
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_a
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    move-object/from16 v19, v0

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v19, "$this$filter$iv":Ljava/lang/Iterable;
    if-eqz v16, :cond_14

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v21, v0

    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    .local v21, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    const/16 v22, 0x0

    .line 91
    .local v22, "$i$a$-filter-SoulGoldLiveObjectReader$read$oamObjects$2":I
    move-object/from16 v23, v1

    .end local v1    # "oamBytes":[B
    .local v23, "oamBytes":[B
    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    move/from16 v24, v2

    const/16 v2, 0x20

    .end local v2    # "$i$f$filter":I
    .local v24, "$i$f$filter":I
    if-gt v1, v2, :cond_12

    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    if-ne v1, v2, :cond_12

    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v2, 0x1

    goto :goto_b

    :cond_12
    const/4 v2, 0x0

    .line 353
    .end local v21    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v22    # "$i$a$-filter-SoulGoldLiveObjectReader$read$oamObjects$2":I
    :goto_b
    if-eqz v2, :cond_13

    invoke-interface {v3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_13
    move-object/from16 v0, v19

    move-object/from16 v1, v23

    move/from16 v2, v24

    goto :goto_a

    .line 354
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    .end local v23    # "oamBytes":[B
    .end local v24    # "$i$f$filter":I
    .restart local v1    # "oamBytes":[B
    .restart local v2    # "$i$f$filter":I
    :cond_14
    move-object/from16 v23, v1

    move/from16 v24, v2

    .end local v1    # "oamBytes":[B
    .end local v2    # "$i$f$filter":I
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    .restart local v23    # "oamBytes":[B
    .restart local v24    # "$i$f$filter":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 352
    nop

    .line 91
    .end local v19    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$filter":I
    nop

    .line 89
    nop

    .line 92
    .local v0, "oamObjects":Ljava/util/List;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v1

    invoke-direct {v6, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object v1

    if-nez v1, :cond_15

    .line 93
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v1

    .line 94
    .local v1, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    :cond_15
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 355
    .local v3, "$i$f$firstOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_16
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_17

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v12, v5

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    const/16 v19, 0x0

    .line 94
    .local v19, "$i$a$-firstOrNull-SoulGoldLiveObjectReader$read$playerObject$1":I
    invoke-virtual {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Z

    move-result v12

    .line 355
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v19    # "$i$a$-firstOrNull-SoulGoldLiveObjectReader$read$playerObject$1":I
    if-eqz v12, :cond_16

    goto :goto_c

    .line 356
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_17
    const/4 v5, 0x0

    .line 94
    .end local v2    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$firstOrNull":I
    :goto_c
    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    if-nez v5, :cond_18

    .line 95
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v2

    .line 94
    :cond_18
    move-object v2, v5

    .line 96
    .local v2, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Integer;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v3}, Lkotlin/collections/SetsKt;->mutableSetOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    .line 98
    .local v3, "matchedSlots":Ljava/util/Set;
    move-object v4, v15

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 357
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_d
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_26

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;

    .local v19, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    const/16 v20, 0x0

    .line 99
    .local v20, "$i$a$-forEach-SoulGoldLiveObjectReader$read$2":I
    move-object/from16 v21, v1

    .end local v1    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .local v21, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v1

    invoke-direct {v6, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->softwareObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    move-result-object v1

    if-nez v1, :cond_19

    move-object/from16 v16, v0

    move-object/from16 v29, v2

    move-object/from16 v31, v3

    move-object/from16 v22, v4

    move/from16 v24, v5

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    goto/16 :goto_13

    .line 100
    .local v1, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    :cond_19
    move-object/from16 v22, v4

    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v22, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v4

    move/from16 v24, v5

    const/16 v5, 0x20

    .end local v5    # "$i$f$forEach":I
    .local v24, "$i$f$forEach":I
    if-ne v4, v5, :cond_25

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a

    move-object/from16 v16, v0

    move-object/from16 v29, v2

    move-object/from16 v31, v3

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    goto/16 :goto_13

    .line 101
    :cond_1a
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v4

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    const/high16 v5, 0x41800000    # 16.0f

    mul-float/2addr v4, v5

    .line 102
    .local v4, "expectedX":F
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v16

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v26

    sub-int v8, v16, v26

    int-to-float v8, v8

    mul-float/2addr v8, v5

    .line 109
    .local v8, "expectedY":F
    nop

    .line 103
    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 104
    move-object/from16 v16, v0

    .end local v0    # "oamObjects":Ljava/util/List;
    .local v16, "oamObjects":Ljava/util/List;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda2;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda2;-><init>(Ljava/util/Set;)V

    invoke-static {v5, v0}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 105
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda3;

    invoke-direct {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)V

    invoke-static {v0, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 106
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda4;

    invoke-direct {v5, v6, v2, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;FF)V

    invoke-static {v0, v5}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda5;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$$ExternalSyntheticLambda5;-><init>()V

    .line 107
    invoke-static {v0, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 108
    nop

    .local v0, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    const/4 v5, 0x0

    .line 358
    .local v5, "$i$f$minByOrNull":I
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v26

    .line 359
    .local v26, "iterator$iv":Ljava/util/Iterator;
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-nez v27, :cond_1b

    move-object/from16 v30, v1

    const/16 v27, 0x0

    goto :goto_f

    .line 360
    :cond_1b
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    .line 361
    .local v27, "minElem$iv":Ljava/lang/Object;
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-nez v28, :cond_1c

    move-object/from16 v30, v1

    goto :goto_f

    .line 362
    :cond_1c
    move-object/from16 v28, v27

    check-cast v28, Lkotlin/Pair;

    const/16 v29, 0x0

    .line 108
    .local v29, "$i$a$-minByOrNull-SoulGoldLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v28 .. v28}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v28

    check-cast v28, Ljava/lang/Number;

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->floatValue()F

    move-result v28

    .line 362
    .end local v29    # "$i$a$-minByOrNull-SoulGoldLiveObjectReader$read$2$candidate$5":I
    move/from16 v37, v28

    move-object/from16 v28, v0

    move/from16 v0, v37

    .line 364
    .local v0, "minValue$iv":F
    .local v28, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_e
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .line 365
    .local v29, "e$iv":Ljava/lang/Object;
    move-object/from16 v30, v29

    check-cast v30, Lkotlin/Pair;

    const/16 v31, 0x0

    .line 108
    .local v31, "$i$a$-minByOrNull-SoulGoldLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v30 .. v30}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v30

    check-cast v30, Ljava/lang/Number;

    invoke-virtual/range {v30 .. v30}, Ljava/lang/Number;->floatValue()F

    move-result v30

    .line 365
    .end local v31    # "$i$a$-minByOrNull-SoulGoldLiveObjectReader$read$2$candidate$5":I
    move/from16 v31, v30

    .line 366
    .local v31, "v$iv":F
    move-object/from16 v30, v1

    move/from16 v1, v31

    .end local v31    # "v$iv":F
    .local v1, "v$iv":F
    .local v30, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v31

    if-lez v31, :cond_1d

    .line 367
    move-object/from16 v27, v29

    .line 368
    move v0, v1

    .line 370
    .end local v1    # "v$iv":F
    .end local v29    # "e$iv":Ljava/lang/Object;
    :cond_1d
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_24

    .line 371
    nop

    .line 108
    .end local v0    # "minValue$iv":F
    .end local v5    # "$i$f$minByOrNull":I
    .end local v26    # "iterator$iv":Ljava/util/Iterator;
    .end local v27    # "minElem$iv":Ljava/lang/Object;
    .end local v28    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_f
    check-cast v27, Lkotlin/Pair;

    .line 109
    if-eqz v27, :cond_1e

    .line 103
    nop

    .line 109
    invoke-virtual/range {v27 .. v27}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;

    goto :goto_10

    :cond_1e
    const/4 v0, 0x0

    .line 103
    :goto_10
    nop

    .line 110
    .local v0, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    if-eqz v0, :cond_1f

    move-object v1, v3

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 111
    :cond_1f
    if-eqz v0, :cond_20

    move-object v1, v0

    .line 372
    .local v1, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    const/4 v5, 0x0

    .local v5, "$i$a$-let-SoulGoldLiveObjectReader$read$2$bitmap$1":I
    const/16 v26, 0x0

    .line 111
    .local v26, "$i$f$read$lambda$20$stub_for_inlining$19":I
    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v1

    .end local v1    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v5    # "$i$a$-let-SoulGoldLiveObjectReader$read$2$bitmap$1":I
    .end local v26    # "$i$f$read$lambda$20$stub_for_inlining$19":I
    if-nez v1, :cond_22

    :cond_20
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    move-result-object v1

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_11

    :cond_21
    const/4 v1, 0x0

    .line 112
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    :cond_22
    :goto_11
    if-eqz v1, :cond_23

    .line 113
    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v26

    move-object/from16 v27, v0

    .end local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .local v27, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v29, v2

    .end local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .local v29, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    .line 114
    move-object/from16 v31, v3

    .end local v3    # "matchedSlots":Ljava/util/Set;
    .local v31, "matchedSlots":Ljava/util/Set;
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v3

    .line 115
    move/from16 v32, v4

    .end local v4    # "expectedX":F
    .local v32, "expectedX":F
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v4

    .line 116
    move/from16 v33, v8

    .end local v8    # "expectedY":F
    .local v33, "expectedY":F
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    move-object/from16 v34, v9

    .end local v9    # "eventBytes":[B
    .local v34, "eventBytes":[B
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v9

    move-object/from16 v35, v10

    .end local v10    # "events":Ljava/util/List;
    .local v35, "events":Ljava/util/List;
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    move-object/from16 v36, v11

    .end local v11    # "spriteBytes":[B
    .local v36, "spriteBytes":[B
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v11

    invoke-direct {v8, v9, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 113
    invoke-direct {v2, v3, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;-><init>(IILcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;)V

    invoke-interface {v5, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    .line 112
    .end local v27    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v31    # "matchedSlots":Ljava/util/Set;
    .end local v32    # "expectedX":F
    .end local v33    # "expectedY":F
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .end local v36    # "spriteBytes":[B
    .restart local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v3    # "matchedSlots":Ljava/util/Set;
    .restart local v4    # "expectedX":F
    .restart local v8    # "expectedY":F
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    .restart local v11    # "spriteBytes":[B
    :cond_23
    move-object/from16 v27, v0

    move-object/from16 v29, v2

    move-object/from16 v31, v3

    move/from16 v32, v4

    move/from16 v33, v8

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    .line 119
    .end local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v3    # "matchedSlots":Ljava/util/Set;
    .end local v4    # "expectedX":F
    .end local v8    # "expectedY":F
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .end local v11    # "spriteBytes":[B
    .restart local v27    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v31    # "matchedSlots":Ljava/util/Set;
    .restart local v32    # "expectedX":F
    .restart local v33    # "expectedY":F
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    .restart local v36    # "spriteBytes":[B
    :goto_12
    goto :goto_13

    .line 370
    .end local v1    # "bitmap":Landroid/graphics/Bitmap;
    .end local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v31    # "matchedSlots":Ljava/util/Set;
    .end local v32    # "expectedX":F
    .end local v33    # "expectedY":F
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .end local v36    # "spriteBytes":[B
    .local v0, "minValue$iv":F
    .restart local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v3    # "matchedSlots":Ljava/util/Set;
    .restart local v4    # "expectedX":F
    .local v5, "$i$f$minByOrNull":I
    .restart local v8    # "expectedY":F
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    .restart local v11    # "spriteBytes":[B
    .local v26, "iterator$iv":Ljava/util/Iterator;
    .local v27, "minElem$iv":Ljava/lang/Object;
    .restart local v28    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :cond_24
    move-object/from16 v29, v2

    move-object/from16 v31, v3

    move/from16 v32, v4

    move/from16 v33, v8

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    .end local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v3    # "matchedSlots":Ljava/util/Set;
    .end local v4    # "expectedX":F
    .end local v8    # "expectedY":F
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .end local v11    # "spriteBytes":[B
    .restart local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v31    # "matchedSlots":Ljava/util/Set;
    .restart local v32    # "expectedX":F
    .restart local v33    # "expectedY":F
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    .restart local v36    # "spriteBytes":[B
    move-object/from16 v1, v30

    goto/16 :goto_e

    .line 100
    .end local v5    # "$i$f$minByOrNull":I
    .end local v16    # "oamObjects":Ljava/util/List;
    .end local v26    # "iterator$iv":Ljava/util/Iterator;
    .end local v27    # "minElem$iv":Ljava/lang/Object;
    .end local v28    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    .end local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v30    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v31    # "matchedSlots":Ljava/util/Set;
    .end local v32    # "expectedX":F
    .end local v33    # "expectedY":F
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .end local v36    # "spriteBytes":[B
    .local v0, "oamObjects":Ljava/util/List;
    .local v1, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v3    # "matchedSlots":Ljava/util/Set;
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    .restart local v11    # "spriteBytes":[B
    :cond_25
    move-object/from16 v16, v0

    move-object/from16 v30, v1

    move-object/from16 v29, v2

    move-object/from16 v31, v3

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    .line 357
    .end local v0    # "oamObjects":Ljava/util/List;
    .end local v1    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v3    # "matchedSlots":Ljava/util/Set;
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .end local v11    # "spriteBytes":[B
    .end local v19    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ActiveObjectEvent;
    .end local v20    # "$i$a$-forEach-SoulGoldLiveObjectReader$read$2":I
    .restart local v16    # "oamObjects":Ljava/util/List;
    .restart local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v31    # "matchedSlots":Ljava/util/Set;
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    .restart local v36    # "spriteBytes":[B
    :goto_13
    move-object/from16 v8, p2

    move-object/from16 v0, v16

    move-object/from16 v1, v21

    move-object/from16 v4, v22

    move/from16 v5, v24

    move-object/from16 v2, v29

    move-object/from16 v3, v31

    move-object/from16 v9, v34

    move-object/from16 v10, v35

    move-object/from16 v11, v36

    .end local v18    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_d

    .line 373
    .end local v16    # "oamObjects":Ljava/util/List;
    .end local v21    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v22    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$forEach":I
    .end local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v31    # "matchedSlots":Ljava/util/Set;
    .end local v34    # "eventBytes":[B
    .end local v35    # "events":Ljava/util/List;
    .end local v36    # "spriteBytes":[B
    .restart local v0    # "oamObjects":Ljava/util/List;
    .local v1, "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v3    # "matchedSlots":Ljava/util/Set;
    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v5, "$i$f$forEach":I
    .restart local v9    # "eventBytes":[B
    .restart local v10    # "events":Ljava/util/List;
    .restart local v11    # "spriteBytes":[B
    :cond_26
    move-object/from16 v16, v0

    move-object/from16 v21, v1

    move-object/from16 v29, v2

    move-object/from16 v31, v3

    move-object/from16 v22, v4

    move/from16 v24, v5

    move-object/from16 v34, v9

    move-object/from16 v35, v10

    move-object/from16 v36, v11

    .line 120
    .end local v0    # "oamObjects":Ljava/util/List;
    .end local v1    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v2    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .end local v3    # "matchedSlots":Ljava/util/Set;
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .end local v9    # "eventBytes":[B
    .end local v10    # "events":Ljava/util/List;
    .end local v11    # "spriteBytes":[B
    .restart local v16    # "oamObjects":Ljava/util/List;
    .restart local v21    # "playerSoftware":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v29    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$ObjectAttributes;
    .restart local v31    # "matchedSlots":Ljava/util/Set;
    .restart local v34    # "eventBytes":[B
    .restart local v35    # "events":Ljava/util/List;
    .restart local v36    # "spriteBytes":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 374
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

    .line 375
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_27

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 376
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;

    .local v9, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    const/4 v10, 0x0

    .local v10, "$i$f$read$stub_for_inlining$21":I
    const/4 v11, 0x0

    .line 120
    .local v11, "$i$a$-map-SoulGoldLiveObjectReader$read$3":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    move-result-object v9

    .line 376
    .end local v9    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader$CachedLiveSprite;
    .end local v10    # "$i$f$read$stub_for_inlining$21":I
    .end local v11    # "$i$a$-map-SoulGoldLiveObjectReader$read$3":I
    invoke-interface {v2, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 377
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    :cond_27
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 374
    nop

    .line 120
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    invoke-direct {v0, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;-><init>(Ljava/util/List;Ljava/util/Set;)V

    return-object v0
.end method
