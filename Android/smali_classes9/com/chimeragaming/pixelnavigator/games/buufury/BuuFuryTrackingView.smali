.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
.super Landroid/view/View;
.source "BuuFuryTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,677:1\n1368#2:678\n1454#2,2:679\n1557#2:681\n1628#2,3:682\n1456#2,3:685\n1498#2:688\n1528#2,3:689\n1531#2,3:699\n1202#2,2:702\n1230#2,4:704\n827#2:709\n855#2:710\n1755#2,3:711\n856#2:714\n774#2:715\n865#2,2:716\n1863#2,2:718\n1557#2:720\n1628#2,3:721\n1863#2,2:724\n774#2:726\n865#2,2:727\n1863#2,2:729\n1863#2,2:731\n381#3,7:692\n1#4:708\n*S KotlinDebug\n*F\n+ 1 BuuFuryTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView\n*L\n78#1:678\n78#1:679,2\n78#1:681\n78#1:682,3\n78#1:685,3\n79#1:688\n79#1:689,3\n79#1:699,3\n80#1:702,2\n80#1:704,4\n256#1:709\n256#1:710\n257#1:711,3\n256#1:714\n311#1:715\n311#1:716,2\n315#1:718,2\n325#1:720\n325#1:721,3\n451#1:724,2\n488#1:726\n488#1:727,2\n488#1:729,2\n497#1:731,2\n79#1:692,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00f4\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u000e\u0018\u0000 \u008a\u00012\u00020\u00012\u00020\u0002:\u000c\u0085\u0001\u0086\u0001\u0087\u0001\u0088\u0001\u0089\u0001\u008a\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0006\u0010O\u001a\u00020=J\u0008\u0010P\u001a\u00020QH\u0002J\u0008\u0010R\u001a\u00020QH\u0002J\u000f\u0010S\u001a\u0004\u0018\u00010=H\u0002\u00a2\u0006\u0002\u0010TJ\n\u0010U\u001a\u0004\u0018\u00010VH\u0002J8\u0010W\u001a\u00020=2\u0006\u0010X\u001a\u00020\u00182\u0006\u0010Y\u001a\u00020A2\u0006\u0010Z\u001a\u0002002\u0006\u0010[\u001a\u00020\u001b2\u0006\u0010\\\u001a\u00020\u001b2\u0006\u0010]\u001a\u00020\u001bH\u0002J\u0012\u0010^\u001a\u0004\u0018\u00010-2\u0006\u0010_\u001a\u00020?H\u0002J\u0010\u0010`\u001a\u00020Q2\u0006\u0010a\u001a\u00020bH\u0014JN\u0010c\u001a\u00020Q2\u0006\u0010a\u001a\u00020b2\u0008\u0010X\u001a\u0004\u0018\u00010\u00182\u000c\u0010d\u001a\u0008\u0012\u0004\u0012\u0002090\u00172\u000c\u0010e\u001a\u0008\u0012\u0004\u0012\u0002090\u00172\u0006\u0010f\u001a\u00020G2\u0006\u0010g\u001a\u00020G2\u0006\u0010h\u001a\u00020GH\u0002J \u0010i\u001a\u00020=2\u0006\u0010j\u001a\u0002042\u0006\u0010k\u001a\u0002042\u0006\u0010l\u001a\u00020\u001bH\u0002J0\u0010m\u001a\u00020Q2\u0006\u0010a\u001a\u00020b2\u0006\u0010n\u001a\u00020G2\u0006\u0010o\u001a\u00020G2\u0006\u0010h\u001a\u00020G2\u0006\u0010p\u001a\u00020=H\u0002J\u0018\u0010q\u001a\u00020Q2\u0006\u0010a\u001a\u00020b2\u0006\u0010r\u001a\u00020?H\u0002J\u0010\u0010s\u001a\u00020=2\u0006\u0010t\u001a\u00020uH\u0016J\u0008\u0010v\u001a\u00020QH\u0002J\u0008\u0010w\u001a\u00020QH\u0016J\u0008\u0010x\u001a\u00020yH\u0016J\u0008\u0010z\u001a\u00020QH\u0014J\u0018\u0010{\u001a\u00020\u001b2\u0006\u0010|\u001a\u00020}2\u0006\u0010~\u001a\u00020\u001bH\u0002J\u0018\u0010\u007f\u001a\u00020\u001b2\u0006\u0010|\u001a\u00020}2\u0006\u0010~\u001a\u00020\u001bH\u0002J\u0019\u0010\u0080\u0001\u001a\u00020\u001d2\u0006\u0010|\u001a\u00020}2\u0006\u0010~\u001a\u00020\u001bH\u0002J\u0019\u0010\u0081\u0001\u001a\u00020\u001b2\u0006\u0010|\u001a\u00020}2\u0006\u0010~\u001a\u00020\u001bH\u0002J\u0012\u0010\u0082\u0001\u001a\u00020G2\u0007\u0010\u0083\u0001\u001a\u00020GH\u0002J\u000f\u0010\u0084\u0001\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0017H\u0002R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0019\u001a\u0014\u0012\u0004\u0012\u00020\u001b\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00180\u00170\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u001d\u0012\u0004\u0012\u00020\u00180\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u001e\u001a\n  *\u0004\u0018\u00010\u001f0\u001fX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010!R\u0018\u0010\"\u001a\n  *\u0004\u0018\u00010\u001f0\u001fX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010!R\u0018\u0010#\u001a\n  *\u0004\u0018\u00010$0$X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010%R\u000e\u0010&\u001a\u00020\'X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020+X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010,\u001a\u0004\u0018\u00010-X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010.\u001a\u0004\u0018\u00010-X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00102\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00103\u001a\u0008\u0012\u0004\u0012\u0002040\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00105\u001a\u0008\u0012\u0004\u0012\u0002040\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00108\u001a\u0008\u0012\u0004\u0012\u0002090\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010:\u001a\u0008\u0012\u0004\u0012\u0002090\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020=X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020?X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010@\u001a\u0004\u0018\u00010AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010C\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010D\u001a\u0004\u0018\u00010\u001bX\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010ER\u000e\u0010F\u001a\u00020GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010H\u001a\u00020GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010K\u001a\u00020LX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010M\u001a\u00020NX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u008b\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "assetPack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "trackingClient",
        "spriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;",
        "artworkClient",
        "artworkSpriteReader",
        "oamReader",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;",
        "mapItemStateReader",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;",
        "maps",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
        "mapsByArea",
        "",
        "",
        "mapsByDescriptor",
        "",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "kotlin.jvm.PlatformType",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "trackingWorker",
        "artworkWorker",
        "Ljava/util/concurrent/ExecutorService;",
        "Ljava/util/concurrent/ExecutorService;",
        "artworkRefreshPending",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "renderLock",
        "",
        "paint",
        "Landroid/graphics/Paint;",
        "closedChestBitmap",
        "Landroid/graphics/Bitmap;",
        "openChestBitmap",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;",
        "mapBitmap",
        "bg2EnabledBitmap",
        "liveSprites",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
        "liveOamSprites",
        "cameraX",
        "cameraY",
        "mapItems",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
        "unclaimedMapItems",
        "displayControl",
        "detected",
        "",
        "message",
        "",
        "loadedScene",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;",
        "loadedItemDescriptor",
        "selectedAsset",
        "selectedAreaCode",
        "Ljava/lang/Integer;",
        "zoom",
        "",
        "panX",
        "panY",
        "pollNumber",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "hasDetectedGame",
        "poll",
        "",
        "pollActorPositions",
        "buuFuryHeaderMatches",
        "()Ljava/lang/Boolean;",
        "readPlayerPosition",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;",
        "loadMap",
        "asset",
        "scene",
        "nextState",
        "nextCameraX",
        "nextCameraY",
        "nextDisplayControl",
        "decodeAsset",
        "path",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawMapItems",
        "items",
        "unclaimedItems",
        "mapLeft",
        "mapTop",
        "scale",
        "spritesOverlap",
        "actor",
        "oam",
        "margin",
        "drawChestSprite",
        "centerX",
        "centerY",
        "claimed",
        "drawCenteredMessage",
        "text",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "clampPan",
        "onCompanionSettingsChanged",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "onDetachedFromWindow",
        "u24",
        "bytes",
        "",
        "offset",
        "u16",
        "u32",
        "s32",
        "dp",
        "value",
        "loadMapCatalog",
        "MapAsset",
        "LiveState",
        "SceneKey",
        "PlayerPosition",
        "RenderState",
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
.field public static final ACTIVE_MAP_DESCRIPTOR:J = 0x3001a30L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTOR_FIXED_X:J = 0x1a0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final AREA_INFO:J = 0x300197cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final AREA_NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final BG2_ENABLE:I = 0x400
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BUNDLED_GAME_ROOT:Ljava/lang/String; = "games/dragon_ball_z_buus_fury/"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CAMERA_X:J = 0x30019ccL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$Companion;

.field public static final DISPLAY_CONTROL:J = 0x4000000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final PLAYER_POINTERS:[J


# instance fields
.field private final artworkClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final artworkRefreshPending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final artworkSpriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

.field private final artworkWorker:Ljava/util/concurrent/ExecutorService;

.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private volatile bg2EnabledBitmap:Landroid/graphics/Bitmap;

.field private volatile cameraX:I

.field private volatile cameraY:I

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final closedChestBitmap:Landroid/graphics/Bitmap;

.field private volatile detected:Z

.field private volatile displayControl:I

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private volatile liveOamSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private volatile liveSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private loadedItemDescriptor:J

.field private loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;

.field private final mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;

.field private volatile mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final maps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            ">;"
        }
    .end annotation
.end field

.field private final mapsByArea:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mapsByDescriptor:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            ">;"
        }
    .end annotation
.end field

.field private volatile message:Ljava/lang/String;

.field private final oamReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;

.field private final openChestBitmap:Landroid/graphics/Bitmap;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private pollNumber:J

.field private final renderLock:Ljava/lang/Object;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private selectedAreaCode:Ljava/lang/Integer;

.field private selectedAsset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

.field private final spriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

.field private volatile state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

.field private final trackingClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final trackingWorker:Ljava/util/concurrent/ScheduledExecutorService;

.field private volatile unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field private zoom:F


# direct methods
.method public static synthetic $r8$lambda$1ggEJXEDU_sxCeluXNbpy_9khqg(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$Aat14UhVzQhsfecYU7JuJueuNt4(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadMap$lambda$23(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JhmKysoHhWXxtVbwSL8cJPwpc3I(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->drawMapItems$lambda$27(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ql35SABkj8p7j1WYuAg1lu_jHfc(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;IILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->poll$lambda$14(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;IILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s8V9-3Wo_MzJT9dsTddYytGE1lA(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->pollActorPositions()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$Companion;

    .line 667
    const/4 v0, 0x2

    new-array v1, v0, [J

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->PLAYER_POINTERS:[J

    .line 668
    nop

    .line 669
    const/4 v1, 0x5

    new-array v1, v1, [Lkotlin/Pair;

    const/16 v2, 0x101

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "Snakeway"

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    .line 670
    const/16 v2, 0x102

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 669
    nop

    .line 671
    const/16 v2, 0x103

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v4, "Yemma\'s Office"

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v0

    .line 669
    nop

    .line 672
    const/16 v0, 0x104

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, v1, v2

    .line 669
    nop

    .line 673
    const/16 v0, 0x105

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    .line 669
    nop

    .line 668
    invoke-static {v1}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->AREA_NAMES:Ljava/util/Map;

    return-void

    nop

    :array_0
    .array-data 8
        0x3001b94
        0x3001c34
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 22
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 67
    sget-object v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    const-string v3, "dragon_ball_z_buus_fury"

    invoke-virtual {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 68
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 69
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->trackingClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 70
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->spriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .line 71
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 72
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkSpriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .line 73
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->oamReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;

    .line 74
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;

    .line 75
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;

    .line 76
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadMapCatalog()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->maps:Ljava/util/List;

    .line 79
    nop

    .line 77
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->maps:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .line 78
    nop

    .local v2, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 678
    .local v4, "$i$f$flatMap":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v2

    .local v7, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 679
    .local v8, "$i$f$flatMapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/16 v11, 0xa

    if-eqz v10, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 680
    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v10

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    .local v12, "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    const/4 v13, 0x0

    .line 78
    .local v13, "$i$a$-flatMap-BuuFuryTrackingView$mapsByArea$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getAreaCodes()Ljava/util/Set;

    move-result-object v14

    check-cast v14, Ljava/lang/Iterable;

    .local v14, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 681
    .local v15, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v14, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v5, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v14

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 682
    .local v17, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_0

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 683
    .local v19, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Ljava/lang/Number;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v20

    .local v20, "it":I
    const/16 v21, 0x0

    .line 78
    .local v21, "$i$a$-map-BuuFuryTrackingView$mapsByArea$1$1":I
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 683
    .end local v20    # "it":I
    .end local v21    # "$i$a$-map-BuuFuryTrackingView$mapsByArea$1$1":I
    invoke-interface {v5, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    goto :goto_1

    .line 684
    .end local v19    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$mapTo":I
    move-object v3, v5

    check-cast v3, Ljava/util/List;

    .line 681
    nop

    .end local v14    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$map":I
    check-cast v3, Ljava/lang/Iterable;

    .line 78
    nop

    .line 680
    .end local v12    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local v13    # "$i$a$-flatMap-BuuFuryTrackingView$mapsByArea$1":I
    nop

    .line 685
    .local v3, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v6, v3}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    const/4 v3, 0x0

    const/4 v5, 0x3

    goto :goto_0

    .line 687
    .end local v3    # "list$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$flatMapTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 678
    nop

    .end local v2    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$flatMap":I
    check-cast v3, Ljava/lang/Iterable;

    .line 79
    move-object v2, v3

    .local v2, "$this$groupBy$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 688
    .local v3, "$i$f$groupBy":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination$iv$iv":Ljava/util/Map;
    move-object v5, v2

    .local v5, "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 689
    .local v6, "$i$f$groupByTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 690
    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lkotlin/Pair;

    .local v9, "it":Lkotlin/Pair;
    const/4 v10, 0x0

    .line 79
    .local v10, "$i$a$-groupBy-BuuFuryTrackingView$mapsByArea$2":I
    invoke-virtual {v9}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v9

    .end local v9    # "it":Lkotlin/Pair;
    .end local v10    # "$i$a$-groupBy-BuuFuryTrackingView$mapsByArea$2":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 690
    nop

    .line 691
    .local v9, "key$iv$iv":Ljava/lang/Object;
    move-object v10, v4

    .local v10, "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    const/4 v12, 0x0

    .line 692
    .local v12, "$i$f$getOrPut":I
    invoke-interface {v10, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 693
    .local v13, "value$iv$iv$iv":Ljava/lang/Object;
    if-nez v13, :cond_2

    .line 694
    const/4 v14, 0x0

    .line 691
    .local v14, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$2$iv$iv":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/List;

    .line 694
    .end local v14    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$2$iv$iv":I
    move-object v14, v15

    .line 695
    .local v14, "answer$iv$iv$iv":Ljava/lang/Object;
    invoke-interface {v10, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 696
    nop

    .end local v14    # "answer$iv$iv$iv":Ljava/lang/Object;
    goto :goto_3

    .line 698
    :cond_2
    move-object v14, v13

    .line 693
    :goto_3
    nop

    .line 691
    .end local v10    # "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    .end local v12    # "$i$f$getOrPut":I
    .end local v13    # "value$iv$iv$iv":Ljava/lang/Object;
    move-object v10, v14

    check-cast v10, Ljava/util/List;

    .line 699
    .local v10, "list$iv$iv":Ljava/util/List;
    move-object v12, v8

    check-cast v12, Lkotlin/Pair;

    .local v12, "it":Lkotlin/Pair;
    const/4 v13, 0x0

    .line 79
    .local v13, "$i$a$-groupBy-BuuFuryTrackingView$mapsByArea$3":I
    invoke-virtual {v12}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    .line 699
    .end local v12    # "it":Lkotlin/Pair;
    .end local v13    # "$i$a$-groupBy-BuuFuryTrackingView$mapsByArea$3":I
    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 701
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    .end local v9    # "key$iv$iv":Ljava/lang/Object;
    .end local v10    # "list$iv$iv":Ljava/util/List;
    :cond_3
    nop

    .line 688
    .end local v4    # "destination$iv$iv":Ljava/util/Map;
    .end local v5    # "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$groupByTo":I
    nop

    .line 79
    .end local v2    # "$this$groupBy$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$groupBy":I
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapsByArea:Ljava/util/Map;

    .line 80
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->maps:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 702
    .local v3, "$i$f$associateBy":I
    invoke-static {v2, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 703
    .local v4, "capacity$iv":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v5, Ljava/util/Map;

    .local v5, "destination$iv$iv":Ljava/util/Map;
    move-object v6, v2

    .local v6, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 704
    .local v7, "$i$f$associateByTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 705
    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    .local v10, "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    const/4 v11, 0x0

    .local v11, "$i$f$mapsByDescriptor$stub_for_inlining":I
    const/4 v12, 0x0

    .line 80
    .local v12, "$i$a$-associateBy-BuuFuryTrackingView$mapsByDescriptor$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getDescriptor()J

    move-result-wide v10

    .end local v10    # "p0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local v11    # "$i$f$mapsByDescriptor$stub_for_inlining":I
    .end local v12    # "$i$a$-associateBy-BuuFuryTrackingView$mapsByDescriptor$1":I
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 705
    invoke-interface {v5, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 707
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .line 703
    .end local v5    # "destination$iv$iv":Ljava/util/Map;
    .end local v6    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateByTo":I
    nop

    .line 80
    .end local v2    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$associateBy":I
    .end local v4    # "capacity$iv":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapsByDescriptor:Ljava/util/Map;

    .line 81
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 82
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->trackingWorker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 83
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkWorker:Ljava/util/concurrent/ExecutorService;

    .line 84
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkRefreshPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 85
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    .line 86
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 708
    move-object v3, v2

    .local v3, "$this$paint_u24lambda_u244":Landroid/graphics/Paint;
    const/4 v4, 0x0

    .line 86
    .local v4, "$i$a$-apply-BuuFuryTrackingView$paint$1":I
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .end local v3    # "$this$paint_u24lambda_u244":Landroid/graphics/Paint;
    .end local v4    # "$i$a$-apply-BuuFuryTrackingView$paint$1":I
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    .line 87
    nop

    .line 88
    nop

    .line 87
    const-string v2, "games/dragon_ball_z_buus_fury/items/sprites/chest_closed_native.png"

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->decodeAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->closedChestBitmap:Landroid/graphics/Bitmap;

    .line 90
    nop

    .line 91
    nop

    .line 90
    const-string v2, "games/dragon_ball_z_buus_fury/items/sprites/chest_open_native.png"

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->decodeAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->openChestBitmap:Landroid/graphics/Bitmap;

    .line 96
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    .line 97
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveOamSprites:Ljava/util/List;

    .line 100
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItems:Ljava/util/List;

    .line 101
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 104
    const-string v2, "Waiting for Dragon Ball Z: Buu\'s Fury"

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 106
    const-wide/16 v2, -0x1

    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedItemDescriptor:J

    .line 109
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    .line 114
    new-instance v2, Landroid/view/ScaleGestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$scaleDetector$1;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    check-cast v3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v2, v1, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 128
    new-instance v2, Landroid/view/GestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    check-cast v3, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v2, v1, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 149
    nop

    .line 150
    const/16 v2, 0xe

    const/16 v3, 0x16

    const/4 v4, 0x3

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->setBackgroundColor(I)V

    .line 151
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    const-wide/16 v7, 0x50

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 152
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->trackingWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    const-wide/16 v14, 0x10

    sget-object v16, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v12, 0x0

    invoke-interface/range {v10 .. v16}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 153
    nop

    .line 27
    return-void
.end method

.method public static final synthetic access$clampPan(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    .line 27
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->clampPan()V

    return-void
.end method

.method public static final synthetic access$getAREA_NAMES$cp()Ljava/util/Map;
    .locals 1

    .line 27
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->AREA_NAMES:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getPLAYER_POINTERS$cp()[J
    .locals 1

    .line 27
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->PLAYER_POINTERS:[J

    return-object v0
.end method

.method public static final synthetic access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    return v0
.end method

.method public static final synthetic access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    return v0
.end method

.method public static final synthetic access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    .line 27
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    return v0
.end method

.method public static final synthetic access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
    .param p1, "<set-?>"    # F

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    return-void
.end method

.method public static final synthetic access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
    .param p1, "<set-?>"    # F

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    return-void
.end method

.method public static final synthetic access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
    .param p1, "<set-?>"    # F

    .line 27
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    return-void
.end method

.method private final buuFuryHeaderMatches()Ljava/lang/Boolean;
    .locals 7

    .line 343
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x10

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 344
    .local v0, "header":[B
    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v4

    sget-object v5, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v4, 0x2

    new-array v4, v4, [C

    fill-array-data v4, :array_0

    invoke-static {v6, v4}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v4

    .line 345
    .local v4, "title":Ljava/lang/String;
    invoke-static {v0, v2, v3}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    sget-object v3, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v5

    .line 346
    .local v2, "code":Ljava/lang/String;
    const-string v3, "DBZBUUSFURY"

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "BG3E"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v1, 0x1

    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    nop

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method

.method private final clampPan()V
    .locals 7

    .line 568
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 569
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getWidth()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getHeight()I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 570
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 571
    .local v1, "fitScale":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    mul-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 572
    .local v2, "excessX":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v1

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    mul-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    div-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 573
    .local v3, "excessY":F
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    neg-float v5, v2

    invoke-static {v4, v5, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    .line 574
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    neg-float v5, v3

    invoke-static {v4, v5, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    .line 575
    return-void

    .line 569
    .end local v1    # "fitScale":F
    .end local v2    # "excessX":F
    .end local v3    # "excessY":F
    :cond_2
    :goto_0
    return-void
.end method

.method private final decodeAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;

    .line 403
    nop

    .line 409
    nop

    .line 404
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 405
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 406
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 407
    const-string v4, "games/dragon_ball_z_buus_fury/"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {p1, v4}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 408
    nop

    .line 404
    invoke-virtual {v1, v2, v3, v4, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 409
    if-eqz v1, :cond_0

    .line 404
    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 409
    :try_start_1
    move-object v2, v1

    check-cast v2, Ljava/io/InputStream;

    .line 708
    .local v2, "p0":Ljava/io/InputStream;
    const/4 v3, 0x0

    .local v3, "$i$f$decodeAsset$stub_for_inlining$24":I
    const/4 v4, 0x0

    .line 409
    .local v4, "$i$a$-use-BuuFuryTrackingView$decodeAsset$1":I
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v2    # "p0":Ljava/io/InputStream;
    .end local v3    # "$i$f$decodeAsset$stub_for_inlining$24":I
    .end local v4    # "$i$a$-use-BuuFuryTrackingView$decodeAsset$1":I
    :try_start_2
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, v5

    goto :goto_0

    :catchall_0
    move-exception v2

    .end local p1    # "path":Ljava/lang/String;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local p1    # "path":Ljava/lang/String;
    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "path":Ljava/lang/String;
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 410
    .restart local p1    # "path":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 411
    .local v1, "<unused var>":Ljava/lang/Exception;
    nop

    .line 412
    .end local v1    # "<unused var>":Ljava/lang/Exception;
    :cond_0
    :goto_0
    return-object v0
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 620
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "text"    # Ljava/lang/String;

    .line 553
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 554
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 555
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 556
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 557
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 558
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 559
    return-void
.end method

.method private final drawChestSprite(Landroid/graphics/Canvas;FFFZ)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "centerX"    # F
    .param p3, "centerY"    # F
    .param p4, "scale"    # F
    .param p5, "claimed"    # Z

    .line 530
    if-eqz p5, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->openChestBitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->closedChestBitmap:Landroid/graphics/Bitmap;

    .line 531
    .local v0, "bitmap":Landroid/graphics/Bitmap;
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 532
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p4

    .line 533
    .local v1, "drawnWidth":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p4

    .line 536
    .local v2, "drawnHeight":F
    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, p4

    add-float/2addr v3, p3

    .line 537
    .local v3, "bottom":F
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 539
    nop

    .line 540
    nop

    .line 541
    nop

    .line 542
    new-instance v4, Landroid/graphics/RectF;

    .line 543
    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v1, v5

    sub-float v6, p2, v6

    .line 544
    sub-float v7, v3, v2

    .line 545
    div-float v5, v1, v5

    add-float/2addr v5, p2

    .line 546
    nop

    .line 542
    invoke-direct {v4, v6, v7, v5, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 548
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    .line 539
    const/4 v6, 0x0

    invoke-virtual {p1, v0, v6, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 550
    return-void

    .line 531
    .end local v1    # "drawnWidth":F
    .end local v2    # "drawnHeight":F
    .end local v3    # "bottom":F
    :cond_2
    :goto_1
    return-void
.end method

.method private final drawMapItems(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;FFF)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .param p3, "items"    # Ljava/util/List;
    .param p4, "unclaimedItems"    # Ljava/util/List;
    .param p5, "mapLeft"    # F
    .param p6, "mapTop"    # F
    .param p7, "scale"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;FFF)V"
        }
    .end annotation

    .line 480
    move-object/from16 v6, p0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "show_pickup_items"

    const/4 v7, 0x1

    invoke-virtual {v0, v1, v2, v7}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 481
    :cond_0
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 482
    :cond_1
    move-object/from16 v0, p4

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toHashSet(Lkotlin/sequences/Sequence;)Ljava/util/HashSet;

    move-result-object v8

    .line 483
    .local v8, "unclaimedFlags":Ljava/util/HashSet;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x4b0

    rem-long/2addr v0, v2

    long-to-float v0, v0

    const/high16 v1, 0x44960000    # 1200.0f

    div-float v9, v0, v1

    .line 484
    .local v9, "phase":F
    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, v9

    const/high16 v1, 0x41900000    # 18.0f

    add-float/2addr v0, v1

    mul-float v10, v0, p7

    .line 488
    .local v10, "ringRadius":F
    move-object/from16 v0, p3

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 726
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 727
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    const/4 v13, 0x0

    .line 488
    .local v13, "$i$a$-filter-BuuFuryTrackingView$drawMapItems$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    .line 727
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    .end local v13    # "$i$a$-filter-BuuFuryTrackingView$drawMapItems$1":I
    if-eqz v12, :cond_2

    invoke-interface {v2, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 728
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 726
    nop

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 488
    move-object v0, v2

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 729
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v11, 0xff

    const/4 v12, 0x0

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .local v4, "item":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    const/4 v5, 0x0

    .line 489
    .local v5, "$i$a$-forEach-BuuFuryTrackingView$drawMapItems$2":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getX()I

    move-result v13

    if-eqz p2, :cond_4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v14

    goto :goto_2

    :cond_4
    move v14, v12

    :goto_2
    sub-int/2addr v13, v14

    int-to-float v13, v13

    mul-float v13, v13, p7

    add-float v13, p5, v13

    .line 490
    .local v13, "centerX":F
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getY()I

    move-result v14

    if-eqz p2, :cond_5

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v12

    :cond_5
    sub-int/2addr v14, v12

    int-to-float v12, v14

    mul-float v12, v12, p7

    add-float v12, p6, v12

    .line 491
    .local v12, "centerY":F
    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v15, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 492
    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v15, 0x40000000    # 2.0f

    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->dp(F)F

    move-result v7

    mul-float v15, v15, p7

    invoke-static {v7, v15}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v14, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 493
    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v14, v9

    const/high16 v15, 0x43660000    # 230.0f

    mul-float/2addr v14, v15

    float-to-int v14, v14

    const/16 v15, 0xc1

    move-object/from16 v17, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v17, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v0, 0x1c

    invoke-static {v14, v11, v15, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 494
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v13, v12, v10, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 495
    nop

    .line 729
    .end local v4    # "item":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    .end local v5    # "$i$a$-forEach-BuuFuryTrackingView$drawMapItems$2":I
    .end local v12    # "centerY":F
    .end local v13    # "centerX":F
    move-object/from16 v0, v17

    const/4 v7, 0x1

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 730
    .end local v17    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_6
    move-object/from16 v7, p1

    move-object/from16 v17, v0

    .line 497
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    move-object/from16 v13, p3

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 731
    .local v14, "$i$f$forEach":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .local v18, "item":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    const/16 v19, 0x0

    .line 498
    .local v19, "$i$a$-forEach-BuuFuryTrackingView$drawMapItems$3":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getX()I

    move-result v0

    if-eqz p2, :cond_7

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v1

    goto :goto_4

    :cond_7
    move v1, v12

    :goto_4
    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float v0, v0, p7

    add-float v20, p5, v0

    .line 499
    .local v20, "centerX":F
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getY()I

    move-result v0

    if-eqz p2, :cond_8

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v1

    goto :goto_5

    :cond_8
    move v1, v12

    :goto_5
    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float v0, v0, p7

    add-float v21, p6, v0

    .line 500
    .local v21, "centerY":F
    nop

    .line 501
    nop

    .line 502
    nop

    .line 503
    nop

    .line 504
    nop

    .line 505
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/16 v16, 0x1

    .line 500
    xor-int/lit8 v5, v0, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v20

    move/from16 v3, v21

    move/from16 v4, p7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->drawChestSprite(Landroid/graphics/Canvas;FFFZ)V

    .line 507
    nop

    .line 731
    .end local v18    # "item":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    .end local v19    # "$i$a$-forEach-BuuFuryTrackingView$drawMapItems$3":I
    .end local v20    # "centerX":F
    .end local v21    # "centerY":F
    nop

    .end local v17    # "element$iv":Ljava/lang/Object;
    goto :goto_3

    .line 732
    :cond_9
    nop

    .line 508
    .end local v13    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$forEach":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 509
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 510
    return-void
.end method

.method private static final drawMapItems$lambda$27(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 482
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v0

    return v0
.end method

.method private final loadMap(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;III)Z
    .locals 8
    .param p1, "asset"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .param p3, "nextState"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .param p4, "nextCameraX"    # I
    .param p5, "nextCameraY"    # I
    .param p6, "nextDisplayControl"    # I

    .line 371
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    invoke-static {v0, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 372
    .local v0, "changed":Z
    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->decodeAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_1

    return v2

    :cond_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_1

    return v2

    :cond_1
    move-object v2, v3

    .line 373
    .local v2, "next":Landroid/graphics/Bitmap;
    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getBg2EnabledPath()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 708
    .local v3, "p0":Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "$i$f$loadMap$stub_for_inlining$21":I
    const/4 v5, 0x0

    .line 373
    .local v5, "$i$a$-let-BuuFuryTrackingView$loadMap$nextBg2Enabled$1":I
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->decodeAsset(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    .end local v3    # "p0":Ljava/lang/String;
    .end local v4    # "$i$f$loadMap$stub_for_inlining$21":I
    .end local v5    # "$i$a$-let-BuuFuryTrackingView$loadMap$nextBg2Enabled$1":I
    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->bg2EnabledBitmap:Landroid/graphics/Bitmap;

    .line 374
    .local v3, "nextBg2Enabled":Landroid/graphics/Bitmap;
    :goto_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v4

    const/4 v5, 0x0

    .line 375
    .local v5, "$i$a$-synchronized-BuuFuryTrackingView$loadMap$1":I
    if-eqz v0, :cond_4

    .line 376
    :try_start_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    .line 377
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveOamSprites:Ljava/util/List;

    .line 378
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItems:Ljava/util/List;

    .line 379
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 380
    const-wide/16 v6, -0x1

    iput-wide v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedItemDescriptor:J

    .line 382
    :cond_4
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 383
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->bg2EnabledBitmap:Landroid/graphics/Bitmap;

    .line 384
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    .line 385
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->selectedAsset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    .line 386
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->getAreaCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->selectedAreaCode:Ljava/lang/Integer;

    .line 387
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    .line 388
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraX:I

    .line 389
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraY:I

    .line 390
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->displayControl:I

    .line 391
    nop

    .end local v5    # "$i$a$-synchronized-BuuFuryTrackingView$loadMap$1":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 374
    monitor-exit v4

    .line 392
    if-eqz v0, :cond_5

    .line 393
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V

    invoke-virtual {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 400
    :cond_5
    return v1

    .line 374
    :catchall_0
    move-exception v1

    monitor-exit v4

    throw v1
.end method

.method private static final loadMap$lambda$23(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;)V
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;

    .line 394
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    .line 395
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    .line 396
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    .line 397
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->invalidate()V

    .line 398
    return-void
.end method

.method private final loadMapCatalog()Ljava/util/List;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;",
            ">;"
        }
    .end annotation

    .line 622
    const-string v0, "games/dragon_ball_z_buus_fury/maps/"

    const-string v1, "getString(...)"

    .line 623
    :try_start_0
    const-string v2, "games/dragon_ball_z_buus_fury/maps/catalog.json"

    .line 624
    .local v2, "catalogPath":Ljava/lang/String;
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 625
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    move-object/from16 v5, p0

    :try_start_1
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v7, "maps/catalog.json"

    invoke-virtual {v3, v4, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 624
    if-nez v3, :cond_0

    .line 626
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 627
    .local v3, "text":Ljava/io/InputStream;
    :cond_0
    nop

    .line 628
    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v4, v6, Ljava/io/BufferedReader;

    if-eqz v4, :cond_1

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v7, 0x2000

    invoke-direct {v4, v6, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v4

    :goto_0
    check-cast v6, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 629
    :try_start_2
    move-object v4, v6

    check-cast v4, Ljava/io/BufferedReader;

    .line 708
    .local v4, "it":Ljava/io/BufferedReader;
    const/4 v7, 0x0

    .line 629
    .local v7, "$i$a$-use-BuuFuryTrackingView$loadMapCatalog$catalogText$1":I
    move-object v8, v4

    check-cast v8, Ljava/io/Reader;

    invoke-static {v8}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v4    # "it":Ljava/io/BufferedReader;
    .end local v7    # "$i$a$-use-BuuFuryTrackingView$loadMapCatalog$catalogText$1":I
    const/4 v4, 0x0

    :try_start_3
    invoke-static {v6, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 627
    move-object v6, v8

    .line 630
    .local v6, "catalogText":Ljava/lang/String;
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v8, "maps"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 631
    .local v7, "entries":Lorg/json/JSONArray;
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->createListBuilder(I)Ljava/util/List;

    move-result-object v8

    move-object v9, v8

    .local v9, "$this$loadMapCatalog_u24lambda_u2436":Ljava/util/List;
    const/4 v10, 0x0

    .line 632
    .local v10, "$i$a$-buildList-BuuFuryTrackingView$loadMapCatalog$1":I
    const/4 v11, 0x0

    .local v11, "index":I
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v12

    :goto_1
    if-ge v11, v12, :cond_5

    .line 633
    invoke-virtual {v7, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 634
    .local v13, "entry":Lorg/json/JSONObject;
    const-string v14, "areaCodes"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 635
    .local v14, "areaCodes":Lorg/json/JSONArray;
    nop

    .line 636
    nop

    .line 637
    const-string v15, "descriptor"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v16, 0x10

    invoke-static/range {v16 .. v16}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v4

    invoke-static {v15, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v18

    .line 638
    invoke-static {}, Lkotlin/collections/SetsKt;->createSetBuilder()Ljava/util/Set;

    move-result-object v4

    move-object v15, v4

    .local v15, "$this$loadMapCatalog_u24lambda_u2436_u24lambda_u2433":Ljava/util/Set;
    const/16 v17, 0x0

    .line 639
    .local v17, "$i$a$-buildSet-BuuFuryTrackingView$loadMapCatalog$1$1":I
    const/16 v20, 0x0

    move-object/from16 v27, v2

    .end local v2    # "catalogPath":Ljava/lang/String;
    .local v20, "item":I
    .local v27, "catalogPath":Ljava/lang/String;
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v2

    move-object/from16 v28, v3

    move/from16 v3, v20

    .end local v20    # "item":I
    .local v3, "item":I
    .local v28, "text":Ljava/io/InputStream;
    :goto_2
    if-ge v3, v2, :cond_2

    .line 640
    move/from16 v20, v2

    invoke-virtual {v14, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v29, v1

    invoke-static/range {v16 .. v16}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 639
    add-int/lit8 v3, v3, 0x1

    move/from16 v2, v20

    move-object/from16 v1, v29

    goto :goto_2

    :cond_2
    move-object/from16 v29, v1

    .line 642
    .end local v3    # "item":I
    nop

    .end local v15    # "$this$loadMapCatalog_u24lambda_u2436_u24lambda_u2433":Ljava/util/Set;
    .end local v17    # "$i$a$-buildSet-BuuFuryTrackingView$loadMapCatalog$1$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 638
    invoke-static {v4}, Lkotlin/collections/SetsKt;->build(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v20

    .line 643
    const-string v1, "file"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v21

    .line 646
    nop

    .line 644
    const-string v1, "bg2EnabledFile"

    const-string v2, ""

    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 645
    nop

    .line 708
    move-object v2, v1

    .local v2, "p0":Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "$i$a$-takeIf-BuuFuryTrackingView$loadMapCatalog$1$2":I
    const/4 v4, 0x0

    .line 645
    .local v4, "$i$f$loadMapCatalog$lambda$36$stub_for_inlining$34":I
    move-object v15, v2

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    .end local v2    # "p0":Ljava/lang/String;
    .end local v3    # "$i$a$-takeIf-BuuFuryTrackingView$loadMapCatalog$1$2":I
    .end local v4    # "$i$f$loadMapCatalog$lambda$36$stub_for_inlining$34":I
    if-nez v15, :cond_3

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    .line 646
    :goto_3
    if-eqz v1, :cond_4

    .line 644
    nop

    .line 646
    nop

    .line 708
    nop

    .local v1, "it":Ljava/lang/String;
    const/4 v2, 0x0

    .line 646
    .local v2, "$i$a$-let-BuuFuryTrackingView$loadMapCatalog$1$3":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v22, v3

    .end local v1    # "it":Ljava/lang/String;
    .end local v2    # "$i$a$-let-BuuFuryTrackingView$loadMapCatalog$1$3":I
    goto :goto_4

    :cond_4
    const/16 v22, 0x0

    .line 647
    :goto_4
    const-string v1, "originX"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v23

    .line 648
    const-string v1, "originY"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v24

    .line 649
    const-string v1, "width"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v25

    .line 650
    const-string v1, "height"

    invoke-virtual {v13, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    .line 636
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    move-object/from16 v17, v1

    invoke-direct/range {v17 .. v26}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;-><init>(JLjava/util/Set;Ljava/lang/String;Ljava/lang/String;IIII)V

    .line 635
    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 632
    .end local v13    # "entry":Lorg/json/JSONObject;
    .end local v14    # "areaCodes":Lorg/json/JSONArray;
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v27

    move-object/from16 v3, v28

    move-object/from16 v1, v29

    const/4 v4, 0x0

    goto/16 :goto_1

    .end local v27    # "catalogPath":Ljava/lang/String;
    .end local v28    # "text":Ljava/io/InputStream;
    .local v2, "catalogPath":Ljava/lang/String;
    .local v3, "text":Ljava/io/InputStream;
    :cond_5
    move-object/from16 v27, v2

    move-object/from16 v28, v3

    .line 654
    .end local v2    # "catalogPath":Ljava/lang/String;
    .end local v3    # "text":Ljava/io/InputStream;
    .end local v11    # "index":I
    .restart local v27    # "catalogPath":Ljava/lang/String;
    .restart local v28    # "text":Ljava/io/InputStream;
    nop

    .line 631
    .end local v9    # "$this$loadMapCatalog_u24lambda_u2436":Ljava/util/List;
    .end local v10    # "$i$a$-buildList-BuuFuryTrackingView$loadMapCatalog$1":I
    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .end local v6    # "catalogText":Ljava/lang/String;
    .end local v7    # "entries":Lorg/json/JSONArray;
    .end local v27    # "catalogPath":Ljava/lang/String;
    .end local v28    # "text":Ljava/io/InputStream;
    goto :goto_6

    .line 629
    .restart local v2    # "catalogPath":Ljava/lang/String;
    .restart local v3    # "text":Ljava/io/InputStream;
    :catchall_0
    move-exception v0

    move-object/from16 v27, v2

    move-object/from16 v28, v3

    move-object v1, v0

    .end local v2    # "catalogPath":Ljava/lang/String;
    .end local v3    # "text":Ljava/io/InputStream;
    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v27    # "catalogPath":Ljava/lang/String;
    .restart local v28    # "text":Ljava/io/InputStream;
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-static {v6, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 655
    .end local v27    # "catalogPath":Ljava/lang/String;
    .end local v28    # "text":Ljava/io/InputStream;
    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    move-object/from16 v5, p0

    .line 656
    .local v0, "<unused var>":Ljava/lang/Exception;
    :goto_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    move-object v0, v1

    .line 657
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_6
    return-object v0
.end method

.method private final poll()V
    .locals 40

    .line 158
    move-object/from16 v14, p0

    .line 159
    :try_start_0
    iget-wide v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->pollNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->pollNumber:J

    .line 160
    iget-wide v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->pollNumber:J

    cmp-long v0, v0, v2

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    if-eqz v0, :cond_0

    iget-wide v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->pollNumber:J

    const-wide/16 v2, 0x28

    rem-long/2addr v0, v2

    cmp-long v0, v0, v8

    if-nez v0, :cond_1

    .line 161
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->buuFuryHeaderMatches()Ljava/lang/Boolean;

    move-result-object v0

    .line 162
    .local v0, "headerMatches":Ljava/lang/Boolean;
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    if-nez v0, :cond_1

    iget-boolean v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->detected:Z

    if-nez v1, :cond_1

    goto/16 :goto_14

    .line 170
    .end local v0    # "headerMatches":Ljava/lang/Boolean;
    :cond_1
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x300197c

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    move-object v15, v0

    .line 171
    .local v15, "area":[B
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x3001a30

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    move-object v13, v0

    .line 172
    .local v13, "activeDescriptorBytes":[B
    const/4 v0, 0x1

    iput-boolean v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->detected:Z

    .line 175
    invoke-direct {v14, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->u24([BI)I

    move-result v1

    move v12, v1

    .line 176
    .local v12, "areaCode":I
    invoke-direct {v14, v13, v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->u32([BI)J

    move-result-wide v1

    move-wide v5, v1

    .line 177
    .local v5, "activeDescriptor":J
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v8, 0x4000000

    const/4 v2, 0x2

    invoke-virtual {v1, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_4

    .line 708
    .local v1, "it":[B
    const/4 v2, 0x0

    .line 177
    .local v2, "$i$a$-let-BuuFuryTrackingView$poll$nextDisplayControl$1":I
    invoke-direct {v14, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->u16([BI)I

    move-result v4

    move v7, v4

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-let-BuuFuryTrackingView$poll$nextDisplayControl$1":I
    goto :goto_0

    :cond_4
    iget v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->displayControl:I

    move v7, v1

    .line 180
    .local v7, "nextDisplayControl":I
    :goto_0
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapsByDescriptor:Ljava/util/Map;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    if-nez v1, :cond_6

    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapsByArea:Ljava/util/Map;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_5

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :cond_6
    :goto_1
    move-object/from16 v18, v1

    .line 181
    .local v18, "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    if-nez v18, :cond_8

    .line 185
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_7

    const-string v0, "Full map not extracted for this area"

    goto :goto_2

    :cond_7
    const-string v0, "Transition"

    :goto_2
    iput-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 186
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .line 187
    return-void

    .line 189
    :cond_8
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    invoke-direct {v1, v12, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;-><init>(IJ)V

    move-object v11, v1

    .line 190
    .local v11, "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->readPlayerPosition()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;

    move-result-object v1

    move-object/from16 v19, v1

    .line 191
    .local v19, "player":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    if-eqz v19, :cond_c

    move-object/from16 v1, v19

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    const/4 v2, 0x0

    .line 192
    .local v2, "$i$a$-let-BuuFuryTrackingView$poll$playerInsideScene$1":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v8

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWidth()I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;->getX()I

    move-result v9

    if-gt v4, v9, :cond_9

    if-ge v9, v8, :cond_9

    move v4, v0

    goto :goto_3

    :cond_9
    move v4, v10

    :goto_3
    if-eqz v4, :cond_b

    .line 193
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v8

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getHeight()I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;->getY()I

    move-result v9

    if-gt v4, v9, :cond_a

    if-ge v9, v8, :cond_a

    move v4, v0

    goto :goto_4

    :cond_a
    move v4, v10

    :goto_4
    if-eqz v4, :cond_b

    move v1, v0

    goto :goto_5

    :cond_b
    move v1, v10

    .line 191
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    .end local v2    # "$i$a$-let-BuuFuryTrackingView$poll$playerInsideScene$1":I
    :goto_5
    nop

    .line 194
    nop

    .line 191
    if-ne v1, v0, :cond_c

    move v1, v0

    goto :goto_6

    :cond_c
    move v1, v10

    :goto_6
    move/from16 v20, v1

    .line 198
    .local v20, "playerInsideScene":Z
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    invoke-static {v1, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    if-nez v20, :cond_e

    .line 199
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_d

    const-string v0, "Waiting for gameplay"

    goto :goto_7

    :cond_d
    const-string v0, "Transition"

    :goto_7
    iput-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 200
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .line 201
    return-void

    .line 203
    :cond_e
    if-nez v19, :cond_10

    .line 204
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_f

    const-string v0, "Waiting for gameplay"

    goto :goto_8

    :cond_f
    const-string v0, "Transition"

    :goto_8
    iput-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 205
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .line 206
    return-void

    .line 208
    :cond_10
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v8, 0x30019cc

    const/16 v2, 0x8

    invoke-virtual {v1, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    move-object/from16 v21, v1

    .line 209
    .local v21, "camera":[B
    if-eqz v21, :cond_11

    move-object/from16 v1, v21

    .line 708
    .local v1, "it":[B
    const/4 v2, 0x0

    .line 209
    .local v2, "$i$a$-let-BuuFuryTrackingView$poll$cameraX$1":I
    invoke-direct {v14, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v4

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-let-BuuFuryTrackingView$poll$cameraX$1":I
    goto :goto_9

    :cond_11
    move v4, v10

    :goto_9
    move/from16 v22, v4

    .line 210
    .local v22, "cameraX":I
    if-eqz v21, :cond_12

    move-object/from16 v1, v21

    .line 708
    .restart local v1    # "it":[B
    const/4 v2, 0x0

    .line 210
    .local v2, "$i$a$-let-BuuFuryTrackingView$poll$cameraY$1":I
    invoke-direct {v14, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v3

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-let-BuuFuryTrackingView$poll$cameraY$1":I
    goto :goto_a

    :cond_12
    move v3, v10

    :goto_a
    move/from16 v23, v3

    .line 211
    .local v23, "cameraY":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;->getX()I

    move-result v1

    move/from16 v24, v1

    .line 212
    .local v24, "worldX":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;->getY()I

    move-result v1

    move/from16 v25, v1

    .line 213
    .local v25, "worldY":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v1

    sub-int v9, v24, v1

    .line 214
    .local v9, "localX":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v1

    sub-int v8, v25, v1

    .line 215
    .local v8, "localY":I
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->AREA_NAMES:Ljava/util/Map;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v3, 0x10

    if-nez v1, :cond_13

    .line 216
    invoke-static {v3}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v1

    invoke-static {v12, v1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x6

    const/16 v4, 0x30

    invoke-static {v1, v2, v4}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toUpperCase(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Area "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 215
    :cond_13
    move-object v2, v1

    .line 217
    .local v2, "areaName":Ljava/lang/String;
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    invoke-direct {v4, v12, v2, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;-><init>(ILjava/lang/String;II)V

    .line 218
    .local v4, "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    nop

    .line 219
    nop

    .line 220
    nop

    .line 221
    nop

    .line 222
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v1

    sub-int v26, v22, v1

    .line 223
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v1

    sub-int v27, v23, v1

    .line 224
    nop

    .line 218
    move-object/from16 v1, p0

    move-object/from16 v28, v2

    .end local v2    # "areaName":Ljava/lang/String;
    .local v28, "areaName":Ljava/lang/String;
    move-object/from16 v2, v18

    move v0, v3

    move-object v3, v11

    move-object/from16 v29, v11

    move-wide v10, v5

    .end local v5    # "activeDescriptor":J
    .end local v11    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .local v10, "activeDescriptor":J
    .local v29, "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    move/from16 v5, v26

    move/from16 v6, v27

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadMap(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;III)Z

    move-result v1

    if-nez v1, :cond_15

    .line 227
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_14

    const-string v0, "Full map asset is unavailable"

    goto :goto_b

    :cond_14
    const-string v0, "Transition"

    :goto_b
    iput-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 228
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .line 229
    return-void

    .line 231
    :cond_15
    iget-wide v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedItemDescriptor:J

    cmp-long v1, v10, v1

    if-nez v1, :cond_16

    iget-wide v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->pollNumber:J

    const-wide/16 v5, 0x5

    rem-long/2addr v1, v5

    const-wide/16 v5, 0x0

    cmp-long v1, v1, v5

    if-nez v1, :cond_18

    .line 232
    :cond_16
    iget-wide v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedItemDescriptor:J

    cmp-long v1, v10, v1

    if-eqz v1, :cond_17

    .line 233
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;

    invoke-virtual {v1, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemCatalog;->items(J)Ljava/util/List;

    move-result-object v1

    goto :goto_c

    .line 234
    :cond_17
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItems:Ljava/util/List;

    .line 232
    :goto_c
    nop

    .line 235
    .local v1, "definitions":Ljava/util/List;
    iget-object v2, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;->unclaimed(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 236
    .local v2, "unclaimed":Ljava/util/List;
    iget-object v3, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v5, 0x0

    .line 237
    .local v5, "$i$a$-synchronized-BuuFuryTrackingView$poll$1":I
    :try_start_1
    iput-wide v10, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedItemDescriptor:J

    .line 238
    iput-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItems:Ljava/util/List;

    .line 239
    iput-object v2, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 240
    nop

    .end local v5    # "$i$a$-synchronized-BuuFuryTrackingView$poll$1":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 236
    :try_start_2
    monitor-exit v3

    .line 245
    .end local v1    # "definitions":Ljava/util/List;
    .end local v2    # "unclaimed":Ljava/util/List;
    :cond_18
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->oamReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;

    .line 246
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v2

    .line 247
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v3

    .line 245
    invoke-virtual {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader;->read(II)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;

    move-result-object v1

    .line 249
    .local v1, "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    if-eqz v1, :cond_1e

    .line 250
    iget-object v2, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v3, 0x0

    .line 251
    .local v3, "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    :try_start_3
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;->getCameraX()I

    move-result v5

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v6

    sub-int/2addr v5, v6

    iput v5, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraX:I

    .line 252
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;->getCameraY()I

    move-result v5

    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v6

    sub-int/2addr v5, v6

    iput v5, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraY:I

    .line 256
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;->getSprites()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 709
    .local v6, "$i$f$filterNot":I
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    check-cast v16, Ljava/util/Collection;

    move-object/from16 v17, v16

    .local v17, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v5

    .local v16, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/16 v26, 0x0

    .line 710
    .local v26, "$i$f$filterNotTo":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v27

    :goto_d
    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->hasNext()Z

    move-result v30

    if-eqz v30, :cond_1d

    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v30

    move-object/from16 v31, v30

    move-object/from16 v0, v31

    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v31, v0

    check-cast v31, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move-object/from16 v32, v31

    .local v32, "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/16 v31, 0x0

    .line 257
    .local v31, "$i$a$-filterNot-BuuFuryTrackingView$poll$2$1":I
    move-object/from16 v33, v1

    .end local v1    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .local v33, "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    :try_start_4
    iget-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v34, 0x0

    .line 711
    .local v34, "$i$f$any":I
    move/from16 v35, v3

    .end local v3    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    .local v35, "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    instance-of v3, v1, Ljava/util/Collection;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v3, :cond_19

    :try_start_5
    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v3, :cond_19

    move-object/from16 v1, v32

    const/4 v3, 0x0

    move-object/from16 v32, v4

    const/16 v4, 0x10

    goto :goto_f

    .line 250
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNot":I
    .end local v16    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "destination$iv$iv":Ljava/util/Collection;
    .end local v26    # "$i$f$filterNotTo":I
    .end local v31    # "$i$a$-filterNot-BuuFuryTrackingView$poll$2$1":I
    .end local v32    # "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v34    # "$i$f$any":I
    .end local v35    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    :catchall_0
    move-exception v0

    move-object/from16 v32, v4

    goto/16 :goto_11

    .line 712
    .restart local v0    # "element$iv$iv":Ljava/lang/Object;
    .restart local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$filterNot":I
    .restart local v16    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .restart local v17    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v26    # "$i$f$filterNotTo":I
    .restart local v31    # "$i$a$-filterNot-BuuFuryTrackingView$poll$2$1":I
    .restart local v32    # "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .restart local v34    # "$i$f$any":I
    .restart local v35    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    :cond_19
    :try_start_6
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v36

    if-eqz v36, :cond_1b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v36

    .local v36, "element$iv":Ljava/lang/Object;
    move-object/from16 v37, v36

    check-cast v37, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object/from16 v38, v37

    .local v38, "actor":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/16 v37, 0x0

    .line 257
    .local v37, "$i$a$-any-BuuFuryTrackingView$poll$2$1$1":I
    move-object/from16 v39, v1

    move-object/from16 v30, v3

    move-object/from16 v1, v32

    move-object/from16 v3, v38

    move-object/from16 v32, v4

    const/16 v4, 0x10

    .end local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v38    # "actor":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .local v1, "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .local v3, "actor":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .local v32, "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .local v39, "$this$any$iv":Ljava/lang/Iterable;
    :try_start_7
    invoke-direct {v14, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->spritesOverlap(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;I)Z

    move-result v38

    .line 712
    .end local v3    # "actor":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v37    # "$i$a$-any-BuuFuryTrackingView$poll$2$1$1":I
    if-eqz v38, :cond_1a

    const/4 v3, 0x1

    goto :goto_f

    :cond_1a
    move-object/from16 v3, v30

    move-object/from16 v4, v32

    move-object/from16 v32, v1

    move-object/from16 v1, v39

    goto :goto_e

    .line 713
    .end local v36    # "element$iv":Ljava/lang/Object;
    .end local v39    # "$this$any$iv":Ljava/lang/Iterable;
    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    .restart local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .local v32, "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    :cond_1b
    move-object/from16 v39, v1

    move-object/from16 v1, v32

    move-object/from16 v32, v4

    const/16 v4, 0x10

    .end local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .local v1, "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .local v32, "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v39    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 257
    .end local v34    # "$i$f$any":I
    .end local v39    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_f
    nop

    .line 710
    .end local v1    # "oam":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v31    # "$i$a$-filterNot-BuuFuryTrackingView$poll$2$1":I
    if-nez v3, :cond_1c

    move-object/from16 v1, v17

    .end local v17    # "destination$iv$iv":Ljava/util/Collection;
    .local v1, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v17, v1

    goto :goto_10

    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v17    # "destination$iv$iv":Ljava/util/Collection;
    :cond_1c
    move-object/from16 v1, v17

    .end local v17    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v1    # "destination$iv$iv":Ljava/util/Collection;
    :goto_10
    move v0, v4

    move-object/from16 v4, v32

    move-object/from16 v1, v33

    move/from16 v3, v35

    goto/16 :goto_d

    .line 250
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNot":I
    .end local v16    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$filterNotTo":I
    .end local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v35    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    .restart local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    :catchall_1
    move-exception v0

    move-object/from16 v32, v4

    .end local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    goto :goto_11

    .line 714
    .end local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .local v1, "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .local v3, "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    .restart local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$filterNot":I
    .restart local v16    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .restart local v17    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v26    # "$i$f$filterNotTo":I
    :cond_1d
    move-object/from16 v33, v1

    move/from16 v35, v3

    move-object/from16 v32, v4

    move-object/from16 v1, v17

    .end local v1    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .end local v3    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    .end local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v16    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "destination$iv$iv":Ljava/util/Collection;
    .end local v26    # "$i$f$filterNotTo":I
    .restart local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .restart local v35    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 709
    nop

    .line 256
    .end local v5    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNot":I
    iput-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveOamSprites:Ljava/util/List;

    .line 259
    nop

    .end local v35    # "$i$a$-synchronized-BuuFuryTrackingView$poll$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 250
    :try_start_8
    monitor-exit v2

    .line 260
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    goto :goto_12

    .line 250
    :catchall_2
    move-exception v0

    goto :goto_11

    .end local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .restart local v1    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .restart local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    :catchall_3
    move-exception v0

    move-object/from16 v33, v1

    move-object/from16 v32, v4

    .end local v1    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .end local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    :goto_11
    monitor-exit v2

    throw v0

    .line 249
    .end local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .restart local v1    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .restart local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    :cond_1e
    move-object/from16 v33, v1

    move-object/from16 v32, v4

    .line 262
    .end local v1    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    .end local v4    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    :goto_12
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkRefreshPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 263
    iget-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda1;

    move v4, v8

    .end local v8    # "localY":I
    .local v4, "localY":I
    move-object v8, v1

    move v5, v9

    .end local v9    # "localX":I
    .local v5, "localX":I
    move-object/from16 v9, p0

    move-wide/from16 v16, v10

    .end local v10    # "activeDescriptor":J
    .local v16, "activeDescriptor":J
    move/from16 v10, v24

    move-object/from16 v6, v29

    .end local v29    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .local v6, "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    move/from16 v11, v25

    move/from16 v26, v12

    .end local v12    # "areaCode":I
    .local v26, "areaCode":I
    move-object/from16 v12, v18

    move-object/from16 v27, v13

    .end local v13    # "activeDescriptorBytes":[B
    .local v27, "activeDescriptorBytes":[B
    move-object v13, v6

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;IILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_13

    .line 262
    .end local v4    # "localY":I
    .end local v5    # "localX":I
    .end local v6    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .end local v16    # "activeDescriptor":J
    .end local v26    # "areaCode":I
    .end local v27    # "activeDescriptorBytes":[B
    .restart local v8    # "localY":I
    .restart local v9    # "localX":I
    .restart local v10    # "activeDescriptor":J
    .restart local v12    # "areaCode":I
    .restart local v13    # "activeDescriptorBytes":[B
    .restart local v29    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    :cond_1f
    move v4, v8

    move v5, v9

    move-wide/from16 v16, v10

    move/from16 v26, v12

    move-object/from16 v27, v13

    move-object/from16 v6, v29

    .line 290
    .end local v8    # "localY":I
    .end local v9    # "localX":I
    .end local v10    # "activeDescriptor":J
    .end local v12    # "areaCode":I
    .end local v13    # "activeDescriptorBytes":[B
    .end local v29    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .restart local v4    # "localY":I
    .restart local v5    # "localX":I
    .restart local v6    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .restart local v16    # "activeDescriptor":J
    .restart local v26    # "areaCode":I
    .restart local v27    # "activeDescriptorBytes":[B
    :goto_13
    const-string v0, "Live"

    iput-object v0, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 291
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .end local v4    # "localY":I
    .end local v5    # "localX":I
    .end local v6    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .end local v7    # "nextDisplayControl":I
    .end local v15    # "area":[B
    .end local v16    # "activeDescriptor":J
    .end local v18    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local v19    # "player":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    .end local v20    # "playerInsideScene":Z
    .end local v21    # "camera":[B
    .end local v22    # "cameraX":I
    .end local v23    # "cameraY":I
    .end local v24    # "worldX":I
    .end local v25    # "worldY":I
    .end local v26    # "areaCode":I
    .end local v27    # "activeDescriptorBytes":[B
    .end local v28    # "areaName":Ljava/lang/String;
    .end local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v33    # "oamFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveOamReader$Frame;
    goto :goto_15

    .line 236
    .local v1, "definitions":Ljava/util/List;
    .restart local v2    # "unclaimed":Ljava/util/List;
    .local v4, "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v7    # "nextDisplayControl":I
    .restart local v8    # "localY":I
    .restart local v9    # "localX":I
    .restart local v10    # "activeDescriptor":J
    .restart local v12    # "areaCode":I
    .restart local v13    # "activeDescriptorBytes":[B
    .restart local v15    # "area":[B
    .restart local v18    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .restart local v19    # "player":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    .restart local v20    # "playerInsideScene":Z
    .restart local v21    # "camera":[B
    .restart local v22    # "cameraX":I
    .restart local v23    # "cameraY":I
    .restart local v24    # "worldX":I
    .restart local v25    # "worldY":I
    .restart local v28    # "areaName":Ljava/lang/String;
    .restart local v29    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    :catchall_4
    move-exception v0

    move-object/from16 v32, v4

    move v4, v8

    move v5, v9

    move-wide/from16 v16, v10

    move/from16 v26, v12

    move-object/from16 v27, v13

    move-object/from16 v6, v29

    .end local v8    # "localY":I
    .end local v9    # "localX":I
    .end local v10    # "activeDescriptor":J
    .end local v12    # "areaCode":I
    .end local v13    # "activeDescriptorBytes":[B
    .end local v29    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .local v4, "localY":I
    .restart local v5    # "localX":I
    .restart local v6    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .restart local v16    # "activeDescriptor":J
    .restart local v26    # "areaCode":I
    .restart local v27    # "activeDescriptorBytes":[B
    .restart local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    monitor-exit v3

    throw v0

    .line 163
    .end local v1    # "definitions":Ljava/util/List;
    .end local v2    # "unclaimed":Ljava/util/List;
    .end local v4    # "localY":I
    .end local v5    # "localX":I
    .end local v6    # "nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .end local v7    # "nextDisplayControl":I
    .end local v15    # "area":[B
    .end local v16    # "activeDescriptor":J
    .end local v18    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local v19    # "player":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    .end local v20    # "playerInsideScene":Z
    .end local v21    # "camera":[B
    .end local v22    # "cameraX":I
    .end local v23    # "cameraY":I
    .end local v24    # "worldX":I
    .end local v25    # "worldY":I
    .end local v26    # "areaCode":I
    .end local v27    # "activeDescriptorBytes":[B
    .end local v28    # "areaName":Ljava/lang/String;
    .end local v32    # "nextState":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .local v0, "headerMatches":Ljava/lang/Boolean;
    :cond_20
    :goto_14
    const/4 v1, 0x0

    iput-boolean v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->detected:Z

    .line 164
    const-string v1, "Start Dragon Ball Z: Buu\'s Fury (USA) in RetroArch"

    iput-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 165
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 166
    return-void

    .line 292
    .end local v0    # "headerMatches":Ljava/lang/Boolean;
    :catch_0
    move-exception v0

    .line 293
    .local v0, "<unused var>":Ljava/lang/Exception;
    const-string v1, "Reconnecting to RetroArch"

    iput-object v1, v14, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    .line 294
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .line 296
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_15
    return-void
.end method

.method private static final poll$lambda$14(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;IILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;)V
    .locals 8
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
    .param p1, "$worldX"    # I
    .param p2, "$worldY"    # I
    .param p3, "$asset"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .param p4, "$nextScene"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    .line 264
    nop

    .line 265
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkSpriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .line 266
    nop

    .line 267
    nop

    .line 268
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v4

    .line 269
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v5

    .line 270
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWidth()I

    move-result v6

    .line 271
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getHeight()I

    move-result v7

    .line 265
    move v2, p1

    move v3, p2

    invoke-virtual/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->read(IIIIII)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;

    move-result-object v1

    .line 276
    .local v1, "spriteFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkSpriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    .line 277
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;->getSprites()Ljava/util/List;

    move-result-object v3

    .line 278
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v4

    .line 279
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v5

    .line 276
    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->refreshPositions(Ljava/util/List;II)Ljava/util/List;

    move-result-object v2

    .line 281
    .local v2, "positionedArtwork":Ljava/util/List;
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x0

    .line 282
    .local v4, "$i$a$-synchronized-BuuFuryTrackingView$poll$3$1":I
    :try_start_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    invoke-static {v5, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    .line 283
    :cond_0
    nop

    .end local v4    # "$i$a$-synchronized-BuuFuryTrackingView$poll$3$1":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 281
    :try_start_2
    monitor-exit v3

    .line 284
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 286
    .end local v1    # "spriteFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;
    .end local v2    # "positionedArtwork":Ljava/util/List;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkRefreshPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 287
    nop

    .line 288
    return-void

    .line 281
    .restart local v1    # "spriteFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;
    .restart local v2    # "positionedArtwork":Ljava/util/List;
    :catchall_0
    move-exception v4

    :try_start_3
    monitor-exit v3

    .end local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
    .end local p1    # "$worldX":I
    .end local p2    # "$worldY":I
    .end local p3    # "$asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local p4    # "$nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 286
    .end local v1    # "spriteFrame":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFurySpriteFrame;
    .end local v2    # "positionedArtwork":Ljava/util/List;
    .restart local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;
    .restart local p1    # "$worldX":I
    .restart local p2    # "$worldY":I
    .restart local p3    # "$asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .restart local p4    # "$nextScene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    :catchall_1
    move-exception v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkRefreshPending:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method

.method private final pollActorPositions()V
    .locals 36

    .line 304
    move-object/from16 v1, p0

    .line 305
    :try_start_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    .line 306
    .local v0, "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$snapshot$1":I
    :try_start_1
    new-instance v3, Lkotlin/Triple;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->selectedAsset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    invoke-direct {v3, v4, v5, v6}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 305
    .end local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$snapshot$1":I
    :try_start_2
    monitor-exit v2

    move-object v2, v3

    .line 308
    .local v2, "snapshot":Lkotlin/Triple;
    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    if-nez v0, :cond_0

    return-void

    :cond_0
    move-object v3, v0

    .line 309
    .local v3, "scene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    invoke-virtual {v2}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    if-nez v0, :cond_1

    return-void

    :cond_1
    move-object v4, v0

    .line 310
    .local v4, "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    invoke-virtual {v2}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    move-object v5, v0

    .line 311
    .local v5, "sprites":Ljava/util/List;
    move-object v0, v5

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 715
    .local v6, "$i$f$filter":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v0

    .local v8, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 716
    .local v9, "$i$f$filterTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_2
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v11

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/4 v14, 0x0

    .line 311
    .local v14, "$i$a$-filter-BuuFuryTrackingView$pollActorPositions$actors$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getActorPointer()Ljava/lang/Long;

    move-result-object v15

    if-eqz v15, :cond_3

    const/4 v12, 0x1

    goto :goto_1

    :cond_3
    const/4 v12, 0x0

    .line 716
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v14    # "$i$a$-filter-BuuFuryTrackingView$pollActorPositions$actors$1":I
    :goto_1
    if-eqz v12, :cond_2

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 717
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterTo":I
    check-cast v7, Ljava/util/List;

    .line 715
    nop

    .line 311
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filter":I
    move-object v6, v7

    .line 312
    .local v6, "actors":Ljava/util/List;
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 313
    :cond_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v0

    move-object v7, v0

    .local v7, "$this$pollActorPositions_u24lambda_u2418":Ljava/util/List;
    const/4 v8, 0x0

    .line 314
    .local v8, "$i$a$-buildList-BuuFuryTrackingView$pollActorPositions$requests$1":I
    const-wide/32 v9, 0x30019cc

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const/16 v13, 0x8

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v11, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    move-object v11, v6

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 718
    .local v14, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const-wide/16 v17, 0x1a0

    if-eqz v16, :cond_6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .local v16, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v16

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/16 v20, 0x0

    .line 315
    .local v20, "$i$a$-forEach-BuuFuryTrackingView$pollActorPositions$requests$1$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getActorPointer()Ljava/lang/Long;

    move-result-object v21

    invoke-static/range {v21 .. v21}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual/range {v21 .. v21}, Ljava/lang/Long;->longValue()J

    move-result-wide v21

    add-long v21, v21, v17

    invoke-static/range {v21 .. v22}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v12, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 718
    nop

    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v20    # "$i$a$-forEach-BuuFuryTrackingView$pollActorPositions$requests$1$1":I
    const-wide/32 v9, 0x30019cc

    .end local v16    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 719
    :cond_6
    nop

    .line 316
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$forEach":I
    nop

    .line 313
    .end local v7    # "$this$pollActorPositions_u24lambda_u2418":Ljava/util/List;
    .end local v8    # "$i$a$-buildList-BuuFuryTrackingView$pollActorPositions$requests$1":I
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 316
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 313
    move-object v7, v0

    .line 317
    .local v7, "requests":Ljava/util/List;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->trackingClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v8, 0x32

    invoke-virtual {v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v0

    move-object v8, v0

    .line 318
    .local v8, "memory":Ljava/util/Map;
    const-wide/32 v9, 0x30019cc

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_7

    return-void

    :cond_7
    move-object v9, v0

    .line 319
    .local v9, "camera":[B
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v0, 0x0

    .line 320
    .local v0, "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    :try_start_3
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->loadedScene:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;

    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v11, :cond_8

    .end local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    :try_start_4
    monitor-exit v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    .line 325
    .restart local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    :cond_8
    :try_start_5
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 720
    .local v12, "$i$f$map":I
    new-instance v14, Ljava/util/ArrayList;

    const/16 v15, 0xa

    invoke-static {v11, v15}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v14, Ljava/util/Collection;

    .local v14, "destination$iv$iv":Ljava/util/Collection;
    move-object v15, v11

    .local v15, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 721
    .local v16, "$i$f$mapTo":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_3
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_b

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .line 722
    .local v20, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v23, v20

    check-cast v23, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v23, "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/16 v22, 0x0

    .line 326
    .local v22, "$i$a$-map-BuuFuryTrackingView$pollActorPositions$1$1":I
    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getActorPointer()Ljava/lang/Long;

    move-result-object v24

    if-eqz v24, :cond_a

    invoke-virtual/range {v24 .. v24}, Ljava/lang/Long;->longValue()J

    move-result-wide v24

    move-wide/from16 v33, v24

    .line 327
    .local v33, "pointer":J
    add-long v24, v33, v17

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [B

    if-nez v13, :cond_9

    move/from16 v35, v0

    const/16 v21, 0x8

    goto :goto_4

    .line 328
    .local v13, "coordinates":[B
    :cond_9
    nop

    .line 329
    move/from16 v35, v0

    const/4 v0, 0x0

    .end local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    .local v35, "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    invoke-direct {v1, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v24

    const/16 v0, 0x8

    shr-int/lit8 v24, v24, 0x8

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v0

    sub-int v24, v24, v0

    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getAnchorOffsetX()I

    move-result v0

    add-int v24, v24, v0

    .line 330
    const/4 v0, 0x4

    invoke-direct {v1, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v0

    const/16 v21, 0x8

    shr-int/lit8 v0, v0, 0x8

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v25

    sub-int v0, v0, v25

    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getAnchorOffsetY()I

    move-result v25

    add-int v25, v0, v25

    .line 328
    const/16 v31, 0x7c

    const/16 v32, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-static/range {v23 .. v32}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;IILandroid/graphics/Bitmap;ZLjava/lang/Long;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    move-result-object v0

    .line 331
    goto :goto_5

    .line 326
    .end local v13    # "coordinates":[B
    .end local v33    # "pointer":J
    .end local v35    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    .restart local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    :cond_a
    move/from16 v35, v0

    const/16 v21, 0x8

    .line 722
    .end local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    .end local v22    # "$i$a$-map-BuuFuryTrackingView$pollActorPositions$1$1":I
    .end local v23    # "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .restart local v35    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    :goto_4
    move-object/from16 v0, v23

    :goto_5
    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v13, v21

    move/from16 v0, v35

    goto :goto_3

    .line 723
    .end local v20    # "item$iv$iv":Ljava/lang/Object;
    .end local v35    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    .restart local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    :cond_b
    move/from16 v35, v0

    .end local v0    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    .restart local v35    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    move-object v0, v14

    check-cast v0, Ljava/util/List;

    .line 720
    nop

    .line 325
    .end local v11    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$map":I
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    .line 333
    const/4 v0, 0x0

    invoke-direct {v1, v9, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginX()I

    move-result v11

    sub-int/2addr v0, v11

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraX:I

    .line 334
    const/4 v0, 0x4

    invoke-direct {v1, v9, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v0

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;->getWorldOriginY()I

    move-result v11

    sub-int/2addr v0, v11

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraY:I

    .line 335
    nop

    .end local v35    # "$i$a$-synchronized-BuuFuryTrackingView$pollActorPositions$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 319
    :try_start_6
    monitor-exit v10

    .line 336
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidate()V

    .end local v2    # "snapshot":Lkotlin/Triple;
    .end local v3    # "scene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .end local v4    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local v5    # "sprites":Ljava/util/List;
    .end local v6    # "actors":Ljava/util/List;
    .end local v7    # "requests":Ljava/util/List;
    .end local v8    # "memory":Ljava/util/Map;
    .end local v9    # "camera":[B
    goto :goto_6

    .line 319
    .restart local v2    # "snapshot":Lkotlin/Triple;
    .restart local v3    # "scene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .restart local v4    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .restart local v5    # "sprites":Ljava/util/List;
    .restart local v6    # "actors":Ljava/util/List;
    .restart local v7    # "requests":Ljava/util/List;
    .restart local v8    # "memory":Ljava/util/Map;
    .restart local v9    # "camera":[B
    :catchall_0
    move-exception v0

    monitor-exit v10

    throw v0

    .line 305
    .end local v2    # "snapshot":Lkotlin/Triple;
    .end local v3    # "scene":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$SceneKey;
    .end local v4    # "asset":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;
    .end local v5    # "sprites":Ljava/util/List;
    .end local v6    # "actors":Ljava/util/List;
    .end local v7    # "requests":Ljava/util/List;
    .end local v8    # "memory":Ljava/util/Map;
    .end local v9    # "camera":[B
    :catchall_1
    move-exception v0

    monitor-exit v2

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 337
    :catch_0
    move-exception v0

    .line 340
    :goto_6
    return-void
.end method

.method private final readPlayerPosition()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;
    .locals 17

    .line 350
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->PLAYER_POINTERS:[J

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_6

    aget-wide v5, v1, v4

    .line 351
    .local v5, "pointerAddress":J
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v8, 0x4

    invoke-virtual {v7, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    if-nez v7, :cond_0

    goto :goto_4

    .line 352
    .local v7, "pointerBytes":[B
    :cond_0
    invoke-direct {v0, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->u32([BI)J

    move-result-wide v9

    .line 353
    .local v9, "pointer":J
    const-wide/32 v11, 0x2000000

    cmp-long v11, v11, v9

    const/4 v12, 0x1

    if-gtz v11, :cond_1

    const-wide/32 v13, 0x203fe58

    cmp-long v11, v9, v13

    if-gez v11, :cond_1

    move v11, v12

    goto :goto_1

    :cond_1
    move v11, v3

    :goto_1
    if-eqz v11, :cond_5

    .line 354
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->spriteReader:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;

    invoke-virtual {v11, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSpriteReader;->hasActivePlayerActor(J)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 355
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v13, 0x1a0

    add-long/2addr v13, v9

    const/16 v15, 0x8

    invoke-virtual {v11, v13, v14, v15}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v11

    if-nez v11, :cond_2

    goto :goto_4

    .line 356
    .local v11, "coordinates":[B
    :cond_2
    invoke-direct {v0, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v13

    shr-int/2addr v13, v15

    .line 357
    .local v13, "x":I
    invoke-direct {v0, v11, v8}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->s32([BI)I

    move-result v8

    shr-int/2addr v8, v15

    .line 358
    .local v8, "y":I
    const/16 v14, 0x1001

    const/16 v15, -0x1000

    if-gt v15, v13, :cond_3

    if-ge v13, v14, :cond_3

    move/from16 v16, v12

    goto :goto_2

    :cond_3
    move/from16 v16, v3

    :goto_2
    if-eqz v16, :cond_5

    if-gt v15, v8, :cond_4

    if-ge v8, v14, :cond_4

    goto :goto_3

    :cond_4
    move v12, v3

    :goto_3
    if-eqz v12, :cond_5

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;

    invoke-direct {v1, v9, v10, v13, v8}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$PlayerPosition;-><init>(JII)V

    return-object v1

    .line 350
    .end local v5    # "pointerAddress":J
    .end local v7    # "pointerBytes":[B
    .end local v8    # "y":I
    .end local v9    # "pointer":J
    .end local v11    # "coordinates":[B
    .end local v13    # "x":I
    :cond_5
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 360
    :cond_6
    const/4 v1, 0x0

    return-object v1
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 618
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->u32([BI)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private final spritesOverlap(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;I)Z
    .locals 3
    .param p1, "actor"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .param p2, "oam"    # Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .param p3, "margin"    # I

    .line 517
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v1, p3

    if-ge v0, v1, :cond_0

    .line 518
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v1

    sub-int/2addr v1, p3

    if-le v0, v1, :cond_0

    .line 519
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v1, p3

    if-ge v0, v1, :cond_0

    .line 520
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v1

    sub-int/2addr v1, p3

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 609
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 610
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 609
    or-int/2addr v0, v1

    .line 610
    return v0
.end method

.method private final u24([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 604
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 605
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 604
    or-int/2addr v0, v1

    .line 606
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 604
    or-int/2addr v0, v1

    .line 606
    return v0
.end method

.method private final u32([BI)J
    .locals 7
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 613
    aget-byte v0, p1, p2

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 614
    add-int/lit8 v4, p2, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 613
    or-long/2addr v0, v4

    .line 615
    add-int/lit8 v4, p2, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 613
    or-long/2addr v0, v4

    .line 616
    add-int/lit8 v4, p2, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 613
    or-long/2addr v0, v2

    .line 616
    nop

    .line 613
    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    .line 616
    return-wide v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 155
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 21

    .line 584
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    if-eqz v1, :cond_3

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    const/4 v2, 0x0

    .line 585
    .local v2, "$i$a$-let-BuuFuryTrackingView$hudTelemetry$1":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->unclaimedMapItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 586
    .local v3, "itemCount":I
    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    .line 587
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v4, :cond_0

    const-string v4, "No map"

    goto :goto_0

    :cond_0
    const-string v4, "Live"

    :goto_0
    move-object v5, v4

    .line 588
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->getAreaName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->getPlayerX()I

    move-result v6

    div-int/lit8 v6, v6, 0x10

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;->getPlayerY()I

    move-result v7

    div-int/lit8 v7, v7, 0x10

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "  X "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "  Y "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 589
    if-nez v3, :cond_1

    const-string v4, ""

    :goto_1
    move-object v7, v4

    goto :goto_3

    :cond_1
    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    const-string v4, "Chest"

    goto :goto_2

    :cond_2
    const-string v4, "Chests"

    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " Unclaimed"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 586
    :goto_3
    const/16 v10, 0x18

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v12

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 590
    nop

    .line 584
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v2    # "$i$a$-let-BuuFuryTrackingView$hudTelemetry$1":I
    .end local v3    # "itemCount":I
    goto :goto_4

    .line 591
    :cond_3
    new-instance v12, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    const/16 v19, 0x1e

    const/16 v20, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v13, v12

    invoke-direct/range {v13 .. v20}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_4
    return-object v12
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 578
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    .line 579
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    .line 580
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    .line 581
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->invalidate()V

    .line 582
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 594
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 595
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->trackingWorker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 596
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 597
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 598
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->trackingClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 599
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->artworkClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 600
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 601
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 28
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    const-string v0, "canvas"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 415
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 416
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 417
    .local v0, "$i$a$-synchronized-BuuFuryTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;

    .line 418
    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    iget-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->bg2EnabledBitmap:Landroid/graphics/Bitmap;

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->displayControl:I

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraX:I

    iget v4, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->cameraY:I

    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->selectedAsset:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    .line 419
    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->mapItems:Ljava/util/List;

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->unclaimedMapItems:Ljava/util/List;

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveSprites:Ljava/util/List;

    iget-object v11, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->liveOamSprites:Ljava/util/List;

    .line 417
    move-object/from16 v22, v11

    move-object v11, v2

    move/from16 v16, v3

    move/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    invoke-direct/range {v11 .. v22}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IIILcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 420
    nop

    .line 416
    .end local v0    # "$i$a$-synchronized-BuuFuryTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v2

    .line 422
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getState()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;

    move-result-object v11

    .line 423
    .local v11, "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;

    move-result-object v12

    .line 424
    .local v12, "baseBitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getDisplayControl()I

    move-result v1

    and-int/lit16 v1, v1, 0x400

    if-eqz v1, :cond_0

    .line 425
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getBg2Map()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 427
    :cond_0
    nop

    .line 424
    :goto_0
    move-object v1, v12

    :cond_1
    move-object v13, v1

    .line 429
    .local v13, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v11, :cond_4

    if-eqz v13, :cond_4

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_2

    move-object/from16 v23, v0

    move-object/from16 v19, v11

    goto/16 :goto_2

    .line 434
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 435
    .local v14, "fitScale":F
    iget v1, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->zoom:F

    mul-float v15, v14, v1

    .line 436
    .local v15, "scale":F
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v16, v1, v15

    .line 437
    .local v16, "drawnWidth":F
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v17, v1, v15

    .line 438
    .local v17, "drawnHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v1, v16

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget v3, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panX:F

    add-float v8, v1, v3

    .line 439
    .local v8, "left":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v1, v17

    div-float/2addr v1, v2

    iget v2, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->panY:F

    add-float v7, v1, v2

    .line 440
    .local v7, "top":F
    new-instance v1, Landroid/graphics/RectF;

    add-float v2, v8, v16

    add-float v3, v7, v17

    invoke-direct {v1, v8, v7, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v6, v1

    .line 441
    .local v6, "destination":Landroid/graphics/RectF;
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v10, v13, v5, v6, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 443
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 444
    invoke-virtual {v10, v6}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 445
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getAsset()Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;

    move-result-object v3

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getMapItems()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v19, v11

    move-object v11, v5

    .end local v11    # "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .local v19, "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    move-object/from16 v5, v18

    move-object/from16 v18, v6

    .end local v6    # "destination":Landroid/graphics/RectF;
    .local v18, "destination":Landroid/graphics/RectF;
    move v6, v8

    move/from16 v20, v7

    .end local v7    # "top":F
    .local v20, "top":F
    move/from16 v21, v8

    .end local v8    # "left":F
    .local v21, "left":F
    move v8, v15

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->drawMapItems(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$MapAsset;Ljava/util/List;Ljava/util/List;FFF)V

    .line 450
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;->getOamSprites()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    .line 451
    .local v1, "sprites":Ljava/util/List;
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 724
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;

    .local v6, "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    const/4 v7, 0x0

    .line 452
    .local v7, "$i$a$-forEach-BuuFuryTrackingView$onDraw$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapX()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v15

    add-float v8, v21, v8

    .line 453
    .local v8, "spriteLeft":F
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getMapY()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v15

    add-float v11, v20, v11

    .line 454
    .local v11, "spriteTop":F
    nop

    .line 455
    move-object/from16 v23, v0

    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .local v23, "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 456
    nop

    .line 457
    move-object/from16 v24, v1

    .end local v1    # "sprites":Ljava/util/List;
    .local v24, "sprites":Ljava/util/List;
    new-instance v1, Landroid/graphics/RectF;

    .line 458
    nop

    .line 459
    nop

    .line 460
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v25

    move-object/from16 v26, v2

    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v26, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v25 .. v25}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v15

    add-float/2addr v2, v8

    .line 461
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v25

    move/from16 v27, v3

    .end local v3    # "$i$f$forEach":I
    .local v27, "$i$f$forEach":I
    invoke-virtual/range {v25 .. v25}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v15

    add-float/2addr v3, v11

    .line 457
    invoke-direct {v1, v8, v11, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 463
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->paint:Landroid/graphics/Paint;

    .line 454
    const/4 v3, 0x0

    invoke-virtual {v10, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 465
    nop

    .line 724
    .end local v6    # "sprite":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryLiveSprite;
    .end local v7    # "$i$a$-forEach-BuuFuryTrackingView$onDraw$1":I
    .end local v8    # "spriteLeft":F
    .end local v11    # "spriteTop":F
    move-object v11, v3

    move-object/from16 v0, v23

    move-object/from16 v1, v24

    move-object/from16 v2, v26

    move/from16 v3, v27

    .end local v5    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 725
    .end local v23    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .end local v24    # "sprites":Ljava/util/List;
    .end local v26    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$forEach":I
    .restart local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .restart local v1    # "sprites":Ljava/util/List;
    .restart local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$forEach":I
    :cond_3
    move-object/from16 v23, v0

    .line 466
    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    .restart local v23    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 468
    const-wide/16 v0, 0x32

    invoke-virtual {v9, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->postInvalidateDelayed(J)V

    .line 469
    return-void

    .line 429
    .end local v1    # "sprites":Ljava/util/List;
    .end local v14    # "fitScale":F
    .end local v15    # "scale":F
    .end local v16    # "drawnWidth":F
    .end local v17    # "drawnHeight":F
    .end local v18    # "destination":Landroid/graphics/RectF;
    .end local v19    # "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v20    # "top":F
    .end local v21    # "left":F
    .end local v23    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .restart local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .local v11, "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    :cond_4
    move-object/from16 v23, v0

    move-object/from16 v19, v11

    .line 430
    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    .end local v11    # "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v19    # "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .restart local v23    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    :goto_2
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->message:Ljava/lang/String;

    invoke-direct {v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 431
    return-void

    .line 416
    .end local v12    # "baseBitmap":Landroid/graphics/Bitmap;
    .end local v13    # "bitmap":Landroid/graphics/Bitmap;
    .end local v19    # "current":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$LiveState;
    .end local v23    # "render":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView$RenderState;
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 562
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 563
    .local v0, "scaled":Z
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    .line 564
    .local v1, "gestured":Z
    if-nez v0, :cond_1

    if-nez v1, :cond_1

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x1

    :goto_1
    return v2
.end method

.method public setHudEmbedded(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 27
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->setHudEmbedded(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;Z)V

    return-void
.end method
