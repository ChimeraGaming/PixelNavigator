.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;
.super Ljava/lang/Object;
.source "MinishCapMapDecoder.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMinishCapMapDecoder.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MinishCapMapDecoder.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,792:1\n1368#2:793\n1454#2,5:794\n1557#2:799\n1628#2,3:800\n1611#2,9:803\n1863#2:812\n1864#2:814\n1620#2:815\n1557#2:816\n1628#2,2:817\n1630#2:820\n1755#2,3:821\n1755#2,3:824\n1755#2,3:827\n827#2:833\n855#2,2:834\n1755#2,3:836\n1863#2,2:842\n1863#2,2:846\n774#2:848\n865#2,2:849\n1053#2:851\n1863#2,2:852\n1368#2:854\n1454#2,5:855\n1557#2:860\n1628#2,3:861\n1279#2,2:864\n1293#2,4:866\n1863#2,2:870\n1279#2,2:872\n1293#2,2:874\n295#2,2:876\n1296#2:878\n1#3:813\n1#3:819\n12761#4,3:830\n12761#4,3:839\n13430#4,2:844\n*S KotlinDebug\n*F\n+ 1 MinishCapMapDecoder.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder\n*L\n124#1:793\n124#1:794,5\n133#1:799\n133#1:800,3\n138#1:803,9\n138#1:812\n138#1:814\n138#1:815\n140#1:816\n140#1:817,2\n140#1:820\n159#1:821,3\n162#1:824,3\n166#1:827,3\n276#1:833\n276#1:834,2\n276#1:836,3\n387#1:842,2\n579#1:846,2\n652#1:848\n652#1:849,2\n652#1:851\n654#1:852,2\n664#1:854\n664#1:855,5\n674#1:860\n674#1:861,3\n675#1:864,2\n675#1:866,4\n676#1:870,2\n682#1:872,2\n682#1:874,2\n686#1:876,2\n682#1:878\n138#1:813\n181#1:830,3\n293#1:839,3\n538#1:844,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000|\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0012\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0010$\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\r\u0018\u0000 N2\u00020\u0001:\u0007HIJKLMNB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0008\u001a\u00020\tJ\u0017\u0010\r\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0002\u00a2\u0006\u0002\u0010\nJ\u0012\u0010\u000e\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\u0008\u001a\u00020\tH\u0002J7\u0010\u000f\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u0007H\u0002\u00a2\u0006\u0002\u0010\u0015J@\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u00072\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u00112\u0006\u0010\u001c\u001a\u00020\u0011H\u0002J\u0010\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u0007H\u0002J\u0018\u0010 \u001a\u00020\u001e2\u0006\u0010!\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0002J\u0018\u0010#\u001a\u00020\u001e2\u0006\u0010!\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0002JN\u0010$\u001a\u0004\u0018\u00010%2\u0006\u0010&\u001a\u00020\'2\u0006\u0010(\u001a\u00020\u001e2\u0006\u0010)\u001a\u00020\u00112\u0006\u0010*\u001a\u00020\u00112\u0012\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070,2\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u0007H\u0002JG\u0010-\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010.\u001a\u00020\u00112\u0006\u0010(\u001a\u00020\u00112\u0006\u0010/\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u0007H\u0002\u00a2\u0006\u0002\u00100J\u001a\u00101\u001a\u00020\u001e2\u0008\u00102\u001a\u0004\u0018\u00010\u00112\u0006\u0010\u0008\u001a\u00020\tH\u0002J\u0010\u00103\u001a\u00020\u001e2\u0006\u0010\u0008\u001a\u00020\tH\u0002J\u0010\u00104\u001a\u00020\u001e2\u0006\u0010\u001c\u001a\u00020\u0011H\u0002J\u0010\u00105\u001a\u00020\u001e2\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J$\u00106\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070,2\u0006\u00102\u001a\u00020\u00112\u0006\u00107\u001a\u00020\u0007H\u0002J&\u00108\u001a\u0004\u0018\u0001092\u0006\u0010:\u001a\u00020%2\u0012\u0010;\u001a\u000e\u0012\u0004\u0012\u00020<\u0012\u0004\u0012\u00020\u00110,H\u0002J8\u0010=\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u0014\u001a\u00020\u00072\u0006\u0010>\u001a\u00020?2\u0006\u0010\u001c\u001a\u00020\u0011H\u0002J$\u0010@\u001a\u0010\u0012\u0004\u0012\u00020<\u0012\u0004\u0012\u00020\u0011\u0018\u00010,2\u000c\u0010A\u001a\u0008\u0012\u0004\u0012\u00020<0BH\u0002J\u0014\u0010C\u001a\u00020\u0007*\u00020\u00112\u0006\u0010D\u001a\u00020\u0007H\u0002J\u0014\u0010E\u001a\u00020\'*\u00020\u00112\u0006\u0010D\u001a\u00020\u0007H\u0002J\u001c\u0010F\u001a\u00020\u0017*\u00020\u00112\u0006\u0010D\u001a\u00020\u00072\u0006\u0010G\u001a\u00020\u0007H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006O"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "fingerprint",
        "",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Ljava/lang/Integer;",
        "decode",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;",
        "fingerprintDirectSpecial",
        "decodeDirectSpecial",
        "directFingerprint",
        "settings",
        "",
        "direct",
        "tileWidth",
        "tileHeight",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[BII)Ljava/lang/Integer;",
        "drawDirectSpecial",
        "",
        "pixels",
        "",
        "pixelWidth",
        "graphics",
        "palette",
        "isDirectSpecialControl",
        "",
        "control",
        "graphicsCoherent",
        "first",
        "second",
        "paletteCoherent",
        "createLayerSeed",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;",
        "base",
        "",
        "top",
        "block",
        "originalMap",
        "specialTiles",
        "",
        "contentFingerprint",
        "bottom",
        "specialCountBytes",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[B[B[BII)Ljava/lang/Integer;",
        "roomMatchesState",
        "bytes",
        "roomStillPublishable",
        "isPlausiblePalette",
        "isPlausibleImage",
        "decodeSpecialTiles",
        "count",
        "prepareLayer",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;",
        "seed",
        "memory",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
        "drawLayer",
        "layer",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;",
        "readBatched",
        "ranges",
        "",
        "u16",
        "offset",
        "u32",
        "putU16",
        "value",
        "DecodedMap",
        "LayerSeed",
        "LayerTiles",
        "PreparedLayer",
        "ReadRange",
        "ReadChunk",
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
.field public static final BGCNT_256_COLOR:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHAR_BLOCK_SIZE:J = 0x4000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CONTROL_SIZE:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$Companion;

.field public static final DIRECT_MAP_STRIDE:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DIRECT_MAX_TILES:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final DIRECT_SPECIAL_AREAS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final DIRECT_TILE_PIXELS:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EWRAM_END:J = 0x3007fffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EWRAM_START:J = 0x3000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FADE_CONTROL:J = 0x3000fd0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FNV_OFFSET_BASIS:I = -0x7ee3623b
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FNV_PRIME:I = 0x1000193
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GAME_TASK_MAIN:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final G_MAIN:J = 0x3001000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final G_MAIN_SIZE:I = 0xe
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final IMAGE_SAMPLE_COUNT:I = 0x1000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final LAYER_BOTTOM:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final LAYER_TOP:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_BOTTOM:J = 0x2025eb0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_BOTTOM_SPECIAL:J = 0x2019ee0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_HEADER_SIZE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_ORIGINAL_OFFSET:J = 0x3004L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_SIZE:I = 0x2000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_STRIDE:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_TOP:J = 0x200b650L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_ANIMATED_PALETTE_COLORS:I = 0x18
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_BATCH_CHUNK:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_DOMINANT_COLOR_PERCENT:I = 0x62
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_GRAPHICS_DIFFERENCE_DIVISOR:I = 0x32
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_SPECIAL_TILES:I = 0x100
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final METATILE_OFFSET:J = 0x7004L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final METATILE_SIZE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_GRAPHICS_DIFFERENCES:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_PLAUSIBLE_COLORS:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE_RAM:J = 0x5000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PALETTE_SIZE:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_CONTROLS:J = 0x3000bf0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_CONTROLS_SIZE:I = 0x22
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_VARS:J = 0x2034350L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final SAFE_GAME_SUBSTATES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SPECIAL_TILES:J = 0x200b240L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPECIAL_TILE_BASE:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPECIAL_TILE_COUNT_OFFSET:J = 0xeL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPECIAL_TILE_ENTRY_SIZE:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SPECIAL_TILE_TABLE_SIZE:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TASK_GAME:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILESET_SIZE:I = 0x800
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILE_BYTES:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILE_BYTES_8BPP:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VRAM:J = 0x6000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$Companion;

    .line 788
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Integer;

    const/16 v2, 0x20

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v2, 0x2d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->DIRECT_SPECIAL_AREAS:Ljava/util/Set;

    .line 789
    new-array v1, v0, [Ljava/lang/Integer;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v3

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v4

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->SAFE_GAME_SUBSTATES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method public static final synthetic access$getDIRECT_SPECIAL_AREAS$cp()Ljava/util/Set;
    .locals 1

    .line 8
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->DIRECT_SPECIAL_AREAS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getSAFE_GAME_SUBSTATES$cp()Ljava/util/Set;
    .locals 1

    .line 8
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->SAFE_GAME_SUBSTATES:Ljava/util/Set;

    return-object v0
.end method

.method private final contentFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[B[B[BII)Ljava/lang/Integer;
    .locals 25
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "bottom"    # [B
    .param p3, "top"    # [B
    .param p4, "specialCountBytes"    # [B
    .param p5, "specialTiles"    # [B
    .param p6, "tileWidth"    # I
    .param p7, "tileHeight"    # I

    .line 457
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    array-length v6, v1

    const/4 v7, 0x0

    const/4 v8, 0x4

    if-lt v6, v8, :cond_10

    array-length v6, v2

    if-ge v6, v8, :cond_0

    move-object/from16 v9, p4

    move-object v0, v7

    goto/16 :goto_b

    .line 458
    :cond_0
    const/4 v6, 0x0

    invoke-direct {v0, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v9

    const-wide/32 v11, 0x3000000

    cmp-long v13, v11, v9

    const-wide/32 v14, 0x3008000

    const/16 v16, 0x1

    if-gtz v13, :cond_1

    cmp-long v9, v9, v14

    if-gez v9, :cond_1

    move/from16 v9, v16

    goto :goto_0

    :cond_1
    move v9, v6

    :goto_0
    if-nez v9, :cond_2

    return-object v7

    .line 459
    :cond_2
    move-object/from16 v9, p4

    invoke-direct {v0, v9, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v10

    .line 460
    .local v10, "specialCount":I
    if-ltz v10, :cond_3

    const/16 v13, 0x101

    if-ge v10, v13, :cond_3

    move/from16 v13, v16

    goto :goto_1

    :cond_3
    move v13, v6

    :goto_1
    if-eqz v13, :cond_f

    .line 461
    array-length v13, v3

    mul-int/lit8 v14, v10, 0x4

    if-ge v13, v14, :cond_4

    goto/16 :goto_a

    .line 463
    :cond_4
    new-instance v13, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v13}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .local v13, "hash":Lkotlin/jvm/internal/Ref$IntRef;
    const v14, -0x7ee3623b

    iput v14, v13, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 467
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v14

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 468
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v14

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 469
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v14

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 470
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v14

    ushr-int/lit8 v14, v14, 0x8

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 471
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v14

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 472
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v14

    ushr-int/lit8 v14, v14, 0x8

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 473
    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 474
    invoke-static {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 475
    move v14, v6

    :goto_2
    if-ge v14, v8, :cond_5

    move v15, v14

    .line 819
    .local v15, "it":I
    const/16 v19, 0x0

    .line 475
    .local v19, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$1":I
    aget-byte v11, v1, v15

    invoke-static {v13, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v15    # "it":I
    .end local v19    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$1":I
    add-int/lit8 v14, v14, 0x1

    const-wide/32 v11, 0x3000000

    goto :goto_2

    .line 476
    :cond_5
    move v11, v6

    :goto_3
    if-ge v11, v5, :cond_8

    move v12, v11

    .local v12, "y":I
    const/4 v14, 0x0

    .line 477
    .local v14, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$2":I
    mul-int/lit8 v15, v12, 0x40

    mul-int/lit8 v15, v15, 0x2

    add-int/2addr v15, v8

    .line 478
    .local v15, "row":I
    mul-int/lit8 v19, v4, 0x2

    add-int v8, v15, v19

    array-length v6, v1

    if-le v8, v6, :cond_6

    return-object v7

    .line 479
    :cond_6
    mul-int/lit8 v6, v4, 0x2

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v6, :cond_7

    move/from16 v22, v8

    .line 819
    .local v22, "x":I
    const/16 v23, 0x0

    .line 479
    .local v23, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$2$1":I
    add-int v24, v15, v22

    aget-byte v7, v1, v24

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v22    # "x":I
    .end local v23    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$2$1":I
    add-int/lit8 v8, v8, 0x1

    const/4 v7, 0x0

    goto :goto_4

    .line 480
    :cond_7
    nop

    .line 476
    .end local v12    # "y":I
    .end local v14    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$2":I
    .end local v15    # "row":I
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x4

    goto :goto_3

    .line 482
    :cond_8
    const/4 v6, 0x0

    invoke-direct {v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v7

    .line 483
    .local v7, "topSettings":J
    move v11, v6

    :goto_5
    const/4 v12, 0x4

    if-ge v11, v12, :cond_9

    move v12, v11

    .line 819
    .local v12, "it":I
    const/4 v14, 0x0

    .line 483
    .local v14, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$3":I
    aget-byte v15, v2, v12

    invoke-static {v13, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v12    # "it":I
    .end local v14    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$3":I
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    .line 484
    :cond_9
    const-wide/32 v11, 0x3000000

    cmp-long v11, v11, v7

    if-gtz v11, :cond_a

    const-wide/32 v11, 0x3008000

    cmp-long v11, v7, v11

    if-gez v11, :cond_a

    goto :goto_6

    :cond_a
    move/from16 v16, v6

    :goto_6
    if-eqz v16, :cond_d

    .line 485
    move v11, v6

    :goto_7
    if-ge v11, v5, :cond_d

    move v12, v11

    .local v12, "y":I
    const/4 v14, 0x0

    .line 486
    .local v14, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$4":I
    mul-int/lit8 v15, v12, 0x40

    mul-int/lit8 v15, v15, 0x2

    const/16 v16, 0x4

    add-int/lit8 v15, v15, 0x4

    .line 487
    .restart local v15    # "row":I
    mul-int/lit8 v17, v4, 0x2

    add-int v6, v15, v17

    array-length v0, v2

    if-le v6, v0, :cond_b

    const/4 v0, 0x0

    return-object v0

    .line 488
    :cond_b
    mul-int/lit8 v0, v4, 0x2

    const/4 v6, 0x0

    :goto_8
    if-ge v6, v0, :cond_c

    move/from16 v17, v6

    .line 819
    .local v17, "x":I
    const/16 v18, 0x0

    .line 488
    .local v18, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$4$1":I
    add-int v20, v15, v17

    move/from16 v21, v0

    aget-byte v0, v2, v20

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v17    # "x":I
    .end local v18    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$4$1":I
    add-int/lit8 v6, v6, 0x1

    move/from16 v0, v21

    goto :goto_8

    .line 489
    :cond_c
    nop

    .line 485
    .end local v12    # "y":I
    .end local v14    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$4":I
    .end local v15    # "row":I
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x0

    move-object/from16 v0, p0

    goto :goto_7

    .line 491
    :cond_d
    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 492
    ushr-int/lit8 v0, v10, 0x8

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 493
    mul-int/lit8 v0, v10, 0x4

    const/4 v6, 0x0

    :goto_9
    if-ge v6, v0, :cond_e

    move v11, v6

    .line 819
    .local v11, "it":I
    const/4 v12, 0x0

    .line 493
    .local v12, "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$5":I
    aget-byte v14, v3, v11

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v11    # "it":I
    .end local v12    # "$i$a$-repeat-MinishCapMapDecoder$contentFingerprint$5":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 494
    :cond_e
    iget v0, v13, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 461
    .end local v7    # "topSettings":J
    .end local v13    # "hash":Lkotlin/jvm/internal/Ref$IntRef;
    :cond_f
    :goto_a
    const/4 v0, 0x0

    return-object v0

    .line 457
    .end local v10    # "specialCount":I
    :cond_10
    move-object/from16 v9, p4

    move-object v0, v7

    :goto_b
    return-object v0
.end method

.method private static final contentFingerprint$add$24(Lkotlin/jvm/internal/Ref$IntRef;I)V
    .locals 2
    .param p0, "hash"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p1, "value"    # I

    .line 465
    iget v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    and-int/lit16 v1, p1, 0xff

    xor-int/2addr v0, v1

    const v1, 0x1000193

    mul-int/2addr v0, v1

    iput v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 466
    return-void
.end method

.method private final createLayerSeed(JZ[B[BLjava/util/Map;II)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .locals 19
    .param p1, "base"    # J
    .param p3, "top"    # Z
    .param p4, "block"    # [B
    .param p5, "originalMap"    # [B
    .param p6, "specialTiles"    # Ljava/util/Map;
    .param p7, "tileWidth"    # I
    .param p8, "tileHeight"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ[B[B",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;II)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;"
        }
    .end annotation

    .line 414
    move-object/from16 v0, p0

    move-object/from16 v9, p4

    const/4 v1, 0x0

    invoke-direct {v0, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v10

    .line 415
    .local v10, "settingsPointer":J
    const-wide/32 v2, 0x3000000

    cmp-long v2, v2, v10

    if-gtz v2, :cond_0

    const-wide/32 v4, 0x3008000

    cmp-long v2, v10, v4

    if-gez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const/4 v4, 0x0

    if-nez v2, :cond_1

    return-object v4

    .line 416
    :cond_1
    const/4 v2, 0x4

    const/16 v5, 0x2004

    invoke-static {v9, v2, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v12

    .line 417
    .local v12, "map":[B
    if-eqz p3, :cond_2

    const/4 v2, 0x2

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    :goto_1
    move v13, v2

    .line 418
    .local v13, "layerIndex":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move-object v14, v2

    .line 419
    .local v14, "used":Ljava/util/HashSet;
    const/4 v2, 0x0

    .local v2, "y":I
    :goto_2
    move/from16 v15, p8

    if-ge v2, v15, :cond_9

    const/4 v5, 0x0

    .local v5, "x":I
    :goto_3
    move/from16 v8, p7

    if-ge v5, v8, :cond_8

    .line 420
    mul-int/lit8 v6, v2, 0x40

    add-int/2addr v6, v5

    .line 421
    .local v6, "tilePosition":I
    mul-int/lit8 v7, v6, 0x2

    .line 422
    .local v7, "offset":I
    invoke-direct {v0, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    .line 428
    .local v1, "liveId":I
    const/16 v3, 0x4000

    if-ge v1, v3, :cond_3

    .line 429
    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v17, v1

    goto :goto_4

    .line 431
    :cond_3
    shl-int/lit8 v3, v13, 0xc

    or-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v4, p6

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move/from16 v17, v3

    move-object/from16 v3, p5

    goto :goto_4

    :cond_4
    move-object/from16 v3, p5

    invoke-direct {v0, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v17

    .line 428
    :goto_4
    move/from16 v18, v17

    .line 433
    .local v18, "id":I
    move/from16 v17, v1

    move/from16 v1, v18

    .end local v18    # "id":I
    .local v1, "id":I
    .local v17, "liveId":I
    invoke-direct {v0, v12, v7, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->putU16([BII)V

    .line 434
    if-ltz v1, :cond_5

    const/16 v0, 0x800

    if-ge v1, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_5

    :cond_5
    const/4 v0, 0x0

    :goto_5
    if-nez v0, :cond_7

    .line 440
    if-nez p3, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    const/4 v0, 0x0

    goto :goto_6

    :cond_7
    const/4 v0, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 442
    move/from16 v18, v1

    .end local v1    # "id":I
    .restart local v18    # "id":I
    move-object v1, v14

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 419
    .end local v6    # "tilePosition":I
    .end local v7    # "offset":I
    .end local v17    # "liveId":I
    .end local v18    # "id":I
    :goto_6
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    goto :goto_3

    :cond_8
    move-object/from16 v3, p5

    move-object/from16 v4, p6

    .end local v5    # "x":I
    add-int/lit8 v2, v2, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object/from16 v0, p0

    goto :goto_2

    :cond_9
    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move/from16 v8, p7

    .line 445
    .end local v2    # "y":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-object/from16 v16, v14

    check-cast v16, Ljava/util/Set;

    move-object v1, v0

    move-wide/from16 v2, p1

    move/from16 v4, p3

    move-wide v5, v10

    move-object v7, v12

    move-object/from16 v8, v16

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;-><init>(JZJ[BLjava/util/Set;)V

    return-object v0
.end method

.method private final decodeDirectSpecial(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .locals 45
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 231
    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    div-int/lit8 v10, v0, 0x8

    .line 232
    .local v10, "tileWidth":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    div-int/lit8 v11, v0, 0x8

    .line 233
    .local v11, "tileHeight":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    rem-int/lit8 v0, v0, 0x8

    const/4 v12, 0x0

    if-nez v0, :cond_2f

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    rem-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_2f

    .line 234
    const/16 v0, 0x41

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-gt v13, v10, :cond_0

    if-ge v10, v0, :cond_0

    move v1, v13

    goto :goto_0

    :cond_0
    move v1, v14

    :goto_0
    if-eqz v1, :cond_2e

    if-gt v13, v11, :cond_1

    if-ge v11, v0, :cond_1

    move v0, v13

    goto :goto_1

    :cond_1
    move v0, v14

    :goto_1
    if-nez v0, :cond_2

    move-object v9, v8

    move-object v2, v12

    goto/16 :goto_10

    .line 236
    :cond_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x3000bf0

    const/16 v3, 0x22

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v15, v0

    .line 237
    .local v15, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x2025eb0

    const/4 v7, 0x4

    invoke-direct {v0, v1, v2, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v6, v0

    .line 238
    .local v6, "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v5, 0x2

    new-array v0, v5, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    aput-object v15, v0, v14

    aput-object v6, v0, v13

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_3

    return-object v12

    :cond_3
    move-object v4, v0

    .line 239
    .local v4, "header":Ljava/util/Map;
    invoke-interface {v4, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v8, v0, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v0

    if-nez v0, :cond_4

    return-object v12

    .line 240
    :cond_4
    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_2d

    invoke-direct {v8, v0, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v0

    move-wide v2, v0

    .line 241
    .local v2, "settingsPointer":J
    const-wide/32 v0, 0x3000000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_5

    const-wide/32 v0, 0x3008000

    cmp-long v0, v2, v0

    if-gez v0, :cond_5

    move v0, v13

    goto :goto_2

    :cond_5
    move v0, v14

    :goto_2
    if-nez v0, :cond_6

    return-object v12

    .line 243
    :cond_6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v7, 0x5000000

    const/16 v1, 0x200

    invoke-direct {v0, v7, v8, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v8, v0

    .line 244
    .local v8, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-direct {v0, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v7, v0

    .line 245
    .local v7, "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .line 246
    nop

    .line 247
    add-int/lit8 v1, v11, -0x1

    mul-int/lit16 v1, v1, 0x80

    mul-int/2addr v1, v5

    mul-int/lit8 v17, v10, 0x2

    add-int v1, v1, v17

    .line 245
    move-object/from16 v17, v6

    .end local v6    # "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v17, "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const-wide/32 v5, 0x2019ee0

    invoke-direct {v0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v6, v0

    .line 249
    .local v6, "directRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    aput-object v15, v0, v14

    aput-object v17, v0, v13

    const/4 v5, 0x2

    aput-object v8, v0, v5

    const/16 v18, 0x3

    aput-object v7, v0, v18

    const/16 v16, 0x4

    aput-object v6, v0, v16

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 250
    .local v1, "stableRanges":Ljava/util/List;
    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v19

    if-nez v19, :cond_7

    return-object v12

    :cond_7
    move-object/from16 v20, v19

    .line 251
    .local v20, "initial":Ljava/util/Map;
    move-object/from16 v13, v20

    .end local v20    # "initial":Ljava/util/Map;
    .local v13, "initial":Ljava/util/Map;
    invoke-interface {v13, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v5, v20

    check-cast v5, [B

    invoke-direct {v0, v5, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v5

    if-nez v5, :cond_8

    return-object v12

    .line 252
    :cond_8
    move-object/from16 v5, v17

    .end local v17    # "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v5, "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-interface {v13, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v12, v17

    check-cast v12, [B

    if-eqz v12, :cond_9

    invoke-direct {v0, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v22

    cmp-long v12, v22, v2

    if-nez v12, :cond_9

    const/4 v12, 0x1

    goto :goto_3

    :cond_9
    move v12, v14

    :goto_3
    if-nez v12, :cond_a

    const/4 v12, 0x0

    return-object v12

    .line 253
    :cond_a
    const/4 v12, 0x0

    invoke-interface {v13, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, [B

    if-nez v17, :cond_b

    return-object v12

    :cond_b
    move-object/from16 v22, v17

    .line 254
    .local v22, "palette":[B
    move-object/from16 v14, v22

    .end local v22    # "palette":[B
    .local v14, "palette":[B
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->isPlausiblePalette([B)Z

    move-result v20

    if-nez v20, :cond_c

    return-object v12

    .line 255
    :cond_c
    invoke-interface {v13, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    check-cast v20, [B

    if-nez v20, :cond_d

    return-object v12

    :cond_d
    move-object/from16 v22, v20

    .line 256
    .local v22, "settings":[B
    move-object/from16 v17, v7

    move-object/from16 v12, v22

    const/4 v7, 0x0

    move-object/from16 v22, v14

    .end local v7    # "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v14    # "palette":[B
    .local v12, "settings":[B
    .local v17, "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v22, "palette":[B
    invoke-direct {v0, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v14

    .line 257
    .local v14, "control":I
    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->isDirectSpecialControl(I)Z

    move-result v23

    if-nez v23, :cond_e

    const/16 v20, 0x0

    return-object v20

    .line 258
    :cond_e
    const/16 v20, 0x0

    invoke-interface {v13, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, [B

    if-nez v23, :cond_f

    return-object v20

    :cond_f
    move-object/from16 v24, v23

    .line 259
    .local v24, "direct":[B
    move-object v7, v0

    move-object/from16 v0, p0

    move-object/from16 v25, v6

    move-object v6, v1

    .end local v1    # "stableRanges":Ljava/util/List;
    .local v6, "stableRanges":Ljava/util/List;
    .local v25, "directRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v1, p1

    move-wide/from16 v26, v2

    .end local v2    # "settingsPointer":J
    .local v26, "settingsPointer":J
    move-object v2, v12

    move-object/from16 v3, v24

    move-object/from16 v28, v4

    .end local v4    # "header":Ljava/util/Map;
    .local v28, "header":Ljava/util/Map;
    move v4, v10

    move-object/from16 v21, v5

    const/16 v29, 0x2

    .end local v5    # "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v21, "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[BII)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v5, v0

    .line 261
    .local v5, "fingerprint":I
    const/4 v0, 0x0

    .line 262
    .local v0, "maxTile":I
    move/from16 v30, v0

    const/4 v0, 0x0

    .end local v0    # "maxTile":I
    .local v30, "maxTile":I
    :goto_4
    if-ge v0, v11, :cond_11

    move v1, v0

    .local v1, "y":I
    const/4 v2, 0x0

    .line 263
    .local v2, "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1":I
    move/from16 v3, v30

    const/4 v4, 0x0

    .end local v30    # "maxTile":I
    .local v3, "maxTile":I
    :goto_5
    if-ge v4, v10, :cond_10

    move/from16 v30, v4

    .local v30, "x":I
    const/16 v31, 0x0

    .line 264
    .local v31, "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1$1":I
    move/from16 v32, v2

    .end local v2    # "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1":I
    .local v32, "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1":I
    mul-int/lit16 v2, v1, 0x80

    add-int v2, v2, v30

    mul-int/lit8 v2, v2, 0x2

    move-object/from16 v33, v12

    move-object/from16 v12, v24

    .end local v24    # "direct":[B
    .local v12, "direct":[B
    .local v33, "settings":[B
    invoke-direct {v7, v12, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0x3ff

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 265
    nop

    .line 263
    .end local v30    # "x":I
    .end local v31    # "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1$1":I
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v32

    move-object/from16 v12, v33

    goto :goto_5

    .line 266
    .end local v32    # "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1":I
    .end local v33    # "settings":[B
    .restart local v2    # "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1":I
    .local v12, "settings":[B
    .restart local v24    # "direct":[B
    :cond_10
    move/from16 v32, v2

    move-object/from16 v33, v12

    move-object/from16 v12, v24

    .line 262
    .end local v1    # "y":I
    .end local v2    # "$i$a$-repeat-MinishCapMapDecoder$decodeDirectSpecial$1":I
    .end local v24    # "direct":[B
    .local v12, "direct":[B
    .restart local v33    # "settings":[B
    add-int/lit8 v0, v0, 0x1

    move/from16 v30, v3

    move-object/from16 v12, v33

    goto :goto_4

    .line 267
    .end local v3    # "maxTile":I
    .end local v33    # "settings":[B
    .local v12, "settings":[B
    .restart local v24    # "direct":[B
    .local v30, "maxTile":I
    :cond_11
    move-object/from16 v33, v12

    move-object/from16 v12, v24

    .end local v24    # "direct":[B
    .local v12, "direct":[B
    .restart local v33    # "settings":[B
    ushr-int/lit8 v0, v14, 0x2

    and-int/lit8 v0, v0, 0x3

    int-to-long v0, v0

    const-wide/16 v2, 0x4000

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x6000000

    add-long v3, v0, v2

    .line 268
    .local v3, "charBase":J
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    add-int/lit8 v1, v30, 0x1

    mul-int/lit8 v1, v1, 0x40

    invoke-direct {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v2, v0

    .line 269
    .local v2, "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2b

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_12

    move-object/from16 v29, v2

    move-wide/from16 v31, v3

    move-object/from16 v37, v6

    move-object v9, v7

    move-object/from16 v35, v8

    const/4 v2, 0x0

    move v8, v5

    goto/16 :goto_f

    :cond_12
    move-object v1, v0

    .line 273
    .local v1, "graphics":[B
    invoke-direct {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_13

    const/16 v18, 0x0

    return-object v18

    :cond_13
    const/16 v18, 0x0

    .line 274
    .local v0, "stable":Ljava/util/Map;
    invoke-interface {v0, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    move-wide/from16 v31, v3

    .end local v3    # "charBase":J
    .local v31, "charBase":J
    move-object/from16 v3, v20

    check-cast v3, [B

    invoke-direct {v7, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v3

    if-nez v3, :cond_14

    return-object v18

    .line 275
    :cond_14
    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-nez v3, :cond_15

    return-object v18

    :cond_15
    move-object/from16 v4, v22

    .end local v22    # "palette":[B
    .local v4, "palette":[B
    invoke-direct {v7, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->paletteCoherent([B[B)Z

    move-result v3

    if-nez v3, :cond_16

    return-object v18

    .line 276
    :cond_16
    move-object v3, v6

    check-cast v3, Ljava/lang/Iterable;

    move-object/from16 v22, v4

    const/4 v4, 0x1

    .end local v4    # "palette":[B
    .restart local v22    # "palette":[B
    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 833
    .local v4, "$i$f$filterNot":I
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    move/from16 v24, v4

    .end local v4    # "$i$f$filterNot":I
    .local v24, "$i$f$filterNot":I
    move-object/from16 v4, v18

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v18, v3

    .local v18, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 834
    .local v29, "$i$f$filterNotTo":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v34

    :goto_6
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v35

    if-eqz v35, :cond_18

    move-object/from16 v35, v3

    .end local v3    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v35, "$this$filterNot$iv":Ljava/lang/Iterable;
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move/from16 v36, v5

    .end local v5    # "fingerprint":I
    .local v3, "element$iv$iv":Ljava/lang/Object;
    .local v36, "fingerprint":I
    move-object v5, v3

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v37, 0x0

    .line 276
    .local v37, "$i$a$-filterNot-MinishCapMapDecoder$decodeDirectSpecial$2":I
    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 834
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v37    # "$i$a$-filterNot-MinishCapMapDecoder$decodeDirectSpecial$2":I
    if-nez v5, :cond_17

    invoke-interface {v4, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_17
    move-object/from16 v3, v35

    move/from16 v5, v36

    goto :goto_6

    .line 835
    .end local v35    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v36    # "fingerprint":I
    .local v3, "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v5, "fingerprint":I
    :cond_18
    move-object/from16 v35, v3

    move/from16 v36, v5

    .end local v3    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "fingerprint":I
    .end local v18    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$filterNotTo":I
    .restart local v35    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v36    # "fingerprint":I
    move-object v3, v4

    check-cast v3, Ljava/util/List;

    .line 833
    nop

    .line 276
    .end local v24    # "$i$f$filterNot":I
    .end local v35    # "$this$filterNot$iv":Ljava/lang/Iterable;
    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 836
    .local v4, "$i$f$any":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_19

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_19

    move-object/from16 v35, v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto :goto_9

    .line 837
    :cond_19
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_1e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v24, v3

    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .local v18, "element$iv":Ljava/lang/Object;
    .local v24, "$this$any$iv":Ljava/lang/Iterable;
    move-object/from16 v3, v18

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v3, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v29, 0x0

    .line 277
    .local v29, "$i$a$-any-MinishCapMapDecoder$decodeDirectSpecial$3":I
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v34

    move-object/from16 v35, v0

    .end local v0    # "stable":Ljava/util/Map;
    .local v35, "stable":Ljava/util/Map;
    move-object/from16 v0, v34

    check-cast v0, [B

    if-eqz v0, :cond_1b

    invoke-interface {v13, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v34

    move-object/from16 v37, v3

    .end local v3    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v37, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v3, v34

    check-cast v3, [B

    if-nez v3, :cond_1a

    const/4 v0, 0x0

    return-object v0

    :cond_1a
    invoke-static {v0, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1c

    move v0, v3

    goto :goto_8

    .end local v37    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v3    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_1b
    move-object/from16 v37, v3

    const/4 v3, 0x1

    .end local v3    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v37    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_1c
    const/4 v0, 0x0

    .line 837
    .end local v29    # "$i$a$-any-MinishCapMapDecoder$decodeDirectSpecial$3":I
    .end local v37    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :goto_8
    if-nez v0, :cond_1d

    move v4, v3

    goto :goto_9

    :cond_1d
    move-object/from16 v3, v24

    move-object/from16 v0, v35

    goto :goto_7

    .line 838
    .end local v18    # "element$iv":Ljava/lang/Object;
    .end local v24    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v35    # "stable":Ljava/util/Map;
    .restart local v0    # "stable":Ljava/util/Map;
    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    :cond_1e
    move-object/from16 v35, v0

    move-object/from16 v24, v3

    const/4 v3, 0x1

    .end local v0    # "stable":Ljava/util/Map;
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v24    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v35    # "stable":Ljava/util/Map;
    const/4 v4, 0x0

    .line 276
    .end local v4    # "$i$f$any":I
    .end local v24    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_9
    if-eqz v4, :cond_1f

    .line 278
    const/4 v0, 0x0

    return-object v0

    .line 279
    :cond_1f
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_20

    move-object/from16 v24, v1

    move-object/from16 v29, v2

    move-object/from16 v37, v6

    move-object v9, v7

    move-object/from16 v19, v35

    const/4 v2, 0x0

    move-object/from16 v35, v8

    move/from16 v8, v36

    goto/16 :goto_e

    :cond_20
    move-object v5, v0

    .line 280
    .local v5, "stableGraphics":[B
    invoke-direct {v7, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->graphicsCoherent([B[B)Z

    move-result v0

    if-nez v0, :cond_21

    const/4 v0, 0x0

    return-object v0

    .line 281
    :cond_21
    const/4 v0, 0x0

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v4

    if-nez v4, :cond_22

    return-object v0

    .line 283
    :cond_22
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v4

    mul-int/2addr v0, v4

    new-array v4, v0, [I

    .line 284
    .local v4, "pixels":[I
    nop

    .line 285
    nop

    .line 286
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v18

    .line 287
    nop

    .line 288
    nop

    .line 289
    nop

    .line 290
    nop

    .line 291
    nop

    .line 284
    move-object/from16 v19, v35

    .end local v35    # "stable":Ljava/util/Map;
    .local v19, "stable":Ljava/util/Map;
    move-object/from16 v0, p0

    move-object/from16 v24, v1

    .end local v1    # "graphics":[B
    .local v24, "graphics":[B
    move-object v1, v4

    move-object/from16 v29, v2

    .end local v2    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v29, "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move/from16 v2, v18

    move/from16 v18, v3

    move v3, v10

    move-object/from16 v34, v4

    .end local v4    # "pixels":[I
    .local v34, "pixels":[I
    move v4, v11

    move-object/from16 v35, v8

    move/from16 v8, v36

    move-object/from16 v36, v5

    .end local v5    # "stableGraphics":[B
    .local v8, "fingerprint":I
    .local v35, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v36, "stableGraphics":[B
    move-object v5, v12

    move-object/from16 v37, v6

    .end local v6    # "stableRanges":Ljava/util/List;
    .local v37, "stableRanges":Ljava/util/List;
    move-object/from16 v6, v24

    move-object v9, v7

    move/from16 v23, v16

    const/16 v16, 0x0

    move-object/from16 v7, v22

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->drawDirectSpecial([IIII[B[B[B)V

    .line 293
    move-object/from16 v0, v34

    .local v0, "$this$count$iv":[I
    const/4 v1, 0x0

    .line 839
    .local v1, "$i$f$count":I
    const/4 v2, 0x0

    .line 840
    .local v2, "count$iv":I
    array-length v3, v0

    move/from16 v7, v16

    :goto_a
    if-ge v7, v3, :cond_26

    aget v4, v0, v7

    .local v4, "element$iv":I
    move v5, v4

    .local v5, "color":I
    const/4 v6, 0x0

    .line 294
    .local v6, "$i$a$-count-MinishCapMapDecoder$decodeDirectSpecial$substantialPixels$1":I
    move-object/from16 v38, v0

    .end local v0    # "$this$count$iv":[I
    .local v38, "$this$count$iv":[I
    shr-int/lit8 v0, v5, 0x10

    and-int/lit16 v0, v0, 0xff

    move/from16 v39, v1

    .end local v1    # "$i$f$count":I
    .local v39, "$i$f$count":I
    const/16 v1, 0x20

    if-gt v0, v1, :cond_24

    shr-int/lit8 v0, v5, 0x8

    and-int/lit16 v0, v0, 0xff

    if-gt v0, v1, :cond_24

    and-int/lit16 v0, v5, 0xff

    const/16 v1, 0x28

    if-le v0, v1, :cond_23

    goto :goto_b

    :cond_23
    move/from16 v0, v16

    goto :goto_c

    :cond_24
    :goto_b
    move/from16 v0, v18

    .line 840
    .end local v5    # "color":I
    .end local v6    # "$i$a$-count-MinishCapMapDecoder$decodeDirectSpecial$substantialPixels$1":I
    :goto_c
    if-eqz v0, :cond_25

    add-int/lit8 v2, v2, 0x1

    .end local v4    # "element$iv":I
    :cond_25
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v38

    move/from16 v1, v39

    goto :goto_a

    .line 841
    .end local v38    # "$this$count$iv":[I
    .end local v39    # "$i$f$count":I
    .restart local v0    # "$this$count$iv":[I
    .restart local v1    # "$i$f$count":I
    :cond_26
    move-object/from16 v38, v0

    move/from16 v39, v1

    .line 293
    .end local v0    # "$this$count$iv":[I
    .end local v1    # "$i$f$count":I
    .end local v2    # "count$iv":I
    move v0, v2

    .line 296
    .local v0, "substantialPixels":I
    move-object/from16 v1, v34

    .end local v34    # "pixels":[I
    .local v1, "pixels":[I
    array-length v2, v1

    div-int/lit8 v2, v2, 0x4

    if-lt v0, v2, :cond_29

    invoke-direct {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->isPlausibleImage([I)Z

    move-result v2

    if-nez v2, :cond_27

    goto :goto_d

    .line 297
    :cond_27
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v2

    if-nez v2, :cond_28

    const/4 v2, 0x0

    return-object v2

    .line 299
    :cond_28
    nop

    .line 300
    nop

    .line 301
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v38

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v39

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    invoke-static/range {v31 .. v32}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v43

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v44

    filled-new-array/range {v38 .. v44}, [Ljava/lang/Object;

    move-result-object v2

    .line 300
    const/4 v3, 0x7

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, "area=%02X room=%02X layer=bottom-direct size=%dx%d control=%04X charBase=%08X maxSubtile=%d"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "format(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 298
    const-string v3, "MinishMap"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;

    .line 305
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v4, "createBitmap(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 306
    nop

    .line 304
    invoke-direct {v2, v3, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;-><init>(Landroid/graphics/Bitmap;I)V

    return-object v2

    .line 296
    :cond_29
    :goto_d
    const/4 v2, 0x0

    return-object v2

    .line 279
    .end local v0    # "substantialPixels":I
    .end local v19    # "stable":Ljava/util/Map;
    .end local v24    # "graphics":[B
    .end local v29    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v37    # "stableRanges":Ljava/util/List;
    .local v1, "graphics":[B
    .local v2, "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v6, "stableRanges":Ljava/util/List;
    .local v8, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v35, "stable":Ljava/util/Map;
    .local v36, "fingerprint":I
    :cond_2a
    move-object/from16 v24, v1

    move-object/from16 v29, v2

    move-object/from16 v37, v6

    move-object v9, v7

    move-object/from16 v19, v35

    const/4 v2, 0x0

    move-object/from16 v35, v8

    move/from16 v8, v36

    .end local v1    # "graphics":[B
    .end local v2    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v6    # "stableRanges":Ljava/util/List;
    .end local v36    # "fingerprint":I
    .local v8, "fingerprint":I
    .restart local v19    # "stable":Ljava/util/Map;
    .restart local v24    # "graphics":[B
    .restart local v29    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v35, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v37    # "stableRanges":Ljava/util/List;
    :goto_e
    return-object v2

    .line 269
    .end local v19    # "stable":Ljava/util/Map;
    .end local v24    # "graphics":[B
    .end local v29    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v31    # "charBase":J
    .end local v35    # "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v37    # "stableRanges":Ljava/util/List;
    .restart local v2    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v3, "charBase":J
    .local v5, "fingerprint":I
    .restart local v6    # "stableRanges":Ljava/util/List;
    .local v8, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_2b
    move-object/from16 v29, v2

    move-wide/from16 v31, v3

    move-object/from16 v37, v6

    move-object v9, v7

    move-object/from16 v35, v8

    const/4 v2, 0x0

    move v8, v5

    .end local v2    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v3    # "charBase":J
    .end local v5    # "fingerprint":I
    .end local v6    # "stableRanges":Ljava/util/List;
    .local v8, "fingerprint":I
    .restart local v29    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v31    # "charBase":J
    .restart local v35    # "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v37    # "stableRanges":Ljava/util/List;
    :goto_f
    return-object v2

    .line 259
    .end local v29    # "graphicsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v30    # "maxTile":I
    .end local v31    # "charBase":J
    .end local v33    # "settings":[B
    .end local v35    # "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v37    # "stableRanges":Ljava/util/List;
    .restart local v6    # "stableRanges":Ljava/util/List;
    .local v8, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v12, "settings":[B
    .local v24, "direct":[B
    :cond_2c
    const/4 v2, 0x0

    return-object v2

    .line 240
    .end local v8    # "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v12    # "settings":[B
    .end local v13    # "initial":Ljava/util/Map;
    .end local v14    # "control":I
    .end local v17    # "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v21    # "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v22    # "palette":[B
    .end local v24    # "direct":[B
    .end local v25    # "directRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v26    # "settingsPointer":J
    .end local v28    # "header":Ljava/util/Map;
    .local v4, "header":Ljava/util/Map;
    .local v6, "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_2d
    move-object v2, v12

    return-object v2

    .line 234
    .end local v4    # "header":Ljava/util/Map;
    .end local v6    # "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v15    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_2e
    move-object v9, v8

    move-object v2, v12

    goto :goto_10

    .line 233
    :cond_2f
    move-object v9, v8

    move-object v2, v12

    .line 234
    :goto_10
    return-object v2
.end method

.method private final decodeSpecialTiles([BI)Ljava/util/Map;
    .locals 11
    .param p1, "bytes"    # [B
    .param p2, "count"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 562
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v0

    move-object v1, v0

    .local v1, "$this$decodeSpecialTiles_u24lambda_u2434":Ljava/util/Map;
    const/4 v2, 0x0

    .line 563
    .local v2, "$i$a$-buildMap-MinishCapMapDecoder$decodeSpecialTiles$1":I
    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_1

    move v4, v3

    .local v4, "index":I
    const/4 v5, 0x0

    .line 564
    .local v5, "$i$a$-repeat-MinishCapMapDecoder$decodeSpecialTiles$1$1":I
    mul-int/lit8 v6, v4, 0x4

    .line 565
    .local v6, "offset":I
    invoke-direct {p0, p1, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v7

    .line 566
    .local v7, "tilePositionAndLayer":I
    add-int/lit8 v8, v6, 0x2

    invoke-direct {p0, p1, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v8

    .line 567
    .local v8, "tileIndex":I
    const/16 v9, 0x800

    if-ge v8, v9, :cond_0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v1, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    :cond_0
    nop

    .line 563
    .end local v4    # "index":I
    .end local v5    # "$i$a$-repeat-MinishCapMapDecoder$decodeSpecialTiles$1$1":I
    .end local v6    # "offset":I
    .end local v7    # "tilePositionAndLayer":I
    .end local v8    # "tileIndex":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 569
    :cond_1
    nop

    .line 562
    .end local v1    # "$this$decodeSpecialTiles_u24lambda_u2434":Ljava/util/Map;
    .end local v2    # "$i$a$-buildMap-MinishCapMapDecoder$decodeSpecialTiles$1":I
    invoke-static {v0}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 569
    return-object v0
.end method

.method private final directFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[BII)Ljava/lang/Integer;
    .locals 17
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "settings"    # [B
    .param p3, "direct"    # [B
    .param p4, "tileWidth"    # I
    .param p5, "tileHeight"    # I

    .line 317
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    add-int/lit8 v4, v3, -0x1

    mul-int/lit16 v4, v4, 0x80

    const/4 v5, 0x2

    mul-int/2addr v4, v5

    mul-int/lit8 v6, v2, 0x2

    add-int/2addr v4, v6

    .line 318
    .local v4, "required":I
    array-length v6, v0

    if-lt v6, v5, :cond_4

    array-length v6, v1

    if-ge v6, v4, :cond_0

    goto/16 :goto_3

    .line 319
    :cond_0
    new-instance v6, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .local v6, "hash":Lkotlin/jvm/internal/Ref$IntRef;
    const v7, -0x7ee3623b

    iput v7, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 323
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 324
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 325
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 326
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v7

    ushr-int/lit8 v7, v7, 0x8

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 327
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v7

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 328
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v7

    ushr-int/lit8 v7, v7, 0x8

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 329
    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 330
    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .line 331
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v5, :cond_1

    move v9, v8

    .line 819
    .local v9, "it":I
    const/4 v10, 0x0

    .line 331
    .local v10, "$i$a$-repeat-MinishCapMapDecoder$directFingerprint$1":I
    aget-byte v11, v0, v9

    invoke-static {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v9    # "it":I
    .end local v10    # "$i$a$-repeat-MinishCapMapDecoder$directFingerprint$1":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 332
    :cond_1
    move v8, v7

    :goto_1
    if-ge v8, v3, :cond_3

    move v9, v8

    .local v9, "y":I
    const/4 v10, 0x0

    .line 333
    .local v10, "$i$a$-repeat-MinishCapMapDecoder$directFingerprint$2":I
    mul-int/lit16 v11, v9, 0x80

    mul-int/2addr v11, v5

    .line 334
    .local v11, "row":I
    mul-int/lit8 v12, v2, 0x2

    move v13, v7

    :goto_2
    if-ge v13, v12, :cond_2

    move v14, v13

    .line 819
    .local v14, "x":I
    const/4 v15, 0x0

    .line 334
    .local v15, "$i$a$-repeat-MinishCapMapDecoder$directFingerprint$2$1":I
    add-int v16, v11, v14

    aget-byte v5, v1, v16

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V

    .end local v14    # "x":I
    .end local v15    # "$i$a$-repeat-MinishCapMapDecoder$directFingerprint$2$1":I
    add-int/lit8 v13, v13, 0x1

    const/4 v5, 0x2

    goto :goto_2

    .line 335
    :cond_2
    nop

    .line 332
    .end local v9    # "y":I
    .end local v10    # "$i$a$-repeat-MinishCapMapDecoder$directFingerprint$2":I
    .end local v11    # "row":I
    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x2

    goto :goto_1

    .line 336
    :cond_3
    iget v5, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    return-object v5

    .line 318
    .end local v6    # "hash":Lkotlin/jvm/internal/Ref$IntRef;
    :cond_4
    :goto_3
    const/4 v5, 0x0

    return-object v5
.end method

.method private static final directFingerprint$add(Lkotlin/jvm/internal/Ref$IntRef;I)V
    .locals 2
    .param p0, "hash"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p1, "value"    # I

    .line 321
    iget v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    and-int/lit16 v1, p1, 0xff

    xor-int/2addr v0, v1

    const v1, 0x1000193

    mul-int/2addr v0, v1

    iput v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 322
    return-void
.end method

.method private final drawDirectSpecial([IIII[B[B[B)V
    .locals 30
    .param p1, "pixels"    # [I
    .param p2, "pixelWidth"    # I
    .param p3, "tileWidth"    # I
    .param p4, "tileHeight"    # I
    .param p5, "direct"    # [B
    .param p6, "graphics"    # [B
    .param p7, "palette"    # [B

    .line 348
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    const/4 v3, 0x0

    :goto_0
    move/from16 v4, p4

    if-ge v3, v4, :cond_8

    move v5, v3

    .local v5, "ty":I
    const/4 v6, 0x0

    .line 349
    .local v6, "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1":I
    const/4 v7, 0x0

    :goto_1
    move/from16 v8, p3

    if-ge v7, v8, :cond_7

    move v9, v7

    .local v9, "tx":I
    const/4 v10, 0x0

    .line 350
    .local v10, "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1$1":I
    mul-int/lit16 v11, v5, 0x80

    add-int/2addr v11, v9

    mul-int/lit8 v11, v11, 0x2

    move-object/from16 v12, p5

    invoke-direct {v0, v12, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v11

    .line 351
    .local v11, "attr":I
    and-int/lit16 v13, v11, 0x3ff

    .line 352
    .local v13, "tileId":I
    and-int/lit16 v14, v11, 0x400

    const/4 v15, 0x1

    if-eqz v14, :cond_0

    move v14, v15

    goto :goto_2

    :cond_0
    const/4 v14, 0x0

    .line 353
    .local v14, "flipX":Z
    :goto_2
    and-int/lit16 v2, v11, 0x800

    if-eqz v2, :cond_1

    goto :goto_3

    :cond_1
    const/4 v15, 0x0

    :goto_3
    move v2, v15

    .line 354
    .local v2, "flipY":Z
    mul-int/lit8 v15, v13, 0x40

    .line 355
    .local v15, "tileOffset":I
    add-int/lit8 v4, v15, 0x40

    move/from16 v16, v6

    .end local v6    # "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1":I
    .local v16, "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1":I
    array-length v6, v1

    if-gt v4, v6, :cond_6

    .line 356
    const/4 v4, 0x0

    :goto_4
    const/16 v6, 0x8

    if-ge v4, v6, :cond_5

    move/from16 v17, v4

    .local v17, "py":I
    const/16 v18, 0x0

    .line 357
    .local v18, "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1$1$1":I
    const/4 v8, 0x0

    :goto_5
    if-ge v8, v6, :cond_4

    move/from16 v19, v8

    .local v19, "px":I
    const/16 v20, 0x0

    .line 358
    .local v20, "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1$1$1$1":I
    if-eqz v14, :cond_2

    rsub-int/lit8 v21, v19, 0x7

    goto :goto_6

    :cond_2
    move/from16 v21, v19

    .line 359
    .local v21, "sx":I
    :goto_6
    if-eqz v2, :cond_3

    rsub-int/lit8 v22, v17, 0x7

    goto :goto_7

    :cond_3
    move/from16 v22, v17

    .line 360
    .local v22, "sy":I
    :goto_7
    mul-int/lit8 v23, v22, 0x8

    add-int v23, v15, v23

    add-int v23, v23, v21

    aget-byte v6, v1, v23

    and-int/lit16 v6, v6, 0xff

    .line 361
    .local v6, "colorIndex":I
    mul-int/lit8 v1, v6, 0x2

    move/from16 v23, v2

    move-object/from16 v2, p7

    .end local v2    # "flipY":Z
    .local v23, "flipY":Z
    invoke-direct {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    .line 362
    .local v1, "color":I
    and-int/lit8 v0, v1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 363
    .local v0, "r":I
    ushr-int/lit8 v24, v1, 0x5

    and-int/lit8 v2, v24, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 364
    .local v2, "g":I
    ushr-int/lit8 v24, v1, 0xa

    move/from16 v25, v1

    .end local v1    # "color":I
    .local v25, "color":I
    and-int/lit8 v1, v24, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 365
    .local v1, "b":I
    mul-int/lit8 v24, v9, 0x8

    add-int v24, v24, v19

    .line 366
    .local v24, "dx":I
    mul-int/lit8 v26, v5, 0x8

    add-int v26, v26, v17

    .line 367
    .local v26, "dy":I
    mul-int v27, v26, p2

    add-int v27, v27, v24

    shl-int/lit8 v28, v0, 0x10

    const/high16 v29, -0x1000000

    or-int v28, v28, v29

    shl-int/lit8 v29, v2, 0x8

    or-int v28, v28, v29

    or-int v28, v28, v1

    aput v28, p1, v27

    .line 368
    nop

    .line 357
    .end local v0    # "r":I
    .end local v1    # "b":I
    .end local v2    # "g":I
    .end local v6    # "colorIndex":I
    .end local v19    # "px":I
    .end local v20    # "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1$1$1$1":I
    .end local v21    # "sx":I
    .end local v22    # "sy":I
    .end local v24    # "dx":I
    .end local v25    # "color":I
    .end local v26    # "dy":I
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move/from16 v2, v23

    const/16 v6, 0x8

    goto :goto_5

    .line 369
    .end local v23    # "flipY":Z
    .local v2, "flipY":Z
    :cond_4
    move/from16 v23, v2

    .line 356
    .end local v2    # "flipY":Z
    .end local v17    # "py":I
    .end local v18    # "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1$1$1":I
    .restart local v23    # "flipY":Z
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    move/from16 v8, p3

    move-object/from16 v1, p6

    goto :goto_4

    .line 370
    .end local v23    # "flipY":Z
    .restart local v2    # "flipY":Z
    :cond_5
    move/from16 v23, v2

    .end local v2    # "flipY":Z
    .restart local v23    # "flipY":Z
    goto :goto_8

    .line 355
    .end local v23    # "flipY":Z
    .restart local v2    # "flipY":Z
    :cond_6
    move/from16 v23, v2

    .line 349
    .end local v2    # "flipY":Z
    .end local v9    # "tx":I
    .end local v10    # "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1$1":I
    .end local v11    # "attr":I
    .end local v13    # "tileId":I
    .end local v14    # "flipX":Z
    .end local v15    # "tileOffset":I
    :goto_8
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    move/from16 v4, p4

    move-object/from16 v1, p6

    move/from16 v6, v16

    goto/16 :goto_1

    .line 371
    .end local v16    # "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1":I
    .local v6, "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1":I
    :cond_7
    move-object/from16 v12, p5

    move/from16 v16, v6

    .line 348
    .end local v5    # "ty":I
    .end local v6    # "$i$a$-repeat-MinishCapMapDecoder$drawDirectSpecial$1":I
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    goto/16 :goto_0

    .line 372
    :cond_8
    move-object/from16 v12, p5

    return-void
.end method

.method private final drawLayer([ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;IILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;[B)V
    .locals 31
    .param p1, "pixels"    # [I
    .param p2, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p3, "tileWidth"    # I
    .param p4, "tileHeight"    # I
    .param p5, "layer"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;
    .param p6, "palette"    # [B

    .line 600
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v1

    .line 601
    .local v1, "pixelWidth":I
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getSeed()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-result-object v2

    .line 602
    .local v2, "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 604
    :cond_0
    nop

    .line 605
    nop

    .line 606
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getTop()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "top"

    goto :goto_0

    :cond_1
    const-string v3, "bottom"

    :goto_0
    move-object v6, v3

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 607
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getSettingsPointer()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 606
    nop

    .line 607
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getControl()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 606
    nop

    .line 607
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getCharBase()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 606
    nop

    .line 607
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v12

    .line 606
    nop

    .line 607
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getMaxSubtile()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array/range {v4 .. v13}, [Ljava/lang/Object;

    move-result-object v3

    .line 606
    nop

    .line 605
    const/16 v4, 0xa

    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    const-string v4, "area=%02X room=%02X layer=%s size=%dx%d settings=%08X control=%04X charBase=%08X meta=%d maxSubtile=%d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "format(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 603
    const-string v4, "MinishMap"

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    const/4 v3, 0x0

    .local v3, "my":I
    :goto_1
    move/from16 v4, p4

    if-ge v3, v4, :cond_f

    const/4 v5, 0x0

    .local v5, "mx":I
    :goto_2
    move/from16 v6, p3

    if-ge v5, v6, :cond_e

    .line 612
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getMap()[B

    move-result-object v7

    mul-int/lit8 v8, v3, 0x40

    add-int/2addr v8, v5

    mul-int/lit8 v8, v8, 0x2

    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v7

    .line 615
    .local v7, "metaId":I
    const/16 v8, 0x800

    if-ge v7, v8, :cond_d

    mul-int/lit8 v8, v7, 0x8

    add-int/lit8 v8, v8, 0x7

    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getMeta()[B

    move-result-object v9

    array-length v9, v9

    if-lt v8, v9, :cond_2

    move-object/from16 v22, v2

    goto/16 :goto_d

    .line 616
    :cond_2
    const/4 v9, 0x0

    :goto_3
    const/4 v10, 0x4

    if-ge v9, v10, :cond_c

    move v10, v9

    .local v10, "quadrant":I
    const/4 v11, 0x0

    .line 617
    .local v11, "$i$a$-repeat-MinishCapMapDecoder$drawLayer$1":I
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getMeta()[B

    move-result-object v12

    mul-int/lit8 v13, v7, 0x8

    mul-int/lit8 v14, v10, 0x2

    add-int/2addr v13, v14

    invoke-direct {v0, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v12

    .line 618
    .local v12, "attr":I
    and-int/lit16 v13, v12, 0x3ff

    .line 619
    .local v13, "tileId":I
    and-int/lit16 v14, v12, 0x400

    const/4 v15, 0x1

    if-eqz v14, :cond_3

    move v14, v15

    goto :goto_4

    :cond_3
    const/4 v14, 0x0

    .line 620
    .local v14, "flipX":Z
    :goto_4
    and-int/lit16 v8, v12, 0x800

    if-eqz v8, :cond_4

    goto :goto_5

    :cond_4
    const/4 v15, 0x0

    :goto_5
    move v8, v15

    .line 621
    .local v8, "flipY":Z
    ushr-int/lit8 v15, v12, 0xc

    and-int/lit8 v15, v15, 0xf

    .line 622
    .local v15, "paletteBank":I
    and-int/lit8 v16, v10, 0x1

    .line 623
    .local v16, "qx":I
    ushr-int/lit8 v17, v10, 0x1

    .line 624
    .local v17, "qy":I
    const/16 v18, 0x0

    move/from16 v4, v18

    .local v4, "py":I
    :goto_6
    const/16 v6, 0x8

    if-ge v4, v6, :cond_b

    const/16 v18, 0x0

    move/from16 v19, v7

    move/from16 v7, v18

    .local v7, "px":I
    .local v19, "metaId":I
    :goto_7
    if-ge v7, v6, :cond_a

    .line 625
    if-eqz v14, :cond_5

    rsub-int/lit8 v18, v7, 0x7

    goto :goto_8

    :cond_5
    move/from16 v18, v7

    .line 626
    .local v18, "sx":I
    :goto_8
    if-eqz v8, :cond_6

    rsub-int/lit8 v20, v4, 0x7

    goto :goto_9

    :cond_6
    move/from16 v20, v4

    .line 627
    .local v20, "sy":I
    :goto_9
    invoke-virtual/range {p5 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;->getGraphics()[B

    move-result-object v21

    mul-int/lit8 v22, v13, 0x20

    mul-int/lit8 v23, v20, 0x4

    add-int v22, v22, v23

    div-int/lit8 v23, v18, 0x2

    add-int v22, v22, v23

    aget-byte v6, v21, v22

    and-int/lit16 v6, v6, 0xff

    .line 628
    .local v6, "packed":I
    and-int/lit8 v21, v18, 0x1

    if-nez v21, :cond_7

    and-int/lit8 v21, v6, 0xf

    goto :goto_a

    :cond_7
    ushr-int/lit8 v21, v6, 0x4

    :goto_a
    mul-int/lit8 v22, v15, 0x10

    add-int v21, v21, v22

    .line 631
    .local v21, "colorIndex":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getTop()Z

    move-result v22

    if-eqz v22, :cond_9

    and-int/lit8 v22, v21, 0xf

    if-eqz v22, :cond_8

    goto :goto_b

    :cond_8
    move-object/from16 v22, v2

    goto :goto_c

    .line 632
    :cond_9
    :goto_b
    move-object/from16 v22, v2

    .end local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .local v22, "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    mul-int/lit8 v2, v21, 0x2

    move/from16 v24, v6

    move-object/from16 v6, p6

    .end local v6    # "packed":I
    .local v24, "packed":I
    invoke-direct {v0, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v2

    .line 633
    .local v2, "color":I
    and-int/lit8 v0, v2, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 634
    .local v0, "r":I
    ushr-int/lit8 v25, v2, 0x5

    and-int/lit8 v6, v25, 0x1f

    mul-int/lit16 v6, v6, 0xff

    div-int/lit8 v6, v6, 0x1f

    .line 635
    .local v6, "g":I
    ushr-int/lit8 v25, v2, 0xa

    move/from16 v26, v2

    .end local v2    # "color":I
    .local v26, "color":I
    and-int/lit8 v2, v25, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 636
    .local v2, "b":I
    mul-int/lit8 v25, v5, 0x10

    mul-int/lit8 v27, v16, 0x8

    add-int v25, v25, v27

    add-int v25, v25, v7

    .line 637
    .local v25, "dx":I
    mul-int/lit8 v27, v3, 0x10

    mul-int/lit8 v28, v17, 0x8

    add-int v27, v27, v28

    add-int v27, v27, v4

    .line 638
    .local v27, "dy":I
    mul-int v28, v27, v1

    add-int v28, v28, v25

    const/high16 v29, -0x1000000

    shl-int/lit8 v30, v0, 0x10

    or-int v29, v30, v29

    shl-int/lit8 v30, v6, 0x8

    or-int v29, v29, v30

    or-int v29, v29, v2

    aput v29, p1, v28

    .line 624
    .end local v0    # "r":I
    .end local v2    # "b":I
    .end local v6    # "g":I
    .end local v18    # "sx":I
    .end local v20    # "sy":I
    .end local v21    # "colorIndex":I
    .end local v24    # "packed":I
    .end local v25    # "dx":I
    .end local v26    # "color":I
    .end local v27    # "dy":I
    :goto_c
    add-int/lit8 v7, v7, 0x1

    const/16 v6, 0x8

    move-object/from16 v0, p0

    move-object/from16 v2, v22

    goto/16 :goto_7

    .end local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .local v2, "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    :cond_a
    move-object/from16 v22, v2

    .end local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v7    # "px":I
    .restart local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    move/from16 v6, p3

    move/from16 v7, v19

    goto/16 :goto_6

    .end local v19    # "metaId":I
    .end local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .local v7, "metaId":I
    :cond_b
    move-object/from16 v22, v2

    move/from16 v19, v7

    .line 640
    .end local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v4    # "py":I
    .end local v7    # "metaId":I
    .restart local v19    # "metaId":I
    .restart local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    nop

    .line 616
    .end local v8    # "flipY":Z
    .end local v10    # "quadrant":I
    .end local v11    # "$i$a$-repeat-MinishCapMapDecoder$drawLayer$1":I
    .end local v12    # "attr":I
    .end local v13    # "tileId":I
    .end local v14    # "flipX":Z
    .end local v15    # "paletteBank":I
    .end local v16    # "qx":I
    .end local v17    # "qy":I
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, p0

    move/from16 v6, p3

    move/from16 v4, p4

    goto/16 :goto_3

    .end local v19    # "metaId":I
    .end local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v7    # "metaId":I
    :cond_c
    move-object/from16 v22, v2

    move/from16 v19, v7

    .end local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v7    # "metaId":I
    .restart local v19    # "metaId":I
    .restart local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    goto :goto_d

    .line 615
    .end local v19    # "metaId":I
    .end local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v7    # "metaId":I
    :cond_d
    move-object/from16 v22, v2

    move/from16 v19, v7

    .line 611
    .end local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v7    # "metaId":I
    .restart local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    :goto_d
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    move/from16 v4, p4

    move-object/from16 v2, v22

    goto/16 :goto_2

    .end local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    :cond_e
    move-object/from16 v22, v2

    .end local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v5    # "mx":I
    .restart local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_1

    .line 642
    .end local v3    # "my":I
    .end local v22    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .restart local v2    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    :cond_f
    return-void
.end method

.method private final fingerprintDirectSpecial(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Ljava/lang/Integer;
    .locals 19
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 202
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    div-int/lit8 v8, v0, 0x8

    .line 203
    .local v8, "tileWidth":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    div-int/lit8 v9, v0, 0x8

    .line 204
    .local v9, "tileHeight":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    rem-int/lit8 v0, v0, 0x8

    const/4 v10, 0x0

    if-nez v0, :cond_12

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    rem-int/lit8 v0, v0, 0x8

    if-nez v0, :cond_12

    .line 205
    const/16 v0, 0x41

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v1, v8, :cond_0

    if-ge v8, v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_11

    if-gt v1, v9, :cond_1

    if-ge v9, v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v2

    :goto_1
    if-nez v0, :cond_2

    move-object v1, v10

    goto/16 :goto_4

    .line 207
    :cond_2
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v3, 0x3000bf0

    const/16 v5, 0x22

    invoke-direct {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v11, v0

    .line 208
    .local v11, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v3, 0x2025eb0

    const/4 v5, 0x4

    invoke-direct {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v12, v0

    .line 209
    .local v12, "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v0, 0x2

    new-array v3, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    aput-object v11, v3, v2

    aput-object v12, v3, v1

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    if-nez v3, :cond_3

    return-object v10

    :cond_3
    move-object v13, v3

    .line 210
    .local v13, "header":Ljava/util/Map;
    invoke-interface {v13, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-direct {v6, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v3

    if-nez v3, :cond_4

    return-object v10

    .line 211
    :cond_4
    invoke-interface {v13, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-eqz v3, :cond_10

    invoke-direct {v6, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v3

    move-wide v14, v3

    .line 212
    .local v14, "settingsPointer":J
    const-wide/32 v3, 0x3000000

    cmp-long v3, v3, v14

    if-gtz v3, :cond_5

    const-wide/32 v3, 0x3008000

    cmp-long v3, v14, v3

    if-gez v3, :cond_5

    move v3, v1

    goto :goto_2

    :cond_5
    move v3, v2

    :goto_2
    if-nez v3, :cond_6

    return-object v10

    .line 214
    :cond_6
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-direct {v3, v14, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v4, v3

    .line 215
    .local v4, "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .line 216
    nop

    .line 217
    add-int/lit8 v10, v9, -0x1

    mul-int/lit16 v10, v10, 0x80

    mul-int/2addr v10, v0

    mul-int/lit8 v16, v8, 0x2

    add-int v10, v10, v16

    .line 215
    const-wide/32 v0, 0x2019ee0

    invoke-direct {v3, v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v10, v3

    .line 219
    .local v10, "directRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-array v0, v5, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    aput-object v11, v0, v2

    const/4 v1, 0x1

    aput-object v12, v0, v1

    const/4 v3, 0x2

    aput-object v4, v0, v3

    const/4 v3, 0x3

    aput-object v10, v0, v3

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_7

    const/4 v3, 0x0

    return-object v3

    :cond_7
    const/4 v3, 0x0

    move-object v5, v0

    .line 220
    .local v5, "memory":Ljava/util/Map;
    invoke-interface {v5, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v6, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v0

    if-nez v0, :cond_8

    return-object v3

    .line 221
    :cond_8
    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_9

    invoke-direct {v6, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u32([BI)J

    move-result-wide v16

    cmp-long v0, v16, v14

    if-nez v0, :cond_9

    goto :goto_3

    :cond_9
    move v1, v2

    :goto_3
    if-nez v1, :cond_a

    const/4 v0, 0x0

    return-object v0

    .line 222
    :cond_a
    const/4 v0, 0x0

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_b

    return-object v0

    .line 223
    .local v1, "settings":[B
    :cond_b
    invoke-direct {v6, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v2

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->isDirectSpecialControl(I)Z

    move-result v2

    if-nez v2, :cond_c

    return-object v0

    .line 224
    :cond_c
    invoke-interface {v5, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, [B

    if-nez v3, :cond_d

    return-object v0

    .line 225
    .local v3, "direct":[B
    :cond_d
    move-object/from16 v0, p0

    move-object/from16 v16, v1

    .end local v1    # "settings":[B
    .local v16, "settings":[B
    move-object/from16 v1, p1

    move-object/from16 v2, v16

    move-object/from16 v17, v4

    .end local v4    # "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v17, "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v4, v8

    move-object/from16 v18, v5

    .end local v5    # "memory":Ljava/util/Map;
    .local v18, "memory":Ljava/util/Map;
    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->directFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[BII)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 226
    .local v0, "result":I
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v1

    if-nez v1, :cond_e

    const/4 v1, 0x0

    return-object v1

    .line 227
    :cond_e
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    .line 225
    .end local v0    # "result":I
    :cond_f
    const/4 v1, 0x0

    return-object v1

    .line 211
    .end local v3    # "direct":[B
    .end local v10    # "directRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v14    # "settingsPointer":J
    .end local v16    # "settings":[B
    .end local v17    # "settingsRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v18    # "memory":Ljava/util/Map;
    :cond_10
    move-object v1, v10

    return-object v1

    .line 205
    .end local v11    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v12    # "headerRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v13    # "header":Ljava/util/Map;
    :cond_11
    move-object v1, v10

    goto :goto_4

    .line 204
    :cond_12
    move-object v1, v10

    .line 205
    :goto_4
    return-object v1
.end method

.method private final graphicsCoherent([B[B)Z
    .locals 11
    .param p1, "first"    # [B
    .param p2, "second"    # [B

    .line 383
    array-length v0, p1

    array-length v1, p2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 384
    :cond_0
    array-length v0, p1

    div-int/lit8 v0, v0, 0x32

    const/16 v1, 0x20

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 385
    array-length v1, p1

    div-int/lit8 v1, v1, 0x4

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v0

    .line 384
    nop

    .line 386
    .local v0, "allowedDifferences":I
    const/4 v1, 0x0

    .line 387
    .local v1, "differences":I
    invoke-static {p1}, Lkotlin/collections/ArraysKt;->getIndices([B)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 842
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v6, v5

    check-cast v6, Lkotlin/collections/IntIterator;

    invoke-virtual {v6}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v6

    .local v6, "element$iv":I
    move v7, v6

    .local v7, "index":I
    const/4 v8, 0x0

    .line 388
    .local v8, "$i$a$-forEach-MinishCapMapDecoder$graphicsCoherent$1":I
    aget-byte v9, p1, v7

    aget-byte v10, p2, v7

    if-eq v9, v10, :cond_1

    add-int/lit8 v1, v1, 0x1

    if-le v1, v0, :cond_1

    return v2

    .line 389
    :cond_1
    nop

    .line 842
    .end local v7    # "index":I
    .end local v8    # "$i$a$-forEach-MinishCapMapDecoder$graphicsCoherent$1":I
    nop

    .end local v6    # "element$iv":I
    goto :goto_0

    .line 843
    :cond_2
    nop

    .line 390
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    const/4 v2, 0x1

    return v2
.end method

.method private final isDirectSpecialControl(I)Z
    .locals 1
    .param p1, "control"    # I

    .line 374
    and-int/lit16 v0, p1, 0x80

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final isPlausibleImage([I)Z
    .locals 13
    .param p1, "pixels"    # [I

    .line 535
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    return v1

    .line 536
    :cond_1
    new-instance v0, Ljava/util/HashSet;

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Ljava/util/HashSet;-><init>(I)V

    .line 537
    .local v0, "colors":Ljava/util/HashSet;
    const/4 v3, 0x0

    .line 538
    .local v3, "transparent":I
    move-object v4, p1

    .local v4, "$this$forEach$iv":[I
    const/4 v5, 0x0

    .line 844
    .local v5, "$i$f$forEach":I
    array-length v6, v4

    move v7, v1

    :goto_1
    const/4 v8, 0x4

    if-ge v7, v6, :cond_4

    aget v9, v4, v7

    .local v9, "element$iv":I
    move v10, v9

    .local v10, "color":I
    const/4 v11, 0x0

    .line 539
    .local v11, "$i$a$-forEach-MinishCapMapDecoder$isPlausibleImage$1":I
    ushr-int/lit8 v12, v10, 0x18

    if-nez v12, :cond_2

    add-int/lit8 v3, v3, 0x1

    .line 540
    :cond_2
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v12

    if-ge v12, v8, :cond_3

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v12, v0

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 541
    :cond_3
    nop

    .line 844
    .end local v10    # "color":I
    .end local v11    # "$i$a$-forEach-MinishCapMapDecoder$isPlausibleImage$1":I
    nop

    .end local v9    # "element$iv":I
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 845
    :cond_4
    nop

    .line 542
    .end local v4    # "$this$forEach$iv":[I
    .end local v5    # "$i$f$forEach":I
    array-length v4, p1

    div-int/lit16 v4, v4, 0x1000

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 543
    .local v4, "sampleStep":I
    new-instance v5, Ljava/util/HashMap;

    const/16 v6, 0x20

    invoke-direct {v5, v6}, Ljava/util/HashMap;-><init>(I)V

    .line 544
    .local v5, "sampledColors":Ljava/util/HashMap;
    const/4 v6, 0x0

    .line 545
    .local v6, "samples":I
    const/4 v7, 0x0

    .line 546
    .local v7, "index":I
    :goto_2
    array-length v9, p1

    if-ge v7, v9, :cond_6

    .line 547
    aget v9, p1, v7

    .line 548
    .local v9, "color":I
    move-object v10, v5

    check-cast v10, Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    if-eqz v12, :cond_5

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_3

    :cond_5
    move v12, v1

    :goto_3
    add-int/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v10, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    add-int/lit8 v6, v6, 0x1

    .line 550
    add-int/2addr v7, v4

    .end local v9    # "color":I
    goto :goto_2

    .line 552
    :cond_6
    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v9

    const-string v10, "<get-values>(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Ljava/lang/Iterable;

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->maxOrNull(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_4

    :cond_7
    move v9, v6

    .line 558
    .local v9, "dominant":I
    :goto_4
    if-nez v3, :cond_8

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v10

    if-lt v10, v8, :cond_8

    .line 559
    mul-int/lit8 v8, v9, 0x64

    mul-int/lit8 v10, v6, 0x62

    if-ge v8, v10, :cond_8

    move v1, v2

    goto :goto_5

    :cond_8
    nop

    .line 558
    :goto_5
    return v1
.end method

.method private final isPlausiblePalette([B)Z
    .locals 5
    .param p1, "palette"    # [B

    .line 525
    array-length v0, p1

    const/16 v1, 0x200

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 526
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 527
    .local v0, "colors":Ljava/util/HashSet;
    const/4 v1, 0x0

    .local v1, "index":I
    :goto_0
    const/16 v3, 0x100

    if-ge v1, v3, :cond_2

    .line 528
    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    mul-int/lit8 v4, v1, 0x2

    invoke-direct {p0, p1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 529
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v3

    const/4 v4, 0x4

    if-lt v3, v4, :cond_1

    const/4 v2, 0x1

    return v2

    .line 527
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 531
    .end local v1    # "index":I
    :cond_2
    return v2
.end method

.method private final paletteCoherent([B[B)Z
    .locals 7
    .param p1, "first"    # [B
    .param p2, "second"    # [B

    .line 394
    array-length v0, p1

    array-length v1, p2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    array-length v0, p1

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_1

    .line 395
    :cond_0
    const/4 v0, 0x0

    .line 396
    .local v0, "changedColors":I
    array-length v3, p1

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    .local v4, "offset":I
    const/4 v5, 0x2

    invoke-static {v2, v3, v5}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v3

    if-gt v4, v3, :cond_3

    .line 397
    :goto_0
    aget-byte v5, p1, v4

    aget-byte v6, p2, v4

    if-ne v5, v6, :cond_1

    add-int/lit8 v5, v4, 0x1

    aget-byte v5, p1, v5

    add-int/lit8 v6, v4, 0x1

    aget-byte v6, p2, v6

    if-eq v5, v6, :cond_2

    .line 398
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 399
    const/16 v5, 0x18

    if-le v0, v5, :cond_2

    return v2

    .line 396
    :cond_2
    if-eq v4, v3, :cond_3

    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 402
    .end local v4    # "offset":I
    :cond_3
    return v1

    .line 394
    .end local v0    # "changedColors":I
    :cond_4
    :goto_1
    return v2
.end method

.method private final prepareLayer(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;
    .locals 19
    .param p1, "seed"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .param p2, "memory"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;",
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
            "[B>;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;"
        }
    .end annotation

    .line 572
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getSettingsPointer()J

    move-result-wide v3

    const/4 v5, 0x2

    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v2

    .line 573
    .local v2, "control":I
    ushr-int/lit8 v5, v2, 0x2

    and-int/lit8 v5, v5, 0x3

    int-to-long v5, v5

    const-wide/16 v7, 0x4000

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x6000000

    add-long v13, v5, v7

    .line 574
    .local v13, "charBase":J
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;

    new-array v10, v4, [B

    const/4 v11, -0x1

    const/4 v12, 0x0

    move-object v5, v3

    move-object/from16 v6, p1

    move v7, v2

    move-wide v8, v13

    invoke-direct/range {v5 .. v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;IJ[BILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;)V

    return-object v3

    .line 576
    :cond_0
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getBase()J

    move-result-wide v6

    const-wide/16 v8, 0x7004

    add-long/2addr v6, v8

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    mul-int/lit8 v8, v8, 0x8

    invoke-direct {v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v15, v5

    .line 577
    .local v15, "metaRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-nez v5, :cond_1

    return-object v3

    :cond_1
    move-object v3, v5

    .line 578
    .local v3, "meta":[B
    const/4 v5, 0x0

    .line 579
    .local v5, "maxSubtile":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 846
    .local v7, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move/from16 v16, v5

    .end local v5    # "maxSubtile":I
    .local v16, "maxSubtile":I
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .local v9, "id":I
    const/4 v10, 0x0

    .line 580
    .local v10, "$i$a$-forEach-MinishCapMapDecoder$prepareLayer$1":I
    move v12, v4

    move/from16 v11, v16

    .end local v16    # "maxSubtile":I
    .local v11, "maxSubtile":I
    :goto_1
    const/4 v4, 0x4

    if-ge v12, v4, :cond_2

    move v4, v12

    .line 819
    .local v4, "it":I
    const/16 v16, 0x0

    .line 580
    .local v16, "$i$a$-repeat-MinishCapMapDecoder$prepareLayer$1$1":I
    mul-int/lit8 v17, v9, 0x8

    mul-int/lit8 v18, v4, 0x2

    add-int v1, v17, v18

    invoke-direct {v0, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    and-int/lit16 v1, v1, 0x3ff

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v11

    .end local v4    # "it":I
    .end local v16    # "$i$a$-repeat-MinishCapMapDecoder$prepareLayer$1$1":I
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p2

    const/4 v4, 0x0

    goto :goto_1

    .line 581
    :cond_2
    nop

    .line 846
    .end local v9    # "id":I
    .end local v10    # "$i$a$-forEach-MinishCapMapDecoder$prepareLayer$1":I
    move-object/from16 v1, p2

    move/from16 v16, v11

    const/4 v4, 0x0

    .end local v5    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 847
    .end local v11    # "maxSubtile":I
    .local v16, "maxSubtile":I
    :cond_3
    nop

    .line 582
    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;

    .line 583
    nop

    .line 584
    nop

    .line 585
    nop

    .line 586
    nop

    .line 587
    nop

    .line 588
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    add-int/lit8 v4, v16, 0x1

    mul-int/lit8 v4, v4, 0x20

    invoke-direct {v12, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    .line 582
    move-object v5, v1

    move-object/from16 v6, p1

    move v7, v2

    move-wide v8, v13

    move-object v10, v3

    move/from16 v11, v16

    invoke-direct/range {v5 .. v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;IJ[BILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;)V

    return-object v1

    .line 572
    .end local v2    # "control":I
    .end local v3    # "meta":[B
    .end local v13    # "charBase":J
    .end local v15    # "metaRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v16    # "maxSubtile":I
    :cond_4
    return-object v3
.end method

.method private final putU16([BII)V
    .locals 2
    .param p1, "$this$putU16"    # [B
    .param p2, "offset"    # I
    .param p3, "value"    # I

    .line 735
    int-to-byte v0, p3

    aput-byte v0, p1, p2

    .line 736
    add-int/lit8 v0, p2, 0x1

    ushr-int/lit8 v1, p3, 0x8

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    .line 737
    return-void
.end method

.method private final readBatched(Ljava/util/List;)Ljava/util/Map;
    .locals 29
    .param p1, "ranges"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
            ">;)",
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;",
            "[B>;"
        }
    .end annotation

    .line 650
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 651
    :cond_0
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 652
    .local v0, "requested":Ljava/util/List;
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 848
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 849
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v7

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v11, 0x0

    .line 652
    .local v11, "$i$a$-filter-MinishCapMapDecoder$readBatched$nonEmpty$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getSize()I

    move-result v12

    if-lez v12, :cond_2

    const/4 v8, 0x1

    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    .line 849
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v11    # "$i$a$-filter-MinishCapMapDecoder$readBatched$nonEmpty$1":I
    :goto_1
    if-eqz v8, :cond_1

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 850
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 848
    nop

    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 652
    move-object v1, v3

    .local v1, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 851
    .local v2, "$i$f$sortedBy":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$readBatched$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$readBatched$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 652
    .end local v1    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$sortedBy":I
    nop

    .line 653
    .local v1, "nonEmpty":Ljava/util/List;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 654
    .local v2, "merged":Ljava/util/ArrayList;
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 852
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v7, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v10, 0x0

    .line 655
    .local v10, "$i$a$-forEach-MinishCapMapDecoder$readBatched$1":I
    move-object v11, v2

    check-cast v11, Ljava/util/List;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .line 656
    .local v11, "previous":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    if-eqz v11, :cond_4

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v12

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getEndExclusive()J

    move-result-wide v14

    cmp-long v12, v12, v14

    if-gtz v12, :cond_4

    .line 657
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getEndExclusive()J

    move-result-wide v12

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getEndExclusive()J

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 658
    .local v12, "mergedEnd":J
    move-object v14, v2

    check-cast v14, Ljava/util/List;

    invoke-static {v14}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v14

    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v8

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v17

    move-object/from16 v19, v3

    move/from16 v20, v4

    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    .local v19, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v20, "$i$f$forEach":I
    sub-long v3, v12, v17

    long-to-int v3, v3

    invoke-direct {v15, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    invoke-virtual {v2, v14, v15}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 656
    .end local v12    # "mergedEnd":J
    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$forEach":I
    .restart local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$forEach":I
    :cond_4
    move-object/from16 v19, v3

    move/from16 v20, v4

    .line 660
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    .restart local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v20    # "$i$f$forEach":I
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 662
    :goto_3
    nop

    .line 852
    .end local v7    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v10    # "$i$a$-forEach-MinishCapMapDecoder$readBatched$1":I
    .end local v11    # "previous":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v3, v19

    move/from16 v4, v20

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 853
    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$forEach":I
    .restart local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$forEach":I
    :cond_5
    move-object/from16 v19, v3

    move/from16 v20, v4

    .line 664
    .end local v3    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEach":I
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 854
    .local v4, "$i$f$flatMap":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 855
    .local v7, "$i$f$flatMapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 856
    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v9

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v17, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v18, 0x0

    .line 665
    .local v18, "$i$a$-flatMap-MinishCapMapDecoder$readBatched$chunks$1":I
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v19

    move-object/from16 v15, v19

    .local v15, "$this$readBatched_u24lambda_u2442_u24lambda_u2441":Ljava/util/List;
    const/16 v20, 0x0

    .line 666
    .local v20, "$i$a$-buildList-MinishCapMapDecoder$readBatched$chunks$1$1":I
    const/4 v10, 0x0

    move v14, v10

    .line 667
    .local v14, "offset":I
    :goto_5
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getSize()I

    move-result v10

    if-ge v14, v10, :cond_6

    .line 668
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getSize()I

    move-result v10

    sub-int/2addr v10, v14

    const/16 v11, 0x4000

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v21

    .line 669
    .local v21, "size":I
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v10

    move-object/from16 v22, v3

    move/from16 v23, v4

    .end local v3    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMap":I
    .local v22, "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v23, "$i$f$flatMap":I
    int-to-long v3, v14

    add-long/2addr v3, v10

    move-object v10, v12

    move-object/from16 v11, v17

    move-object/from16 v24, v1

    move-object v1, v12

    .end local v1    # "nonEmpty":Ljava/util/List;
    .local v24, "nonEmpty":Ljava/util/List;
    move-wide v12, v3

    move v3, v14

    .end local v14    # "offset":I
    .local v3, "offset":I
    move-object v4, v15

    .end local v15    # "$this$readBatched_u24lambda_u2442_u24lambda_u2441":Ljava/util/List;
    .local v4, "$this$readBatched_u24lambda_u2442_u24lambda_u2441":Ljava/util/List;
    move/from16 v15, v21

    invoke-direct/range {v10 .. v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;JII)V

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 670
    add-int v14, v3, v21

    move-object v15, v4

    move-object/from16 v3, v22

    move/from16 v4, v23

    move-object/from16 v1, v24

    .end local v3    # "offset":I
    .end local v21    # "size":I
    .restart local v14    # "offset":I
    goto :goto_5

    .line 672
    .end local v22    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$flatMap":I
    .end local v24    # "nonEmpty":Ljava/util/List;
    .restart local v1    # "nonEmpty":Ljava/util/List;
    .local v3, "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v4, "$i$f$flatMap":I
    .restart local v15    # "$this$readBatched_u24lambda_u2442_u24lambda_u2441":Ljava/util/List;
    :cond_6
    move-object/from16 v24, v1

    move-object/from16 v22, v3

    move/from16 v23, v4

    move v3, v14

    move-object v4, v15

    .line 665
    .end local v1    # "nonEmpty":Ljava/util/List;
    .end local v3    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMap":I
    .end local v14    # "offset":I
    .end local v15    # "$this$readBatched_u24lambda_u2442_u24lambda_u2441":Ljava/util/List;
    .end local v20    # "$i$a$-buildList-MinishCapMapDecoder$readBatched$chunks$1$1":I
    .restart local v22    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v23    # "$i$f$flatMap":I
    .restart local v24    # "nonEmpty":Ljava/util/List;
    invoke-static/range {v19 .. v19}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 672
    nop

    .line 856
    .end local v17    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v18    # "$i$a$-flatMap-MinishCapMapDecoder$readBatched$chunks$1":I
    nop

    .line 857
    .local v1, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v5, v1}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v3, v22

    move/from16 v4, v23

    move-object/from16 v1, v24

    goto :goto_4

    .line 859
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$flatMap":I
    .end local v24    # "nonEmpty":Ljava/util/List;
    .local v1, "nonEmpty":Ljava/util/List;
    .restart local v3    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$flatMap":I
    :cond_7
    move-object/from16 v24, v1

    move-object/from16 v22, v3

    move/from16 v23, v4

    .end local v1    # "nonEmpty":Ljava/util/List;
    .end local v3    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMap":I
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$flatMapTo":I
    .restart local v22    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v23    # "$i$f$flatMap":I
    .restart local v24    # "nonEmpty":Ljava/util/List;
    move-object v1, v5

    check-cast v1, Ljava/util/List;

    .line 854
    nop

    .line 664
    .end local v22    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$flatMap":I
    nop

    .line 674
    .local v1, "chunks":Ljava/util/List;
    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 860
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v5, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 861
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 862
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
    const/4 v14, 0x0

    .line 674
    .local v14, "$i$a$-map-MinishCapMapDecoder$readBatched$replies$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getAddress()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getSize()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v15, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 862
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
    .end local v14    # "$i$a$-map-MinishCapMapDecoder$readBatched$replies$1":I
    invoke-interface {v7, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v10, 0xa

    goto :goto_6

    .line 863
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v7, Ljava/util/List;

    .line 860
    nop

    .line 674
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    const/4 v8, 0x2

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    move-object v5, v7

    move-wide v6, v10

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    .line 675
    .local v4, "replies":Ljava/util/Map;
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 864
    .local v6, "$i$f$associateWith":I
    new-instance v7, Ljava/util/LinkedHashMap;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 865
    .local v7, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v5

    .local v8, "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 866
    .local v10, "$i$f$associateWithTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 867
    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v7

    check-cast v13, Ljava/util/Map;

    move-object v14, v12

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v14, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v15, 0x0

    .line 675
    .local v15, "$i$a$-associateWith-MinishCapMapDecoder$readBatched$mergedBytes$1":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getSize()I

    move-result v9

    new-array v9, v9, [B

    .line 867
    .end local v14    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v15    # "$i$a$-associateWith-MinishCapMapDecoder$readBatched$mergedBytes$1":I
    invoke-interface {v13, v12, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v9, 0x10

    goto :goto_7

    .line 869
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    move-object v8, v7

    check-cast v8, Ljava/util/Map;

    .line 865
    .end local v8    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$associateWithTo":I
    nop

    .line 675
    .end local v5    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateWith":I
    .end local v7    # "result$iv":Ljava/util/LinkedHashMap;
    move-object v5, v8

    .line 676
    .local v5, "mergedBytes":Ljava/util/Map;
    move-object v6, v1

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 870
    .local v7, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v11, v9

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;

    .local v11, "chunk":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
    const/4 v12, 0x0

    .line 677
    .local v12, "$i$a$-forEach-MinishCapMapDecoder$readBatched$2":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getAddress()J

    move-result-wide v13

    const-wide v19, 0xffffffffL

    and-long v13, v13, v19

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    if-nez v13, :cond_a

    return-object v10

    .line 678
    .local v13, "bytes":[B
    :cond_a
    array-length v14, v13

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getSize()I

    move-result v15

    if-ge v14, v15, :cond_b

    return-object v10

    .line 679
    :cond_b
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getOwner()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    move-result-object v10

    invoke-static {v5, v10}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getOwnerOffset()I

    move-result v14

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;->getSize()I

    move-result v15

    move-object/from16 v19, v1

    const/4 v1, 0x0

    .end local v1    # "chunks":Ljava/util/List;
    .local v19, "chunks":Ljava/util/List;
    invoke-static {v13, v10, v14, v1, v15}, Lkotlin/collections/ArraysKt;->copyInto([B[BIII)[B

    .line 680
    nop

    .line 870
    .end local v11    # "chunk":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadChunk;
    .end local v12    # "$i$a$-forEach-MinishCapMapDecoder$readBatched$2":I
    .end local v13    # "bytes":[B
    move-object/from16 v1, v19

    .end local v9    # "element$iv":Ljava/lang/Object;
    goto :goto_8

    .line 871
    .end local v19    # "chunks":Ljava/util/List;
    .restart local v1    # "chunks":Ljava/util/List;
    :cond_c
    move-object/from16 v19, v1

    .line 682
    .end local v1    # "chunks":Ljava/util/List;
    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    .restart local v19    # "chunks":Ljava/util/List;
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$associateWith$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 872
    .local v6, "$i$f$associateWith":I
    new-instance v7, Ljava/util/LinkedHashMap;

    const/16 v8, 0xa

    invoke-static {v1, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v8

    const/16 v9, 0x10

    invoke-static {v8, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 873
    .local v7, "result$iv":Ljava/util/LinkedHashMap;
    move-object v8, v1

    .restart local v8    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 874
    .local v9, "$i$f$associateWithTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_9
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_12

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 875
    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v7

    check-cast v13, Ljava/util/Map;

    move-object v14, v12

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v14, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v15, 0x0

    .line 683
    .local v15, "$i$a$-associateWith-MinishCapMapDecoder$readBatched$3":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getSize()I

    move-result v17

    if-nez v17, :cond_d

    .line 684
    move-object/from16 v16, v0

    const/4 v10, 0x0

    .end local v0    # "requested":Ljava/util/List;
    .local v16, "requested":Ljava/util/List;
    new-array v0, v10, [B

    move-object/from16 v18, v1

    goto :goto_c

    .line 686
    .end local v16    # "requested":Ljava/util/List;
    .restart local v0    # "requested":Ljava/util/List;
    :cond_d
    move-object/from16 v16, v0

    const/4 v10, 0x0

    .end local v0    # "requested":Ljava/util/List;
    .restart local v16    # "requested":Ljava/util/List;
    move-object v0, v2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 876
    .local v18, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :cond_e
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_10

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .local v21, "element$iv":Ljava/lang/Object;
    move-object/from16 v22, v21

    check-cast v22, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v22, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v23, 0x0

    .line 687
    .local v23, "$i$a$-firstOrNull-MinishCapMapDecoder$readBatched$3$owner$1":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v25

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v27

    cmp-long v25, v25, v27

    if-ltz v25, :cond_f

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getEndExclusive()J

    move-result-wide v25

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getEndExclusive()J

    move-result-wide v27

    cmp-long v25, v25, v27

    if-gtz v25, :cond_f

    const/16 v22, 0x1

    goto :goto_a

    :cond_f
    move/from16 v22, v10

    .line 876
    .end local v22    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v23    # "$i$a$-firstOrNull-MinishCapMapDecoder$readBatched$3$owner$1":I
    :goto_a
    if-eqz v22, :cond_e

    goto :goto_b

    .line 877
    .end local v21    # "element$iv":Ljava/lang/Object;
    :cond_10
    const/16 v21, 0x0

    .line 686
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$firstOrNull":I
    :goto_b
    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    if-nez v21, :cond_11

    .line 688
    const/4 v0, 0x0

    return-object v0

    .line 686
    :cond_11
    const/4 v0, 0x0

    move-object/from16 v17, v21

    .line 689
    .local v17, "owner":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v20

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getAddress()J

    move-result-wide v22

    move-object/from16 v18, v1

    .end local v1    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v18, "$this$associateWith$iv":Ljava/lang/Iterable;
    sub-long v0, v20, v22

    long-to-int v0, v0

    .line 690
    .local v0, "offset":I
    move-object/from16 v1, v17

    .end local v17    # "owner":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v1, "owner":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-static {v5, v1}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v10, v17

    check-cast v10, [B

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;->getSize()I

    move-result v17

    move-object/from16 v21, v1

    .end local v1    # "owner":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v21, "owner":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    add-int v1, v0, v17

    invoke-static {v10, v0, v1}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v1

    move-object v0, v1

    .line 691
    .end local v0    # "offset":I
    .end local v21    # "owner":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :goto_c
    nop

    .line 875
    .end local v14    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v15    # "$i$a$-associateWith-MinishCapMapDecoder$readBatched$3":I
    invoke-interface {v13, v12, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v16

    move-object/from16 v1, v18

    const/4 v10, 0x0

    goto/16 :goto_9

    .line 878
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "requested":Ljava/util/List;
    .end local v18    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .local v0, "requested":Ljava/util/List;
    .local v1, "$this$associateWith$iv":Ljava/lang/Iterable;
    :cond_12
    move-object/from16 v16, v0

    .end local v0    # "requested":Ljava/util/List;
    .restart local v16    # "requested":Ljava/util/List;
    move-object v0, v7

    check-cast v0, Ljava/util/Map;

    .line 873
    .end local v8    # "$this$associateWithTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$associateWithTo":I
    nop

    .line 682
    .end local v1    # "$this$associateWith$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateWith":I
    .end local v7    # "result$iv":Ljava/util/LinkedHashMap;
    return-object v0
.end method

.method private final roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z
    .locals 3
    .param p1, "bytes"    # [B
    .param p2, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 498
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 499
    :cond_0
    array-length v1, p1

    const/16 v2, 0x22

    if-lt v1, v2, :cond_3

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 500
    :cond_1
    const/4 v1, 0x4

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 501
    const/4 v1, 0x5

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 502
    const/4 v1, 0x6

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 503
    const/16 v1, 0x8

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 504
    const/16 v1, 0x1e

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v2

    if-ne v1, v2, :cond_2

    .line 505
    const/16 v1, 0x20

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v2

    if-ne v1, v2, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    nop

    .line 500
    :goto_0
    return v0

    .line 499
    :cond_3
    :goto_1
    return v0
.end method

.method private final roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z
    .locals 12
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 509
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x3000bf0

    const/16 v3, 0x22

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    .line 510
    .local v0, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v2, 0x3001000

    const/16 v4, 0xe

    invoke-direct {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    .line 511
    .local v1, "mainRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v5, 0x3000fd0

    const/4 v3, 0x1

    invoke-direct {v2, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    .line 512
    .local v2, "fadeRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v5, 0x3

    new-array v6, v5, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const/4 v7, 0x0

    aput-object v0, v6, v7

    aput-object v1, v6, v3

    const/4 v8, 0x2

    aput-object v2, v6, v8

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v6

    if-nez v6, :cond_0

    return v7

    .line 513
    .local v6, "memory":Ljava/util/Map;
    :cond_0
    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-direct {p0, v9, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v9

    if-nez v9, :cond_1

    return v7

    .line 514
    :cond_1
    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-nez v9, :cond_2

    return v7

    .line 515
    .local v9, "main":[B
    :cond_2
    invoke-interface {v6, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    if-nez v10, :cond_3

    return v7

    .line 516
    .local v10, "fade":[B
    :cond_3
    array-length v11, v9

    if-lt v11, v4, :cond_7

    array-length v4, v10

    if-nez v4, :cond_4

    move v4, v3

    goto :goto_0

    :cond_4
    move v4, v7

    :goto_0
    if-eqz v4, :cond_5

    goto :goto_2

    .line 517
    :cond_5
    const/4 v4, 0x4

    aget-byte v4, v9, v4

    and-int/lit16 v4, v4, 0xff

    .line 518
    .local v4, "substate":I
    aget-byte v11, v9, v8

    and-int/lit16 v11, v11, 0xff

    if-ne v11, v8, :cond_6

    .line 519
    aget-byte v5, v9, v5

    and-int/lit16 v5, v5, 0xff

    if-ne v5, v8, :cond_6

    .line 520
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->SAFE_GAME_SUBSTATES:Ljava/util/Set;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 521
    aget-byte v5, v10, v7

    and-int/lit16 v5, v5, 0xff

    if-nez v5, :cond_6

    goto :goto_1

    :cond_6
    move v3, v7

    .line 518
    :goto_1
    return v3

    .line 516
    .end local v4    # "substate":I
    :cond_7
    :goto_2
    return v7
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 732
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 733
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method public final decode(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .locals 50
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    const-string v0, "state"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->DIRECT_SPECIAL_AREAS:Ljava/util/Set;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->decodeDirectSpecial(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;

    move-result-object v0

    return-object v0

    .line 57
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    div-int/lit8 v11, v0, 0x10

    .line 58
    .local v11, "tileWidth":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    div-int/lit8 v12, v0, 0x10

    .line 59
    .local v12, "tileHeight":I
    const/16 v0, 0x41

    const/4 v13, 0x1

    if-gt v13, v11, :cond_1

    if-ge v11, v0, :cond_1

    move v1, v13

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const/4 v15, 0x0

    if-eqz v1, :cond_43

    if-gt v13, v12, :cond_2

    if-ge v12, v0, :cond_2

    move v0, v13

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_3

    move-object v0, v15

    goto/16 :goto_17

    .line 64
    :cond_3
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x5000000

    const/16 v3, 0x200

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v8, v0

    .line 65
    .local v8, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x2025eb0

    const/16 v3, 0x2004

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v7, v0

    .line 66
    .local v7, "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x200b650

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v6, v0

    .line 67
    .local v6, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x2028eb4

    const/16 v3, 0x2000

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v5, v0

    .line 68
    .local v5, "bottomOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x200e654

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v4, v0

    .line 69
    .local v4, "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v1, 0x203435e

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v2, v0

    .line 70
    .local v2, "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    move-object/from16 v16, v4

    .end local v4    # "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v16, "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const-wide/32 v3, 0x200b240

    const/16 v1, 0x400

    invoke-direct {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v4, v0

    .line 71
    .local v4, "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v13, 0x3000bf0

    const/16 v1, 0x22

    invoke-direct {v0, v13, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v13, v0

    .line 73
    .local v13, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v0, 0x6

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const/4 v1, 0x0

    aput-object v7, v0, v1

    .line 74
    const/4 v1, 0x1

    aput-object v6, v0, v1

    .line 73
    nop

    .line 75
    const/4 v1, 0x2

    aput-object v5, v0, v1

    .line 73
    nop

    .line 76
    const/4 v1, 0x3

    aput-object v16, v0, v1

    .line 73
    nop

    .line 77
    const/4 v14, 0x4

    aput-object v2, v0, v14

    .line 73
    nop

    .line 78
    const/4 v1, 0x5

    aput-object v4, v0, v1

    .line 73
    nop

    .line 72
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    .line 80
    .local v20, "mapStableRanges":Ljava/util/List;
    const/4 v3, 0x2

    new-array v0, v3, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const/4 v1, 0x0

    aput-object v13, v0, v1

    const/4 v1, 0x1

    aput-object v8, v0, v1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v1, v20

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v9, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_4

    return-object v15

    :cond_4
    move-object v1, v0

    .line 81
    .local v1, "initial":Ljava/util/Map;
    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v9, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v0

    if-nez v0, :cond_5

    return-object v15

    .line 82
    :cond_5
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_6

    return-object v15

    .line 83
    .local v0, "palette":[B
    :cond_6
    invoke-direct {v9, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->isPlausiblePalette([B)Z

    move-result v17

    if-nez v17, :cond_7

    return-object v15

    .line 84
    :cond_7
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v3, v17

    check-cast v3, [B

    if-eqz v3, :cond_42

    const/4 v14, 0x0

    invoke-direct {v9, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v3

    move v14, v3

    .line 85
    .local v14, "specialTileCount":I
    if-ltz v14, :cond_8

    const/16 v3, 0x101

    if-ge v14, v3, :cond_8

    const/4 v3, 0x1

    goto :goto_2

    :cond_8
    const/4 v3, 0x0

    :goto_2
    if-nez v3, :cond_9

    return-object v15

    .line 86
    :cond_9
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    if-nez v3, :cond_a

    return-object v15

    .line 87
    .local v3, "specialTileBytes":[B
    :cond_a
    nop

    .line 88
    nop

    .line 89
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, [B

    if-nez v22, :cond_b

    return-object v15

    .line 90
    :cond_b
    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v23

    check-cast v23, [B

    if-nez v23, :cond_c

    return-object v15

    .line 91
    :cond_c
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v24

    check-cast v24, [B

    if-nez v24, :cond_d

    return-object v15

    .line 92
    :cond_d
    nop

    .line 93
    nop

    .line 94
    nop

    .line 87
    move-object/from16 v25, v0

    .end local v0    # "palette":[B
    .local v25, "palette":[B
    move-object/from16 v0, p0

    move-object v15, v1

    .end local v1    # "initial":Ljava/util/Map;
    .local v15, "initial":Ljava/util/Map;
    move-object/from16 v1, p1

    move-object/from16 v27, v2

    .end local v2    # "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v27, "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v2, v22

    move-object/from16 v22, v3

    const/4 v10, 0x2

    .end local v3    # "specialTileBytes":[B
    .local v22, "specialTileBytes":[B
    move-object/from16 v3, v23

    move-object/from16 v10, v16

    move-object/from16 v16, v4

    .end local v4    # "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v10, "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v16, "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v4, v24

    move-object/from16 v23, v13

    move-object v13, v5

    .end local v5    # "bottomOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v13, "bottomOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v23, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v5, v22

    move-object/from16 v24, v10

    move-object v10, v6

    .end local v6    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v10, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v24, "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v6, v11

    move-object/from16 v28, v10

    move-object v10, v7

    .end local v7    # "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v10, "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v28, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[B[B[BII)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_41

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v7, v0

    .line 96
    .local v7, "fingerprint":I
    nop

    .line 97
    nop

    .line 98
    nop

    .line 96
    move-object/from16 v6, v22

    .end local v22    # "specialTileBytes":[B
    .local v6, "specialTileBytes":[B
    invoke-direct {v9, v6, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->decodeSpecialTiles([BI)Ljava/util/Map;

    move-result-object v22

    .line 100
    .local v22, "specialTiles":Ljava/util/Map;
    nop

    .line 101
    nop

    .line 102
    nop

    .line 103
    invoke-interface {v15, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [B

    if-nez v4, :cond_e

    const/4 v0, 0x0

    return-object v0

    .line 104
    :cond_e
    const/4 v0, 0x0

    invoke-interface {v15, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, [B

    if-nez v5, :cond_f

    return-object v0

    .line 105
    :cond_f
    nop

    .line 106
    nop

    .line 107
    nop

    .line 100
    const-wide/32 v1, 0x2025eb0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v29, v6

    .end local v6    # "specialTileBytes":[B
    .local v29, "specialTileBytes":[B
    move-object/from16 v6, v22

    move/from16 v30, v7

    .end local v7    # "fingerprint":I
    .local v30, "fingerprint":I
    move v7, v11

    move-object/from16 v31, v10

    move-object v10, v8

    .end local v8    # "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v10, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v31, "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v8, v12

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->createLayerSeed(JZ[B[BLjava/util/Map;II)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-result-object v0

    if-nez v0, :cond_10

    .line 108
    const/4 v1, 0x0

    return-object v1

    .line 100
    :cond_10
    const/4 v1, 0x0

    move-object/from16 v32, v0

    .line 111
    .local v32, "bottom":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    nop

    .line 112
    nop

    .line 113
    nop

    .line 114
    move-object/from16 v8, v28

    .end local v28    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v8, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-interface {v15, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, [B

    if-nez v4, :cond_11

    return-object v1

    .line 115
    :cond_11
    move-object/from16 v7, v24

    .end local v24    # "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v7, "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-interface {v15, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, [B

    if-nez v5, :cond_12

    return-object v1

    .line 116
    :cond_12
    nop

    .line 117
    nop

    .line 118
    nop

    .line 111
    const-wide/32 v1, 0x200b650

    const/4 v3, 0x1

    move-object/from16 v0, p0

    move-object/from16 v6, v22

    move-object/from16 v24, v7

    .end local v7    # "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v24    # "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v7, v11

    move-object/from16 v28, v8

    .end local v8    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v28    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v8, v12

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->createLayerSeed(JZ[B[BLjava/util/Map;II)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-result-object v7

    .line 123
    .local v7, "top":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    const/4 v0, 0x2

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    const/4 v0, 0x0

    aput-object v32, v1, v0

    const/4 v0, 0x1

    aput-object v7, v1, v0

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 124
    .local v8, "seeds":Ljava/util/List;
    move-object v0, v8

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 793
    .local v1, "$i$f$flatMap":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 794
    .local v4, "$i$f$flatMapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_14

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 795
    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v33, v6

    check-cast v33, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    .local v33, "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    const/16 v34, 0x0

    .line 125
    .local v34, "$i$a$-flatMap-MinishCapMapDecoder$decode$metadataRequests$1":I
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v35

    move-object/from16 v36, v35

    .local v36, "$this$decode_u24lambda_u241_u24lambda_u240":Ljava/util/List;
    const/16 v37, 0x0

    .line 126
    .local v37, "$i$a$-buildList-MinishCapMapDecoder$decode$metadataRequests$1$1":I
    move-object/from16 v38, v0

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v38, "$this$flatMap$iv":Ljava/lang/Iterable;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    move-object/from16 v39, v3

    move/from16 v40, v4

    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .local v39, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v40, "$i$f$flatMapTo":I
    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getSettingsPointer()J

    move-result-wide v3

    move/from16 v41, v1

    const/4 v1, 0x2

    .end local v1    # "$i$f$flatMap":I
    .local v41, "$i$f$flatMap":I
    invoke-direct {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object/from16 v1, v36

    .end local v36    # "$this$decode_u24lambda_u241_u24lambda_u240":Ljava/util/List;
    .local v1, "$this$decode_u24lambda_u241_u24lambda_u240":Ljava/util/List;
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 128
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getBase()J

    move-result-wide v3

    const-wide/16 v42, 0x7004

    add-long v3, v3, v42

    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->getUsed()Ljava/util/Set;

    move-result-object v36

    check-cast v36, Ljava/lang/Iterable;

    invoke-static/range {v36 .. v36}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v36

    check-cast v36, Ljava/lang/Number;

    invoke-virtual/range {v36 .. v36}, Ljava/lang/Number;->intValue()I

    move-result v36

    const/16 v18, 0x1

    add-int/lit8 v36, v36, 0x1

    move-object/from16 v42, v5

    mul-int/lit8 v5, v36, 0x8

    invoke-direct {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 127
    :cond_13
    move-object/from16 v42, v5

    .line 130
    :goto_4
    nop

    .line 125
    .end local v1    # "$this$decode_u24lambda_u241_u24lambda_u240":Ljava/util/List;
    .end local v37    # "$i$a$-buildList-MinishCapMapDecoder$decode$metadataRequests$1$1":I
    invoke-static/range {v35 .. v35}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 130
    nop

    .line 795
    .end local v33    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v34    # "$i$a$-flatMap-MinishCapMapDecoder$decode$metadataRequests$1":I
    nop

    .line 796
    .local v0, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v0, v38

    move-object/from16 v3, v39

    move/from16 v4, v40

    move/from16 v1, v41

    move-object/from16 v5, v42

    goto :goto_3

    .line 798
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    .end local v38    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v39    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v40    # "$i$f$flatMapTo":I
    .end local v41    # "$i$f$flatMap":I
    .local v0, "$this$flatMap$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$flatMap":I
    .restart local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$flatMapTo":I
    :cond_14
    move-object/from16 v38, v0

    move/from16 v41, v1

    move-object/from16 v39, v3

    move/from16 v40, v4

    .end local v0    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$flatMap":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMapTo":I
    .restart local v38    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .restart local v41    # "$i$f$flatMap":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 793
    nop

    .line 124
    .end local v38    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v41    # "$i$f$flatMap":I
    move-object v6, v0

    .line 132
    .local v6, "metadataRequests":Ljava/util/List;
    invoke-direct {v9, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_15

    const/4 v0, 0x0

    return-object v0

    :cond_15
    move-object v5, v0

    .line 133
    .local v5, "metadata":Ljava/util/Map;
    move-object v0, v8

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 799
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v33, 0x0

    .line 800
    .local v33, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v34

    :goto_5
    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->hasNext()Z

    move-result v35

    if-eqz v35, :cond_17

    invoke-interface/range {v34 .. v34}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v35

    .line 801
    .local v35, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v3, v35

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    .local v3, "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    const/16 v37, 0x0

    .line 133
    .local v37, "$i$a$-map-MinishCapMapDecoder$decode$layerTiles$1":I
    move-object/from16 v38, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .local v38, "$this$map$iv":Ljava/lang/Iterable;
    invoke-direct {v9, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->prepareLayer(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;

    move-result-object v0

    if-nez v0, :cond_16

    const/4 v0, 0x0

    return-object v0

    .line 801
    .end local v3    # "seed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v37    # "$i$a$-map-MinishCapMapDecoder$decode$layerTiles$1":I
    :cond_16
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v38

    const/16 v3, 0xa

    goto :goto_5

    .line 802
    .end local v35    # "item$iv$iv":Ljava/lang/Object;
    .end local v38    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_17
    move-object/from16 v38, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v33    # "$i$f$mapTo":I
    .restart local v38    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 799
    nop

    .line 133
    .end local v1    # "$i$f$map":I
    .end local v38    # "$this$map$iv":Ljava/lang/Iterable;
    move-object/from16 v33, v0

    .line 138
    .local v33, "layerTiles":Ljava/util/List;
    move-object/from16 v0, v33

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 803
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 811
    .local v4, "$i$f$mapNotNullTo":I
    move-object/from16 v34, v3

    .local v34, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v35, 0x0

    .line 812
    .local v35, "$i$f$forEach":I
    invoke-interface/range {v34 .. v34}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v37

    :goto_6
    invoke-interface/range {v37 .. v37}, Ljava/util/Iterator;->hasNext()Z

    move-result v38

    if-eqz v38, :cond_19

    invoke-interface/range {v37 .. v37}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v38

    .local v38, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v39, v38

    .local v39, "element$iv$iv":Ljava/lang/Object;
    const/16 v40, 0x0

    .line 811
    .local v40, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v41, v39

    check-cast v41, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;

    .local v41, "layer":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;
    const/16 v42, 0x0

    .line 138
    .local v42, "$i$a$-mapNotNull-MinishCapMapDecoder$decode$graphicsRequests$1":I
    invoke-virtual/range {v41 .. v41}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getGraphicsRange()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    move-result-object v41

    .line 811
    .end local v41    # "layer":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;
    .end local v42    # "$i$a$-mapNotNull-MinishCapMapDecoder$decode$graphicsRequests$1":I
    if-eqz v41, :cond_18

    move-object/from16 v42, v41

    .line 813
    .local v42, "it$iv$iv":Ljava/lang/Object;
    const/16 v41, 0x0

    .line 811
    .local v41, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move-object/from16 v43, v0

    move-object/from16 v0, v42

    .end local v42    # "it$iv$iv":Ljava/lang/Object;
    .local v0, "it$iv$iv":Ljava/lang/Object;
    .local v43, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v41    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    goto :goto_7

    .end local v43    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_18
    move-object/from16 v43, v0

    .line 812
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v39    # "element$iv$iv":Ljava/lang/Object;
    .end local v40    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .restart local v43    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :goto_7
    move-object/from16 v0, v43

    .end local v38    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_6

    .line 814
    .end local v43    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_19
    move-object/from16 v43, v0

    .line 815
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v34    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v35    # "$i$f$forEach":I
    .restart local v43    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 803
    nop

    .line 138
    .end local v1    # "$i$f$mapNotNull":I
    .end local v43    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    move-object v4, v0

    .line 139
    .local v4, "graphicsRequests":Ljava/util/List;
    invoke-direct {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_1a

    const/4 v0, 0x0

    return-object v0

    :cond_1a
    move-object v3, v0

    .line 140
    .local v3, "graphics":Ljava/util/Map;
    move-object/from16 v0, v33

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 816
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    move/from16 v34, v1

    const/16 v1, 0xa

    .end local v1    # "$i$f$map":I
    .local v34, "$i$f$map":I
    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    move-object v1, v2

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv$iv":Ljava/util/Collection;
    move-object v2, v0

    .local v2, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v35, 0x0

    .line 817
    .local v35, "$i$f$mapTo":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v36

    :goto_8
    invoke-interface/range {v36 .. v36}, Ljava/util/Iterator;->hasNext()Z

    move-result v37

    if-eqz v37, :cond_1e

    invoke-interface/range {v36 .. v36}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v37

    .line 818
    .local v37, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v38, v37

    check-cast v38, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;

    .local v38, "layer":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;
    const/16 v39, 0x0

    .line 141
    .local v39, "$i$a$-map-MinishCapMapDecoder$decode$layers$1":I
    nop

    .line 142
    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getSeed()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-result-object v41

    .line 143
    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getControl()I

    move-result v42

    .line 144
    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getCharBase()J

    move-result-wide v43

    .line 145
    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getMeta()[B

    move-result-object v45

    .line 146
    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getMaxSubtile()I

    move-result v46

    .line 147
    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;->getGraphicsRange()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    move-result-object v40

    if-eqz v40, :cond_1d

    .line 819
    move-object/from16 v47, v40

    .local v47, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v40, 0x0

    .line 147
    .local v40, "$i$a$-let-MinishCapMapDecoder$decode$layers$1$1":I
    move-object/from16 v48, v0

    move-object/from16 v0, v47

    .end local v47    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v48, "$this$map$iv":Ljava/lang/Iterable;
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v47

    check-cast v47, [B

    if-nez v47, :cond_1b

    const/16 v17, 0x0

    return-object v17

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v40    # "$i$a$-let-MinishCapMapDecoder$decode$layers$1$1":I
    :cond_1b
    if-nez v47, :cond_1c

    goto :goto_9

    :cond_1c
    move-object/from16 v49, v2

    goto :goto_a

    .end local v48    # "$this$map$iv":Ljava/lang/Iterable;
    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    :cond_1d
    move-object/from16 v48, v0

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v48    # "$this$map$iv":Ljava/lang/Iterable;
    :goto_9
    move-object/from16 v49, v2

    const/4 v0, 0x0

    .end local v2    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v49, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    new-array v2, v0, [B

    move-object/from16 v47, v2

    .line 141
    :goto_a
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;

    move-object/from16 v40, v0

    invoke-direct/range {v40 .. v47}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;IJ[BI[B)V

    .line 148
    nop

    .line 818
    .end local v38    # "layer":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerTiles;
    .end local v39    # "$i$a$-map-MinishCapMapDecoder$decode$layers$1":I
    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v48

    move-object/from16 v2, v49

    goto :goto_8

    .line 820
    .end local v37    # "item$iv$iv":Ljava/lang/Object;
    .end local v48    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v49    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v2    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :cond_1e
    move-object/from16 v48, v0

    move-object/from16 v49, v2

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .end local v2    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v35    # "$i$f$mapTo":I
    .restart local v48    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 816
    nop

    .line 140
    .end local v34    # "$i$f$map":I
    .end local v48    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v2, v0

    .line 155
    .local v2, "layers":Ljava/util/List;
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const/16 v19, 0x0

    aput-object v23, v0, v19

    const/4 v1, 0x1

    aput-object v10, v0, v1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v1, v20

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object v1, v6

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 156
    .local v1, "finalRanges":Ljava/util/List;
    invoke-direct {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_1f

    const/16 v21, 0x0

    return-object v21

    :cond_1f
    const/16 v21, 0x0

    .line 157
    .local v0, "stable":Ljava/util/Map;
    move-object/from16 v34, v7

    move-object/from16 v7, v23

    .end local v23    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v7, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v34, "top":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v35, v1

    .end local v1    # "finalRanges":Ljava/util/List;
    .local v35, "finalRanges":Ljava/util/List;
    move-object/from16 v1, v23

    check-cast v1, [B

    move-object/from16 v23, v7

    move-object/from16 v7, p1

    .end local v7    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v23    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    invoke-direct {v9, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v1

    if-nez v1, :cond_20

    return-object v21

    .line 158
    :cond_20
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-nez v1, :cond_21

    return-object v21

    :cond_21
    move-object/from16 v7, v25

    .end local v25    # "palette":[B
    .local v7, "palette":[B
    invoke-direct {v9, v7, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->paletteCoherent([B[B)Z

    move-result v1

    if-nez v1, :cond_22

    return-object v21

    .line 159
    :cond_22
    move-object/from16 v1, v20

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 821
    .local v21, "$i$f$any":I
    move-object/from16 v25, v8

    .end local v8    # "seeds":Ljava/util/List;
    .local v25, "seeds":Ljava/util/List;
    instance-of v8, v1, Ljava/util/Collection;

    if-eqz v8, :cond_23

    move-object v8, v1

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_23

    move/from16 v1, v19

    goto :goto_d

    .line 822
    :cond_23
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    if-eqz v36, :cond_28

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v36

    move-object/from16 v37, v1

    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .local v36, "element$iv":Ljava/lang/Object;
    .local v37, "$this$any$iv":Ljava/lang/Iterable;
    move-object/from16 v1, v36

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v1, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v38, 0x0

    .line 160
    .local v38, "$i$a$-any-MinishCapMapDecoder$decode$1":I
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v40, v8

    move-object/from16 v8, v39

    check-cast v8, [B

    if-eqz v8, :cond_25

    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v41, v1

    .end local v1    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v41, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v1, v39

    check-cast v1, [B

    if-nez v1, :cond_24

    const/4 v1, 0x0

    return-object v1

    :cond_24
    invoke-static {v8, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    const/4 v8, 0x1

    if-ne v1, v8, :cond_26

    const/4 v1, 0x1

    goto :goto_c

    .end local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v1    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_25
    move-object/from16 v41, v1

    .end local v1    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_26
    move/from16 v1, v19

    .line 822
    .end local v38    # "$i$a$-any-MinishCapMapDecoder$decode$1":I
    .end local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :goto_c
    if-nez v1, :cond_27

    const/4 v1, 0x1

    goto :goto_d

    :cond_27
    move-object/from16 v1, v37

    move-object/from16 v8, v40

    goto :goto_b

    .line 823
    .end local v36    # "element$iv":Ljava/lang/Object;
    .end local v37    # "$this$any$iv":Ljava/lang/Iterable;
    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    :cond_28
    move-object/from16 v37, v1

    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v37    # "$this$any$iv":Ljava/lang/Iterable;
    move/from16 v1, v19

    .line 159
    .end local v21    # "$i$f$any":I
    .end local v37    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_d
    if-eqz v1, :cond_29

    .line 161
    const/4 v1, 0x0

    return-object v1

    .line 162
    :cond_29
    move-object v1, v6

    check-cast v1, Ljava/lang/Iterable;

    .restart local v1    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 824
    .local v8, "$i$f$any":I
    move-object/from16 v21, v6

    .end local v6    # "metadataRequests":Ljava/util/List;
    .local v21, "metadataRequests":Ljava/util/List;
    instance-of v6, v1, Ljava/util/Collection;

    if-eqz v6, :cond_2a

    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2a

    move-object/from16 v40, v0

    move/from16 v1, v19

    goto :goto_10

    .line 825
    :cond_2a
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    if-eqz v36, :cond_2f

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v36

    move-object/from16 v37, v1

    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v36    # "element$iv":Ljava/lang/Object;
    .restart local v37    # "$this$any$iv":Ljava/lang/Iterable;
    move-object/from16 v1, v36

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v1, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v38, 0x0

    .line 163
    .local v38, "$i$a$-any-MinishCapMapDecoder$decode$2":I
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v40, v0

    .end local v0    # "stable":Ljava/util/Map;
    .local v40, "stable":Ljava/util/Map;
    move-object/from16 v0, v39

    check-cast v0, [B

    if-eqz v0, :cond_2c

    invoke-interface {v5, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v41, v1

    .end local v1    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v1, v39

    check-cast v1, [B

    if-nez v1, :cond_2b

    const/4 v0, 0x0

    return-object v0

    :cond_2b
    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2d

    const/4 v1, 0x1

    goto :goto_f

    .end local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v1    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_2c
    move-object/from16 v41, v1

    .end local v1    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .restart local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_2d
    move/from16 v1, v19

    .line 825
    .end local v38    # "$i$a$-any-MinishCapMapDecoder$decode$2":I
    .end local v41    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :goto_f
    if-nez v1, :cond_2e

    const/4 v1, 0x1

    goto :goto_10

    :cond_2e
    move-object/from16 v1, v37

    move-object/from16 v0, v40

    goto :goto_e

    .line 826
    .end local v36    # "element$iv":Ljava/lang/Object;
    .end local v37    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v40    # "stable":Ljava/util/Map;
    .restart local v0    # "stable":Ljava/util/Map;
    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    :cond_2f
    move-object/from16 v40, v0

    move-object/from16 v37, v1

    .end local v0    # "stable":Ljava/util/Map;
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v37    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v40    # "stable":Ljava/util/Map;
    move/from16 v1, v19

    .line 162
    .end local v8    # "$i$f$any":I
    .end local v37    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_10
    if-eqz v1, :cond_30

    .line 164
    const/4 v0, 0x0

    return-object v0

    .line 165
    :cond_30
    const/4 v0, 0x0

    invoke-direct {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    if-nez v1, :cond_31

    return-object v0

    :cond_31
    move-object v8, v1

    .line 166
    .local v8, "stableGraphics":Ljava/util/Map;
    move-object v0, v4

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 827
    .local v1, "$i$f$any":I
    instance-of v6, v0, Ljava/util/Collection;

    if-eqz v6, :cond_32

    move-object v6, v0

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_32

    move/from16 v1, v19

    goto :goto_12

    .line 828
    :cond_32
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_11
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    if-eqz v36, :cond_36

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v36

    move-object/from16 v37, v0

    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v36    # "element$iv":Ljava/lang/Object;
    .restart local v37    # "$this$any$iv":Ljava/lang/Iterable;
    move-object/from16 v0, v36

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    .local v0, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/16 v38, 0x0

    .line 167
    .local v38, "$i$a$-any-MinishCapMapDecoder$decode$3":I
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v39

    move/from16 v41, v1

    .end local v1    # "$i$f$any":I
    .local v41, "$i$f$any":I
    move-object/from16 v1, v39

    check-cast v1, [B

    if-nez v1, :cond_33

    const/16 v26, 0x0

    return-object v26

    :cond_33
    const/16 v26, 0x0

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v39

    move-object/from16 v42, v0

    .end local v0    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v42, "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move-object/from16 v0, v39

    check-cast v0, [B

    if-nez v0, :cond_34

    return-object v26

    :cond_34
    invoke-direct {v9, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->graphicsCoherent([B[B)Z

    move-result v0

    .line 828
    .end local v38    # "$i$a$-any-MinishCapMapDecoder$decode$3":I
    .end local v42    # "range":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    if-nez v0, :cond_35

    const/4 v1, 0x1

    goto :goto_12

    :cond_35
    move-object/from16 v0, v37

    move/from16 v1, v41

    goto :goto_11

    .line 829
    .end local v36    # "element$iv":Ljava/lang/Object;
    .end local v37    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v41    # "$i$f$any":I
    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$any":I
    :cond_36
    move-object/from16 v37, v0

    move/from16 v41, v1

    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$any":I
    .restart local v37    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v41    # "$i$f$any":I
    move/from16 v1, v19

    .line 166
    .end local v37    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v41    # "$i$f$any":I
    :goto_12
    if-eqz v1, :cond_37

    .line 168
    const/4 v0, 0x0

    return-object v0

    .line 174
    :cond_37
    const/4 v0, 0x0

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v1

    if-nez v1, :cond_38

    return-object v0

    .line 176
    :cond_38
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v6, v0, [I

    .line 177
    .local v6, "pixels":[I
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v36, v0

    check-cast v36, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;

    move-object/from16 v37, v40

    .end local v40    # "stable":Ljava/util/Map;
    .local v37, "stable":Ljava/util/Map;
    move-object/from16 v0, p0

    move-object v1, v6

    move-object/from16 v38, v8

    move-object v8, v2

    .end local v2    # "layers":Ljava/util/List;
    .local v8, "layers":Ljava/util/List;
    .local v38, "stableGraphics":Ljava/util/Map;
    move-object/from16 v2, p1

    move-object/from16 v39, v3

    .end local v3    # "graphics":Ljava/util/Map;
    .local v39, "graphics":Ljava/util/Map;
    move v3, v11

    move-object/from16 v40, v4

    .end local v4    # "graphicsRequests":Ljava/util/List;
    .local v40, "graphicsRequests":Ljava/util/List;
    move v4, v12

    move-object/from16 v41, v5

    .end local v5    # "metadata":Ljava/util/Map;
    .local v41, "metadata":Ljava/util/Map;
    move-object/from16 v5, v36

    move-object/from16 v36, v6

    .end local v6    # "pixels":[I
    .local v36, "pixels":[I
    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->drawLayer([ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;IILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;[B)V

    .line 178
    const/4 v6, 0x1

    invoke-static {v8, v6}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;

    if-eqz v5, :cond_39

    .line 819
    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;
    const/16 v18, 0x0

    .line 178
    .local v18, "$i$a$-let-MinishCapMapDecoder$decode$4":I
    move-object/from16 v0, p0

    move-object/from16 v1, v36

    move-object/from16 v2, p1

    move v3, v11

    move v4, v12

    move/from16 v42, v6

    move-object v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->drawLayer([ILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;IILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;[B)V

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$PreparedLayer;
    .end local v18    # "$i$a$-let-MinishCapMapDecoder$decode$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_13

    :cond_39
    move/from16 v42, v6

    .line 181
    :goto_13
    move-object/from16 v0, v36

    .local v0, "$this$count$iv":[I
    const/4 v1, 0x0

    .line 830
    .local v1, "$i$f$count":I
    const/4 v2, 0x0

    .line 831
    .local v2, "count$iv":I
    array-length v3, v0

    move v4, v2

    move/from16 v2, v19

    .end local v2    # "count$iv":I
    .local v4, "count$iv":I
    :goto_14
    if-ge v2, v3, :cond_3d

    aget v5, v0, v2

    .local v5, "element$iv":I
    move v6, v5

    .local v6, "color":I
    const/16 v18, 0x0

    .line 182
    .local v18, "$i$a$-count-MinishCapMapDecoder$decode$substantialPixels$1":I
    move-object/from16 v43, v0

    .end local v0    # "$this$count$iv":[I
    .local v43, "$this$count$iv":[I
    shr-int/lit8 v0, v6, 0x10

    and-int/lit16 v0, v0, 0xff

    move/from16 v44, v1

    .end local v1    # "$i$f$count":I
    .local v44, "$i$f$count":I
    const/16 v1, 0x20

    if-gt v0, v1, :cond_3b

    shr-int/lit8 v0, v6, 0x8

    and-int/lit16 v0, v0, 0xff

    if-gt v0, v1, :cond_3b

    and-int/lit16 v0, v6, 0xff

    const/16 v1, 0x28

    if-le v0, v1, :cond_3a

    goto :goto_15

    :cond_3a
    move/from16 v1, v19

    goto :goto_16

    :cond_3b
    :goto_15
    move/from16 v1, v42

    .line 831
    .end local v6    # "color":I
    .end local v18    # "$i$a$-count-MinishCapMapDecoder$decode$substantialPixels$1":I
    :goto_16
    if-eqz v1, :cond_3c

    add-int/lit8 v4, v4, 0x1

    .end local v5    # "element$iv":I
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, v43

    move/from16 v1, v44

    goto :goto_14

    .line 832
    .end local v43    # "$this$count$iv":[I
    .end local v44    # "$i$f$count":I
    .restart local v0    # "$this$count$iv":[I
    .restart local v1    # "$i$f$count":I
    :cond_3d
    move-object/from16 v43, v0

    move/from16 v44, v1

    .line 181
    .end local v0    # "$this$count$iv":[I
    .end local v1    # "$i$f$count":I
    .end local v4    # "count$iv":I
    move v0, v4

    .line 184
    .local v0, "substantialPixels":I
    move-object/from16 v1, v36

    .end local v36    # "pixels":[I
    .local v1, "pixels":[I
    array-length v2, v1

    const/4 v3, 0x4

    div-int/2addr v2, v3

    if-ge v0, v2, :cond_3e

    const/4 v2, 0x0

    return-object v2

    .line 185
    :cond_3e
    const/4 v2, 0x0

    invoke-direct {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->isPlausibleImage([I)Z

    move-result v3

    if-nez v3, :cond_3f

    return-object v2

    .line 186
    :cond_3f
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v3

    if-nez v3, :cond_40

    return-object v2

    .line 187
    :cond_40
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;

    .line 188
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v4, "createBitmap(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 189
    nop

    .line 187
    move/from16 v4, v30

    .end local v30    # "fingerprint":I
    .local v4, "fingerprint":I
    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;-><init>(Landroid/graphics/Bitmap;I)V

    return-object v2

    .line 95
    .end local v0    # "substantialPixels":I
    .end local v1    # "pixels":[I
    .end local v4    # "fingerprint":I
    .end local v7    # "palette":[B
    .end local v21    # "metadataRequests":Ljava/util/List;
    .end local v29    # "specialTileBytes":[B
    .end local v31    # "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v32    # "bottom":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v33    # "layerTiles":Ljava/util/List;
    .end local v34    # "top":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .end local v35    # "finalRanges":Ljava/util/List;
    .end local v37    # "stable":Ljava/util/Map;
    .end local v38    # "stableGraphics":Ljava/util/Map;
    .end local v39    # "graphics":Ljava/util/Map;
    .end local v40    # "graphicsRequests":Ljava/util/List;
    .end local v41    # "metadata":Ljava/util/Map;
    .local v8, "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v10, "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v22, "specialTileBytes":[B
    .local v25, "palette":[B
    :cond_41
    const/4 v0, 0x0

    return-object v0

    .line 84
    .end local v10    # "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v14    # "specialTileCount":I
    .end local v15    # "initial":Ljava/util/Map;
    .end local v22    # "specialTileBytes":[B
    .end local v23    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v24    # "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v25    # "palette":[B
    .end local v27    # "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v28    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v0, "palette":[B
    .local v1, "initial":Ljava/util/Map;
    .local v2, "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v4, "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v5, "bottomOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v6, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v7, "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v13, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v16, "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_42
    move-object/from16 v31, v7

    move-object v7, v0

    move-object v0, v15

    .end local v0    # "palette":[B
    .local v7, "palette":[B
    .restart local v31    # "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    return-object v0

    .line 59
    .end local v1    # "initial":Ljava/util/Map;
    .end local v2    # "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v4    # "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v5    # "bottomOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v6    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v7    # "palette":[B
    .end local v8    # "paletteRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v13    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v16    # "topOriginalRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v20    # "mapStableRanges":Ljava/util/List;
    .end local v31    # "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_43
    move-object v0, v15

    :goto_17
    return-object v0
.end method

.method public final fingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Ljava/lang/Integer;
    .locals 23
    .param p1, "state"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    const-string v0, "state"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->DIRECT_SPECIAL_AREAS:Ljava/util/Set;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->fingerprintDirectSpecial(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 23
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    div-int/lit8 v10, v0, 0x10

    .line 24
    .local v10, "tileWidth":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    div-int/lit8 v11, v0, 0x10

    .line 25
    .local v11, "tileHeight":I
    const/16 v0, 0x41

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gt v1, v10, :cond_1

    if-ge v10, v0, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    if-eqz v3, :cond_e

    if-gt v1, v11, :cond_2

    if-ge v11, v0, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    if-nez v0, :cond_3

    const/4 v1, 0x0

    goto/16 :goto_3

    .line 26
    :cond_3
    add-int/lit8 v0, v11, -0x1

    mul-int/lit8 v0, v0, 0x40

    const/4 v3, 0x2

    mul-int/2addr v0, v3

    mul-int/lit8 v4, v10, 0x2

    add-int v13, v0, v4

    .line 27
    .local v13, "mapSpan":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v4, 0x3000bf0

    const/16 v6, 0x22

    invoke-direct {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v14, v0

    .line 28
    .local v14, "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    add-int/lit8 v4, v13, 0x4

    const-wide/32 v5, 0x2025eb0

    invoke-direct {v0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v15, v0

    .line 29
    .local v15, "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    add-int/lit8 v4, v13, 0x4

    const-wide/32 v5, 0x200b650

    invoke-direct {v0, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v7, v0

    .line 30
    .local v7, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v4, 0x203435e

    invoke-direct {v0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v6, v0

    .line 31
    .local v6, "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    const-wide/32 v4, 0x200b240

    const/16 v12, 0x400

    invoke-direct {v0, v4, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;-><init>(JI)V

    move-object v12, v0

    .line 32
    .local v12, "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;

    aput-object v14, v0, v2

    aput-object v15, v0, v1

    aput-object v7, v0, v3

    const/4 v3, 0x3

    aput-object v6, v0, v3

    const/4 v3, 0x4

    aput-object v12, v0, v3

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 33
    .local v5, "ranges":Ljava/util/List;
    invoke-direct {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->readBatched(Ljava/util/List;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_4

    const/4 v3, 0x0

    return-object v3

    :cond_4
    const/4 v3, 0x0

    move-object v4, v0

    .line 34
    .local v4, "memory":Ljava/util/Map;
    invoke-interface {v4, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-direct {v8, v0, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomMatchesState([BLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v0

    if-nez v0, :cond_5

    return-object v3

    .line 35
    :cond_5
    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_6

    return-object v3

    :cond_6
    move-object v3, v0

    .line 36
    .local v3, "countBytes":[B
    invoke-direct {v8, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->u16([BI)I

    move-result v0

    .line 37
    .local v0, "count":I
    if-ltz v0, :cond_7

    const/16 v1, 0x101

    if-ge v0, v1, :cond_7

    const/4 v1, 0x1

    goto :goto_2

    :cond_7
    move v1, v2

    :goto_2
    if-nez v1, :cond_8

    const/4 v1, 0x0

    return-object v1

    .line 38
    :cond_8
    const/4 v1, 0x0

    .line 39
    nop

    .line 40
    invoke-interface {v4, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-nez v2, :cond_9

    return-object v1

    .line 41
    :cond_9
    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v17, v16

    check-cast v17, [B

    if-nez v17, :cond_a

    return-object v1

    .line 42
    :cond_a
    nop

    .line 43
    invoke-interface {v4, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v18, v16

    check-cast v18, [B

    if-nez v18, :cond_b

    return-object v1

    .line 44
    :cond_b
    nop

    .line 45
    nop

    .line 38
    move/from16 v19, v0

    .end local v0    # "count":I
    .local v19, "count":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v20, v3

    .end local v3    # "countBytes":[B
    .local v20, "countBytes":[B
    move-object/from16 v3, v17

    move-object/from16 v17, v4

    .end local v4    # "memory":Ljava/util/Map;
    .local v17, "memory":Ljava/util/Map;
    move-object/from16 v4, v20

    move-object/from16 v21, v5

    .end local v5    # "ranges":Ljava/util/List;
    .local v21, "ranges":Ljava/util/List;
    move-object/from16 v5, v18

    move-object/from16 v18, v6

    .end local v6    # "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v18, "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v6, v10

    move-object/from16 v22, v7

    .end local v7    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .local v22, "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    move v7, v11

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->contentFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;[B[B[B[BII)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 51
    .local v0, "result":I
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->roomStillPublishable(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Z

    move-result v1

    if-nez v1, :cond_c

    const/4 v1, 0x0

    return-object v1

    .line 52
    :cond_c
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    .line 46
    .end local v0    # "result":I
    :cond_d
    const/4 v1, 0x0

    return-object v1

    .line 25
    .end local v12    # "specialTilesRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v13    # "mapSpan":I
    .end local v14    # "roomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v15    # "bottomRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v17    # "memory":Ljava/util/Map;
    .end local v18    # "specialTileCountRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    .end local v19    # "count":I
    .end local v20    # "countBytes":[B
    .end local v21    # "ranges":Ljava/util/List;
    .end local v22    # "topRange":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$ReadRange;
    :cond_e
    const/4 v1, 0x0

    :goto_3
    return-object v1
.end method
