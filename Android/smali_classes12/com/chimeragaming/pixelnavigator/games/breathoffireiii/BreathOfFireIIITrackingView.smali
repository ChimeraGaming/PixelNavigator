.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;
.super Landroid/view/View;
.source "BreathOfFireIIITrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIIITrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIIITrackingView.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,701:1\n1#2:702\n1863#3,2:703\n1872#3,3:705\n1872#3,3:710\n1557#3:713\n1628#3,3:714\n1557#3:717\n1628#3,3:718\n1557#3:721\n1628#3,3:722\n1334#4,2:708\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIIITrackingView.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView\n*L\n334#1:703,2\n408#1:705,3\n490#1:710,3\n612#1:713\n612#1:714,3\n615#1:717\n615#1:718,3\n655#1:721\n655#1:722,3\n468#1:708,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00f2\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\"\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u0000 \u0080\u00012\u00020\u00012\u00020\u0002:\u0005}~\u007f\u0080\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0006\u0010D\u001a\u00020%J\u0008\u0010E\u001a\u00020FH\u0002J\u0010\u0010G\u001a\u00020F2\u0006\u0010H\u001a\u00020IH\u0014JL\u0010J\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010K\u001a\u00020L2\u0006\u0010M\u001a\u0002002\u0006\u0010N\u001a\u0002022\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d062\u0006\u0010P\u001a\u00020\u001d2\u000c\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020706H\u0002J.\u0010R\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010M\u001a\u0002002\u0006\u0010S\u001a\u00020T2\u000c\u0010U\u001a\u0008\u0012\u0004\u0012\u00020706H\u0002J(\u0010V\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010W\u001a\u00020)2\u0006\u0010X\u001a\u00020)2\u0006\u0010Y\u001a\u00020\'H\u0002J(\u0010Z\u001a\u00020)2\u0006\u0010[\u001a\u00020)2\u0006\u0010\\\u001a\u00020)2\u0006\u0010]\u001a\u00020)2\u0006\u0010^\u001a\u00020)H\u0002J.\u0010_\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010M\u001a\u0002002\u0006\u0010S\u001a\u00020T2\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d06H\u0002J6\u0010`\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010M\u001a\u0002002\u0006\u0010S\u001a\u00020T2\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d062\u0006\u0010P\u001a\u00020\u001dH\u0002J&\u0010a\u001a\u00020L2\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u001d062\u0006\u0010P\u001a\u00020\u001d2\u0006\u0010K\u001a\u00020LH\u0002J \u0010b\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010K\u001a\u00020L2\u0006\u0010c\u001a\u00020LH\u0002J.\u0010d\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010K\u001a\u00020L2\u0006\u0010c\u001a\u00020L2\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d06H\u0002J6\u0010e\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010K\u001a\u00020L2\u0006\u0010c\u001a\u00020L2\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d062\u0006\u0010P\u001a\u00020\u001dH\u0002J6\u0010f\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010W\u001a\u00020)2\u0006\u0010X\u001a\u00020)2\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d062\u0006\u0010P\u001a\u00020\u001dH\u0002J \u0010g\u001a\u0004\u0018\u00010\u001d2\u000c\u0010O\u001a\u0008\u0012\u0004\u0012\u00020\u001d062\u0006\u0010P\u001a\u00020\u001dH\u0002J \u0010h\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010i\u001a\u00020+2\u0006\u0010j\u001a\u00020%H\u0002J\u0018\u0010k\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010l\u001a\u00020\'H\u0002J\u0018\u0010m\u001a\u00020F2\u0006\u0010H\u001a\u00020I2\u0006\u0010n\u001a\u00020>H\u0002J \u0010o\u001a\u00020)2\u0006\u0010p\u001a\u00020)2\u0006\u0010K\u001a\u00020L2\u0006\u0010c\u001a\u00020LH\u0002J \u0010q\u001a\u00020)2\u0006\u0010p\u001a\u00020)2\u0006\u0010K\u001a\u00020L2\u0006\u0010c\u001a\u00020LH\u0002J\u001c\u0010r\u001a\u00020%*\u0002002\u0006\u0010s\u001a\u00020)2\u0006\u0010t\u001a\u00020)H\u0002J\u0010\u0010u\u001a\u00020%2\u0006\u0010v\u001a\u00020wH\u0016J\u0008\u0010x\u001a\u00020FH\u0016J\u0008\u0010y\u001a\u00020zH\u0016J\u0008\u0010{\u001a\u00020FH\u0014J\u0010\u0010|\u001a\u00020)2\u0006\u0010p\u001a\u00020)H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0015\u001a\n \u0017*\u0004\u0018\u00010\u00160\u0016X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010 \u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020%X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010&\u001a\u00020\'X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020)X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010*\u001a\u0004\u0018\u00010+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010,\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010.R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00101\u001a\u0004\u0018\u000102X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u000104X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00105\u001a\u0008\u0012\u0004\u0012\u00020706X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u00108\u001a\u0008\u0012\u0004\u0012\u00020706X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u00109\u001a\u0004\u0018\u00010-X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010.R\u000e\u0010:\u001a\u00020-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010=\u001a\u0004\u0018\u00010>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020-X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020AX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0081\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "memoryReader",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;",
        "battleReader",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;",
        "battleDexCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;",
        "mapCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;",
        "chestCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "kotlin.jvm.PlatformType",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "renderLock",
        "",
        "trail",
        "Lkotlin/collections/ArrayDeque;",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
        "paint",
        "Landroid/graphics/Paint;",
        "bitmapPaint",
        "linePath",
        "Landroid/graphics/Path;",
        "markerPath",
        "detected",
        "",
        "message",
        "",
        "zoom",
        "",
        "liveState",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;",
        "loadedAreaId",
        "",
        "Ljava/lang/Integer;",
        "loadedMapAsset",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
        "loadedMapBitmap",
        "Landroid/graphics/Bitmap;",
        "chestState",
        "",
        "areaChests",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
        "unclaimedChests",
        "failedDecodeAreaId",
        "failedDecodeCount",
        "pollNumber",
        "",
        "liveBattle",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;",
        "selectedEnemyIndex",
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
        "drawAuthoredMap",
        "content",
        "Landroid/graphics/RectF;",
        "asset",
        "bitmap",
        "points",
        "current",
        "unclaimed",
        "drawMapChests",
        "transform",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;",
        "chests",
        "drawTreasureMarker",
        "x",
        "y",
        "container",
        "followedOffset",
        "desired",
        "scaledSize",
        "contentStart",
        "contentEnd",
        "drawMapTrail",
        "drawMapPlayer",
        "viewportForTrace",
        "drawGrid",
        "viewport",
        "drawTrace",
        "drawTracePlayer",
        "drawPlayerMarker",
        "previousDistinctPoint",
        "drawLabels",
        "live",
        "hasMap",
        "drawCenteredMessage",
        "text",
        "drawBattleDex",
        "battle",
        "mapX",
        "value",
        "mapY",
        "contains",
        "worldX",
        "worldY",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "onCompanionSettingsChanged",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "onDetachedFromWindow",
        "dp",
        "TracePoint",
        "RenderState",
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
.field public static final BASE_VIEW_SPAN:F = 72.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CHEST_PULSE_PERIOD_MS:J = 0x4b0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$Companion;

.field public static final FIT_PADDING:F = 10.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final GRID_STEPS:[I

.field public static final MAP_COORDINATE_TOLERANCE:F = 2.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_MAP_DECODE_ATTEMPTS:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_TRAIL_POINTS:I = 0x2d0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_ZOOM:F = 8.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_FIT_SPAN:F = 72.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MIN_ZOOM:F = 1.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final POLL_INTERVAL_MS:J = 0x5aL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SIGNATURE_POLL_INTERVAL:J = 0x23L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TRAIL_DISCONTINUITY_SQUARED:F = 64.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private areaChests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

.field private final battleReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;

.field private final bitmapPaint:Landroid/graphics/Paint;

.field private final chestCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;

.field private chestState:[B

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private volatile detected:Z

.field private failedDecodeAreaId:Ljava/lang/Integer;

.field private failedDecodeCount:I

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private final linePath:Landroid/graphics/Path;

.field private liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

.field private liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

.field private loadedAreaId:Ljava/lang/Integer;

.field private loadedMapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

.field private loadedMapBitmap:Landroid/graphics/Bitmap;

.field private final mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

.field private final markerPath:Landroid/graphics/Path;

.field private final memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;

.field private volatile message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private pollNumber:J

.field private final renderLock:Ljava/lang/Object;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private selectedEnemyIndex:I

.field private final trail:Lkotlin/collections/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/collections/ArrayDeque<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;"
        }
    .end annotation
.end field

.field private unclaimedChests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field private volatile zoom:F


# direct methods
.method public static synthetic $r8$lambda$55h9uOpISNSJFKUQ6hFtJRW6qzk(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$nydew3HD9l8yRPc2B1LGhQZh8uU(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->poll$lambda$3(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$Companion;

    .line 698
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->GRID_STEPS:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x2
        0x4
        0x8
        0x10
        0x20
        0x40
        0x80
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 52
    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->ACHIEVEMENT_RAM:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    .line 51
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v0, v3, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 54
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;

    .line 55
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;

    .line 56
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    .line 57
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    .line 58
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

    .line 59
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->chestCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;

    .line 60
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    .line 62
    new-instance v0, Lkotlin/collections/ArrayDeque;

    invoke-direct {v0}, Lkotlin/collections/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    .line 63
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    .line 64
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 702
    move-object v1, v0

    .local v1, "$this$bitmapPaint_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 64
    .local v2, "$i$a$-apply-BreathOfFireIIITrackingView$bitmapPaint$1":I
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .end local v1    # "$this$bitmapPaint_u24lambda_u240":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-BreathOfFireIIITrackingView$bitmapPaint$1":I
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->bitmapPaint:Landroid/graphics/Paint;

    .line 65
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    .line 66
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    .line 68
    const-string v0, "Waiting for Breath of Fire III v1.1"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 69
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    .line 75
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->areaChests:Ljava/util/List;

    .line 76
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->unclaimedChests:Ljava/util/List;

    .line 83
    new-instance v0, Landroid/view/ScaleGestureDetector;

    .line 84
    nop

    .line 85
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)V

    check-cast v1, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    .line 83
    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 94
    new-instance v0, Landroid/view/GestureDetector;

    .line 95
    nop

    .line 96
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$gestureDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)V

    check-cast v1, Landroid/view/GestureDetector$OnGestureListener;

    .line 94
    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 107
    nop

    .line 108
    const/16 v0, 0xe

    const/16 v1, 0x16

    const/4 v2, 0x3

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->setBackgroundColor(I)V

    .line 109
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)V

    const-wide/16 v5, 0x5a

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 110
    nop

    .line 33
    return-void
.end method

.method public static final synthetic access$getGRID_STEPS$cp()[I
    .locals 1

    .line 33
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->GRID_STEPS:[I

    return-object v0
.end method

.method public static final synthetic access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    .line 33
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    return v0
.end method

.method public static final synthetic access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;
    .param p1, "<set-?>"    # F

    .line 33
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    return-void
.end method

.method private final contains(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;FF)Z
    .locals 6
    .param p1, "$this$contains"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .param p2, "worldX"    # F
    .param p3, "worldY"    # F

    .line 626
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getGridWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    add-float/2addr v2, v1

    cmpg-float v2, p2, v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gtz v2, :cond_0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    if-eqz v0, :cond_2

    .line 627
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v0

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getGridHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v2, v5

    add-float/2addr v2, v1

    cmpg-float v1, p3, v2

    if-gtz v1, :cond_1

    cmpg-float v0, v0, p3

    if-gtz v0, :cond_1

    move v0, v3

    goto :goto_1

    :cond_1
    move v0, v4

    :goto_1
    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    return v3
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 683
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawAuthoredMap(Landroid/graphics/Canvas;Landroid/graphics/RectF;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;Ljava/util/List;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "content"    # Landroid/graphics/RectF;
    .param p3, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .param p4, "bitmap"    # Landroid/graphics/Bitmap;
    .param p5, "points"    # Ljava/util/List;
    .param p6, "current"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .param p7, "unclaimed"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/RectF;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p6
    move-object/from16 v5, p7
    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->draw(Ljava/lang/Object;Landroid/graphics/Canvas;Landroid/graphics/RectF;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/List;)Z
    move-result v0
    if-eqz v0, :collision_style
    return-void
    :collision_style

    .line 285
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 286
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x16

    const/16 v2, 0x1d

    const/16 v3, 0xa

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v0

    invoke-direct {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v0, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 289
    invoke-virtual/range {p6 .. p6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v1

    mul-float v11, v0, v1

    .line 290
    .local v11, "currentMapX":F
    invoke-virtual/range {p6 .. p6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v1

    mul-float v12, v0, v1

    .line 291
    .local v12, "currentMapY":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v13

    .line 292
    .local v13, "baseScale":F
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    mul-float v14, v13, v0

    .line 293
    .local v14, "scale":F
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v15, v0, v14

    .line 294
    .local v15, "scaledWidth":F
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float v5, v0, v14

    .line 295
    .local v5, "scaledHeight":F
    nop

    .line 296
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    mul-float v1, v11, v14

    sub-float/2addr v0, v1

    .line 297
    nop

    .line 298
    iget v1, v8, Landroid/graphics/RectF;->left:F

    .line 299
    iget v2, v8, Landroid/graphics/RectF;->right:F

    .line 295
    invoke-direct {v6, v0, v15, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->followedOffset(FFFF)F

    move-result v4

    .line 301
    .local v4, "left":F
    nop

    .line 302
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    mul-float v1, v12, v14

    sub-float/2addr v0, v1

    .line 303
    nop

    .line 304
    iget v1, v8, Landroid/graphics/RectF;->top:F

    .line 305
    iget v2, v8, Landroid/graphics/RectF;->bottom:F

    .line 301
    invoke-direct {v6, v0, v5, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->followedOffset(FFFF)F

    move-result v3

    .line 307
    .local v3, "top":F
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;

    invoke-direct {v0, v4, v3, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;-><init>(FFF)V

    move-object v2, v0

    .line 308
    .local v2, "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;
    new-instance v0, Landroid/graphics/RectF;

    add-float v1, v4, v15

    add-float v10, v3, v5

    invoke-direct {v0, v4, v3, v1, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v10, v0

    .line 310
    .local v10, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 311
    invoke-virtual/range {p1 .. p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 312
    const/4 v0, 0x0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->bitmapPaint:Landroid/graphics/Paint;

    move/from16 v16, v11

    move-object/from16 v11, p4

    .end local v11    # "currentMapX":F
    .local v16, "currentMapX":F
    invoke-virtual {v7, v11, v0, v10, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 313
    move-object/from16 v1, p7

    invoke-direct {v6, v7, v9, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawMapChests(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;Ljava/util/List;)V

    invoke-static {v6, v7, v9, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;->collisionNavigation(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 314
    move-object/from16 v0, p5

    invoke-direct {v6, v7, v9, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawMapTrail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;Ljava/util/List;)V

    .line 315
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v17, v2

    .end local v2    # "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;
    .local v17, "transform":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;
    move-object/from16 v2, p3

    move/from16 v18, v3

    .end local v3    # "top":F
    .local v18, "top":F
    move-object/from16 v3, v17

    move/from16 v19, v4

    .end local v4    # "left":F
    .local v19, "left":F
    move-object/from16 v4, p5

    move/from16 v20, v5

    .end local v5    # "scaledHeight":F
    .local v20, "scaledHeight":F
    move-object/from16 v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawMapPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V

    .line 316
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 318
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 319
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 320
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x49

    const/16 v2, 0x52

    const/16 v3, 0x2d

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 321
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v0

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 322
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 323
    return-void
.end method

.method private final drawBattleDex(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;)V
    .locals 20
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "battle"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    move-object/from16 v0, p0
    move-object/from16 v1, p1
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3DexSupport;->prepare(Ljava/lang/Object;Landroid/graphics/Canvas;)V

    .line 592
    move-object/from16 v0, p0

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 593
    :cond_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->selectedEnemyIndex:I

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->selectedEnemyIndex:I

    .line 594
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->selectedEnemyIndex:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    .line 595
    .local v1, "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->enemy(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;

    move-result-object v2

    .line 596
    .local v2, "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;

    .line 597
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getName()Ljava/lang/String;

    move-result-object v5

    .line 598
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->enemySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 599
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getLevel()I

    move-result v4

    move v7, v4

    goto :goto_0

    :cond_1
    move v7, v3

    .line 600
    :goto_0
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getCurrentHp()I

    move-result v8

    .line 601
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getMaxHp()I

    move-result v9

    .line 602
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getPower()I

    move-result v10

    .line 603
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getDefense()I

    move-result v11

    .line 604
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getAgility()I

    move-result v12

    .line 605
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getIntelligence()I

    move-result v13

    .line 606
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getDrops()Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_3

    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    :cond_3
    move-object v14, v4

    .line 607
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getZenny()I

    move-result v4

    move v15, v4

    goto :goto_1

    :cond_4
    move v15, v3

    .line 608
    :goto_1
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getExperience()I

    move-result v3

    :cond_5
    move/from16 v16, v3

    .line 609
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getSteal()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;

    move-result-object v3

    goto :goto_2

    :cond_6
    const/4 v3, 0x0

    :goto_2
    move-object/from16 v17, v3

    .line 610
    if-eqz v2, :cond_7

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;->getLearnableSkills()Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_8

    :cond_7
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :cond_8
    move-object/from16 v18, v3

    .line 596
    move-object/from16 v4, v19

    invoke-direct/range {v4 .. v18}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;IIIIIIILjava/util/List;IILcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIDrop;Ljava/util/List;)V

    move-object/from16 v7, v19

    .line 612
    .local v7, "entry":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getParty()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 713
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 714
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 715
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;

    .local v12, "member":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;
    const/4 v13, 0x0

    .line 613
    .local v13, "$i$a$-map-BreathOfFireIIITrackingView$drawBattleDex$party$1":I
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattlePartyEntry;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;->getLevel()I

    move-result v6

    move-object/from16 v17, v1

    .end local v1    # "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .local v17, "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    move-object/from16 v18, v2

    .end local v2    # "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    .local v18, "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->partySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v14, v15, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattlePartyEntry;-><init>(Ljava/lang/String;ILandroid/graphics/Bitmap;)V

    .line 715
    .end local v12    # "member":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;
    .end local v13    # "$i$a$-map-BreathOfFireIIITrackingView$drawBattleDex$party$1":I
    invoke-interface {v5, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v17

    move-object/from16 v2, v18

    const/16 v6, 0xa

    goto :goto_3

    .line 716
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .end local v17    # "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .end local v18    # "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    .restart local v1    # "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .restart local v2    # "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    :cond_9
    move-object/from16 v17, v1

    move-object/from16 v18, v2

    .end local v1    # "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .end local v2    # "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v17    # "enemy":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .restart local v18    # "guide":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalogEntry;
    move-object v8, v5

    check-cast v8, Ljava/util/List;

    .line 713
    nop

    .line 612
    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    nop

    .line 615
    .local v8, "party":Ljava/util/List;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 717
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

    .line 718
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 719
    .local v9, "item$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    const/4 v11, 0x0

    .line 615
    .local v11, "$i$a$-map-BreathOfFireIIITrackingView$drawBattleDex$enemySprites$1":I
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexCatalog;->enemySprite(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 719
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;
    .end local v11    # "$i$a$-map-BreathOfFireIIITrackingView$drawBattleDex$enemySprites$1":I
    invoke-interface {v3, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 720
    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    :cond_a
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    move-object v9, v3

    check-cast v9, Ljava/util/List;

    .line 717
    nop

    .line 615
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    nop

    .line 616
    .local v9, "enemySprites":Ljava/util/List;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->selectedEnemyIndex:I

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v11

    move-object/from16 v5, p1

    invoke-virtual/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexEntry;Ljava/util/List;Ljava/util/List;II)V

    .line 617
    return-void
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "text"    # Ljava/lang/String;

    .line 583
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 584
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x333334

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 585
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 586
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 587
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 588
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 589
    return-void
.end method

.method private final drawGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "content"    # Landroid/graphics/RectF;
    .param p3, "viewport"    # Landroid/graphics/RectF;

    .line 463
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 464
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x16

    const/16 v2, 0x1f

    const/4 v3, 0x5

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 465
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 467
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    .line 468
    .local v0, "pixelsPerUnit":F
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->GRID_STEPS:[I

    .local v1, "$this$firstOrNull$iv":[I
    const/4 v2, 0x0

    .line 708
    .local v2, "$i$f$firstOrNull":I
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget v6, v1, v5

    .local v6, "element$iv":I
    move v7, v6

    .local v7, "it":I
    const/4 v8, 0x0

    .line 468
    .local v8, "$i$a$-firstOrNull-BreathOfFireIIITrackingView$drawGrid$step$1":I
    int-to-float v9, v7

    mul-float/2addr v9, v0

    const/high16 v10, 0x42280000    # 42.0f

    invoke-direct {p0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v10

    cmpl-float v9, v9, v10

    if-ltz v9, :cond_0

    const/4 v9, 0x1

    goto :goto_1

    :cond_0
    move v9, v4

    .line 708
    .end local v7    # "it":I
    .end local v8    # "$i$a$-firstOrNull-BreathOfFireIIITrackingView$drawGrid$step$1":I
    :goto_1
    if-eqz v9, :cond_1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_2

    .end local v6    # "element$iv":I
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 709
    :cond_2
    const/4 v3, 0x0

    .line 468
    .end local v1    # "$this$firstOrNull$iv":[I
    .end local v2    # "$i$f$firstOrNull":I
    :goto_2
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_3

    :cond_3
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->GRID_STEPS:[I

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->last([I)I

    move-result v1

    .line 469
    .local v1, "step":I
    :goto_3
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 471
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0x3b

    const/16 v4, 0x46

    const/16 v5, 0x19

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 472
    iget v2, p3, Landroid/graphics/RectF;->left:F

    int-to-float v3, v1

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-float v2, v2

    float-to-int v2, v2

    mul-int/2addr v2, v1

    .line 473
    .local v2, "x":I
    :goto_4
    iget v3, p3, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-float v3, v3

    float-to-int v3, v3

    if-gt v2, v3, :cond_4

    .line 474
    int-to-float v3, v2

    invoke-direct {p0, v3, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapX(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v3

    .line 475
    .local v3, "sx":F
    iget v6, p2, Landroid/graphics/RectF;->top:F

    iget v8, p2, Landroid/graphics/RectF;->bottom:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    move-object v4, p1

    move v5, v3

    move v7, v3

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 476
    add-int/2addr v2, v1

    .end local v3    # "sx":F
    goto :goto_4

    .line 478
    :cond_4
    iget v3, p3, Landroid/graphics/RectF;->top:F

    int-to-float v4, v1

    div-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-float v3, v3

    float-to-int v3, v3

    mul-int/2addr v3, v1

    .line 479
    .local v3, "y":I
    :goto_5
    iget v4, p3, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-float v4, v4

    float-to-int v4, v4

    if-gt v3, v4, :cond_5

    .line 480
    int-to-float v4, v3

    invoke-direct {p0, v4, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapY(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v4

    .line 481
    .local v4, "sy":F
    iget v6, p2, Landroid/graphics/RectF;->left:F

    iget v8, p2, Landroid/graphics/RectF;->right:F

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    move v7, v4

    move v9, v4

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 482
    add-int/2addr v3, v1

    .end local v4    # "sy":F
    goto :goto_5

    .line 484
    :cond_5
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 485
    return-void
.end method

.method private final drawLabels(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;Z)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "live"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    .param p3, "hasMap"    # Z

    .line 569
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 570
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 571
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 572
    if-eqz p3, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I
    move-result v0
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Guide;->label(I)Ljava/lang/String;
    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "LIVE POSITION TRACE"

    .line 573
    .local v0, "mode":Ljava/lang/String;
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/16 v3, 0x30

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AREA "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u2022  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 574
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 575
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 576
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v3, v5

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 577
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xb4

    const/16 v5, 0xc0

    const/16 v6, 0x91

    invoke-static {v6, v3, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 578
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v1, v2

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pinch to zoom \u2022 double-tap to fit"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 579
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 580
    return-void
.end method

.method private final drawMapChests(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;Ljava/util/List;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .param p3, "transform"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;
    .param p4, "chests"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;",
            ">;)V"
        }
    .end annotation

    .line 331
    invoke-static/range {p0 .. p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->drawCollision(Ljava/lang/Object;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/List;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "show_pickup_items"

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_0

    return-void

    .line 332
    :cond_0
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    .line 333
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x4b0

    rem-long/2addr v3, v5

    long-to-float v3, v3

    const/high16 v4, 0x44960000    # 1200.0f

    div-float/2addr v3, v4

    .line 334
    .local v3, "phase":F
    invoke-static/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;->withoutBags(Ljava/util/List;)Ljava/util/List;
    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 703
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/16 v8, 0xff

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v9, v7

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;

    .local v9, "chest":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;
    const/4 v10, 0x0

    .line 335
    .local v10, "$i$a$-forEach-BreathOfFireIIITrackingView$drawMapChests$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->getX()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v12

    sub-float/2addr v11, v12

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v12

    mul-float/2addr v11, v12

    invoke-virtual {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;->x(F)F

    move-result v11

    .line 336
    .local v11, "x":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->getY()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v13

    sub-float/2addr v12, v13

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v13

    mul-float/2addr v12, v13

    invoke-virtual {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;->y(F)F

    move-result v12

    .line 337
    .local v12, "y":F
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v14, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 338
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v14, 0x40000000    # 2.0f

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v14

    invoke-virtual {v13, v14}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 339
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v14, v3

    const/high16 v15, 0x435c0000    # 220.0f

    mul-float/2addr v14, v15

    float-to-int v14, v14

    const/16 v15, 0xc4

    const/16 v2, 0x26

    invoke-static {v14, v8, v15, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v13, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 340
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v3

    const/high16 v8, 0x41200000    # 10.0f

    add-float/2addr v2, v8

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v12, v2, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 341
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;->getContainer()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v11, v12, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawTreasureMarker(Landroid/graphics/Canvas;FFLjava/lang/String;)V

    .line 342
    nop

    .line 703
    .end local v9    # "chest":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestDefinition;
    .end local v10    # "$i$a$-forEach-BreathOfFireIIITrackingView$drawMapChests$1":I
    .end local v11    # "x":F
    .end local v12    # "y":F
    move-object/from16 v2, p3

    .end local v7    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 704
    :cond_2
    nop

    .line 343
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 344
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 345
    return-void
.end method

.method private final drawMapPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .param p3, "transform"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;
    .param p4, "points"    # Ljava/util/List;
    .param p5, "current"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ")V"
        }
    .end annotation

    .line 429
    nop

    .line 430
    nop

    .line 431
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;->x(F)F

    move-result v3

    .line 432
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p3, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;->y(F)F

    move-result v4

    .line 433
    nop

    .line 434
    nop

    .line 429
    move-object v1, p0

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawPlayerMarker(Landroid/graphics/Canvas;FFLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V

    .line 436
    return-void
.end method

.method private final drawMapTrail(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;Ljava/util/List;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "asset"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .param p3, "transform"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;
    .param p4, "points"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;)V"
        }
    .end annotation

    .line 406
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    .line 407
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 408
    move-object v0, p4

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 705
    .local v1, "$i$f$forEachIndexed":I
    const/4 v2, 0x0

    .line 706
    .local v2, "index$iv":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "item$iv":Ljava/lang/Object;
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "index$iv":I
    .local v5, "index$iv":I
    if-gez v2, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v6, v4

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .local v2, "index":I
    .local v6, "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v7, 0x0

    .line 409
    .local v7, "$i$a$-forEachIndexed-BreathOfFireIIITrackingView$drawMapTrail$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v8

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginX()F

    move-result v9

    sub-float/2addr v8, v9

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v9

    mul-float/2addr v8, v9

    invoke-virtual {p3, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;->x(F)F

    move-result v8

    .line 410
    .local v8, "x":F
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v9

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getOriginY()F

    move-result v10

    sub-float/2addr v9, v10

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;->getPixelsPerCell()F

    move-result v10

    mul-float/2addr v9, v10

    invoke-virtual {p3, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$MapTransform;->y(F)F

    move-result v9

    .line 411
    .local v9, "y":F
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    if-nez v2, :cond_2

    invoke-virtual {v10, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_2
    invoke-virtual {v10, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 412
    :goto_1
    nop

    .line 706
    .end local v2    # "index":I
    .end local v6    # "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v7    # "$i$a$-forEachIndexed-BreathOfFireIIITrackingView$drawMapTrail$1":I
    .end local v8    # "x":F
    .end local v9    # "y":F
    move v2, v5

    .end local v4    # "item$iv":Ljava/lang/Object;
    goto :goto_0

    .line 707
    .end local v5    # "index$iv":I
    .local v2, "index$iv":I
    :cond_3
    nop

    .line 413
    .end local v0    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEachIndexed":I
    .end local v2    # "index$iv":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 414
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 415
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 416
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 417
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xcf

    const/16 v2, 0xe1

    const/16 v3, 0x44

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 418
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 419
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 420
    return-void
.end method

.method private final drawPlayerMarker(Landroid/graphics/Canvas;FFLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V
    .locals 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "points"    # Ljava/util/List;
    .param p5, "current"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "FF",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ")V"
        }
    .end annotation

    .line 533
    invoke-direct {p0, p4, p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->previousDistinctPoint(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    move-result-object v0

    .line 534
    .local v0, "previous":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v2

    :goto_0
    sub-float/2addr v1, v2

    .line 535
    .local v1, "dx":F
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v2

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v3

    goto :goto_1

    :cond_1
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v3, v4

    :goto_1
    sub-float/2addr v2, v3

    .line 536
    .local v2, "dy":F
    float-to-double v3, v2

    float-to-double v5, v1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    double-to-float v3, v3

    const/high16 v4, 0x42b40000    # 90.0f

    add-float/2addr v3, v4

    .line 537
    .local v3, "angle":F
    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v4

    .line 538
    .local v4, "radius":F
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 539
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    neg-float v6, v4

    const v7, 0x3faccccd    # 1.35f

    mul-float/2addr v6, v7

    const/4 v7, 0x0

    invoke-virtual {v5, v7, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 540
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    neg-float v6, v4

    invoke-virtual {v5, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 541
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    const v6, 0x3ef5c28f    # 0.48f

    mul-float/2addr v6, v4

    invoke-virtual {v5, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 542
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-virtual {v5, v4, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 543
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 544
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 545
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 546
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->rotate(F)V

    .line 547
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 548
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0x5a

    const/4 v8, 0x0

    invoke-static {v6, v8, v8, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 549
    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v6

    const/high16 v8, 0x3fa00000    # 1.25f

    mul-float/2addr v8, v4

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v6, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 550
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v7, 0xcd

    const/16 v8, 0x39

    const/16 v9, 0xf5

    invoke-static {v9, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 551
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 552
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 553
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 554
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0x1c

    const/16 v7, 0x24

    const/16 v8, 0x9

    invoke-static {v8, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 555
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 556
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 557
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 558
    return-void
.end method

.method private final drawTrace(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/util/List;)V
    .locals 11
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "content"    # Landroid/graphics/RectF;
    .param p3, "viewport"    # Landroid/graphics/RectF;
    .param p4, "points"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;)V"
        }
    .end annotation

    .line 488
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    return-void

    .line 489
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 490
    move-object v0, p4

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 710
    .local v1, "$i$f$forEachIndexed":I
    const/4 v2, 0x0

    .line 711
    .local v2, "index$iv":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "item$iv":Ljava/lang/Object;
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "index$iv":I
    .local v5, "index$iv":I
    if-gez v2, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v6, v4

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .local v2, "index":I
    .local v6, "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v7, 0x0

    .line 491
    .local v7, "$i$a$-forEachIndexed-BreathOfFireIIITrackingView$drawTrace$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v8

    invoke-direct {p0, v8, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapX(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v8

    .line 492
    .local v8, "x":F
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v9

    invoke-direct {p0, v9, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapY(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v9

    .line 493
    .local v9, "y":F
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    if-nez v2, :cond_2

    invoke-virtual {v10, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1

    :cond_2
    invoke-virtual {v10, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 494
    :goto_1
    nop

    .line 711
    .end local v2    # "index":I
    .end local v6    # "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v7    # "$i$a$-forEachIndexed-BreathOfFireIIITrackingView$drawTrace$1":I
    .end local v8    # "x":F
    .end local v9    # "y":F
    move v2, v5

    .end local v4    # "item$iv":Ljava/lang/Object;
    goto :goto_0

    .line 712
    .end local v5    # "index$iv":I
    .local v2, "index$iv":I
    :cond_3
    nop

    .line 495
    .end local v0    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEachIndexed":I
    .end local v2    # "index$iv":I
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 496
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 497
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 498
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 499
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xb4

    const/16 v2, 0xce

    const/16 v3, 0x3a

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 500
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 501
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 502
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->linePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 503
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 504
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 505
    return-void
.end method

.method private final drawTracePlayer(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "content"    # Landroid/graphics/RectF;
    .param p3, "viewport"    # Landroid/graphics/RectF;
    .param p4, "points"    # Ljava/util/List;
    .param p5, "current"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ")V"
        }
    .end annotation

    .line 514
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 515
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 516
    nop

    .line 517
    nop

    .line 518
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v0

    invoke-direct {p0, v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapX(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v3

    .line 519
    invoke-virtual {p5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v0

    invoke-direct {p0, v0, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapY(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F

    move-result v4

    .line 520
    nop

    .line 521
    nop

    .line 516
    move-object v1, p0

    move-object v2, p1

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawPlayerMarker(Landroid/graphics/Canvas;FFLjava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V

    .line 523
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 524
    return-void
.end method

.method private final drawTreasureMarker(Landroid/graphics/Canvas;FFLjava/lang/String;)V
    .locals 16
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "container"    # Ljava/lang/String;

    .line 348
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p3

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 349
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x73

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 350
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v3

    sub-float v3, p2, v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v5

    add-float/2addr v5, v8

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v6

    add-float v6, p2, v6

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v9

    add-float/2addr v9, v8

    invoke-direct {v1, v3, v5, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v3}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 351
    const-string v1, "sack"

    move-object/from16 v9, p4

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/16 v3, 0x46

    const/high16 v5, 0x3fc00000    # 1.5f

    const/high16 v6, 0x40000000    # 2.0f

    if-eqz v1, :cond_0

    .line 352
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 353
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v11

    sub-float v11, p2, v11

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v12

    sub-float v12, v8, v12

    invoke-virtual {v1, v11, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 354
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v11

    add-float v11, p2, v11

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v12

    sub-float v12, v8, v12

    invoke-virtual {v1, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 355
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v11

    add-float v11, p2, v11

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v12

    sub-float v12, v8, v12

    invoke-virtual {v1, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 356
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v11

    add-float v11, p2, v11

    const/high16 v12, 0x40a00000    # 5.0f

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v13

    add-float v13, p2, v13

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v15

    add-float/2addr v15, v8

    invoke-virtual {v1, v11, v8, v13, v15}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 357
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v11

    sub-float v11, p2, v11

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v12

    add-float/2addr v12, v8

    invoke-virtual {v1, v11, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 358
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    sub-float v2, p2, v2

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v6

    sub-float v6, p2, v6

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v11

    sub-float v11, v8, v11

    invoke-virtual {v1, v2, v8, v6, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 359
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 360
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xd2

    const/16 v6, 0x75

    const/16 v11, 0xef

    invoke-static {v11, v2, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 361
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 362
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 363
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 364
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x2d

    const/16 v5, 0x14

    invoke-static {v3, v2, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 365
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->markerPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 366
    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    sub-float v2, p2, v1

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    sub-float v3, v8, v1

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    add-float v5, p2, v1

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    sub-float v6, v8, v1

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v5

    move v5, v6

    move-object v6, v10

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 367
    return-void

    .line 370
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v10

    sub-float v10, p2, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v12

    sub-float v12, v8, v12

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v13

    add-float v13, p2, v13

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v14

    add-float/2addr v14, v8

    invoke-direct {v1, v10, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v10, v1

    .line 371
    .local v10, "body":Landroid/graphics/RectF;
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v12

    sub-float v12, p2, v12

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v13

    sub-float v13, v8, v13

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    add-float v2, p2, v2

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v14

    add-float/2addr v14, v8

    invoke-direct {v1, v12, v13, v2, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v12, v1

    .line 372
    .local v12, "lid":Landroid/graphics/RectF;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 373
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x45

    const/16 v13, 0x1c

    const/16 v14, 0x8e

    invoke-static {v14, v2, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 374
    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v1, v2, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 375
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x84

    const/16 v13, 0x2a

    const/16 v14, 0xdc

    invoke-static {v14, v2, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 376
    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v1, v2, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 377
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 378
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 379
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x20

    const/16 v13, 0x12

    const/16 v14, 0x39

    invoke-static {v14, v2, v13}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 380
    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v10, v1, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 381
    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v12, v1, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 382
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 383
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    const/16 v5, 0xd7

    invoke-static {v2, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 384
    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    sub-float v2, p2, v1

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    sub-float v3, v8, v1

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    add-float v5, p2, v1

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v1

    add-float v6, v8, v1

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v5

    move v5, v6

    move-object v6, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 385
    return-void
.end method

.method private final followedOffset(FFFF)F
    .locals 3
    .param p1, "desired"    # F
    .param p2, "scaledSize"    # F
    .param p3, "contentStart"    # F
    .param p4, "contentEnd"    # F

    .line 393
    sub-float v0, p4, p3

    .line 394
    .local v0, "contentSize":F
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    const v2, 0x3f8020c5    # 1.001f

    cmpg-float v1, v1, v2

    if-lez v1, :cond_1

    cmpg-float v1, p2, v0

    if-gtz v1, :cond_0

    goto :goto_0

    .line 397
    :cond_0
    sub-float v1, p4, p2

    invoke-static {p1, v1, p3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    return v1

    .line 395
    :cond_1
    :goto_0
    sub-float v1, v0, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v1, p3

    return v1
.end method

.method private final mapX(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F
    .locals 3
    .param p1, "value"    # F
    .param p2, "content"    # Landroid/graphics/RectF;
    .param p3, "viewport"    # Landroid/graphics/RectF;

    .line 620
    iget v0, p2, Landroid/graphics/RectF;->left:F

    iget v1, p3, Landroid/graphics/RectF;->left:F

    sub-float v1, p1, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private final mapY(FLandroid/graphics/RectF;Landroid/graphics/RectF;)F
    .locals 3
    .param p1, "value"    # F
    .param p2, "content"    # Landroid/graphics/RectF;
    .param p3, "viewport"    # Landroid/graphics/RectF;

    .line 623
    iget v0, p2, Landroid/graphics/RectF;->top:F

    iget v1, p3, Landroid/graphics/RectF;->top:F

    sub-float v1, p1, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private final poll()V
    .locals 17

    .line 115
    move-object/from16 v1, p0

    .line 116
    :try_start_0
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->pollNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->pollNumber:J

    .line 117
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->detected:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_0

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->pollNumber:J

    cmp-long v0, v7, v4

    if-eqz v0, :cond_0

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->pollNumber:J

    const-wide/16 v7, 0x23

    rem-long/2addr v4, v7

    const-wide/16 v7, 0x0

    cmp-long v0, v4, v7

    if-nez v0, :cond_3

    .line 118
    :cond_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;->gameMatches()Ljava/lang/Boolean;

    move-result-object v0

    .line 119
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 120
    iput-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->detected:Z

    .line 121
    const-string v0, "Start Breath of Fire III v1.1 in SwanStation"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 122
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    .line 123
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$1":I
    :try_start_1
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    .line 124
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    .line 125
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedAreaId:Ljava/lang/Integer;

    .line 126
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->chestState:[B

    .line 127
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->areaChests:Ljava/util/List;

    .line 128
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->unclaimedChests:Ljava/util/List;

    .line 129
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v2}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 130
    nop

    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 122
    :try_start_2
    monitor-exit v3

    .line 131
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 132
    return-void

    .line 122
    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    .line 135
    :cond_1
    if-nez v0, :cond_2

    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->detected:Z

    if-nez v0, :cond_3

    .line 136
    const-string v0, "Connecting to SwanStation"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 137
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 138
    return-void

    .line 141
    :cond_2
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iput-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->detected:Z

    .line 145
    :cond_3
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleReader;->read()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    move-result-object v0

    move-object v4, v0

    .line 146
    .local v4, "nextBattle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 702
    const/4 v0, 0x0

    .line 146
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$2":I
    :try_start_3
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    :try_start_4
    monitor-exit v5

    .line 147
    if-eqz v4, :cond_4

    .line 148
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$$ExternalSyntheticLambda0;-><init>()V

    const/16 v12, 0x1f

    const/4 v13, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Battle \u2022 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 149
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 150
    return-void

    .line 153
    :cond_4
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->memoryReader:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMemoryReader;->read()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    move-result-object v0

    if-nez v0, :cond_6

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;

    .local v0, "$this$poll_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;
    const/4 v2, 0x0

    .line 154
    .local v2, "$i$a$-run-BreathOfFireIIITrackingView$poll$next$1":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    if-nez v3, :cond_5

    const-string v3, "Waiting for a walkable area"

    goto :goto_0

    :cond_5
    const-string v3, "Transition"

    :goto_0
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 155
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 156
    return-void

    .end local v0    # "$this$poll_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;
    .end local v2    # "$i$a$-run-BreathOfFireIIITrackingView$poll$next$1":I
    :cond_6
    move-object v5, v0

    .line 158
    .local v5, "next":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    iput-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->detected:Z

    .line 160
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v7
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 702
    const/4 v0, 0x0

    .line 160
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$areaChanged$1":I
    :try_start_5
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedAreaId:Ljava/lang/Integer;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v9

    if-nez v8, :cond_7

    :goto_1
    goto :goto_2

    :cond_7
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    if-eq v8, v9, :cond_8

    goto :goto_1

    :goto_2
    move v0, v6

    goto :goto_3

    :cond_8
    move v0, v3

    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$areaChanged$1":I
    :goto_3
    :try_start_6
    monitor-exit v7

    move v7, v0

    .line 161
    .local v7, "areaChanged":Z
    const/4 v0, 0x0

    .local v0, "nextAsset":Ljava/lang/Object;
    if-eqz v7, :cond_9

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->find(I)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    move-result-object v8

    goto :goto_4

    :cond_9
    move-object v8, v2

    .line 162
    .end local v0    # "nextAsset":Ljava/lang/Object;
    .local v8, "nextAsset":Ljava/lang/Object;
    :goto_4
    if-eqz v7, :cond_a

    move-object v10, v8

    goto :goto_5

    :cond_a
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v9
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 702
    const/4 v0, 0x0

    .line 162
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$coordinateAsset$1":I
    :try_start_7
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedMapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$coordinateAsset$1":I
    :try_start_8
    monitor-exit v9

    :goto_5
    move-object v9, v10

    .line 163
    .local v9, "coordinateAsset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    if-eqz v9, :cond_b

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldX()F

    move-result v0

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldY()F

    move-result v10

    invoke-direct {v1, v9, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->contains(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;FF)Z

    move-result v0

    if-nez v0, :cond_b

    .line 164
    const-string v0, "Transition"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 165
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 166
    return-void

    .line 168
    :cond_b
    if-eqz v7, :cond_c

    if-eqz v8, :cond_c

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;

    move-object v10, v8

    .line 702
    .local v10, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    const/4 v11, 0x0

    .local v11, "$i$f$poll$stub_for_inlining":I
    const/4 v12, 0x0

    .line 168
    .local v12, "$i$a$-let-BreathOfFireIIITrackingView$poll$nextBitmap$1":I
    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapCatalog;->decode(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;)Landroid/graphics/Bitmap;

    move-result-object v0

    .end local v10    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .end local v11    # "$i$f$poll$stub_for_inlining":I
    .end local v12    # "$i$a$-let-BreathOfFireIIITrackingView$poll$nextBitmap$1":I
    goto :goto_6

    :cond_c
    move-object v0, v2

    :goto_6
    move-object v10, v0

    .line 169
    .local v10, "nextBitmap":Landroid/graphics/Bitmap;
    if-eqz v7, :cond_10

    if-eqz v8, :cond_10

    if-nez v10, :cond_10

    .line 170
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v11
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    const/4 v0, 0x0

    .line 171
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$failures$1":I
    :try_start_9
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeAreaId:Ljava/lang/Integer;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v13

    if-nez v12, :cond_e

    :cond_d
    goto :goto_7

    :cond_e
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v12, v13, :cond_d

    .line 172
    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeCount:I

    add-int/2addr v12, v6

    iput v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeCount:I

    goto :goto_8

    .line 174
    :goto_7
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeAreaId:Ljava/lang/Integer;

    .line 175
    iput v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeCount:I

    .line 177
    :goto_8
    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeCount:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 170
    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$failures$1":I
    :try_start_a
    monitor-exit v11

    move v0, v12

    .line 179
    .local v0, "failures":I
    const/4 v11, 0x3

    if-ge v0, v11, :cond_f

    .line 180
    const-string v2, "Loading map"

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 181
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 182
    return-void

    .line 186
    :cond_f
    const/4 v8, 0x0

    goto :goto_9

    .line 170
    .end local v0    # "failures":I
    :catchall_1
    move-exception v0

    monitor-exit v11

    throw v0

    .line 189
    :cond_10
    :goto_9
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v11
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0

    const/4 v0, 0x0

    .line 190
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$4":I
    :try_start_b
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    if-eqz v12, :cond_11

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v12

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v13

    if-ne v12, v13, :cond_11

    move v12, v6

    goto :goto_a

    :cond_11
    move v12, v3

    :goto_a
    if-nez v12, :cond_12

    .line 191
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v12}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 192
    const/high16 v12, 0x3f800000    # 1.0f

    iput v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    .line 194
    :cond_12
    if-eqz v7, :cond_13

    .line 195
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedAreaId:Ljava/lang/Integer;

    .line 196
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedMapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    .line 197
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedMapBitmap:Landroid/graphics/Bitmap;

    .line 198
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->chestCatalog:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestCatalog;->chests(I)Ljava/util/List;

    move-result-object v12

    iput-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->areaChests:Ljava/util/List;

    .line 199
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeAreaId:Ljava/lang/Integer;

    .line 200
    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->failedDecodeCount:I

    .line 202
    :cond_13
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getChestState()[B

    move-result-object v2

    if-eqz v2, :cond_14

    .line 702
    .local v2, "completeState":[B
    const/4 v12, 0x0

    .line 202
    .local v12, "$i$a$-let-BreathOfFireIIITrackingView$poll$4$1":I
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->chestState:[B

    .line 203
    .end local v2    # "completeState":[B
    .end local v12    # "$i$a$-let-BreathOfFireIIITrackingView$poll$4$1":I
    :cond_14
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIChestStateReader;

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->areaChests:Ljava/util/List;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->chestState:[B

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I
    move-result v2
    invoke-static {v2, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Items;->unclaimedForArea(ILjava/util/List;[B)Ljava/util/List;

    move-result-object v2

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->unclaimedChests:Ljava/util/List;

    .line 204
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldX()F

    move-result v12

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldY()F

    move-result v13

    invoke-direct {v2, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;-><init>(FF)V

    .line 205
    .local v2, "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v12}, Lkotlin/collections/ArrayDeque;->lastOrNull()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 206
    .local v12, "last":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    if-eqz v12, :cond_15

    .line 207
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v13

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v14

    sub-float/2addr v13, v14

    .line 208
    .local v13, "dx":F
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v14

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v15

    sub-float/2addr v14, v15

    .line 209
    .local v14, "dy":F
    mul-float v15, v13, v13

    mul-float v16, v14, v14

    add-float v15, v15, v16

    const/high16 v16, 0x42800000    # 64.0f

    cmpl-float v15, v15, v16

    if-lez v15, :cond_15

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v15}, Lkotlin/collections/ArrayDeque;->clear()V

    .line 211
    .end local v13    # "dx":F
    .end local v14    # "dy":F
    :cond_15
    if-eqz v12, :cond_18

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v13

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v14

    cmpg-float v13, v13, v14

    if-nez v13, :cond_16

    move v13, v6

    goto :goto_b

    :cond_16
    move v13, v3

    :goto_b
    if-eqz v13, :cond_18

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v13

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v14

    cmpg-float v13, v13, v14

    if-nez v13, :cond_17

    move v13, v6

    goto :goto_c

    :cond_17
    move v13, v3

    :goto_c
    if-nez v13, :cond_19

    .line 212
    :cond_18
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v13, v2}, Lkotlin/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 213
    :goto_d
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v13}, Lkotlin/collections/ArrayDeque;->size()I

    move-result v13

    const/16 v14, 0x2d0

    if-le v13, v14, :cond_19

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    invoke-virtual {v13}, Lkotlin/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_d

    .line 215
    :cond_19
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    .line 216
    nop

    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$4":I
    .end local v2    # "point":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v12    # "last":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 189
    :try_start_c
    monitor-exit v11

    .line 217
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    .line 702
    const/4 v0, 0x0

    .line 217
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$5":I
    :try_start_d
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedMapBitmap:Landroid/graphics/Bitmap;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    if-eqz v11, :cond_1a

    move v3, v6

    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$poll$5":I
    :cond_1a
    :try_start_e
    monitor-exit v2

    if-eqz v3, :cond_1b

    .line 218
    const-string v0, "Live"

    goto :goto_e

    .line 220
    :cond_1b
    const-string v0, "Live position"

    .line 217
    :goto_e
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 222
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .end local v4    # "nextBattle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .end local v5    # "next":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    .end local v7    # "areaChanged":Z
    .end local v8    # "nextAsset":Ljava/lang/Object;
    .end local v9    # "coordinateAsset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .end local v10    # "nextBitmap":Landroid/graphics/Bitmap;
    goto :goto_f

    .line 217
    .restart local v4    # "nextBattle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .restart local v5    # "next":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    .restart local v7    # "areaChanged":Z
    .restart local v8    # "nextAsset":Ljava/lang/Object;
    .restart local v9    # "coordinateAsset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .restart local v10    # "nextBitmap":Landroid/graphics/Bitmap;
    :catchall_2
    move-exception v0

    move-object v3, v0

    monitor-exit v2

    throw v3

    .line 189
    :catchall_3
    move-exception v0

    monitor-exit v11

    throw v0

    .line 162
    .end local v9    # "coordinateAsset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .end local v10    # "nextBitmap":Landroid/graphics/Bitmap;
    :catchall_4
    move-exception v0

    move-object v2, v0

    monitor-exit v9

    throw v2

    .line 160
    .end local v7    # "areaChanged":Z
    .end local v8    # "nextAsset":Ljava/lang/Object;
    :catchall_5
    move-exception v0

    monitor-exit v7

    throw v0

    .line 146
    .end local v5    # "next":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    :catchall_6
    move-exception v0

    monitor-exit v5

    throw v0

    .line 118
    .end local v4    # "nextBattle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    :cond_1c
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_0

    .line 223
    :catch_0
    move-exception v0

    .line 224
    .local v0, "<unused var>":Ljava/lang/Exception;
    const-string v2, "Reconnecting to SwanStation"

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 225
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->postInvalidate()V

    .line 227
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_f
    return-void
.end method

.method private static final poll$lambda$3(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;)Ljava/lang/CharSequence;
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 148
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveEnemy;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private final previousDistinctPoint(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .locals 6
    .param p1, "points"    # Ljava/util/List;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ")",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;"
        }
    .end annotation

    .line 561
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "index":I
    :goto_0
    const/4 v2, -0x1

    if-ge v2, v0, :cond_4

    .line 562
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 563
    .local v2, "candidate":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v4

    cmpg-float v3, v3, v4

    const/4 v4, 0x0

    if-nez v3, :cond_0

    move v3, v1

    goto :goto_1

    :cond_0
    move v3, v4

    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v5

    cmpg-float v3, v3, v5

    if-nez v3, :cond_1

    move v4, v1

    :cond_1
    if-nez v4, :cond_2

    goto :goto_2

    .line 561
    .end local v2    # "candidate":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 563
    .restart local v2    # "candidate":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    :cond_3
    :goto_2
    return-object v2

    .line 565
    .end local v0    # "index":I
    .end local v2    # "candidate":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method

.method private final viewportForTrace(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 15
    .param p1, "trail"    # Ljava/util/List;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .param p3, "content"    # Landroid/graphics/RectF;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;",
            "Landroid/graphics/RectF;",
            ")",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    .line 439
    move-object v0, p0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    const v2, 0x3f8020c5    # 1.001f

    cmpl-float v1, v1, v2

    const/high16 v2, 0x42900000    # 72.0f

    const/high16 v3, 0x40000000    # 2.0f

    if-lez v1, :cond_0

    .line 440
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    mul-float/2addr v1, v3

    div-float/2addr v2, v1

    .line 441
    .local v2, "halfWidth":F
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v1, v2

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v1, v3

    .line 442
    .local v1, "halfHeight":F
    new-instance v3, Landroid/graphics/RectF;

    .line 443
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v4

    sub-float/2addr v4, v2

    .line 444
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v5

    sub-float/2addr v5, v1

    .line 445
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v6

    add-float/2addr v6, v2

    .line 446
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v7

    add-float/2addr v7, v1

    .line 442
    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v3

    .line 449
    .end local v1    # "halfHeight":F
    .end local v2    # "halfWidth":F
    :cond_0
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_1

    move-object v1, v5

    goto :goto_1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .local v4, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v6, 0x0

    .local v6, "$i$f$viewportForTrace$stub_for_inlining$15":I
    const/4 v7, 0x0

    .line 449
    .local v7, "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minX$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v4

    .end local v4    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v6    # "$i$f$viewportForTrace$stub_for_inlining$15":I
    .end local v7    # "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minX$1":I
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .local v6, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v7, 0x0

    .local v7, "$i$f$viewportForTrace$stub_for_inlining$15":I
    const/4 v8, 0x0

    .line 449
    .local v8, "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minX$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v6

    .end local v6    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v7    # "$i$f$viewportForTrace$stub_for_inlining$15":I
    .end local v8    # "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minX$1":I
    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_0

    :cond_2
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_2

    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v1

    .line 450
    .local v1, "minX":F
    :goto_2
    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_4

    move-object v4, v5

    goto :goto_4

    :cond_4
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .restart local v6    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v7, 0x0

    .local v7, "$i$f$viewportForTrace$stub_for_inlining$16":I
    const/4 v8, 0x0

    .line 450
    .local v8, "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxX$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v6

    .end local v6    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v7    # "$i$f$viewportForTrace$stub_for_inlining$16":I
    .end local v8    # "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxX$1":I
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v8, 0x0

    .local v8, "$i$f$viewportForTrace$stub_for_inlining$16":I
    const/4 v9, 0x0

    .line 450
    .local v9, "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxX$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v7

    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v8    # "$i$f$viewportForTrace$stub_for_inlining$16":I
    .end local v9    # "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxX$1":I
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    goto :goto_3

    :cond_5
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    :goto_4
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    goto :goto_5

    :cond_6
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getX()F

    move-result v4

    .line 451
    .local v4, "maxX":F
    :goto_5
    move-object/from16 v6, p1

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_7

    move-object v6, v5

    goto :goto_7

    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .restart local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v8, 0x0

    .local v8, "$i$f$viewportForTrace$stub_for_inlining$17":I
    const/4 v9, 0x0

    .line 451
    .local v9, "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minY$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v7

    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v8    # "$i$f$viewportForTrace$stub_for_inlining$17":I
    .end local v9    # "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minY$1":I
    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v9, 0x0

    .local v9, "$i$f$viewportForTrace$stub_for_inlining$17":I
    const/4 v10, 0x0

    .line 451
    .local v10, "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minY$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v8

    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v9    # "$i$f$viewportForTrace$stub_for_inlining$17":I
    .end local v10    # "$i$a$-minOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$minY$1":I
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    goto :goto_6

    :cond_8
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    :goto_7
    if-eqz v6, :cond_9

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    goto :goto_8

    :cond_9
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v6

    .line 452
    .local v6, "minY":F
    :goto_8
    move-object/from16 v7, p1

    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_a

    goto :goto_a

    :cond_a
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .local v5, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v8, 0x0

    .local v8, "$i$f$viewportForTrace$stub_for_inlining$18":I
    const/4 v9, 0x0

    .line 452
    .local v9, "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxY$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v5

    .end local v5    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v8    # "$i$f$viewportForTrace$stub_for_inlining$18":I
    .end local v9    # "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxY$1":I
    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    .line 702
    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    const/4 v9, 0x0

    .local v9, "$i$f$viewportForTrace$stub_for_inlining$18":I
    const/4 v10, 0x0

    .line 452
    .local v10, "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxY$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v8

    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v9    # "$i$f$viewportForTrace$stub_for_inlining$18":I
    .end local v10    # "$i$a$-maxOfOrNull-BreathOfFireIIITrackingView$viewportForTrace$maxY$1":I
    invoke-static {v5, v8}, Ljava/lang/Math;->max(FF)F

    move-result v5

    goto :goto_9

    :cond_b
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    :goto_a
    if-eqz v5, :cond_c

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    goto :goto_b

    :cond_c
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;->getY()F

    move-result v5

    .line 453
    .local v5, "maxY":F
    :goto_b
    sub-float v7, v4, v1

    const/high16 v8, 0x41a00000    # 20.0f

    add-float/2addr v7, v8

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 454
    .local v7, "spanX":F
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v9

    mul-float/2addr v9, v2

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v9, v2

    sub-float v2, v5, v6

    add-float/2addr v2, v8

    invoke-static {v9, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 455
    .local v2, "spanY":F
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v8

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v9

    div-float/2addr v8, v9

    .line 456
    .local v8, "contentAspect":F
    div-float v9, v7, v2

    cmpl-float v9, v9, v8

    if-lez v9, :cond_d

    div-float v2, v7, v8

    goto :goto_c

    :cond_d
    mul-float v7, v2, v8

    .line 457
    :goto_c
    add-float v9, v1, v4

    div-float/2addr v9, v3

    .line 458
    .local v9, "centerX":F
    add-float v10, v6, v5

    div-float/2addr v10, v3

    .line 459
    .local v10, "centerY":F
    new-instance v11, Landroid/graphics/RectF;

    div-float v12, v7, v3

    sub-float v12, v9, v12

    div-float v13, v2, v3

    sub-float v13, v10, v13

    div-float v14, v7, v3

    add-float/2addr v14, v9

    div-float v3, v2, v3

    add-float/2addr v3, v10

    invoke-direct {v11, v12, v13, v14, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v11
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 23

    .line 649
    move-object/from16 v1, p0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v0, 0x0

    .line 650
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$hudTelemetry$1":I
    :try_start_0
    new-instance v3, Lkotlin/Triple;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->unclaimedChests:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    invoke-direct {v3, v4, v5, v6}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 649
    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$hudTelemetry$1":I
    monitor-exit v2

    invoke-virtual {v3}, Lkotlin/Triple;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    .local v0, "live":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    invoke-virtual {v3}, Lkotlin/Triple;->component2()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "itemCount":I
    invoke-virtual {v3}, Lkotlin/Triple;->component3()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    .line 652
    .local v3, "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    if-eqz v3, :cond_1

    .line 653
    nop

    .line 654
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 653
    nop

    .line 655
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getParty()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 721
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v4, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v4

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 722
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 723
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;
    const/4 v13, 0x0

    .line 655
    .local v13, "$i$a$-map-BreathOfFireIIITrackingView$hudTelemetry$2":I
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;->getSlot()I

    move-result v16

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;->getName()Ljava/lang/String;

    move-result-object v17

    const/16 v19, 0x8

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    move-object v14, v15

    move-object/from16 v22, v3

    move-object v3, v15

    .end local v3    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .local v22, "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    move/from16 v15, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move/from16 v18, v21

    invoke-direct/range {v14 .. v20}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 723
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILivePartyMember;
    .end local v13    # "$i$a$-map-BreathOfFireIIITrackingView$hudTelemetry$2":I
    invoke-interface {v7, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v3, v22

    goto :goto_0

    .line 724
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .end local v22    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .restart local v3    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    :cond_0
    move-object/from16 v22, v3

    .end local v3    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v22    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    move-object v9, v7

    check-cast v9, Ljava/util/List;

    .line 721
    nop

    .line 653
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0xe

    const/4 v11, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 658
    .end local v22    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .restart local v3    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    :cond_1
    move-object/from16 v22, v3

    .end local v3    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .restart local v22    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    if-nez v0, :cond_2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    const/16 v18, 0x1e

    const/16 v19, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v12, v3

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 659
    :cond_2
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    .line 660
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 661
    sget-object v4, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 662
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 663
    const-string v6, "Area %03d  X %.2f  Y %.2f  Z %.2f"

    .line 664
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getAreaId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 665
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldX()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    .line 664
    nop

    .line 666
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldY()F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    .line 664
    nop

    .line 667
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldZ()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    filled-new-array {v7, v8, v9, v10}, [Ljava/lang/Object;

    move-result-object v7

    .line 664
    nop

    .line 661
    const/4 v8, 0x4

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    invoke-static {v4, v6, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "format(...)"

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 669
    if-nez v2, :cond_3

    .line 670
    const-string v4, ""

    move-object v7, v4

    goto :goto_2

    .line 672
    :cond_3
    const/4 v4, 0x1

    if-ne v2, v4, :cond_4

    const-string v4, "Treasure"

    goto :goto_1

    :cond_4
    const-string v4, "Treasures"

    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    move-object v7, v4

    .line 659
    :goto_2
    const/16 v10, 0x18

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 649
    .end local v0    # "live":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    .end local v2    # "itemCount":I
    .end local v22    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 644
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->zoom:F

    .line 645
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->invalidate()V

    .line 646
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 678
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 679
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 680
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 681
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    const-string v0, "canvas"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 230
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 231
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 232
    .local v0, "$i$a$-synchronized-BreathOfFireIIITrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;

    .line 233
    iget-object v12, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveState:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    .line 234
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->trail:Lkotlin/collections/ArrayDeque;

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v13

    .line 235
    iget-object v14, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->message:Ljava/lang/String;

    .line 236
    iget-object v15, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedMapAsset:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    .line 237
    iget-object v3, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->loadedMapBitmap:Landroid/graphics/Bitmap;

    .line 238
    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->unclaimedChests:Ljava/util/List;

    .line 239
    iget-object v5, v9, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    .line 232
    move-object v11, v2

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;Ljava/util/List;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 240
    nop

    .line 231
    .end local v0    # "$i$a$-synchronized-BreathOfFireIIITrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v2

    .line 242
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getBattle()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;

    move-result-object v1

    if-eqz v1, :cond_0

    .local v1, "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    const/4 v2, 0x0

    .line 243
    .local v2, "$i$a$-let-BreathOfFireIIITrackingView$onDraw$1":I
    invoke-direct {v9, v10, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawBattleDex(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;)V

    .line 244
    return-void

    .line 246
    .end local v1    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    .end local v2    # "$i$a$-let-BreathOfFireIIITrackingView$onDraw$1":I
    :cond_0
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getLive()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;

    move-result-object v11

    .line 247
    .local v11, "live":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    if-nez v11, :cond_1

    .line 248
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v9, v10, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V

    .line 249
    return-void

    .line 252
    :cond_1
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x42280000    # 42.0f

    invoke-direct {v9, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v2

    sub-float/2addr v5, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v9, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->dp(F)F

    move-result v6

    sub-float/2addr v2, v6

    invoke-direct {v1, v3, v4, v5, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v12, v1

    .line 253
    .local v12, "content":Landroid/graphics/RectF;
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-lez v1, :cond_6

    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    goto/16 :goto_2

    .line 254
    :cond_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getTrail()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    if-nez v1, :cond_3

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldX()F

    move-result v2

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;->getWorldY()F

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;-><init>(FF)V

    :cond_3
    move-object v13, v1

    .line 255
    .local v13, "current":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getMapAsset()Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;

    move-result-object v14

    .line 256
    .local v14, "mapAsset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getMapBitmap()Landroid/graphics/Bitmap;

    move-result-object v15

    .line 257
    .local v15, "mapBitmap":Landroid/graphics/Bitmap;
    if-eqz v14, :cond_4

    if-eqz v15, :cond_4

    .line 258
    nop

    .line 259
    nop

    .line 260
    nop

    .line 261
    nop

    .line 262
    nop

    .line 263
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getTrail()Ljava/util/List;

    move-result-object v6

    .line 264
    nop

    .line 265
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getUnclaimedChests()Ljava/util/List;

    move-result-object v8

    .line 258
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v12

    move-object v4, v14

    move-object v5, v15

    move-object v7, v13

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawAuthoredMap(Landroid/graphics/Canvas;Landroid/graphics/RectF;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;Landroid/graphics/Bitmap;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;Ljava/util/List;)V

    goto :goto_0

    .line 268
    :cond_4
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getTrail()Ljava/util/List;

    move-result-object v1

    invoke-direct {v9, v1, v13, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->viewportForTrace(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v7

    .line 269
    .local v7, "viewport":Landroid/graphics/RectF;
    invoke-direct {v9, v10, v12, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    .line 270
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getTrail()Ljava/util/List;

    move-result-object v1

    invoke-direct {v9, v10, v12, v7, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawTrace(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/util/List;)V

    .line 271
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;->getTrail()Ljava/util/List;

    move-result-object v5

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v12

    move-object v4, v7

    move-object v6, v13

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawTracePlayer(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;)V

    .line 273
    .end local v7    # "viewport":Landroid/graphics/RectF;
    :goto_0
    if-eqz v14, :cond_5

    if-eqz v15, :cond_5

    const/4 v1, 0x1

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    :goto_1
    invoke-direct {v9, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->drawLabels(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;Z)V

    .line 274
    return-void

    .line 253
    .end local v13    # "current":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$TracePoint;
    .end local v14    # "mapAsset":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIMapAsset;
    .end local v15    # "mapBitmap":Landroid/graphics/Bitmap;
    :cond_6
    :goto_2
    return-void

    .line 231
    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView$RenderState;
    .end local v11    # "live":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveState;
    .end local v12    # "content":Landroid/graphics/RectF;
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

    .line 630
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 631
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v0

    .line 702
    const/4 v2, 0x0

    .line 631
    .local v2, "$i$a$-synchronized-BreathOfFireIIITrackingView$onTouchEvent$battle$1":I
    :try_start_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->liveBattle:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v2    # "$i$a$-synchronized-BreathOfFireIIITrackingView$onTouchEvent$battle$1":I
    monitor-exit v0

    move-object v0, v3

    .line 632
    .local v0, "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v1, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIIBattleDexPanel;->isEnemySwitchHit(FF)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 633
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->selectedEnemyIndex:I

    add-int/2addr v2, v1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;->getEnemies()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v2, v3

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->selectedEnemyIndex:I

    .line 634
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->invalidate()V

    .line 635
    return v1

    .line 631
    .end local v0    # "battle":Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIILiveBattle;
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 638
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 639
    .local v0, "scaled":Z
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/BreathOfFireIIITrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v2, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    .line 640
    .local v2, "gestured":Z
    if-nez v0, :cond_2

    if-nez v2, :cond_2

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method public setHudEmbedded(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 33
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->setHudEmbedded(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;Z)V

    return-void
.end method
