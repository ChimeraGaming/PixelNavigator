.class public final Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;
.super Ljava/lang/Object;
.source "GbaEncounterSurfaceReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGbaEncounterSurfaceReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GbaEncounterSurfaceReader.kt\ncom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,153:1\n1#2:154\n12574#3,2:155\n381#4,7:157\n*S KotlinDebug\n*F\n+ 1 GbaEncounterSurfaceReader.kt\ncom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader\n*L\n60#1:155,2\n103#1:157,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0008\u0010\n\u0002\u0010\u0012\n\u0002\u0008\u0006\u0018\u0000 22\u00020\u0001:\u000212BS\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u000e\u0008\u0002\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u000c\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u000e\u0012\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u000e\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J)\u0010\u001d\u001a\u0004\u0018\u00010\u001a2\u0006\u0010\u001e\u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020\u00072\n\u0008\u0002\u0010 \u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010!J\u0012\u0010\"\u001a\u0004\u0018\u00010\u00142\u0006\u0010#\u001a\u00020\u0005H\u0002J\u0017\u0010$\u001a\u0004\u0018\u00010\u00052\u0006\u0010%\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010&J \u0010\'\u001a\u00020\u00072\u0006\u0010(\u001a\u00020\u00142\u0006\u0010\u001e\u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020\u0007H\u0002J\u0010\u0010)\u001a\u00020\u000e2\u0006\u0010*\u001a\u00020\u0005H\u0002J\u0018\u0010+\u001a\u00020\u00072\u0006\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\u0007H\u0002J\u0018\u0010/\u001a\u00020\u00072\u0006\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\u0007H\u0002J\u0018\u00100\u001a\u00020\u00052\u0006\u0010,\u001a\u00020-2\u0006\u0010.\u001a\u00020\u0007H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0007\u0018\u00010\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\u0018R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00070\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "mapHeaderAddress",
        "",
        "primaryMetatileCount",
        "",
        "metatileMask",
        "tilesetFormat",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;",
        "landEncounterBehaviors",
        "",
        "detectAdjacentFishing",
        "",
        "fishingRequiresFacing",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZ)V",
        "cachedMapIdentity",
        "cachedLayout",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;",
        "cachedPosition",
        "Lkotlin/Pair;",
        "cachedFacingDirection",
        "Ljava/lang/Integer;",
        "cachedSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "behaviorCache",
        "",
        "read",
        "x",
        "y",
        "facingDirection",
        "(IILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "loadLayout",
        "pointer",
        "attributesPointer",
        "tileset",
        "(J)Ljava/lang/Long;",
        "behaviorAt",
        "layout",
        "isRomPointer",
        "value",
        "u16",
        "bytes",
        "",
        "offset",
        "i32",
        "u32",
        "Layout",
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
.field private static final CARDINALS:[Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Companion;

.field private static final DEFAULT_LAND_ENCOUNTER_BEHAVIORS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final FACING_DELTAS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final FISHABLE_BEHAVIORS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAP_HEADER_SIZE:I = 0x1c

.field private static final MAP_LAYOUT_SIZE:I = 0x18

.field private static final MAP_TYPE_OFFSET:I = 0x17

.field private static final MAP_TYPE_UNDERGROUND:I = 0x4

.field private static final WATER_ENCOUNTER_BEHAVIORS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final behaviorCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private cachedFacingDirection:Ljava/lang/Integer;

.field private cachedLayout:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

.field private cachedMapIdentity:J

.field private cachedPosition:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private cachedSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final detectAdjacentFishing:Z

.field private final fishingRequiresFacing:Z

.field private final landEncounterBehaviors:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mapHeaderAddress:J

.field private final metatileMask:I

.field private final primaryMetatileCount:I

.field private final tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->Companion:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Companion;

    .line 141
    const/4 v0, 0x4

    new-array v1, v0, [Lkotlin/Pair;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v1, v2

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v1, v5

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x2

    .line 144
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 141
    aput-object v7, v1, v8

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v10, 0x3

    .line 145
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 141
    aput-object v7, v1, v10

    sput-object v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->CARDINALS:[Lkotlin/Pair;

    .line 142
    nop

    .line 143
    new-array v1, v0, [Lkotlin/Pair;

    invoke-static {v3, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v1, v2

    .line 144
    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v1, v5

    .line 143
    nop

    .line 145
    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    invoke-static {v11, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v1, v8

    .line 143
    nop

    .line 146
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v6, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v1, v10

    .line 143
    nop

    .line 142
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->FACING_DELTAS:Ljava/util/Map;

    .line 148
    const/4 v1, 0x7

    new-array v3, v1, [Ljava/lang/Integer;

    aput-object v9, v3, v2

    aput-object v11, v3, v5

    const/4 v4, 0x6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v8

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v10

    const/16 v7, 0xb

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v0

    const/16 v7, 0x24

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x5

    aput-object v7, v3, v9

    const/16 v7, 0x25

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v4

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    sput-object v3, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->DEFAULT_LAND_ENCOUNTER_BEHAVIORS:Ljava/util/Set;

    .line 149
    new-array v3, v4, [Ljava/lang/Integer;

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v3, v2

    const/16 v11, 0x11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v3, v5

    const/16 v12, 0x12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v3, v8

    const/16 v13, 0x15

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v3, v10

    const/16 v14, 0x22

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    aput-object v14, v3, v0

    const/16 v15, 0x28

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v3, v9

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    sput-object v3, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->WATER_ENCOUNTER_BEHAVIORS:Ljava/util/Set;

    .line 150
    new-array v3, v6, [Ljava/lang/Integer;

    aput-object v7, v3, v2

    aput-object v11, v3, v5

    aput-object v12, v3, v8

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v10

    aput-object v13, v3, v0

    const/16 v0, 0x19

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v3, v9

    aput-object v14, v3, v4

    aput-object v15, v3, v1

    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->FISHABLE_BEHAVIORS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZ)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "mapHeaderAddress"    # J
    .param p4, "primaryMetatileCount"    # I
    .param p5, "metatileMask"    # I
    .param p6, "tilesetFormat"    # Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;
    .param p7, "landEncounterBehaviors"    # Ljava/util/Set;
    .param p8, "detectAdjacentFishing"    # Z
    .param p9, "fishingRequiresFacing"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "JII",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;ZZ)V"
        }
    .end annotation

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tilesetFormat"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "landEncounterBehaviors"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 21
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J

    .line 22
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->primaryMetatileCount:I

    .line 23
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->metatileMask:I

    .line 24
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 25
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    .line 26
    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->detectAdjacentFishing:Z

    .line 27
    iput-boolean p9, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->fishingRequiresFacing:Z

    .line 34
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->behaviorCache:Ljava/util/Map;

    .line 19
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 12

    .line 19
    move/from16 v0, p10

    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_0

    .line 25
    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->DEFAULT_LAND_ENCOUNTER_BEHAVIORS:Ljava/util/Set;

    move-object v9, v1

    goto :goto_0

    .line 19
    :cond_0
    move-object/from16 v9, p7

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    .line 26
    const/4 v1, 0x1

    move v10, v1

    goto :goto_1

    .line 19
    :cond_1
    move/from16 v10, p8

    :goto_1
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_2

    .line 27
    const/4 v0, 0x0

    move v11, v0

    goto :goto_2

    .line 19
    :cond_2
    move/from16 v11, p9

    :goto_2
    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v2 .. v11}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZ)V

    .line 28
    return-void
.end method

.method private final attributesPointer(J)Ljava/lang/Long;
    .locals 7
    .param p1, "tileset"    # J

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->getAttributesPointerOffset()J

    move-result-wide v1

    add-long/2addr v1, p1

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 94
    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 93
    nop

    .line 94
    move-object v2, v0

    .line 154
    .local v2, "it":[B
    const/4 v4, 0x0

    .line 94
    .local v4, "$i$a$-takeIf-GbaEncounterSurfaceReader$attributesPointer$bytes$1":I
    array-length v5, v2

    const/4 v6, 0x0

    if-lt v5, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v6

    .end local v2    # "it":[B
    .end local v4    # "$i$a$-takeIf-GbaEncounterSurfaceReader$attributesPointer$bytes$1":I
    :goto_0
    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 93
    :goto_1
    if-eqz v0, :cond_3

    .line 95
    .local v0, "bytes":[B
    invoke-direct {p0, v0, v6}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    .line 154
    .local v3, "p0":J
    const/4 v5, 0x0

    .local v5, "$i$f$attributesPointer$stub_for_inlining":I
    const/4 v6, 0x0

    .line 95
    .local v6, "$i$a$-takeIf-GbaEncounterSurfaceReader$attributesPointer$1":I
    invoke-direct {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->isRomPointer(J)Z

    move-result v3

    .end local v3    # "p0":J
    .end local v5    # "$i$f$attributesPointer$stub_for_inlining":I
    .end local v6    # "$i$a$-takeIf-GbaEncounterSurfaceReader$attributesPointer$1":I
    if-eqz v3, :cond_2

    move-object v1, v2

    :cond_2
    return-object v1

    .line 94
    .end local v0    # "bytes":[B
    :cond_3
    return-object v1
.end method

.method private final behaviorAt(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;II)I
    .locals 22
    .param p1, "layout"    # Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    .param p2, "x"    # I
    .param p3, "y"    # I

    move-object/from16 v0, p0
    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J
    const-wide/32 v5, 0x2038210
    cmp-long v7, v3, v5
    if-nez v7, :monomyth_native_behavior_done
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    move/from16 v1, p2
    move/from16 v2, p3
    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->behavior(Ljava/lang/Object;II)I
    move-result v0
    return v0
    :monomyth_native_behavior_done

    .line 99
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v4, 0x0

    if-ltz v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getWidth()I

    move-result v5

    if-ge v1, v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    if-eqz v5, :cond_e

    if-ltz v2, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getHeight()I

    move-result v5

    if-ge v2, v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-nez v5, :cond_2

    const/4 v3, -0x1

    goto/16 :goto_c

    .line 100
    :cond_2
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getMap()J

    move-result-wide v7

    int-to-long v9, v2

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getWidth()I

    move-result v11

    int-to-long v11, v11

    mul-long/2addr v9, v11

    int-to-long v11, v1

    add-long/2addr v9, v11

    const-wide/16 v11, 0x2

    mul-long/2addr v9, v11

    add-long/2addr v7, v9

    const/4 v9, 0x2

    invoke-virtual {v5, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    .line 101
    if-eqz v5, :cond_d

    .line 100
    nop

    .line 101
    move-object v7, v5

    .line 154
    .local v7, "it":[B
    const/4 v8, 0x0

    .line 101
    .local v8, "$i$a$-takeIf-GbaEncounterSurfaceReader$behaviorAt$blockBytes$1":I
    array-length v10, v7

    if-lt v10, v9, :cond_3

    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    move v7, v4

    .end local v7    # "it":[B
    .end local v8    # "$i$a$-takeIf-GbaEncounterSurfaceReader$behaviorAt$blockBytes$1":I
    :goto_2
    if-eqz v7, :cond_4

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    .line 100
    :goto_3
    if-eqz v5, :cond_d

    .line 102
    .local v5, "blockBytes":[B
    invoke-direct {v0, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u16([BI)I

    move-result v7

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->metatileMask:I

    and-int/2addr v7, v9

    .line 103
    .local v7, "metatile":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->behaviorCache:Ljava/util/Map;

    .local v9, "$this$getOrPut$iv":Ljava/util/Map;
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .local v10, "key$iv":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 157
    .local v11, "$i$f$getOrPut":I
    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 158
    .local v12, "value$iv":Ljava/lang/Object;
    if-nez v12, :cond_c

    .line 159
    const/4 v13, 0x0

    .line 104
    .local v13, "$i$a$-getOrPut-GbaEncounterSurfaceReader$behaviorAt$1":I
    iget v14, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->primaryMetatileCount:I

    if-lt v7, v14, :cond_5

    const/4 v14, 0x1

    goto :goto_4

    :cond_5
    move v14, v4

    .line 105
    .local v14, "secondary":Z
    :goto_4
    if-eqz v14, :cond_6

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->primaryMetatileCount:I

    sub-int v15, v7, v15

    goto :goto_5

    :cond_6
    move v15, v7

    .line 106
    .local v15, "index":I
    :goto_5
    if-eqz v14, :cond_7

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getSecondaryAttributes()J

    move-result-wide v16

    goto :goto_6

    :cond_7
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getPrimaryAttributes()J

    move-result-wide v16

    .line 107
    .local v16, "table":J
    :goto_6
    nop

    .line 113
    nop

    .line 109
    nop

    .line 107
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move/from16 v19, v7

    .end local v7    # "metatile":I
    .local v19, "metatile":I
    int-to-long v6, v15

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->getAttributeStride()J

    move-result-wide v20

    mul-long v6, v6, v20

    add-long v6, v16, v6

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    move-object/from16 v21, v5

    .end local v5    # "blockBytes":[B
    .local v21, "blockBytes":[B
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->getAttributeStride()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v3, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 108
    if-eqz v3, :cond_b

    .line 107
    nop

    .line 108
    move-object v4, v3

    .line 154
    .local v4, "it":[B
    const/4 v5, 0x0

    .line 108
    .local v5, "$i$a$-takeIf-GbaEncounterSurfaceReader$behaviorAt$1$1":I
    array-length v6, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->getAttributeStride()J

    move-result-wide v7

    long-to-int v7, v7

    if-lt v6, v7, :cond_8

    const/16 v18, 0x1

    goto :goto_7

    :cond_8
    const/16 v18, 0x0

    .end local v4    # "it":[B
    .end local v5    # "$i$a$-takeIf-GbaEncounterSurfaceReader$behaviorAt$1$1":I
    :goto_7
    if-eqz v18, :cond_9

    move-object v8, v3

    goto :goto_8

    :cond_9
    const/4 v8, 0x0

    .line 109
    :goto_8
    if-eqz v8, :cond_b

    .line 107
    nop

    .line 109
    move-object v3, v8

    .local v3, "bytes":[B
    const/4 v4, 0x0

    .line 110
    .local v4, "$i$a$-let-GbaEncounterSurfaceReader$behaviorAt$1$2":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->getAttributeStride()J

    move-result-wide v5

    const-wide/16 v7, 0x4

    cmp-long v5, v5, v7

    if-nez v5, :cond_a

    const/4 v5, 0x0

    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v5

    long-to-int v5, v5

    goto :goto_9

    .line 111
    :cond_a
    const/4 v5, 0x0

    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u16([BI)I

    move-result v5

    .line 109
    .end local v3    # "bytes":[B
    .end local v4    # "$i$a$-let-GbaEncounterSurfaceReader$behaviorAt$1$2":I
    :goto_9
    nop

    .line 113
    nop

    .line 107
    nop

    .line 113
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->tilesetFormat:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->getBehaviorMask()I

    move-result v3

    and-int v6, v5, v3

    .line 107
    goto :goto_a

    .line 113
    :cond_b
    const/4 v6, -0x1

    .end local v13    # "$i$a$-getOrPut-GbaEncounterSurfaceReader$behaviorAt$1":I
    .end local v14    # "secondary":Z
    .end local v15    # "index":I
    .end local v16    # "table":J
    :goto_a
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 159
    nop

    .line 160
    .local v3, "answer$iv":Ljava/lang/Object;
    invoke-interface {v9, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    nop

    .end local v3    # "answer$iv":Ljava/lang/Object;
    goto :goto_b

    .line 163
    .end local v19    # "metatile":I
    .end local v21    # "blockBytes":[B
    .local v5, "blockBytes":[B
    .restart local v7    # "metatile":I
    :cond_c
    move-object/from16 v21, v5

    move/from16 v19, v7

    .end local v5    # "blockBytes":[B
    .end local v7    # "metatile":I
    .restart local v19    # "metatile":I
    .restart local v21    # "blockBytes":[B
    move-object v3, v12

    .line 158
    :goto_b
    nop

    .end local v9    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v10    # "key$iv":Ljava/lang/Object;
    .end local v11    # "$i$f$getOrPut":I
    .end local v12    # "value$iv":Ljava/lang/Object;
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 103
    return v3

    .line 101
    .end local v19    # "metatile":I
    .end local v21    # "blockBytes":[B
    :cond_d
    const/4 v3, -0x1

    return v3

    .line 99
    :cond_e
    const/4 v3, -0x1

    :goto_c
    return v3
.end method

.method private final i32([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 120
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private final hasTreFishingRod()Z
    .locals 11

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x203ae14

    const/16 v3, 0x8

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :tre_no_rod

    array-length v3, v0

    const/16 v4, 0x8

    if-lt v3, v4, :tre_no_rod

    const/4 v3, 0x0

    invoke-direct {p0, v0, v3}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v1

    const/4 v4, 0x4

    invoke-direct {p0, v0, v4}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u16([BI)I

    move-result v4

    if-lez v4, :tre_no_rod

    const/16 v5, 0x400

    if-gt v4, v5, :tre_no_rod

    const-wide/32 v5, 0x2000000

    cmp-long v7, v1, v5

    if-ltz v7, :tre_no_rod

    const-wide/32 v5, 0x2040000

    int-to-long v7, v4

    const-wide/16 v9, 0x4

    mul-long/2addr v7, v9

    add-long/2addr v7, v1

    cmp-long v3, v7, v5

    if-gtz v3, :tre_no_rod

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v5, v4, 0x4

    invoke-virtual {v0, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-eqz v0, :tre_no_rod

    array-length v5, v0

    mul-int/lit8 v6, v4, 0x4

    if-lt v5, v6, :tre_no_rod

    const/4 v5, 0x0

    :tre_rod_slot
    if-ge v5, v4, :tre_no_rod

    mul-int/lit8 v6, v5, 0x4

    invoke-direct {p0, v0, v6}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u16([BI)I

    move-result v6

    const/16 v7, 0x362

    if-lt v6, v7, :tre_next_rod_slot

    const/16 v7, 0x364

    if-gt v6, v7, :tre_next_rod_slot

    const/4 v0, 0x1

    return v0

    :tre_next_rod_slot
    add-int/lit8 v5, v5, 0x1

    goto :tre_rod_slot

    :tre_no_rod
    const/4 v0, 0x0

    return v0
.end method

.method private final isRomPointer(J)Z
    .locals 4
    .param p1, "value"    # J

    .line 117
    const-wide/32 v0, 0x8000000

    cmp-long v0, v0, p1

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    const-wide/32 v2, 0xa000000

    cmp-long v0, p1, v2

    if-gez v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private final loadLayout(J)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    .locals 23
    .param p1, "pointer"    # J

    .line 77
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v2, 0x18

    move-wide/from16 v3, p1

    invoke-virtual {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v5, 0x0

    if-eqz v1, :cond_b

    move-object v6, v1

    .line 154
    .local v6, "it":[B
    const/4 v7, 0x0

    .line 77
    .local v7, "$i$a$-takeIf-GbaEncounterSurfaceReader$loadLayout$bytes$1":I
    array-length v8, v6

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-lt v8, v2, :cond_0

    move v2, v9

    goto :goto_0

    :cond_0
    move v2, v10

    .end local v6    # "it":[B
    .end local v7    # "$i$a$-takeIf-GbaEncounterSurfaceReader$loadLayout$bytes$1":I
    :goto_0
    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v5

    :goto_1
    if-nez v1, :cond_2

    goto/16 :goto_6

    .line 78
    .local v1, "bytes":[B
    :cond_2
    invoke-direct {v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->i32([BI)I

    move-result v2

    .line 79
    .local v2, "width":I
    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->i32([BI)I

    move-result v6

    .line 80
    .local v6, "height":I
    const/16 v7, 0xc

    invoke-direct {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v7

    .line 81
    .local v7, "map":J
    const/16 v11, 0x10

    invoke-direct {v0, v1, v11}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v14

    .line 82
    .local v14, "primary":J
    const/16 v11, 0x14

    invoke-direct {v0, v1, v11}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v12

    .line 83
    .local v12, "secondary":J
    const/16 v11, 0x401

    if-gt v9, v2, :cond_3

    if-ge v2, v11, :cond_3

    move/from16 v16, v9

    goto :goto_2

    :cond_3
    move/from16 v16, v10

    :goto_2
    if-eqz v16, :cond_a

    if-gt v9, v6, :cond_4

    if-ge v6, v11, :cond_4

    move v11, v9

    goto :goto_3

    :cond_4
    move v11, v10

    :goto_3
    if-eqz v11, :cond_a

    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->isRomPointer(J)Z

    move-result v11

    if-eqz v11, :cond_a

    .line 84
    invoke-direct {v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->isRomPointer(J)Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-direct {v0, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->isRomPointer(J)Z

    move-result v11

    if-nez v11, :cond_5

    move-wide v9, v12

    move-wide/from16 v21, v14

    goto :goto_5

    .line 86
    :cond_5
    invoke-direct {v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->attributesPointer(J)Ljava/lang/Long;

    move-result-object v11

    if-eqz v11, :cond_8

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    .line 87
    .local v16, "primaryAttributes":J
    invoke-direct {v0, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->attributesPointer(J)Ljava/lang/Long;

    move-result-object v11

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    .line 88
    .local v18, "secondaryAttributes":J
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v10, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J

    const-wide/16 v21, 0x17

    add-long v10, v10, v21

    invoke-virtual {v5, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-static {v5}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    and-int/lit16 v10, v5, 0xff

    move/from16 v20, v10

    goto :goto_4

    :cond_6
    const/16 v20, 0x0

    .line 89
    .local v20, "header":I
    :goto_4
    new-instance v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    move-object v11, v5

    move-wide v9, v12

    .end local v12    # "secondary":J
    .local v9, "secondary":J
    move v12, v2

    move v13, v6

    move-wide/from16 v21, v14

    .end local v14    # "primary":J
    .local v21, "primary":J
    move-wide v14, v7

    invoke-direct/range {v11 .. v20}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;-><init>(IIJJJI)V

    return-object v5

    .line 87
    .end local v9    # "secondary":J
    .end local v18    # "secondaryAttributes":J
    .end local v20    # "header":I
    .end local v21    # "primary":J
    .restart local v12    # "secondary":J
    .restart local v14    # "primary":J
    :cond_7
    return-object v5

    .line 86
    .end local v16    # "primaryAttributes":J
    :cond_8
    return-object v5

    .line 84
    :cond_9
    move-wide v9, v12

    move-wide/from16 v21, v14

    .end local v12    # "secondary":J
    .end local v14    # "primary":J
    .restart local v9    # "secondary":J
    .restart local v21    # "primary":J
    goto :goto_5

    .line 83
    .end local v9    # "secondary":J
    .end local v21    # "primary":J
    .restart local v12    # "secondary":J
    .restart local v14    # "primary":J
    :cond_a
    move-wide v9, v12

    move-wide/from16 v21, v14

    .line 85
    .end local v12    # "secondary":J
    .end local v14    # "primary":J
    .restart local v9    # "secondary":J
    .restart local v21    # "primary":J
    :goto_5
    return-object v5

    .line 77
    .end local v1    # "bytes":[B
    .end local v2    # "width":I
    .end local v6    # "height":I
    .end local v7    # "map":J
    .end local v9    # "secondary":J
    .end local v21    # "primary":J
    :cond_b
    :goto_6
    return-object v5
.end method

.method public static synthetic read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 0

    .line 36
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read(IILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object p0

    return-object p0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 119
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
    .locals 7
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 122
    aget-byte v0, p1, p2

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 123
    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 122
    or-long/2addr v0, v4

    .line 124
    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 122
    or-long/2addr v0, v4

    .line 125
    add-int/lit8 v4, p2, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 122
    or-long/2addr v0, v2

    .line 125
    return-wide v0
.end method


# virtual methods
.method private final hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z
    .locals 9

    const/4 v1, 0x0

    if-ltz p2, :water_blue_metatile_done

    if-ltz p3, :water_blue_metatile_done

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getWidth()I

    move-result v2

    if-ge p2, v2, :water_blue_metatile_done

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getHeight()I

    move-result v2

    if-ge p3, v2, :water_blue_metatile_done

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getMap()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getWidth()I

    move-result v2

    mul-int v2, v2, p3

    add-int/2addr v2, p2

    mul-int/lit8 v2, v2, 0x2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x2

    invoke-virtual {v2, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :water_blue_metatile_done

    array-length v2, v0

    if-lt v2, v3, :water_blue_metatile_done

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u16([BI)I

    move-result v2

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->metatileMask:I

    and-int/2addr v2, v3

    or-int/2addr v2, p4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    :water_blue_metatile_done
    return v1
.end method

.method private final hasFishingWaterNearby(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;II)Z
    .locals 3

    const/high16 v0, 0x20000

    add-int/lit8 v1, p2, -0x1

    invoke-direct {p0, p1, v1, p3, v0}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z

    move-result v2

    if-nez v2, :water_blue_fishing_found

    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, p1, v1, p3, v0}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z

    move-result v2

    if-nez v2, :water_blue_fishing_found

    add-int/lit8 v1, p3, -0x1

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z

    move-result v2

    if-nez v2, :water_blue_fishing_found

    add-int/lit8 v1, p3, 0x1

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z

    move-result v2

    :water_blue_fishing_found
    return v2
.end method

.method public final read(IILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .locals 22
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "facingDirection"    # Ljava/lang/Integer;

    .line 37
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 38
    .local v3, "position":Lkotlin/Pair;
    move-object/from16 v4, p3

    .line 154
    .local v4, "it":Ljava/lang/Integer;
    const/4 v5, 0x0

    .line 38
    .local v5, "$i$a$-takeIf-GbaEncounterSurfaceReader$read$relevantFacingDirection$1":I
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->fishingRequiresFacing:Z

    .end local v4    # "it":Ljava/lang/Integer;
    .end local v5    # "$i$a$-takeIf-GbaEncounterSurfaceReader$read$relevantFacingDirection$1":I
    const/4 v5, 0x0

    if-eqz v4, :cond_0

    move-object/from16 v4, p3

    goto :goto_0

    :cond_0
    move-object v4, v5

    .line 39
    .local v4, "relevantFacingDirection":Ljava/lang/Integer;
    :goto_0
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-wide v7, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J

    const/16 v9, 0x1c

    invoke-virtual {v6, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-eqz v6, :cond_11

    move-object v7, v6

    .line 154
    .local v7, "it":[B
    const/4 v8, 0x0

    .line 39
    .local v8, "$i$a$-takeIf-GbaEncounterSurfaceReader$read$header$1":I
    array-length v10, v7

    const/4 v12, 0x0

    if-lt v10, v9, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    move v7, v12

    .end local v7    # "it":[B
    .end local v8    # "$i$a$-takeIf-GbaEncounterSurfaceReader$read$header$1":I
    :goto_1
    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    move-object v6, v5

    :goto_2
    if-nez v6, :cond_3

    goto/16 :goto_7

    .line 41
    .local v6, "header":[B
    :cond_3
    invoke-direct {v0, v6, v12}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->u32([BI)J

    move-result-wide v7

    .line 42
    .local v7, "layoutPointer":J
    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->isRomPointer(J)Z

    move-result v9

    if-nez v9, :cond_4

    return-object v5

    .line 43
    :cond_4
    const/16 v9, 0x17

    aget-byte v9, v6, v9

    int-to-long v9, v9

    const/16 v13, 0x20

    shl-long/2addr v9, v13

    xor-long/2addr v9, v7

    .line 44
    .local v9, "mapIdentity":J
    iget-wide v13, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedMapIdentity:J

    cmp-long v13, v9, v13

    if-eqz v13, :cond_6

    .line 45
    invoke-direct {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->loadLayout(J)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    move-result-object v13

    if-nez v13, :cond_5

    return-object v5

    .line 46
    .local v13, "layout":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    :cond_5
    iput-object v13, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedLayout:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    .line 47
    iput-wide v9, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedMapIdentity:J

    .line 48
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedPosition:Lkotlin/Pair;

    .line 49
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedFacingDirection:Ljava/lang/Integer;

    .line 50
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->behaviorCache:Ljava/util/Map;

    invoke-interface {v14}, Ljava/util/Map;->clear()V

    .line 52
    .end local v13    # "layout":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    :cond_6
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedPosition:Lkotlin/Pair;

    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedFacingDirection:Ljava/lang/Integer;

    invoke-static {v4, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_7

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    return-object v5

    .line 53
    :cond_7
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedLayout:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    if-nez v13, :cond_8

    return-object v5

    .line 54
    .restart local v13    # "layout":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    :cond_8
    invoke-direct {v0, v13, v1, v2}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->behaviorAt(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;II)I

    move-result v14

    .line 55
    .local v14, "current":I
    iget-boolean v15, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->fishingRequiresFacing:Z

    if-eqz v15, :cond_a

    .line 56
    sget-object v15, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->FACING_DELTAS:Ljava/util/Map;

    invoke-interface {v15, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lkotlin/Pair;

    if-eqz v15, :cond_9

    .line 154
    const/16 v16, 0x0

    .line 56
    .local v16, "$i$a$-let-GbaEncounterSurfaceReader$read$fishableWaterAhead$1":I
    invoke-virtual {v15}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v17

    .local v17, "dx":I
    invoke-virtual {v15}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .line 57
    .local v15, "dy":I
    sget-object v12, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->FISHABLE_BEHAVIORS:Ljava/util/Set;

    add-int v5, v1, v17

    add-int v11, v2, v15

    invoke-direct {v0, v13, v5, v11}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->behaviorAt(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;II)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v12, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    .line 56
    .end local v15    # "dy":I
    .end local v16    # "$i$a$-let-GbaEncounterSurfaceReader$read$fishableWaterAhead$1":I
    .end local v17    # "dx":I
    nop

    .line 58
    nop

    .line 56
    const/4 v11, 0x1

    if-ne v5, v11, :cond_9

    move-object/from16 v21, v6

    goto :goto_4

    :cond_9
    move-object/from16 v21, v6

    const/4 v11, 0x0

    goto :goto_4

    .line 60
    :cond_a
    const/4 v11, 0x1

    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->CARDINALS:[Lkotlin/Pair;

    .local v5, "$this$any$iv":[Ljava/lang/Object;
    const/4 v12, 0x0

    .line 155
    .local v12, "$i$f$any":I
    array-length v15, v5

    const/4 v11, 0x0

    :goto_3
    if-ge v11, v15, :cond_c

    aget-object v16, v5, v11

    .local v16, "element$iv":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 60
    .local v17, "$i$a$-any-GbaEncounterSurfaceReader$read$fishableWaterAhead$2":I
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->intValue()I

    move-result v18

    .local v18, "dx":I
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/Number;

    invoke-virtual/range {v19 .. v19}, Ljava/lang/Number;->intValue()I

    move-result v19

    move-object/from16 v20, v5

    .end local v5    # "$this$any$iv":[Ljava/lang/Object;
    .local v19, "dy":I
    .local v20, "$this$any$iv":[Ljava/lang/Object;
    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->FISHABLE_BEHAVIORS:Ljava/util/Set;

    move-object/from16 v21, v6

    .end local v6    # "header":[B
    .local v21, "header":[B
    add-int v6, v1, v18

    add-int v1, v2, v19

    invoke-direct {v0, v13, v6, v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->behaviorAt(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 155
    .end local v17    # "$i$a$-any-GbaEncounterSurfaceReader$read$fishableWaterAhead$2":I
    .end local v18    # "dx":I
    .end local v19    # "dy":I
    if-eqz v1, :cond_b

    const/4 v11, 0x1

    goto :goto_4

    .end local v16    # "element$iv":Ljava/lang/Object;
    :cond_b
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, p1

    move-object/from16 v5, v20

    move-object/from16 v6, v21

    goto :goto_3

    .line 156
    .end local v20    # "$this$any$iv":[Ljava/lang/Object;
    .end local v21    # "header":[B
    .restart local v5    # "$this$any$iv":[Ljava/lang/Object;
    .restart local v6    # "header":[B
    :cond_c
    move-object/from16 v20, v5

    move-object/from16 v21, v6

    .end local v5    # "$this$any$iv":[Ljava/lang/Object;
    .end local v6    # "header":[B
    .restart local v20    # "$this$any$iv":[Ljava/lang/Object;
    .restart local v21    # "header":[B
    const/4 v11, 0x0

    .line 55
    .end local v12    # "$i$f$any":I
    .end local v20    # "$this$any$iv":[Ljava/lang/Object;
    :goto_4
    move v1, v11

    .line 62
    .local v1, "fishableWaterAhead":Z
    nop

    .line 63
    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->WATER_ENCOUNTER_BEHAVIORS:Ljava/util/Set;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :water_blue_water_behavior_done

    const/16 v6, 0x22

    if-ne v14, v6, :water_blue_water_behavior_done

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    const/4 v12, -0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :water_blue_water_behavior_done

    const/4 v5, 0x0

    :water_blue_water_behavior_done
    if-nez v5, :tre_seaweed_checked

    const/16 v6, 0x2a

    if-ne v14, v6, :tre_seaweed_checked

    iget-wide v6, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J

    const-wide/32 v9, 0x20382d8

    cmp-long v18, v6, v9

    if-nez v18, :tre_seaweed_checked

    const/4 v5, 0x1

    :tre_seaweed_checked
    if-nez v5, :water_blue_water_checked

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    const/4 v12, -0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :water_blue_water_checked

    move/from16 v6, p1

    move/from16 v12, p2

    const/high16 v15, 0x30000

    invoke-direct {v0, v13, v6, v12, v15}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z

    move-result v5

    :water_blue_water_checked
    if-eqz v5, :cond_d

    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->WATER:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    goto :goto_6

    .line 64
    :cond_d
    iget-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->detectAdjacentFishing:Z

    if-eqz v5, :cond_e

    if-eqz v1, :cond_e

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J

    const-wide/32 v7, 0x20382d8

    cmp-long v18, v5, v7

    if-nez v18, :tre_fishing_allowed

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasTreFishingRod()Z

    move-result v5

    if-eqz v5, :cond_e

    :tre_fishing_allowed
    .line 65
    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->FISHING:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    goto :goto_6

    .line 66
    :cond_e
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :water_blue_no_fishing

    move/from16 v6, p1

    move/from16 v12, p2

    invoke-direct {v0, v13, v6, v12}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasFishingWaterNearby(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;II)Z

    move-result v5

    if-eqz v5, :water_blue_no_fishing

    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->FISHING:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    goto :goto_6

    :water_blue_no_fishing
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :water_blue_land_checked

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->landEncounterBehaviors:Ljava/util/Set;

    const/4 v12, -0x1

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :water_blue_land_checked

    move/from16 v6, p1

    move/from16 v12, p2

    const/high16 v15, 0x10000

    invoke-direct {v0, v13, v6, v12, v15}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->hasMarkedMetatile(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;III)Z

    move-result v5

    :water_blue_land_checked
    if-nez v5, :cond_10

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->getMapType()I

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_f

    # TRE cave floors use encounter metatile behaviors, not the map type alone.
    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->mapHeaderAddress:J

    const-wide/32 v7, 0x20382d8

    cmp-long v18, v5, v7

    if-eqz v18, :cond_f

    goto :goto_5

    .line 68
    :cond_f
    const/4 v5, 0x0

    goto :goto_6

    .line 67
    :cond_10
    :goto_5
    sget-object v5, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 62
    :goto_6
    nop

    .line 70
    .local v5, "result":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedPosition:Lkotlin/Pair;

    .line 71
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedFacingDirection:Ljava/lang/Integer;

    .line 72
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->cachedSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 73
    return-object v5

    .line 40
    .end local v1    # "fishableWaterAhead":Z
    .end local v5    # "result":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v7    # "layoutPointer":J
    .end local v9    # "mapIdentity":J
    .end local v13    # "layout":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    .end local v14    # "current":I
    .end local v21    # "header":[B
    :cond_11
    :goto_7
    const/4 v1, 0x0

    return-object v1
.end method
