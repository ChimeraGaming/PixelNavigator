.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
.super Landroid/view/View;
.source "BreathOfFireIVTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIVTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIVTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,886:1\n1#2:887\n1872#3,3:888\n774#3:891\n865#3,2:892\n1863#3,2:894\n1863#3,2:896\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIVTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView\n*L\n520#1:888,3\n552#1:891\n552#1:892,2\n554#1:894,2\n625#1:896,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00fe\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0014\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u0000 \u008c\u00012\u00020\u00012\u00020\u0002:\u000c\u0087\u0001\u0088\u0001\u0089\u0001\u008a\u0001\u008b\u0001\u008c\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0006\u0010F\u001a\u00020,J\u0008\u0010G\u001a\u00020HH\u0002J\u0010\u0010I\u001a\u00020H2\u0006\u0010J\u001a\u00020KH\u0014J,\u0010L\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0008\u0010M\u001a\u0004\u0018\u00010%2\u0008\u0010N\u001a\u0004\u0018\u00010=2\u0006\u0010O\u001a\u00020.H\u0002J \u0010P\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010Q\u001a\u00020R2\u0006\u0010S\u001a\u00020$H\u0002J(\u0010T\u001a\u0002002\u0006\u0010U\u001a\u0002002\u0006\u0010V\u001a\u0002002\u0006\u0010W\u001a\u0002002\u0006\u0010X\u001a\u000200H\u0002J\u0018\u0010Y\u001a\u00020Z2\u0006\u0010[\u001a\u0002002\u0006\u0010\\\u001a\u000200H\u0002J\u0010\u0010]\u001a\u00020$2\u0006\u0010^\u001a\u00020$H\u0002J$\u0010_\u001a\u000e\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u0002000#2\u0006\u0010`\u001a\u0002042\u0006\u0010a\u001a\u00020\u001dH\u0002J$\u0010b\u001a\u000e\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u0002000#2\u0006\u0010`\u001a\u0002042\u0006\u0010a\u001a\u00020\u001dH\u0002J.\u0010c\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010`\u001a\u0002042\u0006\u0010d\u001a\u00020e2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020\u001d07H\u0002J.\u0010f\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010`\u001a\u0002042\u0006\u0010d\u001a\u00020e2\u000c\u0010g\u001a\u0008\u0012\u0004\u0012\u00020807H\u0002J \u0010h\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010i\u001a\u0002002\u0006\u0010j\u001a\u000200H\u0002J \u0010k\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010i\u001a\u0002002\u0006\u0010j\u001a\u000200H\u0002J(\u0010l\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010i\u001a\u0002002\u0006\u0010j\u001a\u0002002\u0006\u0010S\u001a\u00020$H\u0002J(\u0010m\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010`\u001a\u0002042\u0006\u0010d\u001a\u00020e2\u0006\u0010n\u001a\u000202H\u0002J8\u0010o\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010i\u001a\u0002002\u0006\u0010p\u001a\u0002002\u0006\u0010q\u001a\u00020$2\u0006\u0010^\u001a\u00020$2\u0006\u0010r\u001a\u00020.H\u0002J0\u0010s\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010`\u001a\u0002042\u0006\u0010d\u001a\u00020e2\u0006\u0010t\u001a\u00020\u001d2\u0006\u0010^\u001a\u00020$H\u0002J\u0012\u0010u\u001a\u0004\u0018\u00010%2\u0006\u0010v\u001a\u00020.H\u0002J\u0012\u0010w\u001a\u0004\u0018\u00010%2\u0006\u0010v\u001a\u00020.H\u0002J0\u0010x\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010y\u001a\u00020%2\u0006\u0010z\u001a\u0002002\u0006\u0010p\u001a\u0002002\u0006\u0010{\u001a\u000200H\u0002J\u0018\u0010|\u001a\u00020H2\u0006\u0010J\u001a\u00020K2\u0006\u0010}\u001a\u00020.H\u0002J\u0011\u0010~\u001a\u00020,2\u0007\u0010\u007f\u001a\u00030\u0080\u0001H\u0016J\n\u0010\u0081\u0001\u001a\u00030\u0082\u0001H\u0016J\t\u0010\u0083\u0001\u001a\u00020HH\u0016J\t\u0010\u0084\u0001\u001a\u00020HH\u0014J\u0012\u0010\u0085\u0001\u001a\u0002002\u0007\u0010\u0086\u0001\u001a\u000200H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0015\u001a\n \u0017*\u0004\u0018\u00010\u00160\u0016X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010!\u001a\u001a\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020$0#\u0012\u0004\u0012\u00020%0\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u000e\u0012\u0004\u0012\u00020$\u0012\u0004\u0012\u00020%0\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010(\u001a\u0004\u0018\u00010%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000102X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u000104X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00105\u001a\u0004\u0018\u00010%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00106\u001a\u0008\u0012\u0004\u0012\u00020807X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00109\u001a\u0004\u0018\u00010:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010<\u001a\u0004\u0018\u00010=X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020EX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u008d\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "memoryReader",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;",
        "battleReader",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;",
        "assetPack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "mapCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "kotlin.jvm.PlatformType",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "lock",
        "",
        "trail",
        "Lkotlin/collections/ArrayDeque;",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
        "paint",
        "Landroid/graphics/Paint;",
        "bitmapPaint",
        "actorSprites",
        "",
        "Lkotlin/Pair;",
        "",
        "Landroid/graphics/Bitmap;",
        "playerSprites",
        "chestSprite",
        "fullWorldMap",
        "linePath",
        "Landroid/graphics/Path;",
        "detected",
        "",
        "message",
        "",
        "zoom",
        "",
        "liveFrame",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;",
        "mapAsset",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
        "mapBitmap",
        "mapItems",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
        "liveBattle",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;",
        "worldMapActive",
        "worldPosition",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;",
        "selectedEnemyIndex",
        "battleMissCount",
        "pollNumber",
        "",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "hasDetectedGame",
        "poll",
        "",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawWorldMap",
        "bitmap",
        "position",
        "status",
        "drawAtlasLand",
        "points",
        "",
        "colour",
        "followedOffset",
        "desired",
        "scaledSize",
        "start",
        "end",
        "cameraProjection",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;",
        "width",
        "height",
        "mirroredFacing",
        "facing",
        "project",
        "asset",
        "point",
        "mapPixel",
        "drawTrail",
        "transform",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;",
        "drawMapItems",
        "items",
        "drawChestMarker",
        "x",
        "y",
        "drawBagMarker",
        "drawHiddenMarker",
        "drawNpcs",
        "frame",
        "drawNpcModel",
        "feetY",
        "modelId",
        "areaKey",
        "drawPlayerMarker",
        "current",
        "decodeActorSprite",
        "name",
        "decodeItemSprite",
        "drawActorSprite",
        "sprite",
        "centerX",
        "heightDp",
        "drawCenteredMessage",
        "text",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "onCompanionSettingsChanged",
        "onDetachedFromWindow",
        "dp",
        "value",
        "TracePoint",
        "WorldRegion",
        "RenderState",
        "CameraProjection",
        "MapTransform",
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
.field private static final ACTOR_FACINGS:[I

.field private static final ACTOR_MODEL_IDS:[I

.field public static final BATTLE_END_CONFIRM_POLLS:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$Companion;

.field private static final EASTERN_CONTINENT:[F

.field public static final ISO_RISE:F = 0.7f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ITEM_PULSE_PERIOD_MS:J = 0x672L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MARKER_FRAME_MS:J = 0x21L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MARKER_PULSE_PERIOD_MS:J = 0x5dcL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_TRAIL_POINTS:I = 0x168
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_ZOOM:F = 16.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_ZOOM:F = 1.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final NORTHERN_ISLANDS:[F

.field private static final NPC_ACCENTS:[I

.field private static final NPC_COLOURS:[I

.field public static final NPC_SPRITE_HEIGHT_DP:F = 25.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_SPRITE_HEIGHT_DP:F = 27.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final POLL_INTERVAL_MS:J = 0x8cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SIGNATURE_POLL_INTERVAL:J = 0x1cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TRAIL_DISCONTINUITY_SQUARED:F = 16384.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final WESTERN_CONTINENT:[F

.field private static final WORLD_LINKS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final WORLD_MAP_PATH:Ljava/lang/String; = "games/breath_of_fire_iv/maps/world_full.png"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final WORLD_REGIONS:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final actorSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;

.field private battleMissCount:I

.field private final battleReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;

.field private final bitmapPaint:Landroid/graphics/Paint;

.field private final chestSprite:Landroid/graphics/Bitmap;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private volatile detected:Z

.field private final fullWorldMap:Landroid/graphics/Bitmap;

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private final linePath:Landroid/graphics/Path;

.field private liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

.field private liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

.field private final lock:Ljava/lang/Object;

.field private mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

.field private mapBitmap:Landroid/graphics/Bitmap;

.field private final mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;

.field private mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

.field private volatile message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private final playerSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private pollNumber:J

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private selectedEnemyIndex:I

.field private final trail:Lkotlin/collections/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/collections/ArrayDeque<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field private worldMapActive:Z

.field private worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

.field private volatile zoom:F


# direct methods
.method public static synthetic $r8$lambda$9NNh5gSTonGSJHks1huwO3g244A(II)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->actorSprites$lambda$2$lambda$1(II)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9NkNfeDbqOdFaZ7mF4h-LQ-GqKk(Landroid/content/Context;I)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->playerSprites$lambda$6(Landroid/content/Context;I)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JqkXSnKKZs915RQ-iTQYtCcwMZE(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->poll$lambda$10(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PwTw-W0GOSwztL14KbsuyJVfJ50(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$_ylHWYj9ejAdvtl6pl6jbC8xxgs(I)Lkotlin/sequences/Sequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->actorSprites$lambda$2(I)Lkotlin/sequences/Sequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vby7t5d6wU6TydJzx8OXSXiUU_E(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;Lkotlin/Pair;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->actorSprites$lambda$4(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;Lkotlin/Pair;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 16

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$Companion;

    .line 819
    const/16 v0, 0x13

    const/4 v1, 0x7

    const/16 v2, 0x12

    filled-new-array {v1, v2, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_MODEL_IDS:[I

    .line 820
    const/4 v0, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x6

    filled-new-array {v0, v3, v4, v5}, [I

    move-result-object v6

    sput-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_FACINGS:[I

    .line 834
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    nop

    .line 835
    nop

    .line 836
    new-array v6, v2, [F

    fill-array-data v6, :array_0

    .line 835
    nop

    .line 834
    sput-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->EASTERN_CONTINENT:[F

    .line 838
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    nop

    .line 839
    nop

    .line 840
    new-array v2, v2, [F

    fill-array-data v2, :array_1

    .line 839
    nop

    .line 838
    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->WESTERN_CONTINENT:[F

    .line 842
    nop

    .line 843
    const/16 v2, 0xc

    new-array v6, v2, [F

    fill-array-data v6, :array_2

    .line 842
    sput-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NORTHERN_ISLANDS:[F

    .line 845
    nop

    .line 846
    const/16 v6, 0xd

    new-array v6, v6, [Lkotlin/Pair;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const-string v8, "North Desert"

    const v9, 0x445fc000    # 895.0f

    const/high16 v10, 0x431b0000    # 155.0f

    invoke-direct {v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v8, "north_desert"

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v0

    .line 847
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v8, 0x44688000    # 930.0f

    const/high16 v9, 0x437f0000    # 255.0f

    const-string v10, "South Desert"

    invoke-direct {v7, v10, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v8, "south_desert"

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v9, 0x1

    aput-object v7, v6, v9

    .line 846
    nop

    .line 848
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v9, 0x44624000    # 905.0f

    const/high16 v10, 0x43b00000    # 352.0f

    const-string v11, "Ludia Region"

    invoke-direct {v7, v11, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v9, "ludia"

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v3

    .line 846
    nop

    .line 849
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v10, 0x444e8000    # 826.0f

    const/high16 v11, 0x43d20000    # 420.0f

    const-string v12, "Gold Plains"

    invoke-direct {v7, v12, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v10, "gold_plains"

    invoke-static {v10, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v11, 0x3

    aput-object v7, v6, v11

    .line 846
    nop

    .line 850
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const/high16 v11, 0x443e0000    # 760.0f

    const v12, 0x43f28000    # 485.0f

    const-string v13, "Wyndia Region"

    invoke-direct {v7, v13, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v11, "wyndia"

    invoke-static {v11, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v4

    .line 846
    nop

    .line 851
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const/high16 v12, 0x444f0000    # 828.0f

    const/high16 v13, 0x440a0000    # 552.0f

    const-string v14, "Highlands"

    invoke-direct {v7, v14, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v12, "highlands"

    invoke-static {v12, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v13, 0x5

    aput-object v7, v6, v13

    .line 846
    nop

    .line 852
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v13, 0x44764000    # 985.0f

    const/high16 v14, 0x44020000    # 520.0f

    const-string v15, "Shikk Region"

    invoke-direct {v7, v15, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v13, "shikk"

    invoke-static {v13, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v5

    .line 846
    nop

    .line 853
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const-string v14, "Salt Sea"

    const/high16 v15, 0x43390000    # 185.0f

    const v5, 0x440d4000    # 565.0f

    invoke-direct {v7, v14, v5, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v5, "salt_sea"

    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v6, v1

    .line 846
    nop

    .line 854
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const-string v14, "N. Islands"

    const v15, 0x440b8000    # 558.0f

    const/high16 v1, 0x42b80000    # 92.0f

    invoke-direct {v7, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v1, "north_islands"

    invoke-static {v1, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v7, 0x8

    aput-object v1, v6, v7

    .line 846
    nop

    .line 855
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v7, 0x43d48000    # 425.0f

    const/high16 v14, 0x43390000    # 185.0f

    const-string v15, "Paedra"

    invoke-direct {v1, v15, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v7, "paedra"

    invoke-static {v7, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v14, 0x9

    aput-object v1, v6, v14

    .line 846
    nop

    .line 856
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v14, 0x43ca8000    # 405.0f

    const/high16 v15, 0x439b0000    # 310.0f

    const-string v4, "Astan Region"

    invoke-direct {v1, v4, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v4, "astan"

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v14, 0xa

    aput-object v1, v6, v14

    .line 846
    nop

    .line 857
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const v14, 0x439d8000    # 315.0f

    const v15, 0x43cf8000    # 415.0f

    const-string v3, "Zhinga Mts."

    invoke-direct {v1, v3, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v3, "zhinga"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v14, 0xb

    aput-object v1, v6, v14

    .line 846
    nop

    .line 858
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;

    const/high16 v14, 0x43750000    # 245.0f

    const v15, 0x4405c000    # 535.0f

    const-string v0, "S. Hesperia"

    invoke-direct {v1, v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$WorldRegion;-><init>(Ljava/lang/String;FF)V

    const-string v0, "hesperia"

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v6, v2

    .line 846
    nop

    .line 845
    invoke-static {v6}, Lkotlin/collections/MapsKt;->linkedMapOf([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->WORLD_REGIONS:Ljava/util/LinkedHashMap;

    .line 860
    nop

    .line 861
    new-array v0, v2, [Lkotlin/Pair;

    const-string v1, "north_desert"

    invoke-static {v1, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 862
    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 861
    nop

    .line 863
    invoke-static {v9, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 861
    nop

    .line 864
    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 861
    nop

    .line 865
    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 861
    nop

    .line 866
    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 861
    nop

    .line 867
    invoke-static {v13, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 861
    nop

    .line 868
    const-string v1, "north_islands"

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 861
    nop

    .line 869
    invoke-static {v5, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 861
    nop

    .line 870
    invoke-static {v7, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 861
    nop

    .line 871
    invoke-static {v4, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 861
    nop

    .line 872
    const-string v1, "hesperia"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 861
    nop

    .line 860
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->WORLD_LINKS:Ljava/util/List;

    .line 874
    nop

    .line 875
    const/16 v0, 0x91

    const/16 v1, 0xbc

    const/16 v2, 0x50

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    const/16 v0, 0x52

    const/16 v1, 0x9a

    const/16 v2, 0x84

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    .line 876
    const/16 v0, 0x84

    const/16 v1, 0x56

    const/16 v2, 0x47

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    .line 875
    nop

    .line 876
    const/16 v0, 0x57

    const/16 v1, 0x45

    const/16 v2, 0xb0

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    .line 875
    nop

    .line 877
    const/16 v0, 0x85

    const/16 v1, 0x3e

    const/16 v2, 0xad

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    .line 875
    nop

    .line 877
    const/16 v0, 0x5f

    const/16 v1, 0x8e

    const/16 v2, 0x48

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v8

    .line 875
    nop

    .line 878
    const/16 v0, 0x65

    const/16 v1, 0x49

    const/16 v2, 0x80

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v9

    .line 875
    nop

    .line 878
    const/16 v0, 0x4a

    const/16 v1, 0x7e

    const/16 v2, 0x68

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v10

    filled-new-array/range {v3 .. v10}, [I

    move-result-object v0

    .line 875
    nop

    .line 874
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_COLOURS:[I

    .line 880
    nop

    .line 881
    const/16 v0, 0x3a

    const/16 v1, 0x30

    const/16 v2, 0x4a

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const/16 v1, 0xcd

    const/16 v2, 0x89

    const/16 v3, 0xe1

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    .line 882
    const/16 v2, 0x6e

    const/16 v3, 0x5b

    const/16 v4, 0x48

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    .line 881
    nop

    .line 882
    const/16 v3, 0x41

    const/16 v4, 0x3e

    const/16 v5, 0x9a

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    .line 881
    nop

    .line 880
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_ACCENTS:[I

    return-void

    :array_0
    .array-data 4
        0x442c8000    # 690.0f
        0x42b80000    # 92.0f
        0x44648000    # 914.0f
        0x42960000    # 75.0f
        0x44866000    # 1075.0f
        0x431b0000    # 155.0f
        0x448b6000    # 1115.0f
        0x43960000    # 300.0f
        0x4483e000    # 1055.0f
        0x43f80000    # 496.0f
        0x44584000    # 865.0f
        0x441b0000    # 620.0f
        0x442a8000    # 682.0f
        0x440c0000    # 560.0f
        0x441b0000    # 620.0f
        0x43c30000    # 390.0f
        0x44214000    # 645.0f
        0x43570000    # 215.0f
    .end array-data

    :array_1
    .array-data 4
        0x42d20000    # 105.0f
        0x437f0000    # 255.0f
        0x43430000    # 195.0f
        0x42e60000    # 115.0f
        0x43c08000    # 385.0f
        0x42960000    # 75.0f
        0x44070000    # 540.0f
        0x432f0000    # 175.0f
        0x440d4000    # 565.0f
        0x43b18000    # 355.0f
        0x43fa0000    # 500.0f
        0x440fc000    # 575.0f
        0x439d8000    # 315.0f
        0x44214000    # 645.0f
        0x43160000    # 150.0f
        0x440d4000    # 565.0f
        0x428c0000    # 70.0f
        0x43d20000    # 420.0f
    .end array-data

    :array_2
    .array-data 4
        0x43fc8000    # 505.0f
        0x42680000    # 58.0f
        0x440fc000    # 575.0f
        0x42180000    # 38.0f
        0x441ec000    # 635.0f
        0x42960000    # 75.0f
        0x4419c000    # 615.0f
        0x43070000    # 135.0f
        0x44084000    # 545.0f
        0x43110000    # 145.0f
        0x43f50000    # 490.0f
        0x42e00000    # 112.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 68
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 69
    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->ACHIEVEMENT_RAM:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    .line 68
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 71
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

    .line 72
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;

    .line 73
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;

    .line 74
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    const-string v1, "breath_of_fire_iv"

    invoke-virtual {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 75
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    .line 76
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;

    .line 77
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 78
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    .line 79
    new-instance v0, Lkotlin/collections/ArrayDeque;

    invoke-direct {v0}, Lkotlin/collections/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    .line 80
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 81
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 887
    move-object v1, v0

    .local v1, "$this$bitmapPaint_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v3, 0x0

    .line 81
    .local v3, "$i$a$-apply-BreathOfFireIVTrackingView$bitmapPaint$1":I
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .end local v1    # "$this$bitmapPaint_u24lambda_u240":Landroid/graphics/Paint;
    .end local v3    # "$i$a$-apply-BreathOfFireIVTrackingView$bitmapPaint$1":I
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->bitmapPaint:Landroid/graphics/Paint;

    .line 87
    nop

    .line 82
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_MODEL_IDS:[I

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->asSequence([I)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda2;-><init>()V

    .line 83
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->flatMap(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 84
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 87
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMap(Lkotlin/sequences/Sequence;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->actorSprites:Ljava/util/Map;

    .line 90
    nop

    .line 88
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_FACINGS:[I

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->asSequence([I)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda4;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 90
    invoke-static {v0}, Lkotlin/collections/MapsKt;->toMap(Lkotlin/sequences/Sequence;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->playerSprites:Ljava/util/Map;

    .line 91
    const-string v0, "chest.png"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->decodeItemSprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->chestSprite:Landroid/graphics/Bitmap;

    .line 95
    nop

    .line 92
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .local v0, "$this$fullWorldMap_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    const/4 v1, 0x0

    .line 94
    .local v1, "$i$a$-runCatching-BreathOfFireIVTrackingView$fullWorldMap$1":I
    nop

    .line 93
    sget-object v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v5, "maps/world_full.png"

    const-string v6, "games/breath_of_fire_iv/maps/world_full.png"

    invoke-virtual {v2, p1, v3, v5, v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 94
    if-eqz v2, :cond_0

    .line 93
    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 94
    :try_start_1
    move-object v3, v2

    check-cast v3, Ljava/io/InputStream;

    .line 887
    .local v3, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-BreathOfFireIVTrackingView$fullWorldMap$1$1":I
    const/4 v6, 0x0

    .line 94
    .local v6, "$i$f$fullWorldMap$lambda$7$stub_for_inlining":I
    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v3    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BreathOfFireIVTrackingView$fullWorldMap$1$1":I
    .end local v6    # "$i$f$fullWorldMap$lambda$7$stub_for_inlining":I
    :try_start_2
    invoke-static {v2, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    :catchall_0
    move-exception v3

    .end local v0    # "$this$fullWorldMap_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v1    # "$i$a$-runCatching-BreathOfFireIVTrackingView$fullWorldMap$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "$this$fullWorldMap_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .restart local v1    # "$i$a$-runCatching-BreathOfFireIVTrackingView$fullWorldMap$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v2, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v5

    .restart local p1    # "context":Landroid/content/Context;
    :cond_0
    move-object v7, v4

    .line 92
    .end local v0    # "$this$fullWorldMap_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v1    # "$i$a$-runCatching-BreathOfFireIVTrackingView$fullWorldMap$1":I
    :goto_0
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 95
    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    move-object v4, v0

    :goto_2
    check-cast v4, Landroid/graphics/Bitmap;

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->fullWorldMap:Landroid/graphics/Bitmap;

    .line 96
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    .line 98
    const-string v0, "Waiting for Breath of Fire IV (USA)"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 99
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    .line 103
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItems:Ljava/util/List;

    .line 111
    new-instance v0, Landroid/view/ScaleGestureDetector;

    .line 112
    nop

    .line 113
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$scaleDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;)V

    check-cast v1, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    .line 111
    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 121
    new-instance v0, Landroid/view/GestureDetector;

    .line 122
    nop

    .line 123
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$gestureDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;)V

    check-cast v1, Landroid/view/GestureDetector$OnGestureListener;

    .line 121
    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 133
    nop

    .line 134
    const/16 v0, 0xe

    const/16 v1, 0x16

    const/4 v2, 0x3

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->setBackgroundColor(I)V

    .line 135
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;)V

    const-wide/16 v5, 0x8c

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 136
    nop

    .line 30
    return-void
.end method

.method public static final synthetic access$getACTOR_FACINGS$cp()[I
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_FACINGS:[I

    return-object v0
.end method

.method public static final synthetic access$getACTOR_MODEL_IDS$cp()[I
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_MODEL_IDS:[I

    return-object v0
.end method

.method public static final synthetic access$getEASTERN_CONTINENT$cp()[F
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->EASTERN_CONTINENT:[F

    return-object v0
.end method

.method public static final synthetic access$getNORTHERN_ISLANDS$cp()[F
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NORTHERN_ISLANDS:[F

    return-object v0
.end method

.method public static final synthetic access$getNPC_ACCENTS$cp()[I
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_ACCENTS:[I

    return-object v0
.end method

.method public static final synthetic access$getNPC_COLOURS$cp()[I
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_COLOURS:[I

    return-object v0
.end method

.method public static final synthetic access$getWESTERN_CONTINENT$cp()[F
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->WESTERN_CONTINENT:[F

    return-object v0
.end method

.method public static final synthetic access$getWORLD_LINKS$cp()Ljava/util/List;
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->WORLD_LINKS:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getWORLD_REGIONS$cp()Ljava/util/LinkedHashMap;
    .locals 1

    .line 30
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->WORLD_REGIONS:Ljava/util/LinkedHashMap;

    return-object v0
.end method

.method public static final synthetic access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .line 30
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    return v0
.end method

.method public static final synthetic access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .param p1, "<set-?>"    # F

    .line 30
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    return-void
.end method

.method private static final actorSprites$lambda$2(I)Lkotlin/sequences/Sequence;
    .locals 2
    .param p0, "modelId"    # I

    .line 83
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->ACTOR_FACINGS:[I

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->asSequence([I)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    return-object v0
.end method

.method private static final actorSprites$lambda$2$lambda$1(II)Lkotlin/Pair;
    .locals 2
    .param p0, "$modelId"    # I
    .param p1, "it"    # I

    .line 83
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static final actorSprites$lambda$4(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;Lkotlin/Pair;)Lkotlin/Pair;
    .locals 3
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .param p1, "key"    # Lkotlin/Pair;

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 86
    nop

    .line 85
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "s001/npc_%02x_%d.png"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->decodeActorSprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_0

    .line 85
    nop

    .line 86
    nop

    .line 887
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    .line 86
    .local v1, "$i$a$-let-BreathOfFireIVTrackingView$actorSprites$2$1":I
    invoke-static {p1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v1    # "$i$a$-let-BreathOfFireIVTrackingView$actorSprites$2$1":I
    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private final cameraProjection(FFLjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .locals 2
    invoke-static {p3, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->camera(Ljava/lang/Object;F)Landroid/graphics/Matrix;
    move-result-object v0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    invoke-direct {v1, v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;-><init>(Landroid/graphics/Matrix;FF)V
    return-object v1
.end method

.method private final decodeActorSprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .line 731
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .local v1, "$this$decodeActorSprite_u24lambda_u2441":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    const/4 v2, 0x0

    .line 732
    .local v2, "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeActorSprite$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/breath_of_fire_iv/actors/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 887
    .local v4, "it":Ljava/io/InputStream;
    const/4 v5, 0x0

    .line 732
    .local v5, "$i$a$-use-BreathOfFireIVTrackingView$decodeActorSprite$1$1":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "it":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BreathOfFireIVTrackingView$decodeActorSprite$1$1":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 731
    .end local v1    # "$this$decodeActorSprite_u24lambda_u2441":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeActorSprite$1":I
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 732
    .restart local v1    # "$this$decodeActorSprite_u24lambda_u2441":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeActorSprite$1":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$decodeActorSprite_u24lambda_u2441":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeActorSprite$1":I
    .end local p1    # "name":Ljava/lang/String;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$decodeActorSprite_u24lambda_u2441":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeActorSprite$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "name":Ljava/lang/String;
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 731
    .end local v1    # "$this$decodeActorSprite_u24lambda_u2441":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeActorSprite$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 733
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, v1

    :goto_1
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private final decodeItemSprite(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7
    .param p1, "name"    # Ljava/lang/String;

    .line 735
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .local v1, "$this$decodeItemSprite_u24lambda_u2443":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    const/4 v2, 0x0

    .line 736
    .local v2, "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeItemSprite$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/breath_of_fire_iv/items/icons/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 887
    .local v4, "it":Ljava/io/InputStream;
    const/4 v5, 0x0

    .line 736
    .local v5, "$i$a$-use-BreathOfFireIVTrackingView$decodeItemSprite$1$1":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "it":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BreathOfFireIVTrackingView$decodeItemSprite$1$1":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 735
    .end local v1    # "$this$decodeItemSprite_u24lambda_u2443":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeItemSprite$1":I
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 736
    .restart local v1    # "$this$decodeItemSprite_u24lambda_u2443":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeItemSprite$1":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$decodeItemSprite_u24lambda_u2443":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeItemSprite$1":I
    .end local p1    # "name":Ljava/lang/String;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$decodeItemSprite_u24lambda_u2443":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .restart local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeItemSprite$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "name":Ljava/lang/String;
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 735
    .end local v1    # "$this$decodeItemSprite_u24lambda_u2443":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v2    # "$i$a$-runCatching-BreathOfFireIVTrackingView$decodeItemSprite$1":I
    .restart local p1    # "name":Ljava/lang/String;
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 737
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, v1

    :goto_1
    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 813
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawActorSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "sprite"    # Landroid/graphics/Bitmap;
    .param p3, "centerX"    # F
    .param p4, "feetY"    # F
    .param p5, "heightDp"    # F

    .line 746
    invoke-direct {p0, p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    mul-float/2addr v0, v1

    .line 747
    .local v0, "height":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 748
    .local v1, "width":F
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 749
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0x55

    const/4 v4, 0x0

    invoke-static {v3, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 750
    nop

    .line 751
    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x3e99999a    # 0.3f

    mul-float v4, v1, v3

    sub-float v4, p3, v4

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    sub-float v6, p4, v6

    mul-float/2addr v3, v1

    add-float/2addr v3, p3

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    add-float/2addr v5, p4

    invoke-direct {v2, v4, v6, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 752
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 750
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 754
    nop

    .line 755
    nop

    .line 756
    nop

    .line 757
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v1, v3

    sub-float v4, p3, v4

    sub-float v5, p4, v0

    div-float v3, v1, v3

    add-float/2addr v3, p3

    invoke-direct {v2, v4, v5, v3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 758
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->bitmapPaint:Landroid/graphics/Paint;

    .line 754
    const/4 v4, 0x0

    invoke-virtual {p1, p2, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 760
    return-void
.end method

.method private final drawAtlasLand(Landroid/graphics/Canvas;[FI)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "points"    # [F
    .param p3, "colour"    # I

    .line 454
    array-length v0, p2

    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    return-void

    .line 455
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 456
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    const/4 v1, 0x0

    aget v1, p2, v1

    const/4 v2, 0x1

    aget v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 457
    const/4 v0, 0x2

    .line 458
    .local v0, "index":I
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 459
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    aget v2, p2, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p2, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 460
    add-int/lit8 v0, v0, 0x2

    goto :goto_0

    .line 462
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 463
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 464
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 465
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 466
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 467
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 468
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x3d

    const/16 v3, 0x1e

    const/16 v4, 0xb4

    const/16 v5, 0x5c

    invoke-static {v4, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 469
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 470
    return-void
.end method

.method private final drawBagMarker(Landroid/graphics/Canvas;FF)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F

    .line 593
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 594
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    sub-float v2, p2, v2

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    sub-float v4, p3, v4

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 595
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v2, p2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    sub-float v4, p3, v4

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 596
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v4, p2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    sub-float v5, p3, v5

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 597
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v4, p2

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    add-float/2addr v6, p2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v7

    add-float/2addr v7, p3

    invoke-virtual {v0, v4, p3, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 598
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    sub-float v4, p2, v4

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    add-float/2addr v5, p3

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 599
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    sub-float v3, p2, v3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    sub-float v2, p2, v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    sub-float v1, p3, v1

    invoke-virtual {v0, v3, p3, v2, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 600
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 601
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 602
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xd2

    const/16 v2, 0x75

    const/16 v3, 0xef

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 603
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 604
    return-void
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "text"    # Ljava/lang/String;

    .line 763
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 764
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 765
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 766
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 767
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 768
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 769
    return-void
.end method

.method private final drawChestMarker(Landroid/graphics/Canvas;FF)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F

    .line 577
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->chestSprite:Landroid/graphics/Bitmap;

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_0

    .local v0, "sprite":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .line 578
    .local v2, "$i$a$-let-BreathOfFireIVTrackingView$drawChestMarker$1":I
    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    .line 579
    .local v3, "height":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 580
    .local v4, "width":F
    new-instance v5, Landroid/graphics/RectF;

    div-float v6, v4, v1

    sub-float v6, p2, v6

    sub-float v7, p3, v3

    div-float v1, v4, v1

    add-float/2addr v1, p2

    invoke-direct {v5, v6, v7, v1, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {p1, v0, v6, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 581
    return-void

    .line 583
    .end local v0    # "sprite":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-let-BreathOfFireIVTrackingView$drawChestMarker$1":I
    .end local v3    # "height":F
    .end local v4    # "width":F
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 584
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x45

    const/16 v3, 0x1c

    const/16 v4, 0x8e

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 585
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    sub-float v3, p2, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    sub-float v5, p3, v5

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    add-float/2addr v6, p2

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v7

    add-float/2addr v7, p3

    invoke-direct {v0, v3, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x3fc00000    # 1.5f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 586
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0x84

    const/16 v6, 0x2a

    const/16 v7, 0xdc

    invoke-static {v7, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 587
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    sub-float v5, p2, v5

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    sub-float v6, p3, v6

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v2, p2

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v7

    add-float/2addr v7, p3

    invoke-direct {v0, v5, v6, v2, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 588
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xd7

    const/16 v2, 0x46

    const/16 v5, 0xff

    invoke-static {v5, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 589
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v6, p2, v0

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v7, p3, v0

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    add-float v8, p2, v0

    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    add-float v9, p3, v0

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 590
    return-void
.end method

.method private final drawHiddenMarker(Landroid/graphics/Canvas;FFI)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "colour"    # I

    .line 607
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 608
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 609
    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 610
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 611
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 612
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 613
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 614
    const v0, 0x402ccccd    # 2.7f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    add-float/2addr v0, p3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const-string v2, "?"

    invoke-virtual {p1, v2, p2, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 615
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 616
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 617
    return-void
.end method

.method private final drawMapItems(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Ljava/util/List;)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .param p3, "transform"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .param p4, "items"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;",
            ">;)V"
        }
    .end annotation

    .line 540
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 541
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 542
    nop

    .line 543
    nop

    .line 540
    const-string v5, "show_pickup_items"

    const/4 v6, 0x1

    invoke-virtual {v2, v3, v5, v6}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 545
    .local v2, "showVisible":Z
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 546
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 547
    nop

    .line 548
    nop

    .line 545
    const-string v4, "show_hidden_items"

    invoke-virtual {v3, v5, v4, v6}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    .line 550
    .local v3, "showHidden":Z
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x672

    rem-long/2addr v4, v6

    long-to-float v4, v4

    .line 551
    nop

    .line 550
    const v5, 0x44ce4000    # 1650.0f

    div-float/2addr v4, v5

    .line 552
    .local v4, "phase":F
    move-object/from16 v5, p4

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 891
    .local v6, "$i$f$filter":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 892
    .local v9, "$i$f$filterTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "hidden"

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v11

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;

    .local v13, "item":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;
    const/4 v14, 0x0

    .line 553
    .local v14, "$i$a$-filter-BreathOfFireIVTrackingView$drawMapItems$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;->getContainer()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    move v12, v3

    goto :goto_1

    :cond_1
    move v12, v2

    .line 892
    .end local v13    # "item":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;
    .end local v14    # "$i$a$-filter-BreathOfFireIVTrackingView$drawMapItems$1":I
    :goto_1
    if-eqz v12, :cond_0

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 893
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterTo":I
    check-cast v7, Ljava/util/List;

    .line 891
    nop

    .end local v5    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filter":I
    check-cast v7, Ljava/lang/Iterable;

    .line 554
    move-object v5, v7

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 894
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v10, v8

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;

    .local v10, "item":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;
    move-object/from16 v11, p2

    invoke-static {v11, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->useCatalogItem(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :goto_2

    const/4 v11, 0x0

    .line 555
    .local v11, "$i$a$-forEach-BreathOfFireIVTrackingView$drawMapItems$2":I
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;->getX()F

    move-result v14

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;->getY()F

    move-result v15

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;->getZ()F

    move-result v9

    invoke-direct {v13, v14, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;-><init>(FFF)V

    move-object/from16 v9, p2

    invoke-direct {v0, v9, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapPixel(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;)Lkotlin/Pair;

    move-result-object v13

    .line 556
    .local v13, "pixel":Lkotlin/Pair;
    invoke-virtual {v13}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v15

    move/from16 v17, v2

    move-object/from16 v2, p3

    .end local v2    # "showVisible":Z
    .local v17, "showVisible":Z
    invoke-virtual {v2, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->point(FF)Lkotlin/Pair;

    move-result-object v14

    invoke-virtual {v14}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->floatValue()F

    move-result v15

    .local v15, "x":F
    invoke-virtual {v14}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    .line 557
    .local v14, "y":F
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;->getContainer()Ljava/lang/String;

    move-result-object v2

    .line 558
    invoke-static {v2, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v18

    move/from16 v19, v3

    .end local v3    # "showHidden":Z
    .local v19, "showHidden":Z
    const-string v3, "bag"

    if-eqz v18, :cond_3

    const/16 v2, 0xb5

    move-object/from16 v18, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v18, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v5, 0x70

    move/from16 v20, v6

    const/16 v6, 0xff

    .end local v6    # "$i$f$forEach":I
    .local v20, "$i$f$forEach":I
    invoke-static {v2, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_3

    .line 559
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$forEach":I
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_3
    move-object/from16 v18, v5

    move/from16 v20, v6

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v20    # "$i$f$forEach":I
    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0xd2

    const/16 v5, 0x75

    const/16 v6, 0xef

    invoke-static {v6, v2, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    goto :goto_3

    .line 560
    :cond_4
    const/16 v2, 0xaf

    const/16 v5, 0x30

    const/16 v6, 0xff

    invoke-static {v6, v2, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    .line 557
    :goto_3
    nop

    .line 562
    .local v2, "colour":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 563
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const v6, 0x3fe66666    # 1.8f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 564
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v4

    const/high16 v16, 0x434d0000    # 205.0f

    mul-float v6, v6, v16

    float-to-int v6, v6

    move-object/from16 v21, v7

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v7

    move-object/from16 v16, v8

    .end local v8    # "element$iv":Ljava/lang/Object;
    .local v16, "element$iv":Ljava/lang/Object;
    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v8

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v9

    invoke-static {v6, v7, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 565
    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v5, v4

    const/high16 v6, 0x41000000    # 8.0f

    add-float/2addr v5, v6

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v14, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 566
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;->getContainer()Ljava/lang/String;

    move-result-object v5

    .line 567
    invoke-static {v5, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-direct {v0, v1, v15, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawHiddenMarker(Landroid/graphics/Canvas;FFI)V

    goto :goto_4

    .line 568
    :cond_5
    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-direct {v0, v1, v15, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawBagMarker(Landroid/graphics/Canvas;FF)V

    goto :goto_4

    .line 569
    :cond_6
    invoke-direct {v0, v1, v15, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawChestMarker(Landroid/graphics/Canvas;FF)V

    .line 571
    :goto_4
    nop

    .line 894
    .end local v2    # "colour":I
    .end local v10    # "item":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemDefinition;
    .end local v11    # "$i$a$-forEach-BreathOfFireIVTrackingView$drawMapItems$2":I
    .end local v13    # "pixel":Lkotlin/Pair;
    .end local v14    # "y":F
    .end local v15    # "x":F
    move/from16 v2, v17

    move-object/from16 v5, v18

    move/from16 v3, v19

    move/from16 v6, v20

    move-object/from16 v7, v21

    .end local v16    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_2

    .line 895
    .end local v17    # "showVisible":Z
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "showHidden":Z
    .end local v20    # "$i$f$forEach":I
    .local v2, "showVisible":Z
    .restart local v3    # "showHidden":Z
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_7
    move/from16 v17, v2

    move/from16 v19, v3

    .line 572
    .end local v2    # "showVisible":Z
    .end local v3    # "showHidden":Z
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v17    # "showVisible":Z
    .restart local v19    # "showHidden":Z
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 573
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 574
    return-void
.end method

.method private final drawNpcModel(Landroid/graphics/Canvas;FFIILjava/lang/String;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "feetY"    # F
    .param p4, "modelId"    # I
    .param p5, "facing"    # I
    .param p6, "areaKey"    # Ljava/lang/String;

    .line 653
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    move/from16 v9, p3

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->actorSprites:Ljava/util/Map;

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    move-object v1, v0

    .line 887
    .local v1, "it":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .line 653
    .local v2, "$i$a$-takeIf-BreathOfFireIVTrackingView$drawNpcModel$1":I
    const-string v3, "S001"

    move-object/from16 v10, p6

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    .end local v1    # "it":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-takeIf-BreathOfFireIVTrackingView$drawNpcModel$1":I
    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v2, v0

    if-eqz v2, :cond_2

    .local v2, "sprite":Landroid/graphics/Bitmap;
    const/4 v11, 0x0

    .line 654
    .local v11, "$i$a$-let-BreathOfFireIVTrackingView$drawNpcModel$2":I
    const/high16 v5, 0x41c80000    # 25.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawActorSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 655
    return-void

    .line 653
    .end local v2    # "sprite":Landroid/graphics/Bitmap;
    .end local v11    # "$i$a$-let-BreathOfFireIVTrackingView$drawNpcModel$2":I
    :cond_1
    move-object/from16 v10, p6

    .line 657
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 658
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    invoke-virtual {v7, v0, v1, v8, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 659
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_COLOURS:[I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_COLOURS:[I

    array-length v1, v1

    rem-int v1, p4, v1

    aget v11, v0, v1

    .line 660
    .local v11, "primary":I
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_ACCENTS:[I

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_COLOURS:[I

    array-length v1, v1

    div-int v1, p4, v1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->NPC_ACCENTS:[I

    array-length v2, v2

    rem-int/2addr v1, v2

    aget v12, v0, v1

    .line 661
    .local v12, "secondary":I
    and-int/lit8 v0, p4, 0x1

    if-nez v0, :cond_3

    const/high16 v0, 0x40f00000    # 7.5f

    goto :goto_1

    :cond_3
    const/high16 v0, 0x40d00000    # 6.5f

    :goto_1
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v13

    .line 662
    .local v13, "bodyWidth":F
    const/high16 v0, 0x41600000    # 14.0f

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v14, v9, v0

    .line 663
    .local v14, "bodyTop":F
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 664
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x69

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 665
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v15, 0x40a00000    # 5.0f

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    sub-float v1, v8, v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v9, v3

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v4, v8

    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v2, v9

    invoke-direct {v0, v1, v3, v4, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v0, v1}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 666
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 667
    const v5, 0x40733333    # 3.8f

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v1, v8, v0

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v2, v9, v0

    const v3, 0x3f333333    # 0.7f

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v16, v8, v0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v17, v0

    move-object/from16 v0, p1

    move v15, v3

    move/from16 v3, v16

    move/from16 v4, p3

    move-object/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 668
    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    add-float v1, v8, v0

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v2, v9, v0

    const v0, 0x40733333    # 3.8f

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    add-float v3, v8, v0

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 669
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 670
    nop

    .line 671
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, v8, v13

    add-float v2, v8, v13

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    sub-float v3, v9, v4

    invoke-direct {v0, v1, v14, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 672
    const/high16 v5, 0x40200000    # 2.5f

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    .line 673
    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    .line 674
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 670
    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 676
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 677
    sub-float v1, v8, v13

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v2, v14

    add-float v3, v8, v13

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    add-float v4, v14, v0

    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move v10, v5

    move-object v5, v15

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 678
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xb7

    const/16 v2, 0x8e

    const/16 v3, 0xe2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 679
    const/high16 v15, 0x40600000    # 3.5f

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v0, v14, v0

    const/high16 v5, 0x40900000    # 4.5f

    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 680
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 681
    nop

    .line 682
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    sub-float v2, v8, v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v14, v3

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    add-float v0, v8, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v4, v14

    invoke-direct {v1, v2, v3, v0, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 683
    nop

    .line 684
    nop

    .line 685
    nop

    .line 686
    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 681
    const/high16 v2, 0x43340000    # 180.0f

    const/high16 v3, 0x43340000    # 180.0f

    const/16 v16, 0x1

    move-object/from16 v0, p1

    move-object/from16 v17, v4

    move/from16 v4, v16

    move-object/from16 v5, v17

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 688
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 689
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const v1, 0x3f8ccccd    # 1.1f

    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 690
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 691
    nop

    .line 692
    new-instance v0, Landroid/graphics/RectF;

    sub-float v1, v8, v13

    add-float v2, v8, v13

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    sub-float v3, v9, v3

    invoke-direct {v0, v1, v14, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 693
    invoke-direct {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    .line 694
    invoke-direct {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    .line 695
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 691
    invoke-virtual {v7, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 697
    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v0

    sub-float v0, v14, v0

    const/high16 v1, 0x40900000    # 4.5f

    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 698
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 699
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 700
    return-void
.end method

.method private final drawNpcs(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;)V
    .locals 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    move-object p0, v0
    invoke-static/range {p0 .. p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->drawOthers(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    return-void
.end method

.method private final drawPlayerMarker(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;I)V
    .locals 1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    move-object p0, v0
    invoke-static/range {p0 .. p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->drawPlayer(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;)V
    return-void
.end method

.method private final drawTrail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Ljava/util/List;)V
    .locals 15
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .param p3, "transform"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .param p4, "points"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ">;)V"
        }
    .end annotation

    .line 518
    move-object v0, p0

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    return-void

    .line 519
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 520
    move-object/from16 v1, p4

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 888
    .local v2, "$i$f$forEachIndexed":I
    const/4 v3, 0x0

    .line 889
    .local v3, "index$iv":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "item$iv":Ljava/lang/Object;
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "index$iv":I
    .local v6, "index$iv":I
    if-gez v3, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v7, v5

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;

    .local v3, "index":I
    .local v7, "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    const/4 v8, 0x0

    .line 521
    .local v8, "$i$a$-forEachIndexed-BreathOfFireIVTrackingView$drawTrail$1":I
    move-object/from16 v9, p2

    invoke-direct {p0, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapPixel(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;)Lkotlin/Pair;

    move-result-object v10

    .line 522
    .local v10, "pixel":Lkotlin/Pair;
    invoke-virtual {v10}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    invoke-virtual {v10}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    move-object/from16 v13, p3

    invoke-virtual {v13, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;->point(FF)Lkotlin/Pair;

    move-result-object v11

    invoke-virtual {v11}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    .local v12, "x":F
    invoke-virtual {v11}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    .line 523
    .local v11, "y":F
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    if-nez v3, :cond_2

    invoke-virtual {v14, v12, v11}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_2
    invoke-virtual {v14, v12, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 524
    :goto_1
    nop

    .line 889
    .end local v3    # "index":I
    .end local v7    # "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    .end local v8    # "$i$a$-forEachIndexed-BreathOfFireIVTrackingView$drawTrail$1":I
    .end local v10    # "pixel":Lkotlin/Pair;
    .end local v11    # "y":F
    .end local v12    # "x":F
    move v3, v6

    .end local v5    # "item$iv":Ljava/lang/Object;
    goto :goto_0

    .line 890
    .end local v6    # "index$iv":I
    .local v3, "index$iv":I
    :cond_3
    move-object/from16 v9, p2

    move-object/from16 v13, p3

    .line 525
    .end local v1    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEachIndexed":I
    .end local v3    # "index$iv":I
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 526
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 527
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 528
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x40200000    # 2.5f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 529
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x7e

    const/16 v3, 0x5a

    const/16 v4, 0xbe

    const/16 v5, 0xff

    invoke-static {v4, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 530
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->linePath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 531
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 532
    return-void
.end method

.method private final drawWorldMap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)V
    .locals 2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F
    invoke-static {p1, v0, p3, p4, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4WorldMap;->draw(Landroid/graphics/Canvas;Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;F)V
    return-void
.end method

.method private final followedOffset(FFFF)F
    .locals 3
    .param p1, "desired"    # F
    .param p2, "scaledSize"    # F
    .param p3, "start"    # F
    .param p4, "end"    # F

    .line 473
    sub-float v0, p4, p3

    .line 474
    .local v0, "available":F
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    const v2, 0x3f8020c5    # 1.001f

    cmpg-float v1, v1, v2

    if-lez v1, :cond_1

    cmpg-float v1, p2, v0

    if-gtz v1, :cond_0

    goto :goto_0

    .line 477
    :cond_0
    sub-float v1, p4, p2

    invoke-static {p1, v1, p3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    return v1

    .line 475
    :cond_1
    :goto_0
    sub-float v1, v0, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v1, p3

    return v1
.end method

.method private final mapPixel(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;)Lkotlin/Pair;
    .locals 5
    .param p1, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .param p2, "point"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 500
    nop

    .line 501
    nop

    .line 502
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;

    .line 503
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getX()F

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getPlayerOffsetX()F

    move-result v2

    add-float/2addr v1, v2

    .line 504
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getY()F

    move-result v2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getPlayerOffsetY()F

    move-result v3

    add-float/2addr v2, v3

    .line 505
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getZ()F

    move-result v3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getPlayerOffsetZ()F

    move-result v4

    add-float/2addr v3, v4

    .line 502
    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;-><init>(FFF)V

    .line 500
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->project(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;)Lkotlin/Pair;

    move-result-object v0

    .line 508
    .local v0, "projected":Lkotlin/Pair;
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getMargin()F

    move-result v1

    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getProjectedMinX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getRenderScale()F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    .line 509
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getMargin()F

    move-result v2

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getProjectedMinY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getRenderScale()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 508
    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    return-object v1
.end method

.method private final mirroredFacing(I)I
    .locals 1
    .param p1, "facing"    # I

    .line 488
    rsub-int/lit8 v0, p1, 0x8

    and-int/lit8 v0, v0, 0x6

    return v0
.end method

.method private static final playerSprites$lambda$6(Landroid/content/Context;I)Lkotlin/Pair;
    .locals 3
    .param p0, "$context"    # Landroid/content/Context;
    .param p1, "facing"    # I

    .line 89
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVActorSprites;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVActorSprites;

    invoke-virtual {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVActorSprites;->loadPlayer(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 887
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    .line 89
    .local v1, "$i$a$-let-BreathOfFireIVTrackingView$playerSprites$1$1":I
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v1    # "$i$a$-let-BreathOfFireIVTrackingView$playerSprites$1$1":I
    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private final poll()V
    .locals 14

    .line 141
    nop

    .line 142
    :try_start_0
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->pollNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->pollNumber:J

    .line 143
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->detected:Z

    const/4 v1, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v0, :cond_0

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->pollNumber:J

    cmp-long v0, v6, v2

    if-eqz v0, :cond_0

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->pollNumber:J

    const-wide/16 v6, 0x1c

    rem-long/2addr v2, v6

    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    if-nez v0, :cond_3

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->gameMatches()Ljava/lang/Boolean;

    move-result-object v0

    .line 145
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 146
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->detected:Z

    .line 147
    const-string v0, "Start Breath of Fire IV (USA) in SwanStation"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 148
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    .line 149
    .local v1, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$1":I
    :try_start_1
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 150
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .line 151
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 152
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItems:Ljava/util/List;

    .line 153
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    .line 154
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldMapActive:Z

    .line 155
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleMissCount:I

    .line 156
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v2}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 157
    nop

    .end local v1    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 148
    :try_start_2
    monitor-exit v0

    .line 158
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 159
    return-void

    .line 148
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 161
    :cond_1
    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->detected:Z

    if-nez v0, :cond_3

    .line 162
    const-string v0, "Connecting to SwanStation"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 163
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 164
    return-void

    .line 166
    :cond_2
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->detected:Z

    .line 170
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleReader;->read()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    move-result-object v0

    .line 171
    .local v0, "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    if-eqz v0, :cond_4

    .line 172
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v2, 0x0

    .line 173
    .local v2, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$2":I
    :try_start_3
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    .line 174
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleMissCount:I

    .line 175
    nop

    .end local v2    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$2":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 172
    :try_start_4
    monitor-exit v1

    .line 176
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->selectedEnemyIndex:I

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    invoke-static {v1, v4, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->selectedEnemyIndex:I

    .line 177
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$$ExternalSyntheticLambda0;-><init>()V

    const/16 v9, 0x1f

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Battle \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 178
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 179
    return-void

    .line 172
    :catchall_1
    move-exception v2

    monitor-exit v1

    throw v2

    .line 181
    :cond_4
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const/4 v3, 0x0

    .line 182
    .local v3, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$holdingBattle$1":I
    :try_start_5
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    if-eqz v6, :cond_6

    .line 183
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleMissCount:I

    add-int/2addr v6, v1

    iput v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleMissCount:I

    .line 184
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleMissCount:I

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->exitedBattle()Z

    move-result v7

    if-nez v7, :cond_5

    const/4 v7, 0x4

    if-ge v6, v7, :cond_5

    .line 185
    move v6, v1

    goto :goto_0

    .line 187
    :cond_5
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    .line 188
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleMissCount:I

    .line 189
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->selectedEnemyIndex:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_8

    .line 190
    move v6, v4

    goto :goto_0

    .line 193
    :cond_6
    move v6, v4

    .line 194
    :goto_0
    nop

    .line 181
    .end local v3    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$holdingBattle$1":I
    :try_start_6
    monitor-exit v2

    move v2, v6

    .line 196
    .local v2, "holdingBattle":Z
    if-eqz v2, :cond_7

    .line 197
    const-string v1, "Battle"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 198
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 199
    return-void

    .line 202
    :cond_7
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->worldMapActive()Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 203
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->readWorldPosition()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    move-result-object v3

    .line 204
    .local v3, "position":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    const/4 v6, 0x0

    .line 205
    .local v6, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$4":I
    :try_start_7
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldMapActive:Z

    .line 206
    if-nez v3, :cond_8

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    goto :goto_1

    :cond_8
    move-object v1, v3

    :goto_1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    .line 207
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 208
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v1}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 209
    nop

    .end local v6    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$4":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 204
    :try_start_8
    monitor-exit v4

    .line 210
    const-string v1, "World Map \u2022 full native atlas"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 211
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 212
    return-void

    .line 204
    :catchall_2
    move-exception v1

    monitor-exit v4

    throw v1

    .line 214
    .end local v3    # "position":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;
    :cond_9
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    const/4 v6, 0x0

    .line 215
    .local v6, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$5":I
    :try_start_9
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldMapActive:Z

    .line 216
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    .line 217
    nop

    .end local v6    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$5":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 214
    :try_start_a
    monitor-exit v3

    .line 219
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->readFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v3

    if-nez v3, :cond_b

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .local v1, "$this$poll_u24lambda_u2414":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    const/4 v3, 0x0

    .line 220
    .local v3, "$i$a$-run-BreathOfFireIVTrackingView$poll$frame$1":I
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    if-nez v4, :cond_a

    const-string v4, "Waiting for a controllable field"

    goto :goto_2

    :cond_a
    const-string v4, "Transition"

    :goto_2
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 221
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 222
    return-void

    .end local v1    # "$this$poll_u24lambda_u2414":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v3    # "$i$a$-run-BreathOfFireIVTrackingView$poll$frame$1":I
    :cond_b
    nop

    .line 225
    .local v3, "frame":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAreaKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAbsoluteDescriptor()I

    move-result v7

    invoke-virtual {v4, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->resolve(Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    move-result-object v4

    if-nez v4, :cond_e

    .line 227
    nop

    .line 226
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAreaKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getBaseDescriptor()I

    move-result v7

    invoke-virtual {v4, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->resolve(Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    move-result-object v4

    .line 227
    if-eqz v4, :cond_d

    .line 226
    nop

    .line 227
    move-object v6, v4

    .line 887
    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    const/4 v7, 0x0

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getProjection()Ljava/lang/String;

    move-result-object v8

    const-string v9, "native-default"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :legacy_field_layers

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAreaKey()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAbsoluteDescriptor()I

    move-result v9

    invoke-virtual {v4, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->resolve(Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    move-result-object v4

    goto :goto_3

    :legacy_field_layers

    .line 227
    .local v7, "$i$a$-takeIf-BreathOfFireIVTrackingView$poll$asset$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getLayerOrder()Ljava/util/List;

    move-result-object v8

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAbsoluteDescriptor()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .end local v7    # "$i$a$-takeIf-BreathOfFireIVTrackingView$poll$asset$1":I
    if-eqz v8, :cond_c

    goto :goto_3

    :cond_c
    move-object v4, v5

    goto :goto_3

    :cond_d
    move-object v4, v5

    .line 224
    :goto_3
    if-nez v4, :cond_e

    .line 228
    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .local v1, "$this$poll_u24lambda_u2417":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    const/4 v4, 0x0

    .line 229
    .local v4, "$i$a$-run-BreathOfFireIVTrackingView$poll$asset$2":I
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAreaKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAbsoluteDescriptor()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "No textured map for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, ":"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 230
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    const/4 v7, 0x0

    .line 231
    .local v7, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$asset$2$1":I
    :try_start_b
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .line 232
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 233
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItems:Ljava/util/List;

    .line 234
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 235
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v5}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 236
    nop

    .end local v7    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$asset$2$1":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 230
    :try_start_c
    monitor-exit v6

    .line 237
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 238
    return-void

    .line 230
    :catchall_3
    move-exception v5

    monitor-exit v6

    throw v5

    .line 225
    .end local v1    # "$this$poll_u24lambda_u2417":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v4    # "$i$a$-run-BreathOfFireIVTrackingView$poll$asset$2":I
    :cond_e
    nop

    .line 224
    nop

    .line 240
    .local v4, "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    .line 887
    const/4 v7, 0x0

    .line 240
    .local v7, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$changed$1":I
    :try_start_d
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    if-eqz v8, :cond_f

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getKey()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_f
    move-object v8, v5

    :goto_4
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getKey()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .end local v7    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$changed$1":I
    xor-int/2addr v1, v8

    :try_start_e
    monitor-exit v6

    .line 241
    .local v1, "changed":Z
    if-eqz v1, :cond_11

    .line 242
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;

    invoke-virtual {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->decode(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-nez v6, :cond_10

    move-object v5, p0

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;

    .local v5, "$this$poll_u24lambda_u2419":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    const/4 v6, 0x0

    .line 243
    .local v6, "$i$a$-run-BreathOfFireIVTrackingView$poll$bitmap$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getKey()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Unable to decode "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 244
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 245
    return-void

    .end local v5    # "$this$poll_u24lambda_u2419":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;
    .end local v6    # "$i$a$-run-BreathOfFireIVTrackingView$poll$bitmap$1":I
    :cond_10
    nop

    .line 247
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v7
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    const/4 v8, 0x0

    .line 248
    .local v8, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$6":I
    :try_start_f
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .line 249
    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 250
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getAreaKey()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getDescriptor()I

    move-result v11

    invoke-virtual {v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapItemCatalog;->items(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v9

    iput-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItems:Ljava/util/List;

    .line 251
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 252
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v5}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 253
    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    .line 254
    nop

    .end local v8    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$6":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 247
    :try_start_10
    monitor-exit v7

    goto :goto_5

    :catchall_4
    move-exception v5

    monitor-exit v7

    throw v5

    .line 256
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    :cond_11
    :goto_5
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    const/4 v6, 0x0

    .line 257
    .local v6, "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$7":I
    :try_start_11
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v8

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getX()F

    move-result v8

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getY()F

    move-result v9

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v10

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getZ()F

    move-result v10

    invoke-direct {v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;-><init>(FFF)V

    .line 258
    .local v7, "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v8}, Lkotlin/collections/ArrayDeque;->lastOrNull()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;

    .line 259
    .local v8, "previous":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    if-eqz v8, :cond_12

    .line 260
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getX()F

    move-result v9

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getX()F

    move-result v10

    sub-float/2addr v9, v10

    .line 261
    .local v9, "dx":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getY()F

    move-result v10

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getY()F

    move-result v11

    sub-float/2addr v10, v11

    .line 262
    .local v10, "dy":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getZ()F

    move-result v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;->getZ()F

    move-result v12

    sub-float/2addr v11, v12

    .line 263
    .local v11, "dz":F
    mul-float v12, v9, v9

    mul-float v13, v10, v10

    add-float/2addr v12, v13

    mul-float v13, v11, v11

    add-float/2addr v12, v13

    const/high16 v13, 0x46800000    # 16384.0f

    cmpl-float v12, v12, v13

    if-lez v12, :cond_12

    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v12}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 265
    .end local v9    # "dx":F
    .end local v10    # "dy":F
    .end local v11    # "dz":F
    :cond_12
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v9}, Lkotlin/collections/ArrayDeque;->lastOrNull()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_13

    .line 266
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v9, v7}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 267
    :goto_6
    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v9}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v9

    const/16 v10, 0x168

    if-le v9, v10, :cond_13

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v9}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_6

    .line 269
    :cond_13
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 270
    nop

    .end local v6    # "$i$a$-synchronized-BreathOfFireIVTrackingView$poll$7":I
    .end local v7    # "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    .end local v8    # "previous":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 256
    :try_start_12
    monitor-exit v5

    .line 271
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getRuntimeDependent()Z

    move-result v5

    if-eqz v5, :cond_14

    .line 272
    const-string v5, "Live"

    goto :goto_7

    .line 274
    :cond_14
    const-string v5, "Live"

    .line 271
    :goto_7
    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 276
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .end local v0    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .end local v1    # "changed":Z
    .end local v2    # "holdingBattle":Z
    .end local v3    # "frame":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .end local v4    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    goto :goto_8

    .line 256
    .restart local v0    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .restart local v1    # "changed":Z
    .restart local v2    # "holdingBattle":Z
    .restart local v3    # "frame":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .restart local v4    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    :catchall_5
    move-exception v6

    monitor-exit v5

    throw v6

    .line 240
    .end local v1    # "changed":Z
    :catchall_6
    move-exception v1

    monitor-exit v6

    throw v1

    .line 214
    .end local v3    # "frame":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .end local v4    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    :catchall_7
    move-exception v1

    monitor-exit v3

    throw v1

    .line 181
    .end local v2    # "holdingBattle":Z
    :catchall_8
    move-exception v1

    monitor-exit v2

    throw v1

    .line 144
    .end local v0    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    :cond_15
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0

    .line 277
    :catch_0
    move-exception v0

    .line 278
    .local v0, "<unused var>":Ljava/lang/Exception;
    const-string v1, "Reconnecting to SwanStation"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 279
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidate()V

    .line 281
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_8
    return-void
.end method

.method private static final poll$lambda$10(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 177
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveEnemy;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private final project(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;)Lkotlin/Pair;
    .locals 1
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->project(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lkotlin/Pair;
    return-object v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 18

    .line 784
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 887
    const/4 v0, 0x0

    .line 784
    .local v0, "$i$a$-synchronized-BreathOfFireIVTrackingView$hudTelemetry$1":I
    :try_start_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "$i$a$-synchronized-BreathOfFireIVTrackingView$hudTelemetry$1":I
    monitor-exit v2

    invoke-virtual {v3}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .local v0, "frame":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    invoke-virtual {v3}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .line 785
    .local v2, "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    .line 786
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 787
    if-eqz v0, :cond_1

    if-nez v2, :cond_0

    goto :goto_0

    .line 788
    :cond_0
    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 789
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 790
    const-string v5, "%1$s:%2$d | X %4$.0f Z %6$.0f"

    .line 791
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAreaKey()Ljava/lang/String;

    move-result-object v12

    .line 792
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getAbsoluteDescriptor()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 791
    nop

    .line 793
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getCameraAngle()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 791
    nop

    .line 794
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getX()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    .line 791
    nop

    .line 795
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getY()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    .line 791
    nop

    .line 796
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getZ()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    filled-new-array/range {v12 .. v17}, [Ljava/lang/Object;

    move-result-object v6

    .line 791
    nop

    .line 788
    const/4 v7, 0x6

    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3, v5, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "format(...)"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v3

    goto :goto_1

    .line 787
    :cond_1
    :goto_0
    const-string v3, ""

    move-object v5, v3

    .line 785
    :goto_1
    const/16 v9, 0x1c

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v11

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v11

    .line 784
    .end local v0    # "frame":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .end local v2    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 803
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    .line 804
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->invalidate()V

    .line 805
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 808
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 809
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 810
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 811
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "canvas"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 284
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 285
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 286
    .local v0, "$i$a$-synchronized-BreathOfFireIVTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;

    .line 287
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveFrame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 288
    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    .line 289
    iget-object v12, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 290
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->trail:Lkotlin/collections/ArrayDeque;

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v13

    .line 291
    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapItems:Ljava/util/List;

    .line 292
    iget-object v15, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    .line 293
    iget-boolean v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldMapActive:Z

    .line 294
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->worldPosition:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    .line 295
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->message:Ljava/lang/String;

    .line 286
    move-object v9, v2

    move/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-direct/range {v9 .. v18}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;ZLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 296
    nop

    .line 285
    .end local v0    # "$i$a$-synchronized-BreathOfFireIVTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v2

    .line 298
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getBattle()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;

    move-result-object v1

    if-eqz v1, :cond_0

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    const/4 v2, 0x0

    .line 299
    .local v2, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$1":I
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->selectedEnemyIndex:I

    invoke-virtual {v3, v8, v4, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;I)V

    .line 300
    return-void

    .line 302
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .end local v2    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$1":I
    :cond_0
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getWorldMap()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 303
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->fullWorldMap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getWorldPosition()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    move-result-object v2

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v8, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawWorldMap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;Ljava/lang/String;)V

    .line 304
    return-void

    .line 306
    :cond_1
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getAsset()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;

    move-result-object v9

    .line 307
    .local v9, "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v10

    .line 308
    .local v10, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v9, :cond_f

    if-nez v10, :cond_2

    goto/16 :goto_8

    .line 313
    :cond_2

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static {v1, v9, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->resolve(Landroid/content/Context;Ljava/lang/Object;Landroid/view/View;)[Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :native_camera_ready
    const/4 v2, 0x0
    aget-object v9, v1, v2
    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    const/4 v2, 0x1
    aget-object v10, v1, v2
    check-cast v10, Landroid/graphics/Bitmap;
    :native_camera_ready
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42280000    # 42.0f

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v5

    sub-float/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v6

    sub-float/2addr v5, v6

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v12, v1

    .line 314
    .local v12, "content":Landroid/graphics/RectF;
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_e

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_3

    goto/16 :goto_7

    .line 315
    :cond_3
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 316
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xf

    const/16 v4, 0x16

    const/4 v5, 0x7

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 317
    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v7, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    invoke-direct {v7, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v12, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 319
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 887
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    const/4 v3, 0x0

    .line 319
    .local v3, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$current$1":I
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getX()F

    move-result v5

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getY()F

    move-result v6

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getZ()F

    move-result v15

    invoke-direct {v4, v5, v6, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;-><init>(FFF)V

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .end local v3    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$current$1":I
    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    :goto_0
    move-object v15, v4

    .line 320
    .local v15, "current":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    nop

    .line 321
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 322
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 320
    invoke-direct {v7, v1, v3, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->cameraProjection(FFLjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;

    move-result-object v6

    .line 324
    .local v6, "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    if-eqz v15, :cond_5

    move-object v1, v15

    .local v1, "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    const/4 v3, 0x0

    .line 325
    .local v3, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$currentMap$1":I
    invoke-direct {v7, v9, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mapPixel(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;)Lkotlin/Pair;

    move-result-object v4

    .line 326
    .local v4, "pixel":Lkotlin/Pair;
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-virtual {v6, v5, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->map(FF)Lkotlin/Pair;

    move-result-object v1

    .line 324
    .end local v1    # "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    .end local v3    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$currentMap$1":I
    .end local v4    # "pixel":Lkotlin/Pair;
    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    move-object v14, v1

    .line 328
    .local v14, "currentMap":Lkotlin/Pair;
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->getWidth()F

    move-result v3

    div-float/2addr v1, v3

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->getHeight()F

    move-result v4

    div-float/2addr v3, v4

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v16

    .line 329
    .local v16, "fit":F
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->zoom:F

    mul-float v5, v16, v1

    .line 330
    .local v5, "scale":F
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->getWidth()F

    move-result v1

    mul-float v4, v1, v5

    .line 331
    .local v4, "drawWidth":F
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->getHeight()F

    move-result v1

    mul-float v3, v1, v5

    .line 332
    .local v3, "drawHeight":F
    nop

    .line 333
    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v14, :cond_6

    .line 887
    move-object/from16 v18, v14

    .local v18, "it":Lkotlin/Pair;
    const/16 v19, 0x0

    .line 333
    .local v19, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$left$1":I
    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v20

    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->floatValue()F

    move-result v21

    mul-float v21, v21, v5

    sub-float v20, v20, v21

    move/from16 v11, v20

    .end local v18    # "it":Lkotlin/Pair;
    .end local v19    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$left$1":I
    goto :goto_2

    .line 334
    :cond_6
    invoke-virtual {v12}, Landroid/graphics/RectF;->centerX()F

    move-result v18

    div-float v19, v4, v1

    sub-float v20, v18, v19

    move/from16 v11, v20

    .line 335
    :goto_2
    nop

    .line 336
    iget v13, v12, Landroid/graphics/RectF;->left:F

    .line 337
    iget v2, v12, Landroid/graphics/RectF;->right:F

    .line 332
    invoke-direct {v7, v11, v4, v13, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->followedOffset(FFFF)F

    move-result v11

    .line 339
    .local v11, "left":F
    nop

    .line 340
    if-eqz v14, :cond_7

    .line 887
    move-object v1, v14

    .local v1, "it":Lkotlin/Pair;
    const/4 v2, 0x0

    .line 340
    .local v2, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$top$1":I
    invoke-virtual {v12}, Landroid/graphics/RectF;->centerY()F

    move-result v13

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/Number;

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Number;->floatValue()F

    move-result v21

    mul-float v21, v21, v5

    sub-float v13, v13, v21

    .end local v1    # "it":Lkotlin/Pair;
    .end local v2    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$top$1":I
    goto :goto_3

    .line 341
    :cond_7
    invoke-virtual {v12}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    div-float v1, v3, v1

    sub-float v13, v2, v1

    .line 342
    :goto_3
    nop

    .line 343
    iget v1, v12, Landroid/graphics/RectF;->top:F

    .line 344
    iget v2, v12, Landroid/graphics/RectF;->bottom:F

    .line 339
    invoke-direct {v7, v13, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->followedOffset(FFFF)F

    move-result v13

    .line 346
    .local v13, "top":F
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;

    invoke-direct {v1, v11, v13, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;-><init>(FFFLcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;)V

    move-object v2, v1

    .line 347
    .local v2, "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 348
    invoke-virtual {v8, v12}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 349
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 350
    invoke-virtual {v8, v11, v13}, Landroid/graphics/Canvas;->translate(FF)V

    .line 351
    invoke-virtual {v8, v5, v5}, Landroid/graphics/Canvas;->scale(FF)V

    .line 352
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 353
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->bitmapPaint:Landroid/graphics/Paint;

    move/from16 v21, v3

    const/4 v3, 0x0

    .end local v3    # "drawHeight":F
    .local v21, "drawHeight":F
    invoke-virtual {v8, v10, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 354
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 355
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-direct {v7, v8, v9, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawMapItems(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Ljava/util/List;)V

    .line 356
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 887
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    const/4 v3, 0x0

    .line 356
    .local v3, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$2":I
    invoke-direct {v7, v8, v9, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawNpcs(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;)V

    .line 357
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .end local v3    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$2":I
    :cond_8
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getTrail()Ljava/util/List;

    move-result-object v1

    invoke-direct {v7, v8, v9, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawTrail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Ljava/util/List;)V

    .line 358
    if-eqz v15, :cond_a

    .line 359
    nop

    .line 360
    nop

    .line 361
    nop

    .line 362
    nop

    .line 363
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayerFacing()I

    move-result v1

    goto :goto_4

    :cond_9
    const/4 v1, 0x0

    :goto_4
    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->mirroredFacing(I)I

    move-result v20

    .line 358
    move-object/from16 v1, p0

    move-object/from16 v22, v2

    .end local v2    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .local v22, "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    move-object/from16 v2, p1

    move-object v3, v9

    move/from16 v23, v4

    .end local v4    # "drawWidth":F
    .local v23, "drawWidth":F
    move-object/from16 v4, v22

    move/from16 v24, v5

    .end local v5    # "scale":F
    .local v24, "scale":F
    move-object v5, v15

    move-object/from16 v25, v6

    .end local v6    # "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .local v25, "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    move/from16 v6, v20

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawPlayerMarker(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;I)V

    goto :goto_5

    .end local v22    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .end local v23    # "drawWidth":F
    .end local v24    # "scale":F
    .end local v25    # "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .restart local v2    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .restart local v4    # "drawWidth":F
    .restart local v5    # "scale":F
    .restart local v6    # "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    :cond_a
    move-object/from16 v22, v2

    move/from16 v23, v4

    move/from16 v24, v5

    move-object/from16 v25, v6

    .line 365
    .end local v2    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .end local v4    # "drawWidth":F
    .end local v5    # "scale":F
    .end local v6    # "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    .restart local v22    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .restart local v23    # "drawWidth":F
    .restart local v24    # "scale":F
    .restart local v25    # "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    :goto_5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 367
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 368
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 369
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x49

    const/16 v3, 0x52

    const/16 v4, 0x2d

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 370
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v2

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v1

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v12, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 371
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 372
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 373
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v3, 0x41600000    # 14.0f

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 374
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 375
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getAreaKey()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AREA "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v3

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-direct {v7, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 376
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 377
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 378
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v3, v4

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 379
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xb4

    const/16 v4, 0xc0

    const/16 v5, 0x91

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 380
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getPlayer()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    move-result-object v1

    if-eqz v1, :cond_b

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    const/4 v3, 0x0

    .line 381
    .local v3, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$position$1":I
    sget-object v4, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 382
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 383
    const-string v5, "X %.1f Y %.1f Z %.1f \u2022 CAM %03X"

    .line 384
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getX()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    .line 385
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getY()F

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 384
    nop

    .line 386
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getZ()F

    move-result v17

    move-object/from16 v20, v1

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .local v20, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    .line 384
    nop

    .line 387
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;->getCameraAngle()I

    move-result v17

    move/from16 v26, v3

    .end local v3    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$position$1":I
    .local v26, "$i$a$-let-BreathOfFireIVTrackingView$onDraw$position$1":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v6, v2, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 384
    nop

    .line 381
    const/4 v2, 0x4

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v4, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 388
    nop

    .line 380
    .end local v20    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .end local v26    # "$i$a$-let-BreathOfFireIVTrackingView$onDraw$position$1":I
    move-object/from16 v17, v1

    goto :goto_6

    :cond_b
    const/16 v17, 0x0

    .line 389
    :goto_6
    if-nez v17, :cond_c

    const-string v17, ""

    .line 380
    :cond_c
    move-object/from16 v1, v17

    .line 390
    .local v1, "position":Ljava/lang/String;
    nop

    .line 391
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;->getDescriptor()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Descriptor "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u2022 pinch to zoom"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v2, "Pinch to zoom"

    .line 392
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    .line 393
    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->dp(F)F

    move-result v4

    .line 394
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    .line 390
    invoke-virtual {v8, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 396
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 397
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    move-result-object v2

    if-eqz v2, :cond_d

    const-wide/16 v2, 0x21

    invoke-virtual {v7, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->postInvalidateDelayed(J)V

    .line 398
    :cond_d
    return-void

    .line 314
    .end local v1    # "position":Ljava/lang/String;
    .end local v11    # "left":F
    .end local v13    # "top":F
    .end local v14    # "currentMap":Lkotlin/Pair;
    .end local v15    # "current":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$TracePoint;
    .end local v16    # "fit":F
    .end local v21    # "drawHeight":F
    .end local v22    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$MapTransform;
    .end local v23    # "drawWidth":F
    .end local v24    # "scale":F
    .end local v25    # "camera":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$CameraProjection;
    :cond_e
    :goto_7
    return-void

    .line 309
    .end local v12    # "content":Landroid/graphics/RectF;
    :cond_f
    :goto_8
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v8, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 310
    return-void

    .line 285
    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView$RenderState;
    .end local v9    # "asset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapAsset;
    .end local v10    # "bitmap":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 772
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 887
    const/4 v1, 0x0

    .line 772
    .local v1, "$i$a$-synchronized-BreathOfFireIVTrackingView$onTouchEvent$battle$1":I
    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "$i$a$-synchronized-BreathOfFireIVTrackingView$onTouchEvent$battle$1":I
    monitor-exit v0

    move-object v0, v2

    .line 773
    .local v0, "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, p1, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 774
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->selectedEnemyIndex:I

    add-int/2addr v2, v1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v2, v3

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->selectedEnemyIndex:I

    .line 775
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->invalidate()V

    .line 776
    return v1

    .line 778
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v2, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    .line 779
    .local v2, "scaled":Z
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v3, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    .line 780
    .local v3, "gestured":Z
    if-nez v2, :cond_2

    if-nez v3, :cond_2

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1

    .line 772
    .end local v0    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;
    .end local v2    # "scaled":Z
    .end local v3    # "gestured":Z
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public setHudEmbedded(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 30
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->setHudEmbedded(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;Z)V

    return-void
.end method
