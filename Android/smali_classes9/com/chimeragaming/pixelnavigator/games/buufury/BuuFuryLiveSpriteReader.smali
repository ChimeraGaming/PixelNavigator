.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
.super Ljava/lang/Object;
.source "BuuFuryLiveSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryLiveSpriteReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryLiveSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,513:1\n774#2:514\n865#2,2:515\n1557#2:517\n1628#2,3:518\n1557#2:521\n1628#2,3:522\n2632#2,3:525\n1611#2,9:528\n1863#2:537\n1864#2:539\n1620#2:540\n774#2:541\n865#2,2:542\n1557#2:547\n1628#2,3:548\n774#2:551\n865#2,2:552\n1557#2:554\n1628#2,3:555\n1663#2,8:558\n1734#2,3:566\n1863#2,2:579\n1#3:538\n1#3:545\n13437#4:544\n13438#4:546\n13484#4,3:572\n381#5,3:569\n384#5,4:575\n*S KotlinDebug\n*F\n+ 1 BuuFuryLiveSpriteReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader\n*L\n64#1:514\n64#1:515,2\n67#1:517\n67#1:518,3\n69#1:521\n69#1:522,3\n86#1:525,3\n123#1:528,9\n123#1:537\n123#1:539\n123#1:540\n126#1:541\n126#1:542,2\n152#1:547\n152#1:548,3\n153#1:551\n153#1:552,2\n155#1:554\n155#1:555,3\n192#1:558,8\n204#1:566,3\n232#1:579,2\n123#1:538\n147#1:544\n147#1:546\n213#1:572,3\n211#1:569,3\n211#1:575,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u000f\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u0018\u0000 @2\u00020\u0001:\u0005<=>?@B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J*\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u000f0\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0012J\u000e\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0008J6\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u00122\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001c\u001a\u00020\u0012J>\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u001e0\u000e2\u0006\u0010\u0019\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u00122\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00122\u0006\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001c\u001a\u00020\u0012H\u0002J,\u0010\u001f\u001a\u0004\u0018\u00010\u000f2\u0006\u0010 \u001a\u00020\u001e2\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020\u00122\u0008\u0010$\u001a\u0004\u0018\u00010\"H\u0002J\u0018\u0010%\u001a\u00020\"2\u0006\u0010&\u001a\u00020\t2\u0006\u0010\'\u001a\u00020\"H\u0002J\u0012\u0010(\u001a\u0004\u0018\u00010\t2\u0006\u0010)\u001a\u00020\u0008H\u0002J\u0012\u0010*\u001a\u0004\u0018\u00010\"2\u0006\u0010\u0016\u001a\u00020\u0008H\u0002J \u0010+\u001a\u00020\"2\u0006\u0010,\u001a\u00020\u00082\u0006\u0010-\u001a\u00020\u00122\u0006\u0010.\u001a\u00020\u0012H\u0002J\u001a\u0010/\u001a\u0004\u0018\u00010\"2\u0006\u0010,\u001a\u00020\u00082\u0006\u00100\u001a\u00020\u0012H\u0002J&\u00101\u001a\u0010\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0012\u0018\u0001022\u0006\u00103\u001a\u00020\u00122\u0006\u00100\u001a\u00020\u0012H\u0002J\u0018\u00104\u001a\u00020\u00122\u0006\u00105\u001a\u00020\"2\u0006\u00106\u001a\u00020\u0012H\u0002J\u0018\u00107\u001a\u00020\u00082\u0006\u00105\u001a\u00020\"2\u0006\u00106\u001a\u00020\u0012H\u0002J\u0018\u00108\u001a\u00020\u00122\u0006\u00105\u001a\u00020\"2\u0006\u00106\u001a\u00020\u0012H\u0002J\u0018\u00109\u001a\u00020\u00122\u0006\u00105\u001a\u00020\"2\u0006\u00106\u001a\u00020\u0012H\u0002J\u0010\u0010:\u001a\u00020\u00122\u0006\u0010;\u001a\u00020\u0012H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006A"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "frameDataCache",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;",
        "frameBitmapCache",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;",
        "Landroid/graphics/Bitmap;",
        "refreshPositions",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
        "sprites",
        "originX",
        "",
        "originY",
        "hasActivePlayerActor",
        "",
        "pointer",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;",
        "playerWorldX",
        "playerWorldY",
        "mapWidth",
        "mapHeight",
        "readActorAnchors",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;",
        "decodeActor",
        "actor",
        "palette",
        "",
        "paletteHash",
        "liveGraphics",
        "compositeLiveGraphics",
        "frame",
        "graphics",
        "frameData",
        "framePointer",
        "readBlob",
        "decompress",
        "address",
        "outputSize",
        "kind",
        "readChunked",
        "size",
        "dimensions",
        "Lkotlin/Pair;",
        "shape",
        "u16",
        "bytes",
        "offset",
        "u32",
        "s32",
        "signedByte",
        "gbaColor",
        "value",
        "FrameData",
        "FramePart",
        "BitmapKey",
        "RemoteBitReader",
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
.field public static final ACTOR_ANIMATION_SET:I = 0x50
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_COUNT:J = 0x3001c50L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_FIXED_X:I = 0x1a0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_FIXED_Y:I = 0x1a4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_FRAME:I = 0x54
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_GRAPHICS_BUFFER:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_GRAPHICS_SIZE:I = 0x48
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_POINTERS:J = 0x3001c54L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_READ_SIZE:I = 0x1a8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$Companion;

.field public static final EWRAM_END:J = 0x203ffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EWRAM_LAST_ACTOR:J = 0x203fe57L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EWRAM_START:J = 0x2000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FRAME_HEADER_SIZE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FRAME_PART_SIZE:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_ACTORS:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_BITMAP_CACHE:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_FRAME_BYTES:I = 0x4000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_FRAME_DIMENSION:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_FRAME_PARTS:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_PALETTE_MEMORY:J = 0x5000200L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final PLAYER_POINTERS:[J

.field public static final READ_CHUNK:I = 0x300
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_END:J = 0x9ffffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_START:J = 0x8000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final frameBitmapCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final frameDataCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$GGJe-FGwsfp2v3YwWGHfTXr9-Nk(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->read$lambda$4(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NLpsO958z3vhMmRW5RWF7-OsgOE(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->read$lambda$5(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$Companion;

    .line 510
    const/4 v0, 0x2

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->PLAYER_POINTERS:[J

    return-void

    nop

    :array_0
    .array-data 8
        0x3001b94
        0x3001c34
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 55
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameDataCache:Ljava/util/Map;

    .line 56
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameBitmapCache:Ljava/util/Map;

    .line 33
    return-void
.end method

.method public static final synthetic access$getClient$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-object v0
.end method

.method public static final synthetic access$getPLAYER_POINTERS$cp()[J
    .locals 1

    .line 33
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->PLAYER_POINTERS:[J

    return-object v0
.end method

.method public static final synthetic access$u32(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;[BI)J
    .locals 2
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v0

    return-wide v0
.end method

.method private final compositeLiveGraphics(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;[B)[B
    .locals 20
    .param p1, "frame"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;
    .param p2, "graphics"    # [B

    .line 231
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [B

    .line 232
    .local v0, "indices":[B
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getParts()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 579
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;

    .local v5, "part":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;
    const/4 v6, 0x0

    .line 233
    .local v6, "$i$a$-forEach-BuuFuryLiveSpriteReader$compositeLiveGraphics$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x8

    .line 234
    .local v7, "widthTiles":I
    const/4 v8, 0x0

    .local v8, "y":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getHeight()I

    move-result v9

    :goto_1
    if-ge v8, v9, :cond_7

    const/4 v10, 0x0

    .local v10, "x":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getWidth()I

    move-result v11

    :goto_2
    if-ge v10, v11, :cond_6

    .line 235
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getX()I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getOffsetX()I

    move-result v13

    sub-int/2addr v12, v13

    add-int/2addr v12, v10

    .line 236
    .local v12, "destinationX":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getY()I

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getOffsetY()I

    move-result v14

    sub-int/2addr v13, v14

    add-int/2addr v13, v8

    .line 237
    .local v13, "destinationY":I
    const/4 v15, 0x1

    if-ltz v12, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getWidth()I

    move-result v14

    if-ge v12, v14, :cond_0

    move v14, v15

    goto :goto_3

    :cond_0
    const/4 v14, 0x0

    :goto_3
    if-eqz v14, :cond_5

    if-ltz v13, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getHeight()I

    move-result v14

    if-ge v13, v14, :cond_1

    move v14, v15

    goto :goto_4

    :cond_1
    const/4 v14, 0x0

    :goto_4
    if-nez v14, :cond_2

    goto :goto_7

    .line 238
    :cond_2
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getHFlip()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getWidth()I

    move-result v14

    sub-int/2addr v14, v15

    sub-int/2addr v14, v10

    goto :goto_5

    :cond_3
    move v14, v10

    .line 239
    .local v14, "sourceX":I
    :goto_5
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getVFlip()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getHeight()I

    move-result v16

    add-int/lit8 v16, v16, -0x1

    sub-int v16, v16, v8

    goto :goto_6

    :cond_4
    move/from16 v16, v8

    :goto_6
    move/from16 v15, v16

    .line 240
    .local v15, "sourceY":I
    div-int/lit8 v16, v15, 0x8

    mul-int v16, v16, v7

    div-int/lit8 v17, v14, 0x8

    add-int v16, v16, v17

    .line 241
    .local v16, "tile":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getBufferOffset()I

    move-result v17

    mul-int/lit8 v18, v16, 0x40

    add-int v17, v17, v18

    and-int/lit8 v18, v15, 0x7

    mul-int/lit8 v18, v18, 0x8

    add-int v17, v17, v18

    and-int/lit8 v18, v14, 0x7

    add-int v17, v17, v18

    .line 242
    .local v17, "address":I
    aget-byte v18, p2, v17

    .line 243
    .local v18, "paletteIndex":B
    if-eqz v18, :cond_5

    .line 244
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getWidth()I

    move-result v19

    mul-int v19, v19, v13

    add-int v19, v19, v12

    aput-byte v18, v0, v19

    .line 234
    .end local v12    # "destinationX":I
    .end local v13    # "destinationY":I
    .end local v14    # "sourceX":I
    .end local v15    # "sourceY":I
    .end local v16    # "tile":I
    .end local v17    # "address":I
    .end local v18    # "paletteIndex":B
    :cond_5
    :goto_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .end local v10    # "x":I
    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    .line 247
    .end local v8    # "y":I
    :cond_7
    nop

    .line 579
    .end local v5    # "part":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;
    .end local v6    # "$i$a$-forEach-BuuFuryLiveSpriteReader$compositeLiveGraphics$1":I
    .end local v7    # "widthTiles":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 580
    :cond_8
    nop

    .line 248
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    return-object v0
.end method

.method private final decodeActor(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;[BI[B)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .locals 22
    .param p1, "actor"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    .param p2, "palette"    # [B
    .param p3, "paletteHash"    # I
    .param p4, "liveGraphics"    # [B

    .line 201
    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getFrameKey()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameData(J)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 202
    .local v1, "frameData":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;
    :cond_0
    nop

    .line 208
    nop

    .line 203
    const/4 v3, 0x0

    if-eqz p4, :cond_6

    .line 202
    nop

    .line 203
    move-object/from16 v4, p4

    .local v4, "graphics":[B
    const/4 v5, 0x0

    .line 204
    .local v5, "$i$a$-takeIf-BuuFuryLiveSpriteReader$decodeActor$paletteIndices$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getParts()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 566
    .local v7, "$i$f$all":I
    instance-of v8, v6, Ljava/util/Collection;

    const/4 v9, 0x1

    if-eqz v8, :cond_1

    move-object v8, v6

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_1

    .line 567
    :cond_1
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;

    .local v11, "part":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;
    const/4 v12, 0x0

    .line 205
    .local v12, "$i$a$-all-BuuFuryLiveSpriteReader$decodeActor$paletteIndices$1$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getBufferOffset()I

    move-result v13

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getWidth()I

    move-result v14

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;->getHeight()I

    move-result v15

    mul-int/2addr v14, v15

    add-int/2addr v13, v14

    array-length v14, v4

    if-gt v13, v14, :cond_3

    move v11, v9

    goto :goto_0

    :cond_3
    move v11, v3

    .line 567
    .end local v11    # "part":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;
    .end local v12    # "$i$a$-all-BuuFuryLiveSpriteReader$decodeActor$paletteIndices$1$1":I
    :goto_0
    if-nez v11, :cond_2

    move v9, v3

    goto :goto_1

    .line 568
    .end local v10    # "element$iv":Ljava/lang/Object;
    :cond_4
    nop

    .line 206
    .end local v6    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$all":I
    :goto_1
    nop

    .line 203
    .end local v4    # "graphics":[B
    .end local v5    # "$i$a$-takeIf-BuuFuryLiveSpriteReader$decodeActor$paletteIndices$1":I
    if-eqz v9, :cond_5

    move-object/from16 v2, p4

    .line 208
    :cond_5
    if-eqz v2, :cond_6

    .line 202
    nop

    .line 208
    nop

    .line 545
    .local v2, "graphics":[B
    const/4 v4, 0x0

    .line 208
    .local v4, "$i$a$-let-BuuFuryLiveSpriteReader$decodeActor$paletteIndices$2":I
    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->compositeLiveGraphics(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;[B)[B

    move-result-object v2

    .line 202
    .end local v2    # "graphics":[B
    .end local v4    # "$i$a$-let-BuuFuryLiveSpriteReader$decodeActor$paletteIndices$2":I
    if-eqz v2, :cond_6

    goto :goto_2

    .line 209
    :cond_6
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getPaletteIndices()[B

    move-result-object v2

    .line 202
    :goto_2
    nop

    .line 210
    .local v2, "paletteIndices":[B
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getFrameKey()J

    move-result-wide v5

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v7

    move/from16 v8, p3

    invoke-direct {v4, v5, v6, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;-><init>(JII)V

    .line 211
    .local v4, "bitmapKey":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$BitmapKey;
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameBitmapCache:Ljava/util/Map;

    .local v5, "$this$getOrPut$iv":Ljava/util/Map;
    const/4 v6, 0x0

    .line 569
    .local v6, "$i$f$getOrPut":I
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 570
    .local v7, "value$iv":Ljava/lang/Object;
    if-nez v7, :cond_9

    .line 571
    const/4 v9, 0x0

    .line 212
    .local v9, "$i$a$-getOrPut-BuuFuryLiveSpriteReader$decodeActor$bitmap$1":I
    array-length v10, v2

    new-array v10, v10, [I

    .line 213
    .local v10, "pixels":[I
    move-object v11, v2

    .local v11, "$this$forEachIndexed$iv":[B
    const/4 v12, 0x0

    .line 572
    .local v12, "$i$f$forEachIndexed":I
    const/4 v13, 0x0

    .line 573
    .local v13, "index$iv":I
    array-length v14, v11

    :goto_3
    if-ge v3, v14, :cond_8

    aget-byte v15, v11, v3

    .local v15, "item$iv":B
    add-int/lit8 v16, v13, 0x1

    .local v13, "index":I
    .local v16, "index$iv":I
    move/from16 v17, v15

    .local v17, "raw":B
    const/16 v18, 0x0

    .line 214
    .local v18, "$i$a$-forEachIndexed-BuuFuryLiveSpriteReader$decodeActor$bitmap$1$1":I
    move-object/from16 v19, v2

    move/from16 v2, v17

    move/from16 v17, v6

    .end local v6    # "$i$f$getOrPut":I
    .local v2, "raw":B
    .local v17, "$i$f$getOrPut":I
    .local v19, "paletteIndices":[B
    and-int/lit16 v6, v2, 0xff

    .line 215
    .local v6, "paletteIndex":I
    if-eqz v6, :cond_7

    move/from16 v20, v2

    .end local v2    # "raw":B
    .local v20, "raw":B
    mul-int/lit8 v2, v6, 0x2

    move/from16 v21, v6

    move-object/from16 v6, p2

    .end local v6    # "paletteIndex":I
    .local v21, "paletteIndex":I
    invoke-direct {v0, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u16([BI)I

    move-result v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->gbaColor(I)I

    move-result v2

    aput v2, v10, v13

    goto :goto_4

    .end local v20    # "raw":B
    .end local v21    # "paletteIndex":I
    .restart local v2    # "raw":B
    .restart local v6    # "paletteIndex":I
    :cond_7
    move/from16 v20, v2

    move/from16 v21, v6

    move-object/from16 v6, p2

    .line 216
    .end local v2    # "raw":B
    .end local v6    # "paletteIndex":I
    .restart local v20    # "raw":B
    .restart local v21    # "paletteIndex":I
    :goto_4
    nop

    .line 573
    .end local v13    # "index":I
    .end local v18    # "$i$a$-forEachIndexed-BuuFuryLiveSpriteReader$decodeActor$bitmap$1$1":I
    .end local v20    # "raw":B
    .end local v21    # "paletteIndex":I
    nop

    .end local v15    # "item$iv":B
    add-int/lit8 v3, v3, 0x1

    move/from16 v13, v16

    move/from16 v6, v17

    move-object/from16 v2, v19

    goto :goto_3

    .line 574
    .end local v16    # "index$iv":I
    .end local v17    # "$i$f$getOrPut":I
    .end local v19    # "paletteIndices":[B
    .local v2, "paletteIndices":[B
    .local v6, "$i$f$getOrPut":I
    .local v13, "index$iv":I
    :cond_8
    move-object/from16 v19, v2

    move/from16 v17, v6

    move-object/from16 v6, p2

    .line 217
    .end local v2    # "paletteIndices":[B
    .end local v6    # "$i$f$getOrPut":I
    .end local v11    # "$this$forEachIndexed$iv":[B
    .end local v12    # "$i$f$forEachIndexed":I
    .end local v13    # "index$iv":I
    .restart local v17    # "$i$f$getOrPut":I
    .restart local v19    # "paletteIndices":[B
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getHeight()I

    move-result v3

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v2, v3, v11}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "createBitmap(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 571
    .end local v9    # "$i$a$-getOrPut-BuuFuryLiveSpriteReader$decodeActor$bitmap$1":I
    .end local v10    # "pixels":[I
    nop

    .line 575
    .local v2, "answer$iv":Ljava/lang/Object;
    invoke-interface {v5, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 576
    nop

    .end local v2    # "answer$iv":Ljava/lang/Object;
    goto :goto_5

    .line 578
    .end local v17    # "$i$f$getOrPut":I
    .end local v19    # "paletteIndices":[B
    .local v2, "paletteIndices":[B
    .restart local v6    # "$i$f$getOrPut":I
    :cond_9
    move-object/from16 v19, v2

    move/from16 v17, v6

    move-object/from16 v6, p2

    .end local v2    # "paletteIndices":[B
    .end local v6    # "$i$f$getOrPut":I
    .restart local v17    # "$i$f$getOrPut":I
    .restart local v19    # "paletteIndices":[B
    move-object v2, v7

    .line 570
    :goto_5
    nop

    .line 211
    .end local v5    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v7    # "value$iv":Ljava/lang/Object;
    .end local v17    # "$i$f$getOrPut":I
    check-cast v2, Landroid/graphics/Bitmap;

    .line 219
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .line 220
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getMapX()I

    move-result v5

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getOffsetX()I

    move-result v7

    add-int v10, v5, v7

    .line 221
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getMapY()I

    move-result v5

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getOffsetY()I

    move-result v7

    add-int v11, v5, v7

    .line 222
    nop

    .line 223
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->isPlayer()Z

    move-result v13

    .line 224
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getPointer()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    .line 225
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getOffsetX()I

    move-result v15

    .line 226
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;->getOffsetY()I

    move-result v16

    .line 219
    move-object v9, v3

    move-object v12, v2

    invoke-direct/range {v9 .. v16}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;-><init>(IILandroid/graphics/Bitmap;ZLjava/lang/Long;II)V

    return-object v3
.end method

.method private final decompress(JII)[B
    .locals 21
    .param p1, "address"    # J
    .param p3, "outputSize"    # I
    .param p4, "kind"    # I

    .line 328
    move/from16 v0, p3

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;

    move-object/from16 v2, p0

    move-wide/from16 v3, p1

    invoke-direct {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;J)V

    .line 329
    .local v1, "reader":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;
    new-array v5, v0, [B

    .line 330
    .local v5, "output":[B
    new-instance v6, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v6}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 331
    .local v6, "written":Lkotlin/jvm/internal/Ref$IntRef;
    const/16 v7, 0x8

    .line 332
    .local v7, "distanceBits":I
    move/from16 v8, p4

    .line 333
    .local v8, "literalBits":I
    const/4 v9, 0x0

    .line 334
    .local v9, "literalBase":I
    const/4 v10, 0x1

    .line 355
    .local v10, "lastDistance":I
    const/4 v11, 0x0

    .line 356
    .local v11, "terminated":Z
    const/4 v12, 0x0

    .line 357
    .local v12, "operations":I
    :goto_0
    const-string v13, "Failed requirement."

    if-nez v11, :cond_13

    add-int/lit8 v16, v12, 0x1

    .end local v12    # "operations":I
    .local v16, "operations":I
    const/high16 v14, 0x10000

    if-ge v12, v14, :cond_12

    .line 358
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v12

    if-eqz v12, :cond_0

    .line 359
    invoke-virtual {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v12

    add-int/2addr v12, v9

    invoke-static {v6, v0, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$append(Lkotlin/jvm/internal/Ref$IntRef;I[BI)V

    goto/16 :goto_6

    .line 360
    :cond_0
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v12

    const/4 v15, 0x2

    if-eqz v12, :cond_8

    .line 361
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$gamma(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;)I

    move-result v12

    .line 362
    .local v12, "code":I
    const/16 v18, 0x0

    .line 363
    .local v18, "distance":I
    const/16 v19, 0x0

    .line 364
    .local v19, "length":I
    if-ne v12, v15, :cond_1

    .line 365
    move v13, v10

    .line 366
    .end local v18    # "distance":I
    .local v13, "distance":I
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$gamma(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;)I

    move-result v14

    .end local v19    # "length":I
    .local v14, "length":I
    goto :goto_3

    .line 368
    .end local v13    # "distance":I
    .end local v14    # "length":I
    .restart local v18    # "distance":I
    .restart local v19    # "length":I
    :cond_1
    const/4 v15, 0x3

    if-lt v12, v15, :cond_2

    const/16 v20, 0x1

    goto :goto_1

    :cond_2
    const/16 v20, 0x0

    :goto_1
    if-eqz v20, :cond_7

    .line 369
    invoke-virtual {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v13

    add-int/lit8 v20, v12, -0x3

    shl-int v20, v20, v7

    add-int v13, v13, v20

    .line 370
    .end local v18    # "distance":I
    .restart local v13    # "distance":I
    move v10, v13

    .line 371
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$gamma(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;)I

    move-result v18

    .line 372
    .end local v19    # "length":I
    .local v18, "length":I
    nop

    .line 373
    if-lt v13, v14, :cond_3

    move v14, v15

    goto :goto_2

    .line 374
    :cond_3
    const/16 v14, 0x37ff

    if-lt v13, v14, :cond_4

    const/4 v14, 0x2

    goto :goto_2

    .line 375
    :cond_4
    const/16 v14, 0x27f

    if-lt v13, v14, :cond_5

    const/4 v14, 0x1

    goto :goto_2

    .line 376
    :cond_5
    const/16 v14, 0x7f

    if-gt v13, v14, :cond_6

    const/4 v14, 0x4

    goto :goto_2

    .line 377
    :cond_6
    const/4 v14, 0x0

    .line 372
    :goto_2
    add-int v14, v18, v14

    .line 380
    .end local v18    # "length":I
    .restart local v14    # "length":I
    :goto_3
    invoke-static {v6, v0, v5, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$copy(Lkotlin/jvm/internal/Ref$IntRef;I[BII)V

    move/from16 v12, v16

    .end local v12    # "code":I
    .end local v13    # "distance":I
    .end local v14    # "length":I
    goto :goto_0

    .line 368
    .restart local v12    # "code":I
    .local v18, "distance":I
    .restart local v19    # "length":I
    :cond_7
    new-instance v14, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v14, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v14

    .line 381
    .end local v12    # "code":I
    .end local v18    # "distance":I
    .end local v19    # "length":I
    :cond_8
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v12

    const/4 v13, 0x7

    if-nez v12, :cond_b

    .line 382
    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v12

    .line 383
    .local v12, "distance":I
    if-eqz v12, :cond_9

    .line 384
    move v10, v12

    .line 385
    const/4 v13, 0x2

    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v14

    add-int/2addr v14, v13

    invoke-static {v6, v0, v5, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$copy(Lkotlin/jvm/internal/Ref$IntRef;I[BII)V

    move/from16 v12, v16

    goto/16 :goto_0

    .line 387
    :cond_9
    const/4 v13, 0x2

    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v13

    .line 388
    .local v13, "code":I
    if-nez v13, :cond_a

    .line 389
    const/4 v11, 0x1

    .line 390
    move/from16 v12, v16

    goto/16 :goto_0

    .line 392
    :cond_a
    add-int/lit8 v14, v13, 0x3

    invoke-virtual {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v7

    move/from16 v12, v16

    .end local v12    # "distance":I
    .end local v13    # "code":I
    goto/16 :goto_0

    .line 395
    :cond_b
    const/4 v12, 0x4

    invoke-virtual {v1, v12}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v12

    const/4 v14, 0x1

    sub-int/2addr v12, v14

    .line 396
    .local v12, "shortCode":I
    nop

    .line 397
    if-nez v12, :cond_c

    const/4 v15, 0x0

    invoke-static {v6, v0, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$append(Lkotlin/jvm/internal/Ref$IntRef;I[BI)V

    goto :goto_6

    .line 398
    :cond_c
    const/4 v15, 0x0

    if-lez v12, :cond_d

    invoke-static {v6, v0, v5, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$copy(Lkotlin/jvm/internal/Ref$IntRef;I[BII)V

    goto :goto_6

    .line 399
    :cond_d
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v14

    const/16 v15, 0x8

    if-eqz v14, :cond_10

    .line 401
    :goto_4
    const/4 v13, 0x0

    :goto_5
    const/16 v14, 0x100

    if-ge v13, v14, :cond_e

    move v14, v13

    .line 545
    .local v14, "it":I
    const/16 v17, 0x0

    .line 401
    .local v17, "$i$a$-repeat-BuuFuryLiveSpriteReader$decompress$1":I
    invoke-virtual {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v2

    invoke-static {v6, v0, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress$append(Lkotlin/jvm/internal/Ref$IntRef;I[BI)V

    .end local v14    # "it":I
    .end local v17    # "$i$a$-repeat-BuuFuryLiveSpriteReader$decompress$1":I
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p0

    goto :goto_5

    .line 402
    :cond_e
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v2

    if-nez v2, :cond_f

    .line 357
    .end local v12    # "shortCode":I
    :goto_6
    move-object/from16 v2, p0

    move/from16 v12, v16

    goto/16 :goto_0

    .line 402
    .restart local v12    # "shortCode":I
    :cond_f
    move-object/from16 v2, p0

    goto :goto_4

    .line 405
    :cond_10
    const/4 v9, 0x0

    .line 406
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v2

    add-int/lit8 v8, v2, 0x7

    .line 407
    if-ne v8, v13, :cond_11

    invoke-virtual {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bits(I)I

    move-result v9

    move-object/from16 v2, p0

    move/from16 v12, v16

    .end local v12    # "shortCode":I
    goto/16 :goto_0

    .restart local v12    # "shortCode":I
    :cond_11
    move-object/from16 v2, p0

    move/from16 v12, v16

    goto/16 :goto_0

    .line 357
    .end local v12    # "shortCode":I
    :cond_12
    const/4 v14, 0x1

    move/from16 v12, v16

    goto :goto_7

    .end local v16    # "operations":I
    .local v12, "operations":I
    :cond_13
    const/4 v14, 0x1

    .line 412
    :goto_7
    if-eqz v11, :cond_14

    iget v2, v6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ne v2, v0, :cond_14

    goto :goto_8

    :cond_14
    const/4 v14, 0x0

    :goto_8
    if-eqz v14, :cond_15

    .line 413
    return-object v5

    .line 412
    :cond_15
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v2, v13}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private static final decompress$append(Lkotlin/jvm/internal/Ref$IntRef;I[BI)V
    .locals 2
    .param p0, "written"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p1, "$outputSize"    # I
    .param p2, "output"    # [B
    .param p3, "value"    # I

    .line 337
    iget v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ge v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 338
    iget v0, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    int-to-byte v1, p3

    aput-byte v1, p2, v0

    .line 339
    return-void

    .line 337
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final decompress$copy(Lkotlin/jvm/internal/Ref$IntRef;I[BII)V
    .locals 6
    .param p0, "written"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p1, "$outputSize"    # I
    .param p2, "output"    # [B
    .param p3, "distance"    # I
    .param p4, "length"    # I

    .line 342
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gt v1, p3, :cond_0

    iget v2, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-gt p3, v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz v2, :cond_1

    iget v2, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v2, p4

    if-gt v2, p1, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    move v2, v0

    :goto_1
    if-eqz v2, :cond_3

    .line 343
    nop

    :goto_2
    if-ge v0, p4, :cond_2

    move v2, v0

    .line 545
    .local v2, "it":I
    const/4 v3, 0x0

    .line 343
    .local v3, "$i$a$-repeat-BuuFuryLiveSpriteReader$decompress$copy$1":I
    iget v4, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v5, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int/2addr v5, p3

    aget-byte v5, p2, v5

    aput-byte v5, p2, v4

    iget v4, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/2addr v4, v1

    iput v4, p0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .end local v2    # "it":I
    .end local v3    # "$i$a$-repeat-BuuFuryLiveSpriteReader$decompress$copy$1":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 344
    :cond_2
    return-void

    .line 342
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed requirement."

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final decompress$gamma(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;)I
    .locals 6
    .param p0, "reader"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;

    .line 347
    const/4 v0, 0x0

    .local v0, "value":I
    const/4 v0, 0x1

    .line 348
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x1f

    if-ge v1, v2, :cond_1

    move v2, v1

    .local v2, "it":I
    const/4 v3, 0x0

    .line 349
    .local v3, "$i$a$-repeat-BuuFuryLiveSpriteReader$decompress$gamma$1":I
    shl-int/lit8 v4, v0, 0x1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v5

    or-int v0, v4, v5

    .line 350
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$RemoteBitReader;->bit()I

    move-result v4

    if-nez v4, :cond_0

    return v0

    .line 351
    :cond_0
    nop

    .line 348
    .end local v2    # "it":I
    .end local v3    # "$i$a$-repeat-BuuFuryLiveSpriteReader$decompress$gamma$1":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 352
    const-string v2, "invalid compressed gamma value"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final dimensions(II)Lkotlin/Pair;
    .locals 13
    .param p1, "shape"    # I
    .param p2, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 460
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/16 v5, 0x40

    .line 462
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 460
    const/16 v7, 0x10

    .line 462
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 460
    const/16 v9, 0x8

    .line 462
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 460
    const/16 v11, 0x20

    .line 462
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 460
    packed-switch p1, :pswitch_data_0

    .line 464
    const/4 v0, 0x0

    goto :goto_0

    .line 463
    :pswitch_0
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v10, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v10, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v8, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v12, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v0

    aget-object v0, v4, p2

    goto :goto_0

    .line 462
    :pswitch_1
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v12, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v12, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v6, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v4, v0

    aget-object v0, v4, p2

    goto :goto_0

    .line 461
    :pswitch_2
    filled-new-array {v9, v7, v11, v5}, [I

    move-result-object v0

    aget v0, v0, p2

    .line 545
    .local v0, "it":I
    const/4 v1, 0x0

    .line 461
    .local v1, "$i$a$-let-BuuFuryLiveSpriteReader$dimensions$1":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 465
    .end local v0    # "it":I
    .end local v1    # "$i$a$-let-BuuFuryLiveSpriteReader$dimensions$1":I
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final frameData(J)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;
    .locals 41
    .param p1, "framePointer"    # J

    .line 252
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameDataCache:Ljava/util/Map;

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;

    if-eqz v0, :cond_0

    .line 545
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;
    const/4 v4, 0x0

    .line 252
    .local v4, "$i$a$-let-BuuFuryLiveSpriteReader$frameData$1":I
    return-object v0

    .line 253
    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;
    .end local v4    # "$i$a$-let-BuuFuryLiveSpriteReader$frameData$1":I
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .local v0, "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    const/4 v4, 0x0

    .line 254
    .local v4, "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v6, 0x8

    invoke-virtual {v5, v2, v3, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    if-eqz v5, :cond_18

    .line 255
    .local v5, "header":[B
    const/4 v7, 0x0

    invoke-direct {v0, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v8

    long-to-int v8, v8

    .line 256
    .local v8, "partCount":I
    const/4 v9, 0x1

    if-gt v9, v8, :cond_1

    const/16 v10, 0x11

    if-ge v8, v10, :cond_1

    move v10, v9

    goto :goto_0

    :cond_1
    move v10, v7

    :goto_0
    if-eqz v10, :cond_17

    .line 257
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v11, v8, 0xc

    add-int/2addr v11, v6

    invoke-virtual {v10, v2, v3, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    if-eqz v10, :cond_16

    .line 259
    .local v10, "frame":[B
    const/4 v11, 0x4

    invoke-direct {v0, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->signedByte([BI)I

    move-result v11

    .line 260
    .local v11, "frameX":I
    const/4 v12, 0x5

    invoke-direct {v0, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->signedByte([BI)I

    move-result v12

    move/from16 v19, v12

    .line 261
    .local v19, "frameY":I
    const/4 v12, 0x6

    aget-byte v12, v10, v12

    and-int/lit16 v15, v12, 0xff

    .line 262
    .local v15, "frameWidth":I
    const/4 v12, 0x7

    aget-byte v12, v10, v12

    and-int/lit16 v14, v12, 0xff

    .line 263
    .local v14, "frameHeight":I
    const/16 v12, 0x81

    if-gt v9, v15, :cond_2

    if-ge v15, v12, :cond_2

    move v13, v9

    goto :goto_1

    :cond_2
    move v13, v7

    :goto_1
    if-eqz v13, :cond_15

    if-gt v9, v14, :cond_3

    if-ge v14, v12, :cond_3

    move v12, v9

    goto :goto_2

    :cond_3
    move v12, v7

    :goto_2
    if-eqz v12, :cond_15

    .line 266
    mul-int v12, v15, v14

    new-array v12, v12, [B

    move-object/from16 v20, v12

    .line 267
    .local v20, "indices":[B
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v8}, Ljava/util/ArrayList;-><init>(I)V

    move-object/from16 v21, v12

    .line 268
    .local v21, "parts":Ljava/util/ArrayList;
    const/4 v12, 0x0

    .line 269
    .local v12, "bufferOffset":I
    move/from16 v30, v12

    move v12, v7

    .end local v12    # "bufferOffset":I
    .local v30, "bufferOffset":I
    :goto_3
    if-ge v12, v8, :cond_14

    move v13, v12

    .local v13, "partIndex":I
    const/16 v16, 0x0

    .line 270
    .local v16, "$i$a$-repeat-BuuFuryLiveSpriteReader$frameData$decoded$1$1":I
    mul-int/lit8 v17, v13, 0xc

    add-int/lit8 v7, v17, 0x8

    .line 271
    .local v7, "part":I
    invoke-direct {v0, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->signedByte([BI)I

    move-result v17

    .line 272
    .local v17, "partX":I
    add-int/lit8 v9, v7, 0x1

    invoke-direct {v0, v10, v9}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->signedByte([BI)I

    move-result v9

    .line 273
    .local v9, "partY":I
    add-int/lit8 v22, v7, 0x2

    aget-byte v6, v10, v22

    and-int/lit16 v6, v6, 0xff

    .line 274
    .local v6, "declaredWidth":I
    add-int/lit8 v22, v7, 0x3

    aget-byte v2, v10, v22

    and-int/lit16 v2, v2, 0xff

    .line 275
    .local v2, "declaredHeight":I
    add-int/lit8 v3, v7, 0x4

    invoke-direct {v0, v10, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u16([BI)I

    move-result v3

    .line 276
    .local v3, "attr0":I
    move/from16 v32, v4

    .end local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .local v32, "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    add-int/lit8 v4, v7, 0x6

    invoke-direct {v0, v10, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u16([BI)I

    move-result v4

    .line 277
    .local v4, "attr1":I
    move-object/from16 v33, v5

    .end local v5    # "header":[B
    .local v33, "header":[B
    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_13

    .line 278
    ushr-int/lit8 v5, v3, 0xe

    and-int/lit8 v5, v5, 0x3

    ushr-int/lit8 v22, v4, 0xe

    move/from16 v34, v3

    .end local v3    # "attr0":I
    .local v34, "attr0":I
    and-int/lit8 v3, v22, 0x3

    invoke-direct {v0, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v3

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "width":I
    invoke-virtual {v3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 280
    .local v3, "height":I
    if-ne v6, v5, :cond_11

    if-ne v2, v3, :cond_11

    .line 281
    move/from16 v35, v2

    .end local v2    # "declaredHeight":I
    .local v35, "declaredHeight":I
    add-int/lit8 v2, v7, 0x8

    move/from16 v37, v6

    move/from16 v36, v7

    .end local v6    # "declaredWidth":I
    .end local v7    # "part":I
    .local v36, "part":I
    .local v37, "declaredWidth":I
    invoke-direct {v0, v10, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v6

    invoke-direct {v0, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->readBlob(J)[B

    move-result-object v2

    if-eqz v2, :cond_10

    .line 282
    .local v2, "graphics":[B
    array-length v6, v2

    mul-int v7, v5, v3

    if-lt v6, v7, :cond_f

    .line 283
    and-int/lit16 v6, v4, 0x1000

    if-eqz v6, :cond_4

    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    const/4 v6, 0x0

    .line 284
    .local v6, "hFlip":Z
    :goto_4
    and-int/lit16 v7, v4, 0x2000

    if-eqz v7, :cond_5

    const/4 v7, 0x1

    goto :goto_5

    :cond_5
    const/4 v7, 0x0

    .line 285
    .local v7, "vFlip":Z
    :goto_5
    move-object/from16 v38, v0

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .local v38, "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    move-object/from16 v0, v21

    check-cast v0, Ljava/util/Collection;

    move/from16 v39, v4

    .end local v4    # "attr1":I
    .local v39, "attr1":I
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;

    .line 286
    nop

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

    .line 292
    nop

    .line 285
    move-object/from16 v22, v4

    move/from16 v23, v17

    move/from16 v24, v9

    move/from16 v25, v5

    move/from16 v26, v3

    move/from16 v27, v6

    move/from16 v28, v7

    move/from16 v29, v30

    invoke-direct/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FramePart;-><init>(IIIIZZI)V

    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 294
    mul-int v0, v5, v3

    add-int v30, v30, v0

    .line 295
    div-int/lit8 v0, v5, 0x8

    .line 296
    .local v0, "widthTiles":I
    const/4 v4, 0x0

    .local v4, "y":I
    :goto_6
    if-ge v4, v3, :cond_e

    const/16 v22, 0x0

    move/from16 v23, v8

    move/from16 v8, v22

    .local v8, "x":I
    .local v23, "partCount":I
    :goto_7
    if-ge v8, v5, :cond_d

    .line 297
    sub-int v22, v17, v11

    move-object/from16 v24, v10

    .end local v10    # "frame":[B
    .local v24, "frame":[B
    add-int v10, v22, v8

    .line 298
    .local v10, "destinationX":I
    sub-int v22, v9, v19

    move/from16 v25, v9

    .end local v9    # "partY":I
    .local v25, "partY":I
    add-int v9, v22, v4

    .line 299
    .local v9, "destinationY":I
    if-ltz v10, :cond_6

    if-ge v10, v15, :cond_6

    const/16 v22, 0x1

    goto :goto_8

    :cond_6
    const/16 v22, 0x0

    :goto_8
    if-eqz v22, :cond_b

    if-ltz v9, :cond_7

    if-ge v9, v14, :cond_7

    const/16 v22, 0x1

    goto :goto_9

    :cond_7
    const/16 v22, 0x0

    :goto_9
    if-nez v22, :cond_8

    const/16 v31, 0x8

    goto :goto_c

    .line 300
    :cond_8
    if-eqz v6, :cond_9

    add-int/lit8 v22, v5, -0x1

    sub-int v22, v22, v8

    goto :goto_a

    :cond_9
    move/from16 v22, v8

    .line 301
    .local v22, "sourceX":I
    :goto_a
    if-eqz v7, :cond_a

    add-int/lit8 v26, v3, -0x1

    sub-int v26, v26, v4

    goto :goto_b

    :cond_a
    move/from16 v26, v4

    .line 302
    .local v26, "sourceY":I
    :goto_b
    div-int/lit8 v27, v26, 0x8

    mul-int v27, v27, v0

    div-int/lit8 v28, v22, 0x8

    add-int v27, v27, v28

    .line 303
    .local v27, "tile":I
    mul-int/lit8 v28, v27, 0x40

    and-int/lit8 v29, v26, 0x7

    const/16 v31, 0x8

    mul-int/lit8 v29, v29, 0x8

    add-int v28, v28, v29

    and-int/lit8 v29, v22, 0x7

    add-int v28, v28, v29

    .line 304
    .local v28, "address":I
    aget-byte v29, v2, v28

    .line 305
    .local v29, "paletteIndex":B
    if-eqz v29, :cond_c

    .line 306
    mul-int v40, v9, v15

    add-int v40, v40, v10

    aput-byte v29, v20, v40

    goto :goto_c

    .line 299
    .end local v22    # "sourceX":I
    .end local v26    # "sourceY":I
    .end local v27    # "tile":I
    .end local v28    # "address":I
    .end local v29    # "paletteIndex":B
    :cond_b
    const/16 v31, 0x8

    .line 296
    .end local v9    # "destinationY":I
    .end local v10    # "destinationX":I
    :cond_c
    :goto_c
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v10, v24

    move/from16 v9, v25

    goto :goto_7

    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .local v9, "partY":I
    .local v10, "frame":[B
    :cond_d
    move/from16 v25, v9

    move-object/from16 v24, v10

    const/16 v31, 0x8

    .end local v8    # "x":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    add-int/lit8 v4, v4, 0x1

    move/from16 v8, v23

    goto :goto_6

    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .local v8, "partCount":I
    .restart local v9    # "partY":I
    .restart local v10    # "frame":[B
    :cond_e
    move/from16 v23, v8

    move/from16 v25, v9

    move-object/from16 v24, v10

    const/16 v31, 0x8

    .line 309
    .end local v4    # "y":I
    .end local v8    # "partCount":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    nop

    .line 269
    .end local v0    # "widthTiles":I
    .end local v2    # "graphics":[B
    .end local v3    # "height":I
    .end local v5    # "width":I
    .end local v6    # "hFlip":Z
    .end local v7    # "vFlip":Z
    .end local v13    # "partIndex":I
    .end local v16    # "$i$a$-repeat-BuuFuryLiveSpriteReader$frameData$decoded$1$1":I
    .end local v17    # "partX":I
    .end local v25    # "partY":I
    .end local v34    # "attr0":I
    .end local v35    # "declaredHeight":I
    .end local v36    # "part":I
    .end local v37    # "declaredWidth":I
    .end local v39    # "attr1":I
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v2, p1

    move/from16 v6, v31

    move/from16 v4, v32

    move-object/from16 v5, v33

    move-object/from16 v0, v38

    const/4 v7, 0x0

    const/4 v9, 0x1

    goto/16 :goto_3

    .line 282
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .local v0, "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v2    # "graphics":[B
    .restart local v3    # "height":I
    .local v4, "attr1":I
    .restart local v5    # "width":I
    .restart local v8    # "partCount":I
    .restart local v9    # "partY":I
    .restart local v10    # "frame":[B
    .restart local v13    # "partIndex":I
    .restart local v16    # "$i$a$-repeat-BuuFuryLiveSpriteReader$frameData$decoded$1$1":I
    .restart local v17    # "partX":I
    .restart local v34    # "attr0":I
    .restart local v35    # "declaredHeight":I
    .restart local v36    # "part":I
    .restart local v37    # "declaredWidth":I
    :cond_f
    move-object/from16 v38, v0

    move/from16 v39, v4

    move/from16 v23, v8

    move/from16 v25, v9

    move-object/from16 v24, v10

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "attr1":I
    .end local v8    # "partCount":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v39    # "attr1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "short frame graphics"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 281
    .end local v2    # "graphics":[B
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v39    # "attr1":I
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v4    # "attr1":I
    .restart local v8    # "partCount":I
    .restart local v9    # "partY":I
    .restart local v10    # "frame":[B
    .restart local p1    # "framePointer":J
    :cond_10
    move-object/from16 v38, v0

    move/from16 v39, v4

    move/from16 v23, v8

    move/from16 v25, v9

    move-object/from16 v24, v10

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "attr1":I
    .end local v8    # "partCount":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v39    # "attr1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "frame graphics unavailable"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 280
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .end local v35    # "declaredHeight":I
    .end local v36    # "part":I
    .end local v37    # "declaredWidth":I
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v39    # "attr1":I
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .local v2, "declaredHeight":I
    .restart local v4    # "attr1":I
    .local v6, "declaredWidth":I
    .local v7, "part":I
    .restart local v8    # "partCount":I
    .restart local v9    # "partY":I
    .restart local v10    # "frame":[B
    .restart local p1    # "framePointer":J
    :cond_11
    move-object/from16 v38, v0

    move/from16 v35, v2

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v36, v7

    move/from16 v23, v8

    move/from16 v25, v9

    move-object/from16 v24, v10

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v2    # "declaredHeight":I
    .end local v4    # "attr1":I
    .end local v6    # "declaredWidth":I
    .end local v7    # "part":I
    .end local v8    # "partCount":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    .restart local v35    # "declaredHeight":I
    .restart local v36    # "part":I
    .restart local v37    # "declaredWidth":I
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v39    # "attr1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "frame part size mismatch"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 278
    .end local v3    # "height":I
    .end local v5    # "width":I
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .end local v35    # "declaredHeight":I
    .end local v36    # "part":I
    .end local v37    # "declaredWidth":I
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v39    # "attr1":I
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v2    # "declaredHeight":I
    .restart local v4    # "attr1":I
    .restart local v6    # "declaredWidth":I
    .restart local v7    # "part":I
    .restart local v8    # "partCount":I
    .restart local v9    # "partY":I
    .restart local v10    # "frame":[B
    .restart local p1    # "framePointer":J
    :cond_12
    move-object/from16 v38, v0

    move/from16 v35, v2

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v36, v7

    move/from16 v23, v8

    move/from16 v25, v9

    move-object/from16 v24, v10

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v2    # "declaredHeight":I
    .end local v4    # "attr1":I
    .end local v6    # "declaredWidth":I
    .end local v7    # "part":I
    .end local v8    # "partCount":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    .restart local v35    # "declaredHeight":I
    .restart local v36    # "part":I
    .restart local v37    # "declaredWidth":I
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v39    # "attr1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 279
    const-string v2, "invalid frame dimensions"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 277
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .end local v34    # "attr0":I
    .end local v35    # "declaredHeight":I
    .end local v36    # "part":I
    .end local v37    # "declaredWidth":I
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v39    # "attr1":I
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v2    # "declaredHeight":I
    .local v3, "attr0":I
    .restart local v4    # "attr1":I
    .restart local v6    # "declaredWidth":I
    .restart local v7    # "part":I
    .restart local v8    # "partCount":I
    .restart local v9    # "partY":I
    .restart local v10    # "frame":[B
    .restart local p1    # "framePointer":J
    :cond_13
    move-object/from16 v38, v0

    move/from16 v35, v2

    move/from16 v34, v3

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v36, v7

    move/from16 v23, v8

    move/from16 v25, v9

    move-object/from16 v24, v10

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v2    # "declaredHeight":I
    .end local v3    # "attr0":I
    .end local v4    # "attr1":I
    .end local v6    # "declaredWidth":I
    .end local v7    # "part":I
    .end local v8    # "partCount":I
    .end local v9    # "partY":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v25    # "partY":I
    .restart local v34    # "attr0":I
    .restart local v35    # "declaredHeight":I
    .restart local v36    # "part":I
    .restart local v37    # "declaredWidth":I
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v39    # "attr1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "only authored 8bpp actor frames are supported"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 310
    .end local v13    # "partIndex":I
    .end local v16    # "$i$a$-repeat-BuuFuryLiveSpriteReader$frameData$decoded$1$1":I
    .end local v17    # "partX":I
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v25    # "partY":I
    .end local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v33    # "header":[B
    .end local v34    # "attr0":I
    .end local v35    # "declaredHeight":I
    .end local v36    # "part":I
    .end local v37    # "declaredWidth":I
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v39    # "attr1":I
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .local v4, "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .local v5, "header":[B
    .restart local v8    # "partCount":I
    .restart local v10    # "frame":[B
    .restart local p1    # "framePointer":J
    :cond_14
    move-object/from16 v38, v0

    move/from16 v32, v4

    move-object/from16 v33, v5

    move/from16 v23, v8

    move-object/from16 v24, v10

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v5    # "header":[B
    .end local v8    # "partCount":I
    .end local v10    # "frame":[B
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v33    # "header":[B
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;

    move-object/from16 v18, v21

    check-cast v18, Ljava/util/List;

    move-object v12, v0

    move v13, v15

    move v2, v14

    .end local v14    # "frameHeight":I
    .local v2, "frameHeight":I
    move v3, v15

    .end local v15    # "frameWidth":I
    .local v3, "frameWidth":I
    move v15, v11

    move/from16 v16, v19

    move-object/from16 v17, v20

    invoke-direct/range {v12 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;-><init>(IIII[BLjava/util/List;)V

    .line 253
    .end local v2    # "frameHeight":I
    .end local v3    # "frameWidth":I
    .end local v11    # "frameX":I
    .end local v19    # "frameY":I
    .end local v20    # "indices":[B
    .end local v21    # "parts":Ljava/util/ArrayList;
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v30    # "bufferOffset":I
    .end local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v33    # "header":[B
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_d

    .line 263
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v5    # "header":[B
    .restart local v8    # "partCount":I
    .restart local v10    # "frame":[B
    .restart local v11    # "frameX":I
    .restart local v14    # "frameHeight":I
    .restart local v15    # "frameWidth":I
    .restart local v19    # "frameY":I
    :cond_15
    move-object/from16 v38, v0

    move/from16 v32, v4

    move-object/from16 v33, v5

    move/from16 v23, v8

    move-object/from16 v24, v10

    move v2, v14

    move v3, v15

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v5    # "header":[B
    .end local v8    # "partCount":I
    .end local v10    # "frame":[B
    .end local v14    # "frameHeight":I
    .end local v15    # "frameWidth":I
    .restart local v2    # "frameHeight":I
    .restart local v3    # "frameWidth":I
    .restart local v23    # "partCount":I
    .restart local v24    # "frame":[B
    .restart local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v33    # "header":[B
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 264
    const-string v4, "invalid combined frame dimensions"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 257
    .end local v2    # "frameHeight":I
    .end local v3    # "frameWidth":I
    .end local v11    # "frameX":I
    .end local v19    # "frameY":I
    .end local v23    # "partCount":I
    .end local v24    # "frame":[B
    .end local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v33    # "header":[B
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v5    # "header":[B
    .restart local v8    # "partCount":I
    .restart local p1    # "framePointer":J
    :cond_16
    move-object/from16 v38, v0

    move/from16 v32, v4

    move-object/from16 v33, v5

    move/from16 v23, v8

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v5    # "header":[B
    .end local v8    # "partCount":I
    .restart local v23    # "partCount":I
    .restart local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v33    # "header":[B
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 258
    const-string v2, "frame descriptor unavailable"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 256
    .end local v23    # "partCount":I
    .end local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v33    # "header":[B
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v5    # "header":[B
    .restart local v8    # "partCount":I
    .restart local p1    # "framePointer":J
    :cond_17
    move-object/from16 v38, v0

    move/from16 v32, v4

    move-object/from16 v33, v5

    move/from16 v23, v8

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v5    # "header":[B
    .end local v8    # "partCount":I
    .restart local v23    # "partCount":I
    .restart local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v33    # "header":[B
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "unsupported frame part count"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0

    .line 254
    .end local v23    # "partCount":I
    .end local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v33    # "header":[B
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local p1    # "framePointer":J
    :cond_18
    move-object/from16 v38, v0

    move/from16 v32, v4

    .end local v0    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v4    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .restart local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "frame unavailable"

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "framePointer":J
    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    .end local v32    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$frameData$decoded$1":I
    .end local v38    # "$this$frameData_u24lambda_u2424":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .restart local p1    # "framePointer":J
    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 311
    :goto_d
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v0, 0x0

    :cond_19
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;

    .line 253
    nop

    .line 312
    .local v0, "decoded":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$FrameData;
    if-eqz v0, :cond_1a

    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameDataCache:Ljava/util/Map;

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    :cond_1a
    return-object v0
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 481
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 482
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 483
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 480
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 484
    return v0
.end method

.method private static final read$lambda$4(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;)Z
    .locals 4
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getGraphicsBuffer()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getGraphicsSize()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$5(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;)Lkotlin/Pair;
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getGraphicsBuffer()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getGraphicsSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private final readActorAnchors(IIIIII)Ljava/util/List;
    .locals 41
    .param p1, "playerWorldX"    # I
    .param p2, "playerWorldY"    # I
    .param p3, "originX"    # I
    .param p4, "originY"    # I
    .param p5, "mapWidth"    # I
    .param p6, "mapHeight"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIII)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;",
            ">;"
        }
    .end annotation

    .line 142
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v2, 0x3001c50

    const/4 v4, 0x4

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 143
    .local v1, "countBytes":[B
    :cond_0
    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v5

    long-to-int v3, v5

    .line 144
    .local v3, "count":I
    const/4 v5, 0x1

    if-gt v5, v3, :cond_1

    const/16 v6, 0x41

    if-ge v3, v6, :cond_1

    move v6, v5

    goto :goto_0

    :cond_1
    move v6, v2

    :goto_0
    if-nez v6, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 145
    :cond_2
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v7, v3, 0x4

    const-wide/32 v8, 0x3001c54

    invoke-virtual {v6, v8, v9, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-nez v6, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 146
    .local v6, "pointerBytes":[B
    :cond_3
    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v7, Ljava/util/Set;

    .line 147
    .local v7, "playerPointers":Ljava/util/Set;
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->PLAYER_POINTERS:[J

    .local v8, "$this$forEach$iv":[J
    const/4 v9, 0x0

    .line 544
    .local v9, "$i$f$forEach":I
    array-length v10, v8

    move v11, v2

    :goto_1
    if-ge v11, v10, :cond_5

    aget-wide v12, v8, v11

    .local v12, "element$iv":J
    move-wide v14, v12

    .local v14, "address":J
    const/16 v16, 0x0

    .line 148
    .local v16, "$i$a$-forEach-BuuFuryLiveSpriteReader$readActorAnchors$1":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v5, v14, v15, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    if-eqz v5, :cond_4

    .line 545
    .local v5, "it":[B
    const/16 v17, 0x0

    .line 148
    .local v17, "$i$a$-let-BuuFuryLiveSpriteReader$readActorAnchors$1$1":I
    move-object v4, v7

    check-cast v4, Ljava/util/Collection;

    invoke-direct {v0, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 149
    .end local v5    # "it":[B
    .end local v17    # "$i$a$-let-BuuFuryLiveSpriteReader$readActorAnchors$1$1":I
    :cond_4
    nop

    .line 544
    .end local v14    # "address":J
    .end local v16    # "$i$a$-forEach-BuuFuryLiveSpriteReader$readActorAnchors$1":I
    nop

    .end local v12    # "element$iv":J
    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x1

    goto :goto_1

    .line 546
    :cond_5
    nop

    .line 151
    .end local v8    # "$this$forEach$iv":[J
    .end local v9    # "$i$f$forEach":I
    const/4 v2, 0x0

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 152
    move-object v2, v4

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 547
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v2, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v5, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v2

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 548
    .local v10, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .line 549
    .local v12, "item$iv$iv":I
    move v13, v12

    .local v13, "it":I
    const/4 v14, 0x0

    .line 152
    .local v14, "$i$a$-map-BuuFuryLiveSpriteReader$readActorAnchors$actorPointers$1":I
    mul-int/lit8 v15, v13, 0x4

    invoke-direct {v0, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v13

    .end local v13    # "it":I
    .end local v14    # "$i$a$-map-BuuFuryLiveSpriteReader$readActorAnchors$actorPointers$1":I
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 549
    invoke-interface {v5, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 550
    .end local v12    # "item$iv$iv":I
    :cond_6
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 547
    nop

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v5, Ljava/lang/Iterable;

    .line 153
    move-object v2, v5

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 551
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v2

    .local v9, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 552
    .local v10, "$i$f$filterTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_7
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const-wide/32 v13, 0x203fe58

    const-wide/32 v15, 0x2000000

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v12

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    .local v18, "it":J
    const/16 v17, 0x0

    .line 153
    .local v17, "$i$a$-filter-BuuFuryLiveSpriteReader$readActorAnchors$actorPointers$2":I
    cmp-long v15, v15, v18

    if-gtz v15, :cond_8

    cmp-long v13, v18, v13

    if-gez v13, :cond_8

    const/4 v13, 0x1

    goto :goto_4

    :cond_8
    const/4 v13, 0x0

    .line 552
    .end local v17    # "$i$a$-filter-BuuFuryLiveSpriteReader$readActorAnchors$actorPointers$2":I
    .end local v18    # "it":J
    :goto_4
    if-eqz v13, :cond_7

    invoke-interface {v5, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 553
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 551
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 154
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 151
    nop

    .line 155
    .local v2, "actorPointers":Ljava/util/List;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 554
    .local v9, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v10, v8}, Ljava/util/ArrayList;-><init>(I)V

    move-object v8, v10

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v5

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 555
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 556
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    .restart local v18    # "it":J
    const/16 v21, 0x0

    .line 155
    .local v21, "$i$a$-map-BuuFuryLiveSpriteReader$readActorAnchors$actorBytes$1":I
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    const/16 v14, 0x1a8

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    .line 556
    .end local v18    # "it":J
    .end local v21    # "$i$a$-map-BuuFuryLiveSpriteReader$readActorAnchors$actorBytes$1":I
    invoke-interface {v8, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-wide/32 v13, 0x203fe58

    goto :goto_5

    .line 557
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    :cond_a
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    move-object/from16 v22, v8

    check-cast v22, Ljava/util/List;

    .line 554
    nop

    .line 155
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    const/16 v25, 0x2

    const/16 v26, 0x0

    const-wide/16 v23, 0x0

    move-object/from16 v21, v4

    invoke-static/range {v21 .. v26}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    .line 157
    .local v4, "actorBytes":Ljava/util/Map;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v5

    move-object v8, v5

    .local v8, "$this$readActorAnchors_u24lambda_u2415":Ljava/util/List;
    const/4 v9, 0x0

    .line 158
    .local v9, "$i$a$-buildList-BuuFuryLiveSpriteReader$readActorAnchors$2":I
    const/4 v10, 0x0

    .local v10, "index":I
    :goto_6
    if-ge v10, v3, :cond_21

    .line 159
    mul-int/lit8 v11, v10, 0x4

    invoke-direct {v0, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v11

    .line 160
    .local v11, "pointer":J
    cmp-long v13, v15, v11

    if-gtz v13, :cond_b

    const-wide/32 v13, 0x203fe58

    cmp-long v17, v11, v13

    if-gez v17, :cond_c

    const/16 v17, 0x1

    goto :goto_7

    :cond_b
    const-wide/32 v13, 0x203fe58

    :cond_c
    const/16 v17, 0x0

    :goto_7
    if-eqz v17, :cond_20

    .line 161
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    if-nez v13, :cond_d

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move/from16 v26, v3

    const/4 v1, 0x4

    goto/16 :goto_14

    .line 162
    .local v13, "actor":[B
    :cond_d
    const/4 v14, 0x0

    invoke-direct {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v18

    .line 163
    .local v18, "vtable":J
    const-wide/32 v20, 0x8000000

    cmp-long v17, v20, v18

    const-wide/32 v22, 0xa000000

    if-gtz v17, :cond_e

    cmp-long v17, v18, v22

    if-gez v17, :cond_e

    const/16 v17, 0x1

    goto :goto_8

    :cond_e
    move/from16 v17, v14

    :goto_8
    if-eqz v17, :cond_1f

    .line 164
    const/16 v14, 0x50

    invoke-direct {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v24

    .line 165
    .local v24, "spriteKey":J
    const/16 v14, 0x54

    invoke-direct {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v38

    .line 166
    .local v38, "frameKey":J
    cmp-long v14, v20, v24

    if-gtz v14, :cond_f

    cmp-long v14, v24, v22

    if-gez v14, :cond_f

    const/4 v14, 0x1

    goto :goto_9

    :cond_f
    const/4 v14, 0x0

    :goto_9
    if-eqz v14, :cond_1e

    cmp-long v14, v20, v38

    if-gtz v14, :cond_10

    cmp-long v14, v38, v22

    if-gez v14, :cond_10

    const/4 v14, 0x1

    goto :goto_a

    :cond_10
    const/4 v14, 0x0

    :goto_a
    if-nez v14, :cond_11

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move/from16 v26, v3

    const/4 v1, 0x4

    goto/16 :goto_14

    .line 167
    :cond_11
    const/16 v14, 0x40

    invoke-direct {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v20

    .line 168
    .local v20, "rawGraphicsBuffer":J
    const/16 v14, 0x48

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    .end local v1    # "countBytes":[B
    .end local v2    # "actorPointers":Ljava/util/List;
    .local v22, "countBytes":[B
    .local v23, "actorPointers":Ljava/util/List;
    invoke-direct {v0, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v1

    long-to-int v2, v1

    .line 169
    .local v2, "rawGraphicsSize":I
    cmp-long v1, v15, v20

    if-gtz v1, :cond_12

    const-wide/32 v27, 0x2040000

    cmp-long v1, v20, v27

    if-gez v1, :cond_12

    const/4 v1, 0x1

    goto :goto_b

    :cond_12
    const/4 v1, 0x0

    :goto_b
    if-eqz v1, :cond_14

    .line 170
    const/4 v1, 0x1

    if-gt v1, v2, :cond_13

    const/16 v14, 0x4001

    if-ge v2, v14, :cond_13

    move v14, v1

    goto :goto_c

    :cond_13
    const/4 v14, 0x0

    :goto_c
    if-eqz v14, :cond_15

    move v14, v1

    goto :goto_d

    .line 169
    :cond_14
    const/4 v1, 0x1

    .line 170
    :cond_15
    const/4 v14, 0x0

    .line 169
    :goto_d
    nop

    .line 171
    .local v14, "hasLiveGraphics":Z
    if-eqz v14, :cond_16

    move-wide/from16 v32, v20

    goto :goto_e

    :cond_16
    const-wide/16 v27, 0x0

    move-wide/from16 v32, v27

    .line 172
    .local v32, "graphicsBuffer":J
    :goto_e
    if-eqz v14, :cond_17

    move/from16 v34, v2

    goto :goto_f

    :cond_17
    const/16 v34, 0x0

    .line 173
    .local v34, "graphicsSize":I
    :goto_f
    const/16 v1, 0x1a0

    invoke-direct {v0, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->s32([BI)I

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    .line 174
    .local v1, "worldX":I
    const/16 v15, 0x1a4

    invoke-direct {v0, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->s32([BI)I

    move-result v15

    shr-int/lit8 v15, v15, 0x8

    .line 175
    .local v15, "worldY":I
    sub-int v0, v1, p3

    .line 176
    .local v0, "mapX":I
    move/from16 v16, v2

    .end local v2    # "rawGraphicsSize":I
    .local v16, "rawGraphicsSize":I
    sub-int v2, v15, p4

    .line 177
    .local v2, "mapY":I
    move/from16 v26, v3

    .end local v3    # "count":I
    .local v26, "count":I
    const/16 v3, -0x40

    if-gt v3, v0, :cond_18

    add-int/lit8 v3, p5, 0x40

    if-gt v0, v3, :cond_18

    const/4 v3, 0x1

    goto :goto_10

    :cond_18
    const/4 v3, 0x0

    :goto_10
    if-eqz v3, :cond_1d

    const/16 v3, -0x40

    if-gt v3, v2, :cond_19

    add-int/lit8 v3, p6, 0x40

    if-gt v2, v3, :cond_19

    const/4 v3, 0x1

    goto :goto_11

    :cond_19
    const/4 v3, 0x0

    :goto_11
    if-nez v3, :cond_1a

    const/4 v1, 0x4

    goto/16 :goto_14

    .line 178
    :cond_1a
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1c

    .line 179
    sub-int v3, v1, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    move/from16 v40, v1

    const/4 v1, 0x4

    .end local v1    # "worldX":I
    .local v40, "worldX":I
    if-gt v3, v1, :cond_1b

    sub-int v3, v15, p2

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v1, :cond_1b

    goto :goto_12

    :cond_1b
    const/16 v37, 0x0

    goto :goto_13

    .line 178
    .end local v40    # "worldX":I
    .restart local v1    # "worldX":I
    :cond_1c
    move/from16 v40, v1

    const/4 v1, 0x4

    .line 179
    .end local v1    # "worldX":I
    .restart local v40    # "worldX":I
    :goto_12
    const/16 v37, 0x1

    .line 178
    :goto_13
    nop

    .line 180
    .local v37, "isPlayer":Z
    nop

    .line 181
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    .line 182
    nop

    .line 183
    nop

    .line 184
    nop

    .line 185
    nop

    .line 186
    nop

    .line 187
    nop

    .line 188
    nop

    .line 181
    move-object/from16 v27, v3

    move-wide/from16 v28, v11

    move-wide/from16 v30, v38

    move/from16 v35, v0

    move/from16 v36, v2

    invoke-direct/range {v27 .. v37}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;-><init>(JJJIIIZ)V

    .line 180
    invoke-interface {v8, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v0    # "mapX":I
    .end local v2    # "mapY":I
    .end local v11    # "pointer":J
    .end local v13    # "actor":[B
    .end local v14    # "hasLiveGraphics":Z
    .end local v15    # "worldY":I
    .end local v16    # "rawGraphicsSize":I
    .end local v18    # "vtable":J
    .end local v20    # "rawGraphicsBuffer":J
    .end local v24    # "spriteKey":J
    .end local v32    # "graphicsBuffer":J
    .end local v34    # "graphicsSize":I
    .end local v37    # "isPlayer":Z
    .end local v38    # "frameKey":J
    .end local v40    # "worldX":I
    goto :goto_14

    .line 177
    .restart local v0    # "mapX":I
    .restart local v1    # "worldX":I
    .restart local v2    # "mapY":I
    .restart local v11    # "pointer":J
    .restart local v13    # "actor":[B
    .restart local v14    # "hasLiveGraphics":Z
    .restart local v15    # "worldY":I
    .restart local v16    # "rawGraphicsSize":I
    .restart local v18    # "vtable":J
    .restart local v20    # "rawGraphicsBuffer":J
    .restart local v24    # "spriteKey":J
    .restart local v32    # "graphicsBuffer":J
    .restart local v34    # "graphicsSize":I
    .restart local v38    # "frameKey":J
    :cond_1d
    move/from16 v40, v1

    const/4 v1, 0x4

    .end local v1    # "worldX":I
    .restart local v40    # "worldX":I
    goto :goto_14

    .line 166
    .end local v0    # "mapX":I
    .end local v14    # "hasLiveGraphics":Z
    .end local v15    # "worldY":I
    .end local v16    # "rawGraphicsSize":I
    .end local v20    # "rawGraphicsBuffer":J
    .end local v22    # "countBytes":[B
    .end local v23    # "actorPointers":Ljava/util/List;
    .end local v26    # "count":I
    .end local v32    # "graphicsBuffer":J
    .end local v34    # "graphicsSize":I
    .end local v40    # "worldX":I
    .local v1, "countBytes":[B
    .local v2, "actorPointers":Ljava/util/List;
    .restart local v3    # "count":I
    :cond_1e
    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move/from16 v26, v3

    const/4 v1, 0x4

    .end local v1    # "countBytes":[B
    .end local v2    # "actorPointers":Ljava/util/List;
    .end local v3    # "count":I
    .restart local v22    # "countBytes":[B
    .restart local v23    # "actorPointers":Ljava/util/List;
    .restart local v26    # "count":I
    goto :goto_14

    .line 163
    .end local v22    # "countBytes":[B
    .end local v23    # "actorPointers":Ljava/util/List;
    .end local v24    # "spriteKey":J
    .end local v26    # "count":I
    .end local v38    # "frameKey":J
    .restart local v1    # "countBytes":[B
    .restart local v2    # "actorPointers":Ljava/util/List;
    .restart local v3    # "count":I
    :cond_1f
    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move/from16 v26, v3

    const/4 v1, 0x4

    .end local v1    # "countBytes":[B
    .end local v2    # "actorPointers":Ljava/util/List;
    .end local v3    # "count":I
    .restart local v22    # "countBytes":[B
    .restart local v23    # "actorPointers":Ljava/util/List;
    .restart local v26    # "count":I
    goto :goto_14

    .line 160
    .end local v13    # "actor":[B
    .end local v18    # "vtable":J
    .end local v22    # "countBytes":[B
    .end local v23    # "actorPointers":Ljava/util/List;
    .end local v26    # "count":I
    .restart local v1    # "countBytes":[B
    .restart local v2    # "actorPointers":Ljava/util/List;
    .restart local v3    # "count":I
    :cond_20
    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move/from16 v26, v3

    const/4 v1, 0x4

    .line 158
    .end local v1    # "countBytes":[B
    .end local v2    # "actorPointers":Ljava/util/List;
    .end local v3    # "count":I
    .end local v11    # "pointer":J
    .restart local v22    # "countBytes":[B
    .restart local v23    # "actorPointers":Ljava/util/List;
    .restart local v26    # "count":I
    :goto_14
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object/from16 v2, v23

    move/from16 v3, v26

    const-wide/32 v15, 0x2000000

    goto/16 :goto_6

    .end local v22    # "countBytes":[B
    .end local v23    # "actorPointers":Ljava/util/List;
    .end local v26    # "count":I
    .restart local v1    # "countBytes":[B
    .restart local v2    # "actorPointers":Ljava/util/List;
    .restart local v3    # "count":I
    :cond_21
    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move/from16 v26, v3

    .line 192
    .end local v1    # "countBytes":[B
    .end local v2    # "actorPointers":Ljava/util/List;
    .end local v3    # "count":I
    .end local v10    # "index":I
    .restart local v22    # "countBytes":[B
    .restart local v23    # "actorPointers":Ljava/util/List;
    .restart local v26    # "count":I
    nop

    .line 157
    .end local v8    # "$this$readActorAnchors_u24lambda_u2415":Ljava/util/List;
    .end local v9    # "$i$a$-buildList-BuuFuryLiveSpriteReader$readActorAnchors$2":I
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 192
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 558
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 559
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 560
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_22
    :goto_15
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_23

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 561
    .local v8, "e$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    .local v9, "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    const/4 v10, 0x0

    .local v10, "$i$f$readActorAnchors$stub_for_inlining":I
    const/4 v11, 0x0

    .line 192
    .local v11, "$i$a$-distinctBy-BuuFuryLiveSpriteReader$readActorAnchors$3":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getPointer()J

    move-result-wide v9

    .end local v9    # "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    .end local v10    # "$i$f$readActorAnchors$stub_for_inlining":I
    .end local v11    # "$i$a$-distinctBy-BuuFuryLiveSpriteReader$readActorAnchors$3":I
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 561
    nop

    .line 562
    .local v9, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_22

    .line 563
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 565
    .end local v8    # "e$iv":Ljava/lang/Object;
    .end local v9    # "key$iv":Ljava/lang/Object;
    :cond_23
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 157
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    return-object v0
.end method

.method private final readBlob(J)[B
    .locals 9
    .param p1, "pointer"    # J

    .line 317
    const-wide/32 v0, 0x8000000

    cmp-long v0, v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gtz v0, :cond_0

    const-wide/32 v3, 0xa000000

    cmp-long v0, p1, v3

    if-gez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v3, 0x0

    if-nez v0, :cond_1

    return-object v3

    .line 318
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v4, 0x8

    invoke-virtual {v0, p1, p2, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_2

    return-object v3

    .line 319
    .local v0, "header":[B
    :cond_2
    invoke-direct {p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v5

    long-to-int v5, v5

    .line 320
    .local v5, "kind":I
    const/4 v6, 0x4

    invoke-direct {p0, v0, v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v6

    long-to-int v6, v6

    .line 321
    .local v6, "outputSize":I
    if-gt v1, v6, :cond_3

    const/16 v7, 0x4001

    if-ge v6, v7, :cond_3

    move v7, v1

    goto :goto_1

    :cond_3
    move v7, v2

    :goto_1
    if-nez v7, :cond_4

    return-object v3

    .line 322
    :cond_4
    if-nez v5, :cond_5

    int-to-long v1, v4

    add-long/2addr v1, p1

    invoke-direct {p0, v1, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->readChunked(JI)[B

    move-result-object v1

    return-object v1

    .line 323
    :cond_5
    if-gt v1, v5, :cond_6

    const/4 v7, 0x3

    if-ge v5, v7, :cond_6

    goto :goto_2

    :cond_6
    move v1, v2

    :goto_2
    if-nez v1, :cond_7

    return-object v3

    .line 324
    :cond_7
    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .line 545
    .local v1, "$this$readBlob_u24lambda_u2425":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    const/4 v2, 0x0

    .line 324
    .local v2, "$i$a$-runCatching-BuuFuryLiveSpriteReader$readBlob$1":I
    int-to-long v7, v4

    add-long/2addr v7, p1

    invoke-direct {v1, v7, v8, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decompress(JII)[B

    move-result-object v4

    .end local v1    # "$this$readBlob_u24lambda_u2425":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;
    .end local v2    # "$i$a$-runCatching-BuuFuryLiveSpriteReader$readBlob$1":I
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_3
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_4

    :cond_8
    move-object v3, v1

    :goto_4
    check-cast v3, [B

    return-object v3
.end method

.method private final readChunked(JI)[B
    .locals 10
    .param p1, "address"    # J
    .param p3, "size"    # I

    .line 449
    new-array v7, p3, [B

    .line 450
    .local v7, "result":[B
    const/4 v0, 0x0

    move v8, v0

    .line 451
    .local v8, "offset":I
    :goto_0
    if-ge v8, p3, :cond_1

    .line 452
    const/16 v0, 0x300

    sub-int v1, p3, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 453
    .local v9, "count":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    int-to-long v1, v8

    add-long/2addr v1, p1

    invoke-virtual {v0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 454
    .local v0, "bytes":[B
    :cond_0
    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v7

    move v2, v8

    invoke-static/range {v0 .. v6}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 455
    add-int/2addr v8, v9

    .end local v0    # "bytes":[B
    .end local v9    # "count":I
    goto :goto_0

    .line 457
    :cond_1
    return-object v7
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 476
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private final signedByte([BI)I
    .locals 1
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 478
    aget-byte v0, p1, p2

    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 468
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

    .line 471
    aget-byte v0, p1, p2

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 472
    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 471
    or-long/2addr v0, v4

    .line 473
    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 471
    or-long/2addr v0, v4

    .line 474
    add-int/lit8 v4, p2, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 471
    or-long/2addr v0, v2

    .line 474
    nop

    .line 471
    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 474
    return-wide v0
.end method


# virtual methods
.method public final hasActivePlayerActor(J)Z
    .locals 18
    .param p1, "pointer"    # J

    .line 81
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    const-wide/32 v3, 0x2000000

    cmp-long v3, v3, v1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gtz v3, :cond_0

    const-wide/32 v6, 0x203fe58

    cmp-long v3, v1, v6

    if-gez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    if-nez v3, :cond_1

    return v5

    .line 82
    :cond_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v6, 0x3001c50

    const/4 v8, 0x4

    invoke-virtual {v3, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    if-nez v3, :cond_2

    return v5

    .line 83
    .local v3, "countBytes":[B
    :cond_2
    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v6

    long-to-int v6, v6

    .line 84
    .local v6, "count":I
    if-gt v4, v6, :cond_3

    const/16 v7, 0x41

    if-ge v6, v7, :cond_3

    move v7, v4

    goto :goto_1

    :cond_3
    move v7, v5

    :goto_1
    if-nez v7, :cond_4

    return v5

    .line 85
    :cond_4
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    mul-int/lit8 v8, v6, 0x4

    const-wide/32 v9, 0x3001c54

    invoke-virtual {v7, v9, v10, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    if-nez v7, :cond_5

    return v5

    .line 86
    .local v7, "pointerBytes":[B
    :cond_5
    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 525
    .local v9, "$i$f$none":I
    instance-of v10, v8, Ljava/util/Collection;

    if-eqz v10, :cond_6

    move-object v10, v8

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_6

    move v8, v4

    goto :goto_3

    .line 526
    :cond_6
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    move-object v11, v10

    check-cast v11, Lkotlin/collections/IntIterator;

    invoke-virtual {v11}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v11

    .local v11, "element$iv":I
    move v12, v11

    .local v12, "it":I
    const/4 v13, 0x0

    .line 86
    .local v13, "$i$a$-none-BuuFuryLiveSpriteReader$hasActivePlayerActor$1":I
    mul-int/lit8 v14, v12, 0x4

    invoke-direct {v0, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v14

    cmp-long v14, v14, v1

    if-nez v14, :cond_8

    move v12, v4

    goto :goto_2

    :cond_8
    move v12, v5

    .line 526
    .end local v12    # "it":I
    .end local v13    # "$i$a$-none-BuuFuryLiveSpriteReader$hasActivePlayerActor$1":I
    :goto_2
    if-eqz v12, :cond_7

    move v8, v5

    goto :goto_3

    .line 527
    .end local v11    # "element$iv":I
    :cond_9
    move v8, v4

    .line 86
    .end local v8    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$none":I
    :goto_3
    if-eqz v8, :cond_a

    return v5

    .line 87
    :cond_a
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v9, 0x1a8

    invoke-virtual {v8, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v8

    if-nez v8, :cond_b

    return v5

    .line 88
    .local v8, "actor":[B
    :cond_b
    invoke-direct {v0, v8, v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v9

    .line 89
    .local v9, "vtable":J
    const/16 v11, 0x54

    invoke-direct {v0, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->u32([BI)J

    move-result-wide v11

    .line 90
    .local v11, "frame":J
    const-wide/32 v13, 0x8000000

    cmp-long v15, v13, v9

    const-wide/32 v16, 0xa000000

    if-gtz v15, :cond_c

    cmp-long v15, v9, v16

    if-gez v15, :cond_c

    move v15, v4

    goto :goto_4

    :cond_c
    move v15, v5

    :goto_4
    if-eqz v15, :cond_e

    cmp-long v13, v13, v11

    if-gtz v13, :cond_d

    cmp-long v13, v11, v16

    if-gez v13, :cond_d

    move v13, v4

    goto :goto_5

    :cond_d
    move v13, v5

    :goto_5
    if-eqz v13, :cond_e

    goto :goto_6

    :cond_e
    move v4, v5

    :goto_6
    return v4
.end method

.method public final read(IIIIII)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;
    .locals 21
    .param p1, "playerWorldX"    # I
    .param p2, "playerWorldY"    # I
    .param p3, "originX"    # I
    .param p4, "originY"    # I
    .param p5, "mapWidth"    # I
    .param p6, "mapHeight"    # I

    .line 101
    move-object/from16 v0, p0

    .line 102
    nop

    .line 103
    nop

    .line 104
    nop

    .line 105
    nop

    .line 106
    nop

    .line 107
    nop

    .line 101
    invoke-direct/range {p0 .. p6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->readActorAnchors(IIIIII)Ljava/util/List;

    move-result-object v1

    .line 109
    .local v1, "actors":Ljava/util/List;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v3, 0x5000200

    const/16 v5, 0x200

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-nez v2, :cond_0

    .line 110
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;-><init>(Ljava/util/List;)V

    return-object v2

    .line 114
    .local v2, "palette":[B
    :cond_0
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 115
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$$ExternalSyntheticLambda0;-><init>()V

    .line 116
    invoke-static {v3, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$$ExternalSyntheticLambda1;-><init>()V

    .line 117
    invoke-static {v3, v4}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 118
    invoke-static {v3}, Lkotlin/sequences/SequencesKt;->distinct(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 119
    invoke-static {v3}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v7

    .line 114
    const/4 v10, 0x2

    const/4 v11, 0x0

    const-wide/16 v8, 0x0

    invoke-static/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 121
    .local v3, "graphicsByAddress":Ljava/util/Map;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameBitmapCache:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    if-le v4, v5, :cond_1

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->frameBitmapCache:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->clear()V

    .line 122
    :cond_1
    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v4

    .line 123
    .local v4, "paletteHash":I
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 528
    .local v6, "$i$f$mapNotNull":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 536
    .local v9, "$i$f$mapNotNullTo":I
    move-object v10, v8

    .local v10, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 537
    .local v11, "$i$f$forEach":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    .local v14, "element$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 536
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v16, v1

    .end local v1    # "actors":Ljava/util/List;
    .local v16, "actors":Ljava/util/List;
    move-object v1, v14

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;

    .local v1, "actor":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    const/16 v17, 0x0

    .line 124
    .local v17, "$i$a$-mapNotNull-BuuFuryLiveSpriteReader$read$current$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;->getGraphicsBuffer()J

    move-result-wide v18

    move-object/from16 v20, v5

    .end local v5    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v20, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-direct {v0, v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->decodeActor(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;[BI[B)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    move-result-object v1

    .line 536
    .end local v1    # "actor":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryActorAnchor;
    .end local v17    # "$i$a$-mapNotNull-BuuFuryLiveSpriteReader$read$current$1":I
    if-eqz v1, :cond_2

    .line 538
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 536
    .local v5, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v7, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 537
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v5    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2
    move-object/from16 v1, v16

    move-object/from16 v5, v20

    .end local v13    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 539
    .end local v16    # "actors":Ljava/util/List;
    .end local v20    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v1, "actors":Ljava/util/List;
    .local v5, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_3
    move-object/from16 v16, v1

    move-object/from16 v20, v5

    .line 540
    .end local v1    # "actors":Ljava/util/List;
    .end local v5    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v10    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach":I
    .restart local v16    # "actors":Ljava/util/List;
    .restart local v20    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapNotNullTo":I
    move-object v1, v7

    check-cast v1, Ljava/util/List;

    .line 528
    nop

    .end local v6    # "$i$f$mapNotNull":I
    .end local v20    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v1, Ljava/lang/Iterable;

    .line 126
    nop

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 541
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v1

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 542
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_4
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v11, "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/4 v12, 0x0

    .line 127
    .local v12, "$i$a$-filter-BuuFuryLiveSpriteReader$read$current$2":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v13

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v14

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    add-int/2addr v13, v14

    if-lez v13, :cond_6

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v13

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v14

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    add-int/2addr v13, v14

    if-lez v13, :cond_6

    .line 128
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v13

    move/from16 v14, p5

    if-ge v13, v14, :cond_5

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v13

    move/from16 v15, p6

    if-ge v13, v15, :cond_7

    const/4 v13, 0x1

    goto :goto_3

    :cond_5
    move/from16 v15, p6

    goto :goto_2

    .line 127
    :cond_6
    move/from16 v14, p5

    move/from16 v15, p6

    .line 128
    :cond_7
    :goto_2
    const/4 v13, 0x0

    .line 542
    .end local v11    # "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v12    # "$i$a$-filter-BuuFuryLiveSpriteReader$read$current$2":I
    :goto_3
    if-eqz v13, :cond_4

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 543
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_8
    move/from16 v14, p5

    move/from16 v15, p6

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    check-cast v6, Ljava/util/List;

    .line 541
    nop

    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    check-cast v6, Ljava/lang/Iterable;

    .line 130
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$read$$inlined$compareBy$1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$read$$inlined$compareBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$read$$inlined$thenBy$1;

    invoke-direct {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader$read$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v5, Ljava/util/Comparator;

    invoke-static {v6, v5}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 123
    nop

    .line 131
    .local v1, "current":Ljava/util/List;
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;

    invoke-direct {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;-><init>(Ljava/util/List;)V

    return-object v5
.end method

.method public final refreshPositions(Ljava/util/List;II)Ljava/util/List;
    .locals 30
    .param p1, "sprites"    # Ljava/util/List;
    .param p2, "originX"    # I
    .param p3, "originY"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;II)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "sprites"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 514
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 515
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v8

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/4 v11, 0x0

    .line 64
    .local v11, "$i$a$-filter-BuuFuryLiveSpriteReader$refreshPositions$actors$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getActorPointer()Ljava/lang/Long;

    move-result-object v12

    if-eqz v12, :cond_1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    const/4 v9, 0x0

    .line 515
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v11    # "$i$a$-filter-BuuFuryLiveSpriteReader$refreshPositions$actors$1":I
    :goto_1
    if-eqz v9, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 516
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 514
    nop

    .line 64
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    move-object v2, v4

    .line 65
    .local v2, "actors":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    return-object v1

    .line 66
    :cond_3
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 67
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 517
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 518
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/16 v15, 0x1a0

    const/16 v16, 0x8

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 519
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/4 v14, 0x0

    .line 67
    .local v14, "$i$a$-map-BuuFuryLiveSpriteReader$refreshPositions$positions$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getActorPointer()Ljava/lang/Long;

    move-result-object v17

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    move-object/from16 v20, v7

    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v20, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    int-to-long v6, v15

    add-long v17, v17, v6

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    .line 519
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v14    # "$i$a$-map-BuuFuryLiveSpriteReader$refreshPositions$positions$1":I
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v7, v20

    const/16 v6, 0xa

    goto :goto_2

    .line 520
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    .end local v20    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :cond_4
    move-object/from16 v20, v7

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 517
    nop

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v5, Ljava/lang/Iterable;

    .line 67
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v11

    .line 66
    const/4 v14, 0x2

    const/4 v3, 0x0

    const-wide/16 v12, 0x0

    move v4, v15

    move-object v15, v3

    invoke-static/range {v10 .. v15}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    .line 69
    .local v3, "positions":Ljava/util/Map;
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 521
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 522
    .local v10, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 523
    .restart local v12    # "item$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v13, "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/4 v14, 0x0

    .line 70
    .local v14, "$i$a$-map-BuuFuryLiveSpriteReader$refreshPositions$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getActorPointer()Ljava/lang/Long;

    move-result-object v15

    if-eqz v15, :cond_6

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    move-wide/from16 v27, v17

    .line 71
    .local v27, "pointer":J
    move/from16 v29, v10

    .end local v10    # "$i$f$mapTo":I
    .local v29, "$i$f$mapTo":I
    int-to-long v9, v4

    add-long v9, v27, v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    if-nez v9, :cond_5

    const/4 v10, 0x0

    goto :goto_4

    .line 72
    .local v9, "bytes":[B
    :cond_5
    nop

    .line 73
    const/4 v10, 0x0

    invoke-direct {v0, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->s32([BI)I

    move-result v15

    shr-int/lit8 v15, v15, 0x8

    sub-int v15, v15, p2

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getAnchorOffsetX()I

    move-result v17

    add-int v18, v15, v17

    .line 74
    const/4 v15, 0x4

    invoke-direct {v0, v9, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->s32([BI)I

    move-result v15

    shr-int/lit8 v15, v15, 0x8

    sub-int v15, v15, p3

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getAnchorOffsetY()I

    move-result v17

    add-int v19, v15, v17

    .line 72
    const/16 v25, 0x7c

    const/16 v26, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v17, v13

    invoke-static/range {v17 .. v26}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;IILandroid/graphics/Bitmap;ZLjava/lang/Long;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    move-result-object v15

    .line 75
    move-object v13, v15

    goto :goto_4

    .line 70
    .end local v9    # "bytes":[B
    .end local v27    # "pointer":J
    .end local v29    # "$i$f$mapTo":I
    .restart local v10    # "$i$f$mapTo":I
    :cond_6
    move/from16 v29, v10

    const/4 v10, 0x0

    .line 523
    .end local v10    # "$i$f$mapTo":I
    .end local v13    # "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v14    # "$i$a$-map-BuuFuryLiveSpriteReader$refreshPositions$1":I
    .restart local v29    # "$i$f$mapTo":I
    :goto_4
    invoke-interface {v7, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v10, v29

    goto :goto_3

    .line 524
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    .end local v29    # "$i$f$mapTo":I
    .restart local v10    # "$i$f$mapTo":I
    :cond_7
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo":I
    move-object v4, v7

    check-cast v4, Ljava/util/List;

    .line 521
    nop

    .line 69
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    return-object v4
.end method
