.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
.super Ljava/lang/Object;
.source "EmeraldRogueRuntimeMapReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmeraldRogueRuntimeMapReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EmeraldRogueRuntimeMapReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,292:1\n1#2:293\n1755#3,3:294\n1755#3,3:297\n*S KotlinDebug\n*F\n+ 1 EmeraldRogueRuntimeMapReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader\n*L\n227#1:294,3\n240#1:297,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000q\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\r*\u0001\u0014\u0008\u0000\u0018\u0000 82\u00020\u0001:\u000545678B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0018\u0010\u001c\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001d\u001a\u00020\r2\u0006\u0010\u001e\u001a\u00020\rJ\u0010\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\u000eH\u0002J\u001a\u0010\"\u001a\u0004\u0018\u00010\u00192\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\rH\u0002J \u0010&\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0\u000c\u0012\u0004\u0012\u00020\u000e0\u000bH\u0002J\"\u0010\'\u001a\u0004\u0018\u00010(2\u0006\u0010)\u001a\u00020*2\u0006\u0010\u001d\u001a\u00020\r2\u0006\u0010\u001e\u001a\u00020\rH\u0002J\u0012\u0010+\u001a\u0004\u0018\u00010,2\u0006\u0010-\u001a\u00020,H\u0002J\u0012\u0010.\u001a\u0004\u0018\u00010\u001b2\u0006\u0010/\u001a\u00020,H\u0002J\u0014\u00100\u001a\u00020\r*\u00020\u00192\u0006\u00101\u001a\u00020\rH\u0002J\u0014\u00102\u001a\u00020\r*\u00020\u00192\u0006\u00101\u001a\u00020\rH\u0002J\u0014\u00103\u001a\u00020$*\u00020\u00192\u0006\u00101\u001a\u00020\rH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R3\u0010\n\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0\u000c\u0012\u0004\u0012\u00020\u000e0\u000b8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010R\u0010\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0015R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00069"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;",
        "",
        "context",
        "Landroid/content/Context;",
        "pack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "definitions",
        "",
        "Lkotlin/Pair;",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;",
        "getDefinitions",
        "()Ljava/util/Map;",
        "definitions$delegate",
        "Lkotlin/Lazy;",
        "atlases",
        "com/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;",
        "cachedIdentity",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;",
        "cachedGrid",
        "",
        "cachedBitmap",
        "Landroid/graphics/Bitmap;",
        "read",
        "group",
        "map",
        "selectAtlas",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;",
        "definition",
        "readChunked",
        "address",
        "",
        "byteCount",
        "loadDefinitions",
        "parseAtlasVariants",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;",
        "item",
        "Lorg/json/JSONObject;",
        "runtimeAtlasPath",
        "",
        "relativePath",
        "loadAtlas",
        "path",
        "u16",
        "offset",
        "i32",
        "u32",
        "MapDefinition",
        "AtlasVariants",
        "SelectedAtlas",
        "CacheIdentity",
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
.field public static final ATLAS_COLUMNS:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ATLAS_ROWS:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AUTHORED_ORIGIN_X:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AUTHORED_ORIGIN_Y:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BACKUP_MAP_LAYOUT:J = 0x3002410L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BACKUP_MAP_LAYOUT_BYTES:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$Companion;

.field public static final EWRAM_END:J = 0x203ffffL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final EWRAM_START:J = 0x2000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HOME_INTERIOR_GROUP:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HOME_INTERIOR_MAP:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HOME_INTERIOR_SELECTOR_KIND:Ljava/lang/String; = "emeraldRogueHomeInteriorStyle"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HOME_INTERIOR_STYLE_MAX:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HOME_INTERIOR_STYLE_MIN:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final INDEX_PATH:Ljava/lang/String; = "runtime_maps/maps.json"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final INDIRECT_U8_SELECTOR_KIND:Ljava/lang/String; = "indirectU8"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_AUTHORED_DIMENSION:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_RUNTIME_GRID_BYTES:I = 0x5000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final METATILE_MASK:I = 0x3ff
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final METATILE_SIZE:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROGUE_SAVE_BLOCK_HOME_INTERIOR_STYLE_OFFSET:J = 0x111dL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROGUE_SAVE_BLOCK_POINTER_ADDRESS:J = 0x3003620L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final RUNTIME_HEIGHT_EXTRA:I = 0xe
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final RUNTIME_WIDTH_EXTRA:I = 0xf
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final U32_BYTES:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final UDP_SAFE_READ_BYTES:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final atlases:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;

.field private cachedBitmap:Landroid/graphics/Bitmap;

.field private cachedGrid:[B

.field private cachedIdentity:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final context:Landroid/content/Context;

.field private final definitions$delegate:Lkotlin/Lazy;

.field private final pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p3, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "client"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->context:Landroid/content/Context;

    .line 18
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 19
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 50
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$definitions$2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$definitions$2;-><init>(Ljava/lang/Object;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->definitions$delegate:Lkotlin/Lazy;

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->atlases:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;

    .line 16
    return-void
.end method

.method public static final synthetic access$loadDefinitions(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;)Ljava/util/Map;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    .line 16
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->loadDefinitions()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private final getDefinitions()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;",
            ">;"
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->definitions$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private final i32([BI)I
    .locals 2
    .param p1, "$this$i32"    # [B
    .param p2, "offset"    # I

    .line 256
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->u32([BI)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private final loadAtlas(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "path"    # Ljava/lang/String;

    .line 244
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    .local v1, "$this$loadAtlas_u24lambda_u2413":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    const/4 v2, 0x0

    .line 250
    .local v2, "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadAtlas$1":I
    nop

    .line 245
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 246
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->context:Landroid/content/Context;

    .line 247
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 248
    nop

    .line 249
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "games/pokemon_emerald_rogue/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 245
    invoke-virtual {v3, v4, v5, p1, v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 250
    if-eqz v3, :cond_0

    .line 245
    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 250
    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 293
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-EmeraldRogueRuntimeMapReader$loadAtlas$1$1":I
    const/4 v6, 0x0

    .line 250
    .local v6, "$i$f$loadAtlas$lambda$13$stub_for_inlining":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-EmeraldRogueRuntimeMapReader$loadAtlas$1$1":I
    .end local v6    # "$i$f$loadAtlas$lambda$13$stub_for_inlining":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception v4

    .end local v1    # "$this$loadAtlas_u24lambda_u2413":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v2    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadAtlas$1":I
    .end local p1    # "path":Ljava/lang/String;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$loadAtlas_u24lambda_u2413":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v2    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadAtlas$1":I
    .restart local p1    # "path":Ljava/lang/String;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "path":Ljava/lang/String;
    throw v5

    .restart local p1    # "path":Ljava/lang/String;
    :cond_0
    move-object v7, v0

    .line 244
    .end local v1    # "$this$loadAtlas_u24lambda_u2413":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v2    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadAtlas$1":I
    :goto_0
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 251
    :goto_1
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    move-object v0, v1

    :goto_2
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private final loadDefinitions()Ljava/util/Map;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;",
            ">;"
        }
    .end annotation

    .line 158
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;

    move-object v1, v0

    .local v1, "$this$loadDefinitions_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    const/4 v2, 0x0

    .line 159
    .local v2, "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadDefinitions$1":I
    nop

    .line 164
    nop

    .line 159
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 160
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->context:Landroid/content/Context;

    .line 161
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 162
    const-string v5, "runtime_maps/maps.json"

    .line 163
    const-string v6, "games/pokemon_emerald_rogue/runtime_maps/maps.json"

    .line 159
    invoke-virtual {v0, v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 164
    if-eqz v0, :cond_18

    .line 159
    nop

    .line 164
    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v4, Ljava/io/Reader;

    instance-of v0, v4, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v4, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v3, 0x2000

    invoke-direct {v0, v4, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v4, v0

    .line 159
    :goto_0
    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 164
    :try_start_1
    move-object v0, v4

    check-cast v0, Ljava/io/BufferedReader;

    .line 293
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v3, 0x0

    .line 164
    .local v3, "$i$a$-use-EmeraldRogueRuntimeMapReader$loadDefinitions$1$root$1":I
    new-instance v5, Lorg/json/JSONObject;

    move-object v6, v0

    check-cast v6, Ljava/io/Reader;

    invoke-static {v6}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v3    # "$i$a$-use-EmeraldRogueRuntimeMapReader$loadDefinitions$1$root$1":I
    const/4 v0, 0x0

    :try_start_2
    invoke-static {v4, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 159
    move-object v0, v5

    .line 165
    .local v0, "root":Lorg/json/JSONObject;
    const-string v3, "runtimeBuffer"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 166
    .local v3, "runtime":Lorg/json/JSONObject;
    const-string v4, "formatVersion"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v6, 0x1

    if-ne v4, v6, :cond_1

    move v4, v6

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    const-string v7, "Check failed."

    if-eqz v4, :cond_17

    .line 167
    :try_start_3
    const-string v4, "metatileSize"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/16 v8, 0x10

    if-ne v4, v8, :cond_2

    move v4, v6

    goto :goto_2

    :cond_2
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_16

    .line 168
    const-string v4, "atlasColumns"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/16 v8, 0x20

    if-ne v4, v8, :cond_3

    move v4, v6

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    :goto_3
    if-eqz v4, :cond_15

    .line 169
    const-string v4, "atlasRows"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v8, :cond_4

    move v4, v6

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    :goto_4
    if-eqz v4, :cond_14

    .line 170
    const-string v4, "mapEntryMetatileMask"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/16 v8, 0x3ff

    if-ne v4, v8, :cond_5

    move v4, v6

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    :goto_5
    if-eqz v4, :cond_13

    .line 171
    const-string v4, "authoredOriginX"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/4 v8, 0x7

    if-ne v4, v8, :cond_6

    move v4, v6

    goto :goto_6

    :cond_6
    const/4 v4, 0x0

    :goto_6
    if-eqz v4, :cond_12

    .line 172
    const-string v4, "authoredOriginY"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v8, :cond_7

    move v4, v6

    goto :goto_7

    :cond_7
    const/4 v4, 0x0

    :goto_7
    if-eqz v4, :cond_11

    .line 173
    const-string v4, "widthExtra"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/16 v8, 0xf

    if-ne v4, v8, :cond_8

    move v4, v6

    goto :goto_8

    :cond_8
    const/4 v4, 0x0

    :goto_8
    if-eqz v4, :cond_10

    .line 174
    const-string v4, "heightExtra"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/16 v8, 0xe

    if-ne v4, v8, :cond_9

    move v4, v6

    goto :goto_9

    :cond_9
    const/4 v4, 0x0

    :goto_9
    if-eqz v4, :cond_f

    .line 175
    const-string v4, "maps"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 176
    .local v4, "maps":Lorg/json/JSONArray;
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v7

    move-object v8, v7

    .local v8, "$this$loadDefinitions_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    const/4 v9, 0x0

    .line 177
    .local v9, "$i$a$-buildMap-EmeraldRogueRuntimeMapReader$loadDefinitions$1$1":I
    const/4 v10, 0x0

    .local v10, "index":I
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    :goto_a
    if-ge v10, v11, :cond_e

    .line 178
    invoke-virtual {v4, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 179
    .local v12, "item":Lorg/json/JSONObject;
    const-string v13, "group"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    .line 180
    .local v13, "group":I
    const-string v14, "map"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v14

    move v15, v14

    .line 181
    .local v15, "map":I
    const-string v14, "atlas"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v5, "getString(...)"

    invoke-static {v14, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->runtimeAtlasPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    if-nez v19, :cond_a

    goto :goto_d

    .line 182
    .local v19, "atlas":Ljava/lang/String;
    :cond_a
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    .line 183
    nop

    .line 184
    nop

    .line 185
    const-string v14, "authoredWidth"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 186
    const-string v14, "authoredHeight"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 187
    nop

    .line 188
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v1, v12, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->parseAtlasVariants(Lorg/json/JSONObject;II)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    move-result-object v20

    .line 182
    move-object v14, v5

    move/from16 v21, v15

    .end local v15    # "map":I
    .local v21, "map":I
    move v15, v13

    move/from16 v16, v21

    invoke-direct/range {v14 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;-><init>(IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;)V

    .line 190
    .local v5, "value":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getWidth()I

    move-result v14

    const/16 v15, 0x401

    if-gt v6, v14, :cond_b

    if-ge v14, v15, :cond_b

    move v14, v6

    goto :goto_b

    :cond_b
    const/4 v14, 0x0

    :goto_b
    if-eqz v14, :cond_d

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getHeight()I

    move-result v14

    if-gt v6, v14, :cond_c

    if-ge v14, v15, :cond_c

    move v14, v6

    goto :goto_c

    :cond_c
    const/4 v14, 0x0

    :goto_c
    if-eqz v14, :cond_d

    .line 191
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getGroup()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getMap()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v14, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    invoke-interface {v8, v14, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    .end local v5    # "value":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v12    # "item":Lorg/json/JSONObject;
    .end local v13    # "group":I
    .end local v19    # "atlas":Ljava/lang/String;
    .end local v21    # "map":I
    :cond_d
    :goto_d
    add-int/lit8 v10, v10, 0x1

    goto :goto_a

    .line 194
    .end local v10    # "index":I
    :cond_e
    nop

    .line 176
    .end local v8    # "$this$loadDefinitions_u24lambda_u248_u24lambda_u247":Ljava/util/Map;
    .end local v9    # "$i$a$-buildMap-EmeraldRogueRuntimeMapReader$loadDefinitions$1$1":I
    invoke-static {v7}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v5

    .line 194
    goto :goto_e

    .line 174
    .end local v4    # "maps":Lorg/json/JSONArray;
    :cond_f
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 173
    :cond_10
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 172
    :cond_11
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 171
    :cond_12
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 170
    :cond_13
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 169
    :cond_14
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 168
    :cond_15
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 167
    :cond_16
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 166
    :cond_17
    new-instance v4, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 164
    .end local v0    # "root":Lorg/json/JSONObject;
    .end local v3    # "runtime":Lorg/json/JSONObject;
    :catchall_0
    move-exception v0

    move-object v3, v0

    .end local v1    # "$this$loadDefinitions_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v2    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadDefinitions$1":I
    :try_start_4
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v1    # "$this$loadDefinitions_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v2    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadDefinitions$1":I
    :catchall_1
    move-exception v0

    move-object v5, v0

    :try_start_5
    invoke-static {v4, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5

    :cond_18
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v5

    .line 158
    .end local v1    # "$this$loadDefinitions_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v2    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$loadDefinitions$1":I
    :goto_e
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_f

    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 195
    :goto_f
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    move-object v0, v1

    :cond_19
    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private final parseAtlasVariants(Lorg/json/JSONObject;II)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;
    .locals 27
    .param p1, "item"    # Lorg/json/JSONObject;
    .param p2, "group"    # I
    .param p3, "map"    # I

    .line 198
    const-string v0, "kind"

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v2, p0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .local v2, "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    const/4 v3, 0x0

    .line 199
    .local v3, "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    const/4 v4, 0x3

    move/from16 v5, p2

    if-ne v5, v4, :cond_15

    if-eqz p3, :cond_0

    move-object/from16 v6, p1

    move-object/from16 v26, v2

    move/from16 v24, v3

    goto/16 :goto_7

    .line 200
    :cond_0
    :try_start_1
    const-string v4, "atlasVariants"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v6, p1

    :try_start_2
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_1

    const/4 v2, 0x0

    goto/16 :goto_8

    .line 201
    .local v4, "root":Lorg/json/JSONObject;
    :cond_1
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "emeraldRogueHomeInteriorStyle"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    const/4 v2, 0x0

    goto/16 :goto_8

    .line 202
    :cond_2
    const-string v7, "selector"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_3

    const/4 v2, 0x0

    goto/16 :goto_8

    .line 203
    .local v7, "selector":Lorg/json/JSONObject;
    :cond_3
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "indirectU8"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v2, 0x0

    goto/16 :goto_8

    .line 204
    :cond_4
    const-string v0, "pointerAddress"

    const-wide/16 v8, -0x1

    invoke-virtual {v7, v0, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 205
    .local v10, "pointerAddress":J
    const-string v0, "valueOffset"

    invoke-virtual {v7, v0, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 206
    .local v8, "valueOffset":J
    const-string v0, "validMin"

    const/4 v12, -0x1

    invoke-virtual {v7, v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 207
    .local v0, "validMin":I
    const-string v13, "validMax"

    invoke-virtual {v7, v13, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    move v15, v13

    .line 208
    .local v15, "validMax":I
    const-string v13, "fallbackSelectorValue"

    invoke-virtual {v4, v13, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    .line 209
    .local v13, "fallbackValue":I
    const-wide/32 v16, 0x3003620

    cmp-long v14, v10, v16

    if-nez v14, :cond_14

    .line 210
    const-wide/16 v16, 0x111d

    cmp-long v14, v8, v16

    if-nez v14, :cond_13

    .line 211
    if-nez v0, :cond_12

    .line 212
    const/4 v14, 0x5

    if-ne v15, v14, :cond_11

    .line 213
    const/16 v16, 0x0

    if-gt v0, v13, :cond_5

    if-gt v13, v15, :cond_5

    const/16 v17, 0x1

    goto :goto_0

    :cond_5
    move/from16 v17, v16

    :goto_0
    if-nez v17, :cond_6

    move-object/from16 v26, v2

    move/from16 v24, v3

    move-object/from16 v22, v4

    move v4, v13

    move/from16 v21, v15

    goto/16 :goto_6

    .line 216
    :cond_6
    const-string v1, "variants"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_7

    const/4 v2, 0x0

    goto/16 :goto_8

    .line 217
    .local v1, "variants":Lorg/json/JSONArray;
    :cond_7
    invoke-static {}, Lkotlin/collections/MapsKt;->createMapBuilder()Ljava/util/Map;

    move-result-object v17

    move-object/from16 v18, v17

    .local v18, "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    const/16 v19, 0x0

    .line 218
    .local v19, "$i$a$-buildMap-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1$atlasesByValue$1":I
    const/16 v20, 0x0

    .local v20, "variantIndex":I
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v14

    move/from16 v12, v20

    .end local v20    # "variantIndex":I
    .local v12, "variantIndex":I
    :goto_1
    if-ge v12, v14, :cond_c

    .line 219
    invoke-virtual {v1, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v20

    move-object/from16 v23, v20

    .line 220
    .local v23, "variant":Lorg/json/JSONObject;
    move-object/from16 v20, v1

    .end local v1    # "variants":Lorg/json/JSONArray;
    .local v20, "variants":Lorg/json/JSONArray;
    const-string v1, "selectorValue"

    move/from16 v24, v3

    move-object/from16 v22, v4

    move-object/from16 v3, v23

    const/4 v4, -0x1

    .end local v4    # "root":Lorg/json/JSONObject;
    .end local v23    # "variant":Lorg/json/JSONObject;
    .local v3, "variant":Lorg/json/JSONObject;
    .local v22, "root":Lorg/json/JSONObject;
    .local v24, "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    invoke-virtual {v3, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 221
    .local v1, "selectorValue":I
    const-string v4, "atlas"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v25, v3

    .end local v3    # "variant":Lorg/json/JSONObject;
    .local v25, "variant":Lorg/json/JSONObject;
    const-string v3, "optString(...)"

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->runtimeAtlasPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_8

    move-object/from16 v26, v2

    move-object/from16 v2, v18

    goto :goto_3

    .line 222
    .local v3, "atlas":Ljava/lang/String;
    :cond_8
    if-gt v0, v1, :cond_9

    if-gt v1, v15, :cond_9

    const/4 v4, 0x1

    goto :goto_2

    :cond_9
    move/from16 v4, v16

    :goto_2
    if-eqz v4, :cond_a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object/from16 v26, v2

    move-object/from16 v2, v18

    .end local v18    # "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .local v2, "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .local v26, "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 223
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 222
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .local v2, "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v18    # "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    :cond_a
    move-object/from16 v26, v2

    move-object/from16 v2, v18

    .line 218
    .end local v1    # "selectorValue":I
    .end local v3    # "atlas":Ljava/lang/String;
    .end local v18    # "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .end local v25    # "variant":Lorg/json/JSONObject;
    .local v2, "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    :cond_b
    :goto_3
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v18, v2

    move-object/from16 v1, v20

    move-object/from16 v4, v22

    move/from16 v3, v24

    move-object/from16 v2, v26

    goto :goto_1

    .end local v20    # "variants":Lorg/json/JSONArray;
    .end local v22    # "root":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .local v1, "variants":Lorg/json/JSONArray;
    .local v2, "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .local v3, "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v4    # "root":Lorg/json/JSONObject;
    .restart local v18    # "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    :cond_c
    move-object/from16 v20, v1

    move-object/from16 v26, v2

    move/from16 v24, v3

    move-object/from16 v22, v4

    move-object/from16 v2, v18

    .line 226
    .end local v1    # "variants":Lorg/json/JSONArray;
    .end local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v4    # "root":Lorg/json/JSONObject;
    .end local v12    # "variantIndex":I
    .end local v18    # "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .local v2, "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .restart local v20    # "variants":Lorg/json/JSONArray;
    .restart local v22    # "root":Lorg/json/JSONObject;
    .restart local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    nop

    .line 217
    .end local v2    # "$this$parseAtlasVariants_u24lambda_u2411_u24lambda_u249":Ljava/util/Map;
    .end local v19    # "$i$a$-buildMap-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1$atlasesByValue$1":I
    invoke-static/range {v17 .. v17}, Lkotlin/collections/MapsKt;->build(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    .line 227
    .local v1, "atlasesByValue":Ljava/util/Map;
    new-instance v2, Lkotlin/ranges/IntRange;

    invoke-direct {v2, v0, v15}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 294
    .local v3, "$i$f$any":I
    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_d

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    move/from16 v14, v16

    goto :goto_5

    .line 295
    :cond_d
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f

    move-object v12, v4

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv":I
    move v14, v12

    .local v14, "it":I
    const/16 v17, 0x0

    .line 227
    .local v17, "$i$a$-any-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1$1":I
    move-object/from16 v18, v2

    .end local v2    # "$this$any$iv":Ljava/lang/Iterable;
    .local v18, "$this$any$iv":Ljava/lang/Iterable;
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    .line 295
    .end local v14    # "it":I
    .end local v17    # "$i$a$-any-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1$1":I
    if-nez v2, :cond_e

    const/4 v14, 0x1

    goto :goto_5

    :cond_e
    move-object/from16 v2, v18

    goto :goto_4

    .line 296
    .end local v12    # "element$iv":I
    .end local v18    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v2    # "$this$any$iv":Ljava/lang/Iterable;
    :cond_f
    move-object/from16 v18, v2

    .end local v2    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v18    # "$this$any$iv":Ljava/lang/Iterable;
    move/from16 v14, v16

    .line 227
    .end local v3    # "$i$f$any":I
    .end local v18    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_5
    if-eqz v14, :cond_10

    const/4 v2, 0x0

    goto/16 :goto_8

    .line 228
    :cond_10
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    .line 229
    nop

    .line 230
    nop

    .line 231
    new-instance v3, Lkotlin/ranges/IntRange;

    invoke-direct {v3, v0, v15}, Lkotlin/ranges/IntRange;-><init>(II)V

    .line 232
    nop

    .line 233
    nop

    .line 228
    move-object v12, v2

    move v4, v13

    .end local v13    # "fallbackValue":I
    .local v4, "fallbackValue":I
    move-wide v13, v10

    move/from16 v21, v15

    .end local v15    # "validMax":I
    .local v21, "validMax":I
    move-wide v15, v8

    move-object/from16 v17, v3

    move/from16 v18, v4

    move-object/from16 v19, v1

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;-><init>(JJLkotlin/ranges/IntRange;ILjava/util/Map;)V

    .line 234
    goto :goto_8

    .line 212
    .end local v1    # "atlasesByValue":Ljava/util/Map;
    .end local v20    # "variants":Lorg/json/JSONArray;
    .end local v21    # "validMax":I
    .end local v22    # "root":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .local v2, "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .local v3, "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .local v4, "root":Lorg/json/JSONObject;
    .restart local v13    # "fallbackValue":I
    .restart local v15    # "validMax":I
    :cond_11
    move-object/from16 v26, v2

    move/from16 v24, v3

    move-object/from16 v22, v4

    move v4, v13

    move/from16 v21, v15

    .end local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v13    # "fallbackValue":I
    .end local v15    # "validMax":I
    .local v4, "fallbackValue":I
    .restart local v21    # "validMax":I
    .restart local v22    # "root":Lorg/json/JSONObject;
    .restart local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    goto :goto_6

    .line 211
    .end local v21    # "validMax":I
    .end local v22    # "root":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .local v4, "root":Lorg/json/JSONObject;
    .restart local v13    # "fallbackValue":I
    .restart local v15    # "validMax":I
    :cond_12
    move-object/from16 v26, v2

    move/from16 v24, v3

    move-object/from16 v22, v4

    move v4, v13

    move/from16 v21, v15

    .end local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v13    # "fallbackValue":I
    .end local v15    # "validMax":I
    .local v4, "fallbackValue":I
    .restart local v21    # "validMax":I
    .restart local v22    # "root":Lorg/json/JSONObject;
    .restart local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    goto :goto_6

    .line 210
    .end local v21    # "validMax":I
    .end local v22    # "root":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .local v4, "root":Lorg/json/JSONObject;
    .restart local v13    # "fallbackValue":I
    .restart local v15    # "validMax":I
    :cond_13
    move-object/from16 v26, v2

    move/from16 v24, v3

    move-object/from16 v22, v4

    move v4, v13

    move/from16 v21, v15

    .end local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v13    # "fallbackValue":I
    .end local v15    # "validMax":I
    .local v4, "fallbackValue":I
    .restart local v21    # "validMax":I
    .restart local v22    # "root":Lorg/json/JSONObject;
    .restart local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    goto :goto_6

    .line 209
    .end local v21    # "validMax":I
    .end local v22    # "root":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .local v4, "root":Lorg/json/JSONObject;
    .restart local v13    # "fallbackValue":I
    .restart local v15    # "validMax":I
    :cond_14
    move-object/from16 v26, v2

    move/from16 v24, v3

    move-object/from16 v22, v4

    move v4, v13

    move/from16 v21, v15

    .line 214
    .end local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v13    # "fallbackValue":I
    .end local v15    # "validMax":I
    .local v4, "fallbackValue":I
    .restart local v21    # "validMax":I
    .restart local v22    # "root":Lorg/json/JSONObject;
    .restart local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    :goto_6
    const/4 v2, 0x0

    goto :goto_8

    .line 198
    .end local v0    # "validMin":I
    .end local v4    # "fallbackValue":I
    .end local v7    # "selector":Lorg/json/JSONObject;
    .end local v8    # "valueOffset":J
    .end local v10    # "pointerAddress":J
    .end local v21    # "validMax":I
    .end local v22    # "root":Lorg/json/JSONObject;
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    :catchall_0
    move-exception v0

    move-object/from16 v6, p1

    goto :goto_9

    .line 199
    .restart local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .restart local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    :cond_15
    move-object/from16 v6, p1

    move-object/from16 v26, v2

    move/from16 v24, v3

    .end local v2    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    .end local v3    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .restart local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    :goto_7
    const/4 v2, 0x0

    .line 198
    .end local v24    # "$i$a$-runCatching-EmeraldRogueRuntimeMapReader$parseAtlasVariants$1":I
    .end local v26    # "$this$parseAtlasVariants_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
    :goto_8
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    goto :goto_9

    :catchall_2
    move-exception v0

    move-object/from16 v6, p1

    move/from16 v5, p2

    :goto_9
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 235
    :goto_a
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v1, 0x0

    goto :goto_b

    :cond_16
    move-object v1, v0

    :goto_b
    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    return-object v1
.end method

.method private final readChunked(JI)[B
    .locals 10
    .param p1, "address"    # J
    .param p3, "byteCount"    # I

    .line 147
    new-array v7, p3, [B

    .line 148
    .local v7, "output":[B
    const/4 v0, 0x0

    move v8, v0

    .line 149
    .local v8, "offset":I
    :goto_0
    if-ge v8, p3, :cond_4

    .line 150
    const/16 v0, 0x400

    sub-int v1, p3, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 151
    .local v9, "count":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    int-to-long v1, v8

    add-long/2addr v1, p1

    invoke-virtual {v0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    move-object v2, v0

    .line 293
    .local v2, "it":[B
    const/4 v3, 0x0

    .line 151
    .local v3, "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$readChunked$chunk$1":I
    array-length v4, v2

    if-ne v4, v9, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .end local v2    # "it":[B
    .end local v3    # "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$readChunked$chunk$1":I
    :goto_1
    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    move-object v0, v1

    :goto_2
    if-nez v0, :cond_2

    goto :goto_3

    .line 152
    .local v0, "chunk":[B
    :cond_2
    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v7

    move v2, v8

    invoke-static/range {v0 .. v6}, Lkotlin/collections/ArraysKt;->copyInto$default([B[BIIIILjava/lang/Object;)[B

    .line 153
    add-int/2addr v8, v9

    .end local v0    # "chunk":[B
    .end local v9    # "count":I
    goto :goto_0

    .line 151
    .restart local v9    # "count":I
    :cond_3
    :goto_3
    return-object v1

    .line 155
    .end local v9    # "count":I
    :cond_4
    return-object v7
.end method

.method private final runtimeAtlasPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "relativePath"    # Ljava/lang/String;

    .line 238
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v2, 0x5c

    const/16 v3, 0x2f

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 239
    .local v0, "normalized":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const/4 v4, 0x0

    if-nez v1, :cond_9

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v5, 0x2f

    const/4 v6, 0x2

    invoke-static {v1, v5, v3, v6, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const/16 v7, 0x3a

    invoke-static {v1, v7, v3, v6, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_5

    .line 240
    :cond_1
    move-object v6, v0

    check-cast v6, Ljava/lang/CharSequence;

    new-array v7, v2, [C

    aput-char v5, v7, v3

    const/4 v10, 0x6

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 297
    .local v5, "$i$f$any":I
    instance-of v6, v1, Ljava/util/Collection;

    if-eqz v6, :cond_2

    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    move v2, v3

    goto :goto_4

    .line 298
    :cond_2
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 240
    .local v9, "$i$a$-any-EmeraldRogueRuntimeMapReader$runtimeAtlasPath$1":I
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-nez v10, :cond_4

    move v10, v2

    goto :goto_1

    :cond_4
    move v10, v3

    :goto_1
    if-nez v10, :cond_6

    const-string v10, "."

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    const-string v10, ".."

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_2

    :cond_5
    move v8, v3

    goto :goto_3

    :cond_6
    :goto_2
    move v8, v2

    .line 298
    .end local v8    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-any-EmeraldRogueRuntimeMapReader$runtimeAtlasPath$1":I
    :goto_3
    if-eqz v8, :cond_3

    goto :goto_4

    .line 299
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_7
    move v2, v3

    .line 240
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$any":I
    :goto_4
    if-eqz v2, :cond_8

    return-object v4

    .line 241
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "runtime_maps/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 239
    :cond_9
    :goto_5
    return-object v4
.end method

.method private final selectAtlas(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .locals 14
    .param p1, "definition"    # Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    .line 118
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getAtlasVariants()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 119
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getAtlas()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v0

    .line 120
    .local v0, "variants":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;
    :cond_0
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getAtlasesByValue()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getAtlas()Ljava/lang/String;

    move-result-object v2

    .line 121
    .local v2, "fallbackPath":Ljava/lang/String;
    :cond_1
    nop

    .line 123
    nop

    .line 121
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getPointerAddress()J

    move-result-wide v4

    const/4 v6, 0x4

    invoke-virtual {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 122
    if-eqz v3, :cond_e

    .line 121
    nop

    .line 122
    move-object v4, v3

    .line 293
    .local v4, "it":[B
    const/4 v5, 0x0

    .line 122
    .local v5, "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$selectAtlas$pointer$1":I
    array-length v7, v4

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v7, v6, :cond_2

    move v4, v8

    goto :goto_0

    :cond_2
    move v4, v9

    .end local v4    # "it":[B
    .end local v5    # "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$selectAtlas$pointer$1":I
    :goto_0
    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move-object v3, v1

    .line 123
    :goto_1
    if-eqz v3, :cond_e

    .line 121
    nop

    .line 123
    invoke-direct {p0, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->u32([BI)J

    move-result-wide v3

    .line 121
    nop

    .line 125
    .local v3, "pointer":J
    const-wide/32 v5, 0x2000000

    cmp-long v7, v5, v3

    const-wide/32 v10, 0x2040000

    if-gtz v7, :cond_4

    cmp-long v7, v3, v10

    if-gez v7, :cond_4

    move v7, v8

    goto :goto_2

    :cond_4
    move v7, v9

    :goto_2
    if-nez v7, :cond_5

    .line 126
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v1

    .line 128
    :cond_5
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getValueOffset()J

    move-result-wide v12

    add-long/2addr v12, v3

    .line 129
    .local v12, "valueAddress":J
    cmp-long v5, v5, v12

    if-gtz v5, :cond_6

    cmp-long v5, v12, v10

    if-gez v5, :cond_6

    move v5, v8

    goto :goto_3

    :cond_6
    move v5, v9

    :goto_3
    if-nez v5, :cond_7

    .line 130
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v1

    .line 132
    :cond_7
    nop

    .line 136
    nop

    .line 135
    nop

    .line 134
    nop

    .line 132
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v5, v12, v13, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    .line 133
    if-eqz v5, :cond_d

    .line 132
    nop

    .line 133
    move-object v6, v5

    .line 293
    .local v6, "it":[B
    const/4 v7, 0x0

    .line 133
    .local v7, "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$selectAtlas$selectorValue$1":I
    array-length v10, v6

    if-ne v10, v8, :cond_8

    move v6, v8

    goto :goto_4

    :cond_8
    move v6, v9

    .end local v6    # "it":[B
    .end local v7    # "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$selectAtlas$selectorValue$1":I
    :goto_4
    if-eqz v6, :cond_9

    move-object v1, v5

    .line 134
    :cond_9
    if-eqz v1, :cond_d

    .line 132
    nop

    .line 134
    aget-byte v1, v1, v9

    .line 135
    nop

    .line 132
    nop

    .line 135
    nop

    .line 136
    nop

    .line 132
    nop

    .line 136
    and-int/lit16 v1, v1, 0xff

    .line 132
    nop

    .line 138
    .local v1, "selectorValue":I
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getValidValues()Lkotlin/ranges/IntRange;

    move-result-object v5

    invoke-virtual {v5}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v6

    invoke-virtual {v5}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v5

    if-gt v1, v5, :cond_a

    if-gt v6, v1, :cond_a

    goto :goto_5

    :cond_a
    move v8, v9

    :goto_5
    if-nez v8, :cond_b

    .line 139
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v5

    .line 141
    :cond_b
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getAtlasesByValue()Ljava/util/Map;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_c

    .line 142
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v5

    .line 143
    .local v5, "path":Ljava/lang/String;
    :cond_c
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v6

    .line 137
    .end local v1    # "selectorValue":I
    .end local v5    # "path":Ljava/lang/String;
    :cond_d
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v1

    .line 124
    .end local v3    # "pointer":J
    .end local v12    # "valueAddress":J
    :cond_e
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->getFallbackValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;-><init>(Ljava/lang/String;Ljava/lang/Integer;)V

    return-object v1
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 254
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
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 259
    aget-byte v0, p1, p2

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 260
    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 259
    or-long/2addr v0, v4

    .line 261
    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 259
    or-long/2addr v0, v4

    .line 262
    add-int/lit8 v4, p2, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 259
    or-long/2addr v0, v2

    .line 262
    nop

    .line 259
    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 262
    return-wide v0
.end method


# virtual methods
.method public final read(II)Landroid/graphics/Bitmap;
    .locals 31
    .param p1, "group"    # I
    .param p2, "map"    # I

    .line 57
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->getDefinitions()Ljava/util/Map;

    move-result-object v1

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 58
    .local v1, "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    :cond_0
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v4, 0x3002410

    const/16 v6, 0xc

    invoke-virtual {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 59
    if-eqz v3, :cond_13

    .line 58
    nop

    .line 59
    move-object v4, v3

    .line 293
    .local v4, "it":[B
    const/4 v5, 0x0

    .line 59
    .local v5, "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$read$layout$1":I
    array-length v7, v4

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-lt v7, v6, :cond_1

    move v4, v8

    goto :goto_0

    :cond_1
    move v4, v9

    .end local v4    # "it":[B
    .end local v5    # "$i$a$-takeIf-EmeraldRogueRuntimeMapReader$read$layout$1":I
    :goto_0
    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v2

    .line 58
    :goto_1
    if-eqz v3, :cond_12

    .line 60
    .local v3, "layout":[B
    invoke-direct {v0, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->i32([BI)I

    move-result v4

    .line 61
    .local v4, "runtimeWidth":I
    const/4 v5, 0x4

    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->i32([BI)I

    move-result v5

    .line 62
    .local v5, "runtimeHeight":I
    const/16 v6, 0x8

    invoke-direct {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->u32([BI)J

    move-result-wide v6

    .line 63
    .local v6, "gridAddress":J
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getWidth()I

    move-result v10

    add-int/lit8 v10, v10, 0xf

    if-ne v4, v10, :cond_11

    .line 64
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getHeight()I

    move-result v10

    add-int/lit8 v10, v10, 0xe

    if-ne v5, v10, :cond_10

    .line 65
    const-wide/32 v10, 0x2000000

    cmp-long v10, v10, v6

    if-gtz v10, :cond_3

    const-wide/32 v10, 0x2040000

    cmp-long v10, v6, v10

    if-gez v10, :cond_3

    move v10, v8

    goto :goto_2

    :cond_3
    move v10, v9

    :goto_2
    if-nez v10, :cond_4

    move/from16 v15, p1

    move-object/from16 v22, v1

    move-object v1, v2

    move-object/from16 v19, v3

    move/from16 v23, v4

    move/from16 v20, v5

    move-wide/from16 v16, v6

    goto/16 :goto_8

    .line 67
    :cond_4
    mul-int v10, v4, v5

    const/4 v11, 0x2

    mul-int/2addr v10, v11

    .line 68
    .local v10, "byteCount":I
    if-gt v11, v10, :cond_5

    const/16 v11, 0x5001

    if-ge v10, v11, :cond_5

    goto :goto_3

    :cond_5
    move v8, v9

    :goto_3
    if-nez v8, :cond_6

    return-object v2

    .line 69
    :cond_6
    invoke-direct {v0, v6, v7, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->readChunked(JI)[B

    move-result-object v8

    if-nez v8, :cond_7

    return-object v2

    .line 70
    .local v8, "grid":[B
    :cond_7
    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->selectAtlas(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;

    move-result-object v11

    .line 71
    .local v11, "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    .line 72
    nop

    .line 73
    nop

    .line 74
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;->getPath()Ljava/lang/String;

    move-result-object v13

    .line 75
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;->getSelectorValue()Ljava/lang/Integer;

    move-result-object v14

    .line 71
    move/from16 v15, p1

    move/from16 v9, p2

    invoke-direct {v12, v15, v9, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;-><init>(IILjava/lang/String;Ljava/lang/Integer;)V

    .line 77
    .local v12, "identity":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->cachedIdentity:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->cachedGrid:[B

    invoke-static {v8, v13}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v13

    if-eqz v13, :cond_8

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->cachedBitmap:Landroid/graphics/Bitmap;

    return-object v2

    .line 79
    :cond_8
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->atlases:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;->getPath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    if-nez v13, :cond_a

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;->getPath()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->loadAtlas(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v13

    if-eqz v13, :cond_9

    move-object v14, v13

    .local v14, "it":Landroid/graphics/Bitmap;
    const/16 v17, 0x0

    .line 80
    .local v17, "$i$a$-also-EmeraldRogueRuntimeMapReader$read$atlas$1":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->atlases:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;

    move-object/from16 v19, v3

    .end local v3    # "layout":[B
    .local v19, "layout":[B
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$atlases$1;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    nop

    .line 79
    .end local v14    # "it":Landroid/graphics/Bitmap;
    .end local v17    # "$i$a$-also-EmeraldRogueRuntimeMapReader$read$atlas$1":I
    goto :goto_4

    .end local v19    # "layout":[B
    .restart local v3    # "layout":[B
    :cond_9
    move-object/from16 v19, v3

    .end local v3    # "layout":[B
    .restart local v19    # "layout":[B
    const/4 v13, 0x0

    :goto_4
    if-nez v13, :cond_b

    .line 81
    const/4 v2, 0x0

    return-object v2

    .line 79
    .end local v19    # "layout":[B
    .restart local v3    # "layout":[B
    :cond_a
    move-object/from16 v19, v3

    .end local v3    # "layout":[B
    .restart local v19    # "layout":[B
    :cond_b
    move-object v2, v13

    .line 82
    .local v2, "atlas":Landroid/graphics/Bitmap;
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/16 v13, 0x200

    if-lt v3, v13, :cond_f

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-ge v3, v13, :cond_c

    move-object/from16 v22, v1

    move/from16 v23, v4

    move/from16 v20, v5

    move-wide/from16 v16, v6

    move/from16 v24, v10

    move-object/from16 v27, v11

    goto/16 :goto_7

    .line 87
    :cond_c
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x10

    .line 88
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getHeight()I

    move-result v13

    mul-int/lit8 v13, v13, 0x10

    .line 89
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 86
    invoke-static {v3, v13, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v13, "createBitmap(...)"

    invoke-static {v3, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    .local v3, "output":Landroid/graphics/Bitmap;
    new-instance v13, Landroid/graphics/Canvas;

    invoke-direct {v13, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 92
    .local v13, "canvas":Landroid/graphics/Canvas;
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14}, Landroid/graphics/Paint;-><init>()V

    move-object/from16 v17, v14

    .line 293
    .local v17, "$this$read_u24lambda_u242":Landroid/graphics/Paint;
    const/16 v18, 0x0

    .line 92
    .local v18, "$i$a$-apply-EmeraldRogueRuntimeMapReader$read$paint$1":I
    move/from16 v20, v5

    move-object/from16 v5, v17

    move-wide/from16 v16, v6

    const/4 v6, 0x0

    .end local v6    # "gridAddress":J
    .end local v17    # "$this$read_u24lambda_u242":Landroid/graphics/Paint;
    .local v5, "$this$read_u24lambda_u242":Landroid/graphics/Paint;
    .local v16, "gridAddress":J
    .local v20, "runtimeHeight":I
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .end local v5    # "$this$read_u24lambda_u242":Landroid/graphics/Paint;
    .end local v18    # "$i$a$-apply-EmeraldRogueRuntimeMapReader$read$paint$1":I
    move-object v5, v14

    .line 93
    .local v5, "paint":Landroid/graphics/Paint;
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 94
    .local v6, "source":Landroid/graphics/Rect;
    new-instance v7, Landroid/graphics/Rect;

    invoke-direct {v7}, Landroid/graphics/Rect;-><init>()V

    .line 95
    .local v7, "destination":Landroid/graphics/Rect;
    const/4 v14, 0x0

    .local v14, "y":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getHeight()I

    move-result v9

    :goto_5
    if-ge v14, v9, :cond_e

    .line 96
    const/16 v18, 0x0

    move/from16 v21, v9

    .local v18, "x":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->getWidth()I

    move-result v9

    move-object/from16 v22, v1

    move/from16 v1, v18

    .end local v18    # "x":I
    .local v1, "x":I
    .local v22, "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    :goto_6
    if-ge v1, v9, :cond_d

    .line 97
    add-int/lit8 v18, v14, 0x7

    mul-int v18, v18, v4

    add-int v18, v18, v1

    add-int/lit8 v18, v18, 0x7

    .line 98
    .local v18, "runtimeIndex":I
    move/from16 v23, v4

    .end local v4    # "runtimeWidth":I
    .local v23, "runtimeWidth":I
    mul-int/lit8 v4, v18, 0x2

    invoke-direct {v0, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->u16([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x3ff

    .line 99
    .local v4, "metatile":I
    rem-int/lit8 v24, v4, 0x20

    move/from16 v25, v9

    mul-int/lit8 v9, v24, 0x10

    .line 100
    .local v9, "atlasX":I
    div-int/lit8 v24, v4, 0x20

    move/from16 v26, v4

    .end local v4    # "metatile":I
    .local v26, "metatile":I
    mul-int/lit8 v4, v24, 0x10

    .line 101
    .local v4, "atlasY":I
    move/from16 v24, v10

    .end local v10    # "byteCount":I
    .local v24, "byteCount":I
    add-int/lit8 v10, v9, 0x10

    move-object/from16 v27, v11

    .end local v11    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .local v27, "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    add-int/lit8 v11, v4, 0x10

    invoke-virtual {v6, v9, v4, v10, v11}, Landroid/graphics/Rect;->set(IIII)V

    .line 102
    nop

    .line 103
    mul-int/lit8 v10, v1, 0x10

    .line 104
    mul-int/lit8 v11, v14, 0x10

    .line 105
    add-int/lit8 v28, v1, 0x1

    move/from16 v29, v4

    .end local v4    # "atlasY":I
    .local v29, "atlasY":I
    mul-int/lit8 v4, v28, 0x10

    .line 106
    add-int/lit8 v28, v14, 0x1

    move/from16 v30, v9

    .end local v9    # "atlasX":I
    .local v30, "atlasX":I
    mul-int/lit8 v9, v28, 0x10

    .line 102
    invoke-virtual {v7, v10, v11, v4, v9}, Landroid/graphics/Rect;->set(IIII)V

    .line 108
    invoke-virtual {v13, v2, v6, v7, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 96
    .end local v18    # "runtimeIndex":I
    .end local v26    # "metatile":I
    .end local v29    # "atlasY":I
    .end local v30    # "atlasX":I
    add-int/lit8 v1, v1, 0x1

    move/from16 v4, v23

    move/from16 v10, v24

    move/from16 v9, v25

    move-object/from16 v11, v27

    goto :goto_6

    .end local v23    # "runtimeWidth":I
    .end local v24    # "byteCount":I
    .end local v27    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .local v4, "runtimeWidth":I
    .restart local v10    # "byteCount":I
    .restart local v11    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    :cond_d
    move/from16 v23, v4

    move/from16 v24, v10

    move-object/from16 v27, v11

    .line 95
    .end local v1    # "x":I
    .end local v4    # "runtimeWidth":I
    .end local v10    # "byteCount":I
    .end local v11    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .restart local v23    # "runtimeWidth":I
    .restart local v24    # "byteCount":I
    .restart local v27    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v21

    move-object/from16 v1, v22

    goto :goto_5

    .line 111
    .end local v14    # "y":I
    .end local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v23    # "runtimeWidth":I
    .end local v24    # "byteCount":I
    .end local v27    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .local v1, "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v4    # "runtimeWidth":I
    .restart local v10    # "byteCount":I
    .restart local v11    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    :cond_e
    iput-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->cachedIdentity:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    .line 112
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->cachedGrid:[B

    .line 113
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;->cachedBitmap:Landroid/graphics/Bitmap;

    .line 114
    return-object v3

    .line 82
    .end local v3    # "output":Landroid/graphics/Bitmap;
    .end local v7    # "destination":Landroid/graphics/Rect;
    .end local v13    # "canvas":Landroid/graphics/Canvas;
    .end local v16    # "gridAddress":J
    .end local v20    # "runtimeHeight":I
    .local v5, "runtimeHeight":I
    .local v6, "gridAddress":J
    :cond_f
    move-object/from16 v22, v1

    move/from16 v23, v4

    move/from16 v20, v5

    move-wide/from16 v16, v6

    move/from16 v24, v10

    move-object/from16 v27, v11

    .line 83
    .end local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v4    # "runtimeWidth":I
    .end local v5    # "runtimeHeight":I
    .end local v6    # "gridAddress":J
    .end local v10    # "byteCount":I
    .end local v11    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .restart local v16    # "gridAddress":J
    .restart local v20    # "runtimeHeight":I
    .restart local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v23    # "runtimeWidth":I
    .restart local v24    # "byteCount":I
    .restart local v27    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    :goto_7
    const/4 v1, 0x0

    return-object v1

    .line 64
    .end local v2    # "atlas":Landroid/graphics/Bitmap;
    .end local v8    # "grid":[B
    .end local v12    # "identity":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;
    .end local v16    # "gridAddress":J
    .end local v19    # "layout":[B
    .end local v20    # "runtimeHeight":I
    .end local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v23    # "runtimeWidth":I
    .end local v24    # "byteCount":I
    .end local v27    # "selectedAtlas":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$SelectedAtlas;
    .restart local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .local v3, "layout":[B
    .restart local v4    # "runtimeWidth":I
    .restart local v5    # "runtimeHeight":I
    .restart local v6    # "gridAddress":J
    :cond_10
    move/from16 v15, p1

    move-object/from16 v22, v1

    move-object v1, v2

    move-object/from16 v19, v3

    move/from16 v23, v4

    move/from16 v20, v5

    move-wide/from16 v16, v6

    .end local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v3    # "layout":[B
    .end local v4    # "runtimeWidth":I
    .end local v5    # "runtimeHeight":I
    .end local v6    # "gridAddress":J
    .restart local v16    # "gridAddress":J
    .restart local v19    # "layout":[B
    .restart local v20    # "runtimeHeight":I
    .restart local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v23    # "runtimeWidth":I
    goto :goto_8

    .line 63
    .end local v16    # "gridAddress":J
    .end local v19    # "layout":[B
    .end local v20    # "runtimeHeight":I
    .end local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v23    # "runtimeWidth":I
    .restart local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v3    # "layout":[B
    .restart local v4    # "runtimeWidth":I
    .restart local v5    # "runtimeHeight":I
    .restart local v6    # "gridAddress":J
    :cond_11
    move/from16 v15, p1

    move-object/from16 v22, v1

    move-object v1, v2

    move-object/from16 v19, v3

    move/from16 v23, v4

    move/from16 v20, v5

    move-wide/from16 v16, v6

    .line 66
    .end local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v3    # "layout":[B
    .end local v4    # "runtimeWidth":I
    .end local v5    # "runtimeHeight":I
    .end local v6    # "gridAddress":J
    .restart local v16    # "gridAddress":J
    .restart local v19    # "layout":[B
    .restart local v20    # "runtimeHeight":I
    .restart local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v23    # "runtimeWidth":I
    :goto_8
    return-object v1

    .line 58
    .end local v16    # "gridAddress":J
    .end local v19    # "layout":[B
    .end local v20    # "runtimeHeight":I
    .end local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .end local v23    # "runtimeWidth":I
    .restart local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    :cond_12
    move/from16 v15, p1

    move-object/from16 v22, v1

    move-object v1, v2

    .end local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    goto :goto_9

    .line 59
    .end local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    :cond_13
    move/from16 v15, p1

    move-object/from16 v22, v1

    move-object v1, v2

    .end local v1    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .restart local v22    # "definition":Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    :goto_9
    return-object v1
.end method
