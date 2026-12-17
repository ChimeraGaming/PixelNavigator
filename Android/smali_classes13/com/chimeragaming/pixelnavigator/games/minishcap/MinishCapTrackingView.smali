.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
.super Landroid/view/View;
.source "MinishCapTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMinishCapTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MinishCapTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,634:1\n1#2:635\n1557#3:636\n1628#3,3:637\n1663#3,8:640\n1557#3:648\n1628#3,3:649\n1628#3,3:652\n1863#3,2:662\n1628#3,3:664\n827#3:667\n855#3,2:668\n1663#3,8:670\n1053#3:678\n1863#3,2:679\n827#3:681\n855#3,2:682\n1863#3,2:684\n1863#3,2:686\n1782#3,4:688\n1782#3,4:692\n1782#3,4:696\n1863#3,2:700\n1663#3,8:702\n1863#3,2:710\n1755#3,3:712\n487#4,7:655\n*S KotlinDebug\n*F\n+ 1 MinishCapTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView\n*L\n233#1:636\n233#1:637,3\n234#1:640,8\n246#1:648\n246#1:649,3\n248#1:652,3\n450#1:662,2\n463#1:664,3\n464#1:667\n464#1:668,2\n465#1:670,8\n466#1:678\n467#1:679,2\n474#1:681\n474#1:682,2\n474#1:684,2\n475#1:686,2\n561#1:688,4\n563#1:692,4\n564#1:696,4\n605#1:700,2\n379#1:702,8\n379#1:710,2\n402#1:712,3\n252#1:655,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00fe\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0006\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u0000 }2\u00020\u00012\u00020\u0002:\u0003}~\u007fB\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0006\u0010N\u001a\u00020:J\u0008\u0010O\u001a\u00020PH\u0002J \u0010Q\u001a\u00020P2\u0006\u0010R\u001a\u00020\"2\u0006\u0010S\u001a\u0002012\u0006\u0010T\u001a\u00020&H\u0002J(\u0010U\u001a\u00020P2\u0006\u0010R\u001a\u00020\"2\u0006\u0010S\u001a\u0002012\u0006\u0010T\u001a\u00020&2\u0006\u0010V\u001a\u000205H\u0002J\u0018\u0010W\u001a\u00020:2\u0006\u0010S\u001a\u0002012\u0006\u0010T\u001a\u00020&H\u0002J\u0010\u0010X\u001a\u00020P2\u0006\u0010Y\u001a\u00020$H\u0002J\u0018\u0010Z\u001a\u0002052\u0006\u0010V\u001a\u0002052\u0006\u0010[\u001a\u000205H\u0002J\u0010\u0010\\\u001a\u00020P2\u0006\u0010]\u001a\u00020^H\u0014J:\u0010_\u001a\u00020P2\u0006\u0010]\u001a\u00020^2\u0006\u0010`\u001a\u00020a2\u0008\u0010b\u001a\u0004\u0018\u00010)2\u0006\u0010c\u001a\u00020C2\u0006\u0010d\u001a\u00020C2\u0006\u0010e\u001a\u00020CH\u0002J0\u0010f\u001a\u00020P2\u0006\u0010]\u001a\u00020^2\u0006\u0010g\u001a\u00020h2\u0006\u0010c\u001a\u00020C2\u0006\u0010d\u001a\u00020C2\u0006\u0010e\u001a\u00020CH\u0002J:\u0010i\u001a\u00020P2\u0006\u0010]\u001a\u00020^2\u0006\u0010j\u001a\u00020k2\u0008\u0010b\u001a\u0004\u0018\u00010)2\u0006\u0010c\u001a\u00020C2\u0006\u0010d\u001a\u00020C2\u0006\u0010e\u001a\u00020CH\u0002J(\u0010l\u001a\u00020P2\u0006\u0010]\u001a\u00020^2\u0006\u0010m\u001a\u00020C2\u0006\u0010n\u001a\u00020C2\u0006\u0010e\u001a\u00020CH\u0002J\u0018\u0010o\u001a\u00020P2\u0006\u0010]\u001a\u00020^2\u0006\u0010p\u001a\u00020AH\u0002J\u0008\u0010q\u001a\u00020rH\u0016J\u0010\u0010s\u001a\u00020:2\u0006\u0010t\u001a\u00020uH\u0016J(\u0010v\u001a\u00020P2\u0006\u0010w\u001a\u0002052\u0006\u0010x\u001a\u0002052\u0006\u0010y\u001a\u0002052\u0006\u0010z\u001a\u000205H\u0014J\u0008\u0010{\u001a\u00020PH\u0002J\u0010\u0010{\u001a\u00020P2\u0006\u0010R\u001a\u00020\"H\u0002J\u0008\u0010|\u001a\u00020PH\u0014R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0012\u001a\n \u0014*\u0004\u0018\u00010\u00130\u0013X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0015R\u0018\u0010\u0016\u001a\n \u0014*\u0004\u0018\u00010\u00170\u0017X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0018R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\'\u001a\u000e\u0012\u0004\u0012\u00020&\u0012\u0004\u0012\u00020)0(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010*\u001a\u0008\u0012\u0004\u0012\u00020,0+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010-\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R*\u0010/\u001a\u001e\u0012\u0004\u0012\u000201\u0012\u0004\u0012\u00020$00j\u000e\u0012\u0004\u0012\u000201\u0012\u0004\u0012\u00020$`2X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u00103\u001a\u0004\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00108\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020&X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u000101X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010H\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010I\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020KX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010L\u001a\u00020MX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0080\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "mapClient",
        "reader",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;",
        "mapDecoder",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;",
        "actorSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;",
        "roomActorCache",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "kotlin.jvm.PlatformType",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "mapWorker",
        "Ljava/util/concurrent/ExecutorService;",
        "Ljava/util/concurrent/ExecutorService;",
        "mapWorkInFlight",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "entryGeneration",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "roomStateLock",
        "",
        "paint",
        "Landroid/graphics/Paint;",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "mapBitmap",
        "Landroid/graphics/Bitmap;",
        "mapBitmapGeneration",
        "",
        "actorSprites",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
        "livePieces",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
        "renderFrame",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;",
        "roomBitmaps",
        "Ljava/util/LinkedHashMap;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;",
        "Lkotlin/collections/LinkedHashMap;",
        "mapIdentity",
        "mapDynamicSignature",
        "",
        "mapContentFingerprint",
        "nextMapFingerprintAt",
        "nextMapDecodeAt",
        "mapConfirmedForEntry",
        "",
        "roomReloadPending",
        "diagnosticPoll",
        "lastHeaderCheckAt",
        "confirmedHeader",
        "detected",
        "message",
        "",
        "zoom",
        "",
        "panX",
        "panY",
        "followIdentity",
        "followedPlayerX",
        "followedPlayerY",
        "recenterOnPlayer",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "hasDetectedGame",
        "poll",
        "",
        "scheduleMapFingerprint",
        "live",
        "identity",
        "generation",
        "scheduleMapDecode",
        "chestSignature",
        "mapResultIsCurrentLocked",
        "retireBitmapWhenUnused",
        "bitmap",
        "mapSignature",
        "contentFingerprint",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawCollectible",
        "collectible",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
        "rendered",
        "left",
        "top",
        "s",
        "drawChest",
        "chest",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
        "drawActor",
        "actor",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "drawPlayer",
        "x",
        "y",
        "drawMessage",
        "text",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "onSizeChanged",
        "w",
        "h",
        "oldw",
        "oldh",
        "clampPan",
        "onDetachedFromWindow",
        "Companion",
        "LiveRenderFrame",
        "RoomIdentity",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$Companion;

.field public static final LINKS_HOUSE_AREA:I = 0x22
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final LINKS_HOUSE_ROOM:I = 0x11
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_DECODE_RETRY_MS:J = 0x40L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAP_FINGERPRINT_INTERVAL_MS:J = 0xfaL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NO_GENERATION:J = -0x1L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_BITMAP_CACHE_SIZE:I = 0xc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final actorSpriteReader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

.field private volatile actorSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private confirmedHeader:Z

.field private volatile detected:Z

.field private diagnosticPoll:I

.field private final entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

.field private followIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

.field private followedPlayerX:I

.field private followedPlayerY:I

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private lastHeaderCheckAt:J

.field private volatile livePieces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private volatile mapBitmapGeneration:J

.field private final mapClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private volatile mapConfirmedForEntry:Z

.field private volatile mapContentFingerprint:I

.field private final mapDecoder:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;

.field private volatile mapDynamicSignature:I

.field private volatile mapIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

.field private final mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mapWorker:Ljava/util/concurrent/ExecutorService;

.field private volatile message:Ljava/lang/String;

.field private volatile nextMapDecodeAt:J

.field private volatile nextMapFingerprintAt:J

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final reader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

.field private volatile recenterOnPlayer:Z

.field private volatile renderFrame:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

.field private final roomActorCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

.field private final roomBitmaps:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile roomReloadPending:Z

.field private final roomStateLock:Ljava/lang/Object;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private volatile state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field private zoom:F


# direct methods
.method public static synthetic $r8$lambda$KuPpqtkgNpqapZ1xyN-yHkhNxHA(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->scheduleMapFingerprint$lambda$15(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$QsPVm9kNTafHsRGJ3cPWBCM-1c8(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$YDHLaNypP6lq2G4UWwvIV6ioIGk(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->retireBitmapWhenUnused$lambda$23(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YMH_QUrXmKGRFfvyGOV11e64zJE(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->poll$lambda$12$lambda$4(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$flj8dY6x0wkX1-GS54rkjIRDSws(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;JI)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->scheduleMapDecode$lambda$20(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;JI)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 24
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v1, v2, v3, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

    .line 26
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDecoder:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSpriteReader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    .line 28
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

    const/4 v4, 0x1

    invoke-direct {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomActorCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

    .line 29
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 30
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorker:Ljava/util/concurrent/ExecutorService;

    .line 31
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 32
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    .line 33
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    .line 37
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmapGeneration:J

    .line 38
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSprites:Ljava/util/Map;

    .line 39
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->livePieces:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/util/LinkedHashMap;

    const/16 v1, 0xc

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v2, v4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    .line 43
    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDynamicSignature:I

    .line 44
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapContentFingerprint:I

    .line 53
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    .line 58
    const-string v1, "Waiting for The Minish Cap"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    .line 59
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    .line 63
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followedPlayerX:I

    .line 64
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followedPlayerY:I

    .line 67
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V

    check-cast v1, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 88
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$gestureDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V

    check-cast v1, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 108
    nop

    .line 109
    const/16 v0, 0xe

    const/16 v1, 0x16

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->setBackgroundColor(I)V

    .line 110
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V

    const-wide/16 v5, 0x10

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 111
    nop

    .line 22
    return-void
.end method

.method public static final synthetic access$clampPan(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    .line 22
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->clampPan()V

    return-void
.end method

.method public static final synthetic access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    return v0
.end method

.method public static final synthetic access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    return v0
.end method

.method public static final synthetic access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    return v0
.end method

.method public static final synthetic access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "<set-?>"    # F

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    return-void
.end method

.method public static final synthetic access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "<set-?>"    # F

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    return-void
.end method

.method public static final synthetic access$setRecenterOnPlayer$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Z)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "<set-?>"    # Z

    .line 22
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->recenterOnPlayer:Z

    return-void
.end method

.method public static final synthetic access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "<set-?>"    # F

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    return-void
.end method

.method private final clampPan()V
    .locals 1

    .line 586
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    if-nez v0, :cond_0

    return-void

    .line 587
    .local v0, "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    :cond_0
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->clampPan(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)V

    .line 588
    return-void
.end method

.method private final clampPan(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)V
    .locals 6
    .param p1, "live"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 591
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 592
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 593
    .local v0, "fitScale":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 594
    .local v1, "excessX":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v0

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    mul-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    div-float/2addr v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 595
    .local v2, "excessY":F
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    neg-float v4, v1

    invoke-static {v3, v4, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    .line 596
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    neg-float v4, v2

    invoke-static {v3, v4, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    .line 597
    return-void

    .line 591
    .end local v0    # "fitScale":F
    .end local v1    # "excessX":F
    .end local v2    # "excessY":F
    :cond_1
    :goto_0
    return-void
.end method

.method private final drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;FFF)V
    .locals 7
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "actor"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .param p3, "rendered"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .param p4, "left"    # F
    .param p5, "top"    # F
    .param p6, "s"    # F

    .line 530
    const/4 v0, 0x0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 531
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    :goto_0
    if-eqz p3, :cond_1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 532
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 533
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v2

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getOffsetX()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v2, p6

    add-float/2addr v2, p4

    .line 534
    .local v2, "spriteLeft":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v3

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getOffsetY()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    mul-float/2addr v3, p6

    add-float/2addr v3, p5

    .line 535
    .local v3, "spriteTop":F
    new-instance v4, Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, p6

    add-float/2addr v5, v2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, p6

    add-float/2addr v6, v3

    invoke-direct {v4, v2, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v4, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 537
    .end local v2    # "spriteLeft":F
    .end local v3    # "spriteTop":F
    :cond_1
    return-void
.end method

.method private final drawChest(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;FFF)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "chest"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "s"    # F

    .line 506
    move-object v0, p0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;->getX()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p5

    add-float/2addr v1, p3

    .line 507
    .local v1, "cx":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;->getY()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p5

    add-float v2, p4, v2

    .line 508
    .local v2, "cy":F
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 509
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v5, p5, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 510
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, -0x100

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 511
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;->getBig()Z

    move-result v3

    if-eqz v3, :cond_0

    const/high16 v3, 0x41700000    # 15.0f

    goto :goto_0

    :cond_0
    const/high16 v3, 0x41300000    # 11.0f

    :goto_0
    mul-float v3, v3, p5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x78

    div-long/2addr v4, v6

    const/4 v6, 0x7

    int-to-long v6, v6

    rem-long/2addr v4, v6

    long-to-float v4, v4

    mul-float v4, v4, p5

    add-float/2addr v3, v4

    .line 512
    .local v3, "pulse":F
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    move-object v11, p1

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 513
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0xd2

    const/16 v6, 0x28

    const/16 v7, 0xff

    invoke-static {v7, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 514
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 515
    const/4 v4, 0x5

    int-to-float v4, v4

    mul-float v5, v4, p5

    sub-float v6, v1, v5

    const/4 v5, 0x4

    int-to-float v5, v5

    mul-float v7, v5, p5

    sub-float v7, v2, v7

    mul-float v8, v4, p5

    add-float/2addr v8, v1

    mul-float v5, v5, p5

    add-float v9, v2, v5

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 516
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0x37

    const/16 v7, 0x12

    const/16 v8, 0x5f

    invoke-static {v8, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 517
    mul-float v5, v4, p5

    sub-float v6, v1, v5

    const/4 v5, 0x1

    int-to-float v5, v5

    mul-float v7, v5, p5

    sub-float v7, v2, v7

    mul-float v4, v4, p5

    add-float v8, v1, v4

    mul-float v5, v5, p5

    add-float v9, v2, v5

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 518
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 519
    const-wide/16 v4, 0x5a

    invoke-virtual {p0, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->postInvalidateDelayed(J)V

    .line 520
    return-void
.end method

.method private final drawCollectible(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;FFF)V
    .locals 12
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "collectible"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .param p3, "rendered"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .param p4, "left"    # F
    .param p5, "top"    # F
    .param p6, "s"    # F

    .line 486
    move-object v0, p0

    move-object v1, p1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v2

    .line 487
    .local v2, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p6

    add-float v3, p4, v3

    .line 488
    .local v3, "x":F
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, p6

    add-float v4, p5, v4

    .line 489
    .local v4, "y":F
    const/4 v5, 0x0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v5

    .line 490
    .local v6, "bitmap":Landroid/graphics/Bitmap;
    :goto_0
    if-eqz p3, :cond_1

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v7

    if-nez v7, :cond_1

    .line 491
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 492
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v7

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getOffsetX()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    mul-float v7, v7, p6

    add-float v7, p4, v7

    .line 493
    .local v7, "spriteLeft":F
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v8

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getOffsetY()I

    move-result v9

    add-int/2addr v8, v9

    int-to-float v8, v8

    mul-float v8, v8, p6

    add-float v8, p5, v8

    .line 494
    .local v8, "spriteTop":F
    new-instance v9, Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float v10, v10, p6

    add-float/2addr v10, v7

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float v11, v11, p6

    add-float/2addr v11, v8

    invoke-direct {v9, v7, v8, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v5, v9, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 496
    .end local v7    # "spriteLeft":F
    .end local v8    # "spriteTop":F
    :cond_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 497
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40200000    # 2.5f

    mul-float v7, v7, p6

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 498
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getLabel()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Heart Piece"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const/16 v8, 0xff

    if-eqz v7, :cond_2

    const/16 v7, 0x4b

    const/16 v9, 0x96

    goto :goto_1

    :cond_2
    const/16 v7, 0xdc

    const/16 v9, 0x23

    :goto_1
    invoke-static {v8, v7, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 499
    const/high16 v5, 0x41200000    # 10.0f

    mul-float v5, v5, p6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x78

    div-long/2addr v7, v9

    const/4 v9, 0x7

    int-to-long v9, v9

    rem-long/2addr v7, v9

    long-to-float v7, v7

    mul-float v7, v7, p6

    add-float/2addr v5, v7

    .line 500
    .local v5, "pulse":F
    const/4 v7, 0x4

    int-to-float v7, v7

    mul-float v7, v7, p6

    sub-float v7, v4, v7

    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v7, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 501
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 502
    const-wide/16 v7, 0x5a

    invoke-virtual {p0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->postInvalidateDelayed(J)V

    .line 503
    return-void
.end method

.method private final drawMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V
    .locals 3
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "text"    # Ljava/lang/String;

    .line 552
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 553
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 554
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v2, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 555
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 556
    return-void
.end method

.method private final drawPlayer(Landroid/graphics/Canvas;FFF)V
    .locals 5
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "s"    # F

    .line 540
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x8e

    const/16 v2, 0x36

    const/16 v3, 0x28

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 541
    const/4 v0, 0x3

    int-to-float v0, v0

    mul-float v1, v0, p4

    sub-float v1, p3, v1

    const/4 v2, 0x5

    int-to-float v2, v2

    mul-float/2addr v2, p4

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 542
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0xbe

    const/16 v3, 0x8a

    const/16 v4, 0xe0

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 543
    const/4 v1, 0x2

    int-to-float v1, v1

    mul-float/2addr v1, p4

    add-float/2addr v1, p3

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v0, p4

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 544
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 545
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 546
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, p4

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 547
    const/4 v0, 0x7

    int-to-float v0, v0

    mul-float/2addr v0, p4

    const/high16 v1, 0x40e00000    # 7.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 548
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 549
    return-void
.end method

.method private final mapResultIsCurrentLocked(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)Z
    .locals 2
    .param p1, "identity"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .param p2, "generation"    # J

    .line 395
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    cmp-long v0, v0, p2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final mapSignature(II)I
    .locals 1
    .param p1, "chestSignature"    # I
    .param p2, "contentFingerprint"    # I

    .line 408
    mul-int/lit8 v0, p1, 0x1f

    add-int/2addr v0, p2

    return v0
.end method

.method private final poll()V
    .locals 52

    .line 116
    move-object/from16 v7, p0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    .line 117
    .local v8, "pollStarted":J
    nop

    .line 118
    const/4 v10, 0x0

    const/4 v11, 0x1

    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    move-wide v12, v0

    .line 119
    .local v12, "now":J
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->confirmedHeader:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-wide v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->lastHeaderCheckAt:J

    sub-long v2, v12, v2

    const-wide/16 v4, 0x3e8

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    .line 120
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_1

    .line 122
    :cond_0
    iput-wide v12, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->lastHeaderCheckAt:J

    .line 123
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->headerMatches()Ljava/lang/Boolean;

    move-result-object v0

    move-object v2, v0

    .line 635
    .local v2, "match":Ljava/lang/Boolean;
    const/4 v3, 0x0

    .line 123
    .local v3, "$i$a$-also-MinishCapTrackingView$poll$header$1":I
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    iput-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->confirmedHeader:Z

    .end local v2    # "match":Ljava/lang/Boolean;
    .end local v3    # "$i$a$-also-MinishCapTrackingView$poll$header$1":I
    :cond_1
    if-nez v0, :cond_4

    .line 124
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->confirmedHeader:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    .line 635
    .local v2, "it":Z
    const/4 v3, 0x0

    .line 124
    .local v3, "$i$a$-takeIf-MinishCapTrackingView$poll$header$2":I
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    if-eqz v4, :cond_2

    move v2, v11

    goto :goto_0

    :cond_2
    move v2, v10

    .end local v2    # "it":Z
    .end local v3    # "$i$a$-takeIf-MinishCapTrackingView$poll$header$2":I
    :goto_0
    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move-object v0, v1

    .line 119
    :cond_4
    :goto_1
    move-object v14, v0

    .line 126
    .local v14, "header":Ljava/lang/Boolean;
    nop

    .line 127
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 128
    iput-boolean v10, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->detected:Z

    .line 129
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    .line 130
    .local v0, "$i$a$-synchronized-MinishCapTrackingView$poll$1":I
    :try_start_1
    iget-boolean v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    if-nez v3, :cond_5

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 131
    :cond_5
    iput-boolean v11, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    .line 132
    iput-boolean v10, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    .line 133
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    .line 134
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 135
    const-wide/16 v3, -0x1

    iput-wide v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmapGeneration:J

    .line 136
    nop

    .end local v0    # "$i$a$-synchronized-MinishCapTrackingView$poll$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 129
    :try_start_2
    monitor-exit v2

    .line 137
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 138
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSprites:Ljava/util/Map;

    .line 139
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->livePieces:Ljava/util/List;

    .line 140
    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->renderFrame:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    .line 141
    const-string v0, "Start The Minish Cap (USA) in RetroArch"

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_13

    .line 129
    :catchall_0
    move-exception v0

    monitor-exit v2

    .end local v8    # "pollStarted":J
    throw v0

    .line 143
    .restart local v8    # "pollStarted":J
    :cond_6
    if-nez v14, :cond_8

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    if-nez v0, :cond_7

    const-string v0, "Connecting to RetroArch"

    goto :goto_2

    :cond_7
    const-string v0, "Live"

    :goto_2
    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto/16 :goto_13

    .line 144
    :cond_8
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 145
    iput-boolean v11, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->detected:Z

    .line 149
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->snapshotRequests()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSpriteReader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->snapshotRequests()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-wide/16 v3, 0x0

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    move-object v15, v0

    .line 150
    .local v15, "snapshot":Ljava/util/Map;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

    invoke-virtual {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->read(Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    move-object/from16 v22, v0

    .line 151
    .local v22, "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    if-nez v22, :cond_b

    .line 156
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v0, 0x0

    .line 157
    .local v0, "$i$a$-synchronized-MinishCapTrackingView$poll$2":I
    :try_start_3
    iget-boolean v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    if-nez v2, :cond_9

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 158
    :cond_9
    iput-boolean v11, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    .line 159
    iput-boolean v10, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    .line 160
    nop

    .end local v0    # "$i$a$-synchronized-MinishCapTrackingView$poll$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 156
    :try_start_4
    monitor-exit v1

    .line 161
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    if-nez v0, :cond_a

    const-string v0, "Connecting to RetroArch"

    goto :goto_3

    :cond_a
    const-string v0, "Loading full map"

    :goto_3
    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    goto :goto_4

    .line 156
    :catchall_1
    move-exception v0

    monitor-exit v1

    .end local v8    # "pollStarted":J
    throw v0

    .line 163
    .restart local v8    # "pollStarted":J
    :cond_b
    :goto_4
    if-eqz v22, :cond_20

    move-object/from16 v6, v22

    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    const/16 v23, 0x0

    .line 164
    .local v23, "$i$a$-let-MinishCapTrackingView$poll$3":I
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->diagnosticPoll:I

    add-int/2addr v0, v11

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->diagnosticPoll:I

    .line 165
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->diagnosticPoll:I

    rem-int/lit8 v0, v0, 0x1e

    const-wide/32 v24, 0xf4240

    const/16 v4, 0xa

    if-nez v0, :cond_c

    .line 166
    const-string v0, "MinishActors"

    const-string v1, "poll=%dms area=%02X room=%02X origin=%d,%d scroll=%d,%d player=%d,%d actors=%s"

    .line 167
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v8

    div-long v2, v2, v24

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v26

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getScrollX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getScrollY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerX()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    .line 167
    nop

    .line 168
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v34

    .line 167
    nop

    .line 169
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getActors()Ljava/util/List;

    move-result-object v2

    move-object/from16 v35, v2

    check-cast v35, Ljava/lang/Iterable;

    const-string v2, ";"

    move-object/from16 v36, v2

    check-cast v36, Ljava/lang/CharSequence;

    new-instance v41, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda2;

    invoke-direct/range {v41 .. v41}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda2;-><init>()V

    const/16 v42, 0x1e

    const/16 v43, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    invoke-static/range {v35 .. v43}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v35

    filled-new-array/range {v26 .. v35}, [Ljava/lang/Object;

    move-result-object v2

    .line 167
    nop

    .line 166
    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    :cond_c
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    .line 181
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v27

    .line 182
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v28

    .line 183
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v29

    .line 184
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v30

    .line 185
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v31

    .line 186
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v32

    .line 180
    move-object/from16 v26, v0

    invoke-direct/range {v26 .. v32}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;-><init>(IIIIII)V

    move-object v5, v0

    .line 188
    .local v5, "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    const/4 v2, 0x0

    .line 189
    .local v2, "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1":I
    :try_start_5
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-eqz v0, :cond_e

    :try_start_6
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v0, :cond_d

    goto :goto_5

    :cond_d
    move-wide/from16 v26, v12

    goto :goto_6

    .line 188
    .end local v2    # "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1":I
    :catchall_2
    move-exception v0

    move-object/from16 v34, v5

    move-object v10, v6

    move-wide/from16 v26, v12

    move-object/from16 v36, v15

    goto/16 :goto_12

    .line 190
    .restart local v2    # "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1":I
    :cond_e
    :goto_5
    :try_start_7
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v16

    move-wide/from16 v18, v16

    .line 191
    .local v18, "nextGeneration":J
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomActorCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v3

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v4

    invoke-virtual {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;->resetForEntry(II)V

    .line 192
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    monitor-enter v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 635
    const/4 v0, 0x0

    .line 192
    .local v0, "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1$1":I
    :try_start_8
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .end local v0    # "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1$1":I
    :try_start_9
    monitor-exit v3

    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 193
    move-wide/from16 v3, v18

    .end local v18    # "nextGeneration":J
    .local v3, "nextGeneration":J
    iput-wide v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmapGeneration:J

    .line 196
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSprites:Ljava/util/Map;

    .line 197
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->livePieces:Ljava/util/List;

    .line 198
    iput-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    .line 199
    const/high16 v0, -0x80000000

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDynamicSignature:I

    .line 200
    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapContentFingerprint:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 201
    move-wide/from16 v26, v12

    .end local v12    # "now":J
    .local v26, "now":J
    const-wide/16 v11, 0x0

    :try_start_a
    iput-wide v11, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapFingerprintAt:J

    .line 202
    iput-wide v11, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapDecodeAt:J

    .line 203
    iput-boolean v10, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    .line 204
    iput-boolean v10, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    .line 207
    const/4 v11, 0x1

    iput-boolean v11, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->recenterOnPlayer:Z

    .line 209
    .end local v3    # "nextGeneration":J
    :goto_6
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 188
    .end local v2    # "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1":I
    :try_start_b
    monitor-exit v1

    move-wide v11, v3

    .line 217
    .local v11, "generation":J
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    if-eqz v0, :cond_f

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_f

    iget-wide v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapFingerprintAt:J

    cmp-long v0, v26, v0

    if-ltz v0, :cond_f

    .line 218
    const-wide/16 v0, 0xfa

    add-long v0, v26, v0

    iput-wide v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapFingerprintAt:J

    .line 219
    invoke-direct {v7, v6, v5, v11, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->scheduleMapFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)V

    .line 221
    :cond_f
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getChests()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapContentFingerprint:I

    invoke-direct {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapSignature(II)I

    move-result v0

    .line 222
    .local v0, "dynamicSignature":I
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDynamicSignature:I

    if-ne v0, v1, :cond_11

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v1, :cond_10

    goto :goto_7

    :cond_10
    move-object/from16 v34, v5

    move-object/from16 v36, v6

    const/16 v13, 0xa

    goto :goto_8

    :cond_11
    :goto_7
    iget-wide v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapDecodeAt:J

    cmp-long v1, v26, v1

    if-ltz v1, :cond_12

    .line 223
    const-string v1, "Loading full map"

    iput-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    .line 224
    iput-boolean v10, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    .line 225
    const-wide/16 v1, 0x40

    add-long v1, v26, v1

    iput-wide v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapDecodeAt:J

    .line 226
    nop

    .line 227
    nop

    .line 228
    nop

    .line 229
    nop

    .line 230
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getChests()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v17

    .line 226
    move-object/from16 v1, p0

    move-object v2, v6

    move-object v3, v5

    move-object/from16 v34, v5

    const/16 v13, 0xa

    .end local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .local v34, "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    move-wide v4, v11

    move-object/from16 v36, v6

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .local v36, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    move/from16 v6, v17

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->scheduleMapDecode(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;JI)V

    goto :goto_8

    .line 222
    .end local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v36    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    :cond_12
    move-object/from16 v34, v5

    move-object/from16 v36, v6

    const/16 v13, 0xa

    .line 233
    .end local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v36    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    :goto_8
    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getObjects()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getActors()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getCollectibles()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 636
    .local v3, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 637
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_9
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_13

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 638
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v18, "collectible":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/16 v19, 0x0

    .line 233
    .local v19, "$i$a$-map-MinishCapTrackingView$poll$3$allActors$1":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v10

    .line 638
    .end local v18    # "collectible":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v19    # "$i$a$-map-MinishCapTrackingView$poll$3$allActors$1":I
    invoke-interface {v4, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x0

    goto :goto_9

    .line 639
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    :cond_13
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo":I
    check-cast v4, Ljava/util/List;

    .line 636
    nop

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map":I
    check-cast v4, Ljava/lang/Iterable;

    .line 233
    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 234
    nop

    .local v1, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 640
    .local v2, "$i$f$distinctBy":I
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 641
    .local v3, "set$iv":Ljava/util/HashSet;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 642
    .local v4, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_14
    :goto_a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 643
    .local v6, "e$iv":Ljava/lang/Object;
    move-object v10, v6

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v10, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v16, 0x0

    .line 234
    .local v16, "$i$a$-distinctBy-MinishCapTrackingView$poll$3$allActors$2":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v17

    .end local v10    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v16    # "$i$a$-distinctBy-MinishCapTrackingView$poll$3$allActors$2":I
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 643
    nop

    .line 644
    .local v10, "key$iv":Ljava/lang/Object;
    invoke-virtual {v3, v10}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_14

    .line 645
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 647
    .end local v6    # "e$iv":Ljava/lang/Object;
    .end local v10    # "key$iv":Ljava/lang/Object;
    :cond_15
    move-object/from16 v16, v4

    check-cast v16, Ljava/util/List;

    .line 234
    .end local v1    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$distinctBy":I
    .end local v3    # "set$iv":Ljava/util/HashSet;
    .end local v4    # "list$iv":Ljava/util/ArrayList;
    nop

    .line 233
    nop

    .line 238
    .local v16, "allActors":Ljava/util/List;
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 239
    .local v1, "spriteStarted":J
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSpriteReader:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;

    .line 240
    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getScrollX()I

    move-result v17

    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getScrollY()I

    move-result v18

    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v19

    invoke-virtual/range {v36 .. v36}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v20

    .line 241
    nop

    .line 239
    move-object v4, v15

    .end local v15    # "snapshot":Ljava/util/Map;
    .local v4, "snapshot":Ljava/util/Map;
    move-object v15, v3

    move-object/from16 v21, v4

    invoke-virtual/range {v15 .. v21}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;->readFrame(Ljava/util/List;IIIILjava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;

    move-result-object v3

    .line 243
    .local v3, "spriteFrame":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomActorCache:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;->getActorBitmaps()Ljava/util/Map;

    move-result-object v6

    move-object/from16 v10, v36

    .end local v36    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    invoke-virtual {v5, v10, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;->reconcile(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;

    move-result-object v5

    .line 245
    .local v5, "resolvedActors":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v6

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getObjects()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v15

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getActors()Ljava/util/List;

    move-result-object v15

    check-cast v15, Ljava/lang/Iterable;

    invoke-static {v6, v15}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    .line 246
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v15

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getCollectibles()Ljava/util/List;

    move-result-object v15

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 648
    .local v17, "$i$f$map":I
    new-instance v13, Ljava/util/ArrayList;

    move/from16 v19, v0

    const/16 v0, 0xa

    .end local v0    # "dynamicSignature":I
    .local v19, "dynamicSignature":I
    invoke-static {v15, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v13, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v13, Ljava/util/Collection;

    move-object v0, v13

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v15

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 649
    .local v18, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_b
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_16

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .line 650
    .local v21, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v28, v21

    check-cast v28, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v28, "collectible":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/16 v29, 0x0

    .line 246
    .local v29, "$i$a$-map-MinishCapTrackingView$poll$3$resolvedActive$1":I
    move-object/from16 v36, v4

    .end local v4    # "snapshot":Ljava/util/Map;
    .local v36, "snapshot":Ljava/util/Map;
    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v4

    .line 650
    .end local v28    # "collectible":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v29    # "$i$a$-map-MinishCapTrackingView$poll$3$resolvedActive$1":I
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v36

    goto :goto_b

    .line 651
    .end local v21    # "item$iv$iv":Ljava/lang/Object;
    .end local v36    # "snapshot":Ljava/util/Map;
    .restart local v4    # "snapshot":Ljava/util/Map;
    :cond_16
    move-object/from16 v36, v4

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "snapshot":Ljava/util/Map;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$mapTo":I
    .restart local v36    # "snapshot":Ljava/util/Map;
    check-cast v0, Ljava/util/List;

    .line 648
    nop

    .end local v15    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    check-cast v0, Ljava/lang/Iterable;

    .line 245
    invoke-static {v6, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    .line 247
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v4

    .line 245
    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 248
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v0, "$this$mapTo$iv":Ljava/lang/Iterable;
    .local v4, "destination$iv":Ljava/util/Collection;
    const/4 v6, 0x0

    .line 652
    .local v6, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_c
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_17

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 653
    .local v15, "item$iv":Ljava/lang/Object;
    move-object/from16 v17, v15

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v17, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v18, 0x0

    .line 248
    .local v18, "$i$a$-mapTo-MinishCapTrackingView$poll$3$resolvedActive$2":I
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v20

    move-object/from16 v17, v0

    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$a$-mapTo-MinishCapTrackingView$poll$3$resolvedActive$2":I
    .local v17, "$this$mapTo$iv":Ljava/lang/Iterable;
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 653
    invoke-interface {v4, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v17

    goto :goto_c

    .line 654
    .end local v15    # "item$iv":Ljava/lang/Object;
    .end local v17    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .restart local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    :cond_17
    move-object/from16 v17, v0

    .line 248
    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv":Ljava/util/Collection;
    .end local v6    # "$i$f$mapTo":I
    move-object v0, v4

    check-cast v0, Ljava/util/HashSet;

    .line 244
    nop

    .line 252
    .local v0, "resolvedActive":Ljava/util/HashSet;
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSprites:Ljava/util/Map;

    .local v4, "$this$filterKeys$iv":Ljava/util/Map;
    const/4 v6, 0x0

    .line 655
    .local v6, "$i$f$filterKeys":I
    new-instance v13, Ljava/util/LinkedHashMap;

    invoke-direct {v13}, Ljava/util/LinkedHashMap;-><init>()V

    .line 656
    .local v13, "result$iv":Ljava/util/LinkedHashMap;
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_d
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1b

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/util/Map$Entry;

    .line 657
    .local v17, "entry$iv":Ljava/util/Map$Entry;
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->longValue()J

    move-result-wide v20

    .local v20, "address":J
    const/16 v18, 0x0

    .line 253
    .local v18, "$i$a$-filterKeys-MinishCapTrackingView$poll$3$resolvedSpriteMap$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v28

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v28

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v28

    cmp-long v28, v20, v28

    if-nez v28, :cond_18

    move-object/from16 v28, v4

    .end local v4    # "$this$filterKeys$iv":Ljava/util/Map;
    .local v28, "$this$filterKeys$iv":Ljava/util/Map;
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    const/4 v4, 0x1

    goto :goto_e

    .end local v28    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v4    # "$this$filterKeys$iv":Ljava/util/Map;
    :cond_18
    move-object/from16 v28, v4

    .end local v4    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v28    # "$this$filterKeys$iv":Ljava/util/Map;
    :cond_19
    const/4 v4, 0x0

    .line 657
    .end local v18    # "$i$a$-filterKeys-MinishCapTrackingView$poll$3$resolvedSpriteMap$1":I
    .end local v20    # "address":J
    :goto_e
    if-eqz v4, :cond_1a

    .line 658
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v18, v0

    .end local v0    # "resolvedActive":Ljava/util/HashSet;
    .local v18, "resolvedActive":Ljava/util/HashSet;
    invoke-interface/range {v17 .. v17}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v13, v4, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, v18

    move-object/from16 v4, v28

    goto :goto_d

    .line 657
    .end local v18    # "resolvedActive":Ljava/util/HashSet;
    .restart local v0    # "resolvedActive":Ljava/util/HashSet;
    :cond_1a
    move-object/from16 v18, v0

    .end local v0    # "resolvedActive":Ljava/util/HashSet;
    .restart local v18    # "resolvedActive":Ljava/util/HashSet;
    move-object/from16 v4, v28

    goto :goto_d

    .line 661
    .end local v17    # "entry$iv":Ljava/util/Map$Entry;
    .end local v18    # "resolvedActive":Ljava/util/HashSet;
    .end local v28    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v0    # "resolvedActive":Ljava/util/HashSet;
    .restart local v4    # "$this$filterKeys$iv":Ljava/util/Map;
    :cond_1b
    move-object/from16 v18, v0

    move-object/from16 v28, v4

    .end local v0    # "resolvedActive":Ljava/util/HashSet;
    .end local v4    # "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v18    # "resolvedActive":Ljava/util/HashSet;
    .restart local v28    # "$this$filterKeys$iv":Ljava/util/Map;
    move-object v0, v13

    check-cast v0, Ljava/util/Map;

    .line 254
    .end local v6    # "$i$f$filterKeys":I
    .end local v13    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v28    # "$this$filterKeys$iv":Ljava/util/Map;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getSprites()Ljava/util/Map;

    move-result-object v4

    .line 252
    invoke-static {v0, v4}, Lkotlin/collections/MapsKt;->plus(Ljava/util/Map;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 255
    .local v0, "resolvedSpriteMap":Ljava/util/Map;
    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->actorSprites:Ljava/util/Map;

    .line 256
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v4

    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    .line 257
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;->getScenery()Ljava/util/List;

    move-result-object v4

    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->livePieces:Ljava/util/List;

    .line 261
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    .line 262
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v29

    .line 263
    nop

    .line 264
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;->getScenery()Ljava/util/List;

    move-result-object v31

    .line 265
    nop

    .line 261
    move-object/from16 v28, v4

    move-object/from16 v30, v0

    move-wide/from16 v32, v11

    invoke-direct/range {v28 .. v33}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Ljava/util/Map;Ljava/util/List;J)V

    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->renderFrame:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    .line 267
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->diagnosticPoll:I

    rem-int/lit8 v4, v4, 0x1e

    if-nez v4, :cond_1d

    .line 269
    const-string v4, "MinishPerf"

    .line 270
    const-string v6, "total=%dms sprites=%dms rendered=%d/%d scenery=%d player=s%d:f%d:x%d:y%d:z%d:o%d,%d:e%d:bpp%d"

    .line 271
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v20

    sub-long v20, v20, v8

    div-long v20, v20, v24

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v38

    .line 272
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v20

    sub-long v20, v20, v1

    div-long v20, v20, v24

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v39

    .line 271
    nop

    .line 273
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;->getActorBitmaps()Ljava/util/Map;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Map;->size()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v40

    .line 271
    nop

    .line 274
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    .line 271
    nop

    .line 275
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;->getScenery()Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    .line 271
    nop

    .line 276
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    .line 271
    nop

    .line 277
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v44

    .line 271
    nop

    .line 278
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v45

    .line 271
    nop

    .line 279
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v46

    .line 271
    nop

    .line 280
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getZ()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v47

    .line 271
    nop

    .line 281
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v48

    .line 271
    nop

    .line 282
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteOffsetY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v49

    .line 271
    nop

    .line 283
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v50

    .line 271
    nop

    .line 284
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getEightBpp()Z

    move-result v13

    if-eqz v13, :cond_1c

    const/16 v13, 0x8

    goto :goto_f

    :cond_1c
    const/4 v13, 0x4

    :goto_f
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    filled-new-array/range {v38 .. v51}, [Ljava/lang/Object;

    move-result-object v13

    .line 271
    nop

    .line 270
    const/16 v15, 0xe

    invoke-static {v13, v15}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v13

    invoke-static {v6, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v13, "format(...)"

    invoke-static {v6, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    invoke-static {v4, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    :cond_1d
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1f

    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    if-nez v4, :cond_1e

    goto :goto_10

    :cond_1e
    const-string v4, "Live"

    goto :goto_11

    :cond_1f
    :goto_10
    const-string v4, "Loading full map"

    :goto_11
    iput-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    .line 289
    nop

    .end local v0    # "resolvedSpriteMap":Ljava/util/Map;
    .end local v1    # "spriteStarted":J
    .end local v3    # "spriteFrame":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$SceneFrame;
    .end local v5    # "resolvedActors":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$Resolution;
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v11    # "generation":J
    .end local v16    # "allActors":Ljava/util/List;
    .end local v18    # "resolvedActive":Ljava/util/HashSet;
    .end local v19    # "dynamicSignature":I
    .end local v23    # "$i$a$-let-MinishCapTrackingView$poll$3":I
    .end local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 163
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    goto :goto_13

    .line 188
    .end local v36    # "snapshot":Ljava/util/Map;
    .local v5, "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .local v15, "snapshot":Ljava/util/Map;
    .restart local v23    # "$i$a$-let-MinishCapTrackingView$poll$3":I
    :catchall_3
    move-exception v0

    move-object/from16 v34, v5

    move-object v10, v6

    move-object/from16 v36, v15

    .end local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v15    # "snapshot":Ljava/util/Map;
    .restart local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v36    # "snapshot":Ljava/util/Map;
    goto :goto_12

    .line 192
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v26    # "now":J
    .end local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v36    # "snapshot":Ljava/util/Map;
    .local v2, "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1":I
    .restart local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v12    # "now":J
    .restart local v15    # "snapshot":Ljava/util/Map;
    .local v18, "nextGeneration":J
    :catchall_4
    move-exception v0

    move-object/from16 v34, v5

    move-object v10, v6

    move-wide/from16 v26, v12

    move-object/from16 v36, v15

    move-wide/from16 v4, v18

    .end local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v12    # "now":J
    .end local v15    # "snapshot":Ljava/util/Map;
    .end local v18    # "nextGeneration":J
    .local v4, "nextGeneration":J
    .restart local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v26    # "now":J
    .restart local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v36    # "snapshot":Ljava/util/Map;
    :try_start_c
    monitor-exit v3

    .end local v8    # "pollStarted":J
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v14    # "header":Ljava/lang/Boolean;
    .end local v22    # "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v23    # "$i$a$-let-MinishCapTrackingView$poll$3":I
    .end local v26    # "now":J
    .end local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v36    # "snapshot":Ljava/util/Map;
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 188
    .end local v2    # "$i$a$-synchronized-MinishCapTrackingView$poll$3$generation$1":I
    .end local v4    # "nextGeneration":J
    .restart local v8    # "pollStarted":J
    .restart local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v14    # "header":Ljava/lang/Boolean;
    .restart local v22    # "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v23    # "$i$a$-let-MinishCapTrackingView$poll$3":I
    .restart local v26    # "now":J
    .restart local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v36    # "snapshot":Ljava/util/Map;
    :catchall_5
    move-exception v0

    goto :goto_12

    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v26    # "now":J
    .end local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v36    # "snapshot":Ljava/util/Map;
    .restart local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v12    # "now":J
    .restart local v15    # "snapshot":Ljava/util/Map;
    :catchall_6
    move-exception v0

    move-object/from16 v34, v5

    move-object v10, v6

    move-wide/from16 v26, v12

    move-object/from16 v36, v15

    .end local v5    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v12    # "now":J
    .end local v15    # "snapshot":Ljava/util/Map;
    .restart local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local v26    # "now":J
    .restart local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local v36    # "snapshot":Ljava/util/Map;
    :goto_12
    :try_start_d
    monitor-exit v1

    .end local v8    # "pollStarted":J
    throw v0

    .line 163
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local v23    # "$i$a$-let-MinishCapTrackingView$poll$3":I
    .end local v26    # "now":J
    .end local v34    # "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local v36    # "snapshot":Ljava/util/Map;
    .restart local v8    # "pollStarted":J
    .restart local v12    # "now":J
    .restart local v15    # "snapshot":Ljava/util/Map;
    :cond_20
    move-wide/from16 v26, v12

    move-object/from16 v36, v15

    .line 126
    .end local v12    # "now":J
    .end local v14    # "header":Ljava/lang/Boolean;
    .end local v15    # "snapshot":Ljava/util/Map;
    .end local v22    # "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    :goto_13
    goto :goto_15

    .restart local v12    # "now":J
    .restart local v14    # "header":Ljava/lang/Boolean;
    :cond_21
    move-wide/from16 v26, v12

    .end local v12    # "now":J
    .restart local v26    # "now":J
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    .end local v8    # "pollStarted":J
    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0

    .line 292
    .end local v14    # "header":Ljava/lang/Boolean;
    .end local v26    # "now":J
    .restart local v8    # "pollStarted":J
    :catch_0
    move-exception v0

    move-object v1, v0

    .line 293
    .local v1, "error":Ljava/lang/Exception;
    const-string v0, "MinishTracker"

    const-string v2, "Live poll failed"

    move-object v3, v1

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v0, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v0, 0x0

    .line 295
    .local v0, "$i$a$-synchronized-MinishCapTrackingView$poll$4":I
    :try_start_e
    iget-boolean v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    if-nez v3, :cond_22

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 296
    :cond_22
    const/4 v3, 0x1

    iput-boolean v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomReloadPending:Z

    .line 297
    const/4 v3, 0x0

    iput-boolean v3, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    .line 298
    nop

    .end local v0    # "$i$a$-synchronized-MinishCapTrackingView$poll$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 294
    monitor-exit v2

    .line 302
    nop

    .line 303
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    if-nez v0, :cond_23

    const-string v0, "Reconnecting to RetroArch"

    goto :goto_14

    .line 304
    :cond_23
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    if-nez v0, :cond_24

    const-string v0, "Loading full map"

    goto :goto_14

    .line 305
    :cond_24
    const-string v0, "Live"

    .line 302
    :goto_14
    iput-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    .line 308
    .end local v1    # "error":Ljava/lang/Exception;
    :goto_15
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->postInvalidate()V

    .line 309
    return-void

    .line 294
    .restart local v1    # "error":Ljava/lang/Exception;
    :catchall_7
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method private static final poll$lambda$12$lambda$4(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Ljava/lang/CharSequence;
    .locals 19
    .param p0, "actor"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    const-string v0, "actor"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 170
    nop

    .line 171
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getType2()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 172
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getDelayedTimer()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "-"

    :cond_1
    move-object v9, v0

    .line 171
    nop

    .line 172
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 171
    nop

    .line 172
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 171
    nop

    .line 173
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getSpriteIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 171
    nop

    .line 173
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getFrameIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 171
    nop

    .line 173
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getVramTile()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 171
    nop

    .line 174
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getPaletteBank()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 171
    nop

    .line 174
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getExtraSpriteIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    .line 171
    nop

    .line 175
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getGraphicsInitialized()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 171
    nop

    .line 175
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getDrawMode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    filled-new-array/range {v4 .. v18}, [Ljava/lang/Object;

    move-result-object v0

    .line 171
    nop

    .line 170
    const/16 v2, 0xf

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%X:k%d:i%d:t%d:t2%d:tm%s:p%d,%d:s%d:f%d:v%d:pal%d:e%d:g%d:d%d"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "format(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    .line 176
    return-object v0
.end method

.method private final retireBitmapWhenUnused(Landroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .line 401
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 405
    return-void
.end method

.method private static final retireBitmapWhenUnused$lambda$23(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Landroid/graphics/Bitmap;)V
    .locals 10
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "$bitmap"    # Landroid/graphics/Bitmap;

    .line 402
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 635
    const/4 v1, 0x0

    .line 402
    .local v1, "$i$a$-synchronized-MinishCapTrackingView$retireBitmapWhenUnused$1$stillCached$1":I
    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    const-string v3, "<get-values>(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 712
    .local v3, "$i$f$any":I
    instance-of v4, v2, Ljava/util/Collection;

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 713
    :cond_0
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .local v7, "it":Landroid/graphics/Bitmap;
    const/4 v8, 0x0

    .line 402
    .local v8, "$i$a$-any-MinishCapTrackingView$retireBitmapWhenUnused$1$stillCached$1$1":I
    const/4 v9, 0x1

    if-ne v7, p1, :cond_2

    move v7, v9

    goto :goto_0

    :cond_2
    move v7, v5

    .line 713
    .end local v7    # "it":Landroid/graphics/Bitmap;
    .end local v8    # "$i$a$-any-MinishCapTrackingView$retireBitmapWhenUnused$1$stillCached$1$1":I
    :goto_0
    if-eqz v7, :cond_1

    move v5, v9

    goto :goto_1

    .line 714
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 402
    .end local v2    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_1
    nop

    .end local v1    # "$i$a$-synchronized-MinishCapTrackingView$retireBitmapWhenUnused$1$stillCached$1":I
    monitor-exit v0

    move v0, v5

    .line 403
    .local v0, "stillCached":Z
    if-nez v0, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eq v1, p1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 404
    :cond_4
    return-void

    .line 402
    .end local v0    # "stillCached":Z
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private final scheduleMapDecode(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;JI)V
    .locals 10
    .param p1, "live"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "identity"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .param p3, "generation"    # J
    .param p5, "chestSignature"    # I

    .line 345
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 346
    :cond_0
    nop

    .line 347
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda1;

    move-object v3, v1

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-wide v7, p3

    move v9, p5

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;JI)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 388
    :catch_0
    move-exception v0

    .line 389
    .local v0, "error":Ljava/lang/RuntimeException;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 390
    const-string v1, "Could not schedule full-map decode"

    move-object v2, v0

    check-cast v2, Ljava/lang/Throwable;

    const-string v3, "MinishMap"

    invoke-static {v3, v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 392
    .end local v0    # "error":Ljava/lang/RuntimeException;
    :goto_0
    return-void
.end method

.method private static final scheduleMapDecode$lambda$20(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;JI)V
    .locals 18
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "$live"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "$identity"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .param p3, "$generation"    # J
    .param p5, "$chestSignature"    # I

    .line 348
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    .line 349
    const/4 v5, 0x0

    :try_start_0
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDecoder:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-object/from16 v6, p1

    :try_start_1
    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->decode(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-nez v0, :cond_0

    .line 385
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 349
    return-void

    :cond_0
    move-object v7, v0

    .line 350
    .local v7, "decoded":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    const/4 v8, 0x0

    .line 351
    .local v8, "published":Z
    :try_start_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    .line 352
    .local v9, "retired":Ljava/util/ArrayList;
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    monitor-enter v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 v11, 0x0

    .line 353
    .local v11, "$i$a$-synchronized-MinishCapTrackingView$scheduleMapDecode$1$1":I
    :try_start_3
    invoke-direct {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapResultIsCurrentLocked(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 354
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    monitor-enter v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/4 v0, 0x0

    .line 355
    .local v0, "$i$a$-synchronized-MinishCapTrackingView$scheduleMapDecode$1$1$1":I
    :try_start_4
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v14

    invoke-virtual {v13, v2, v14}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    if-eqz v13, :cond_2

    .local v13, "previous":Landroid/graphics/Bitmap;
    const/4 v14, 0x0

    .line 356
    .local v14, "$i$a$-let-MinishCapTrackingView$scheduleMapDecode$1$1$1$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v15

    if-eq v13, v15, :cond_1

    move-object v15, v9

    check-cast v15, Ljava/util/Collection;

    invoke-interface {v15, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 357
    :cond_1
    nop

    .line 355
    .end local v13    # "previous":Landroid/graphics/Bitmap;
    .end local v14    # "$i$a$-let-MinishCapTrackingView$scheduleMapDecode$1$1$1$1":I
    :cond_2
    nop

    .line 358
    :goto_0
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    invoke-virtual {v13}, Ljava/util/LinkedHashMap;->size()I

    move-result v13

    const/16 v14, 0xc

    if-le v13, v14, :cond_4

    .line 359
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    invoke-virtual {v13}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .line 360
    .local v13, "iterator":Ljava/util/Iterator;
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    const-string v15, "next(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Ljava/util/Map$Entry;

    .line 361
    .local v14, "eldest":Ljava/util/Map$Entry;
    invoke-interface {v13}, Ljava/util/Iterator;->remove()V

    .line 362
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    if-eq v15, v5, :cond_3

    move-object v5, v9

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    invoke-interface {v5, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 v5, 0x0

    goto :goto_0

    .line 364
    .end local v13    # "iterator":Ljava/util/Iterator;
    .end local v14    # "eldest":Ljava/util/Map$Entry;
    :cond_4
    nop

    .end local v0    # "$i$a$-synchronized-MinishCapTrackingView$scheduleMapDecode$1$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 354
    :try_start_5
    monitor-exit v12

    .line 365
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 366
    iput-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmapGeneration:J

    .line 367
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getFingerprint()I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapContentFingerprint:I

    .line 368
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getFingerprint()I

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move/from16 v5, p5

    :try_start_6
    invoke-direct {v1, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapSignature(II)I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDynamicSignature:I

    .line 369
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    const-wide/16 v14, 0xfa

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapFingerprintAt:J

    .line 370
    const-wide/16 v12, 0x0

    iput-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapDecodeAt:J

    .line 371
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapConfirmedForEntry:Z

    .line 372
    const-string v0, "Live"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    .line 373
    const/4 v0, 0x1

    move v8, v0

    .end local v8    # "published":Z
    .local v0, "published":Z
    goto :goto_1

    .line 354
    .end local v0    # "published":Z
    .restart local v8    # "published":Z
    :catchall_0
    move-exception v0

    move/from16 v5, p5

    monitor-exit v12

    .end local v7    # "decoded":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .end local v8    # "published":Z
    .end local v9    # "retired":Ljava/util/ArrayList;
    .end local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .end local p1    # "$live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local p2    # "$identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local p3    # "$generation":J
    .end local p5    # "$chestSignature":I
    throw v0

    .line 353
    .restart local v7    # "decoded":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .restart local v8    # "published":Z
    .restart local v9    # "retired":Ljava/util/ArrayList;
    .restart local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .restart local p1    # "$live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local p2    # "$identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local p3    # "$generation":J
    .restart local p5    # "$chestSignature":I
    :cond_5
    move/from16 v5, p5

    .line 375
    :goto_1
    nop

    .end local v11    # "$i$a$-synchronized-MinishCapTrackingView$scheduleMapDecode$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 352
    :try_start_7
    monitor-exit v10

    .line 376
    if-nez v8, :cond_6

    .line 377
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_4

    .line 379
    :cond_6
    move-object v0, v9

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 702
    .local v10, "$i$f$distinctBy":I
    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    .line 703
    .local v11, "set$iv":Ljava/util/HashSet;
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 704
    .local v12, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_7
    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 705
    .local v14, "e$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Landroid/graphics/Bitmap;

    .local v15, "it":Landroid/graphics/Bitmap;
    const/16 v16, 0x0

    .line 379
    .local v16, "$i$a$-distinctBy-MinishCapTrackingView$scheduleMapDecode$1$2":I
    invoke-static {v15}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v17

    .end local v15    # "it":Landroid/graphics/Bitmap;
    .end local v16    # "$i$a$-distinctBy-MinishCapTrackingView$scheduleMapDecode$1$2":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 705
    nop

    .line 706
    .local v15, "key$iv":Ljava/lang/Object;
    invoke-virtual {v11, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_7

    .line 707
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 709
    .end local v14    # "e$iv":Ljava/lang/Object;
    .end local v15    # "key$iv":Ljava/lang/Object;
    :cond_8
    move-object v13, v12

    check-cast v13, Ljava/util/List;

    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$distinctBy":I
    .end local v11    # "set$iv":Ljava/util/HashSet;
    .end local v12    # "list$iv":Ljava/util/ArrayList;
    check-cast v13, Ljava/lang/Iterable;

    .line 379
    move-object v0, v13

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 710
    .local v10, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Landroid/graphics/Bitmap;

    .local v13, "p0":Landroid/graphics/Bitmap;
    const/4 v14, 0x0

    .local v14, "$i$a$-forEach-MinishCapTrackingView$scheduleMapDecode$1$3":I
    const/4 v15, 0x0

    .line 379
    .local v15, "$i$f$scheduleMapDecode$lambda$20$stub_for_inlining":I
    invoke-direct {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->retireBitmapWhenUnused(Landroid/graphics/Bitmap;)V

    .line 710
    .end local v13    # "p0":Landroid/graphics/Bitmap;
    .end local v14    # "$i$a$-forEach-MinishCapTrackingView$scheduleMapDecode$1$3":I
    .end local v15    # "$i$f$scheduleMapDecode$lambda$20$stub_for_inlining":I
    nop

    .end local v12    # "element$iv":Ljava/lang/Object;
    goto :goto_3

    .line 711
    :cond_9
    nop

    .line 380
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->postInvalidate()V

    .line 385
    .end local v7    # "decoded":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .end local v8    # "published":Z
    .end local v9    # "retired":Ljava/util/ArrayList;
    :goto_4
    goto :goto_9

    .line 352
    .restart local v7    # "decoded":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .restart local v8    # "published":Z
    .restart local v9    # "retired":Ljava/util/ArrayList;
    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move/from16 v5, p5

    :goto_5
    monitor-exit v10

    .end local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .end local p1    # "$live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local p2    # "$identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local p3    # "$generation":J
    .end local p5    # "$chestSignature":I
    throw v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 382
    .end local v7    # "decoded":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$DecodedMap;
    .end local v8    # "published":Z
    .end local v9    # "retired":Ljava/util/ArrayList;
    .restart local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .restart local p1    # "$live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local p2    # "$identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local p3    # "$generation":J
    .restart local p5    # "$chestSignature":I
    :catch_0
    move-exception v0

    goto :goto_8

    .line 385
    :catchall_3
    move-exception v0

    goto :goto_6

    .line 382
    :catch_1
    move-exception v0

    goto :goto_7

    .line 385
    :catchall_4
    move-exception v0

    move-object/from16 v6, p1

    :goto_6
    move/from16 v5, p5

    goto :goto_a

    .line 382
    :catch_2
    move-exception v0

    move-object/from16 v6, p1

    :goto_7
    move/from16 v5, p5

    .line 383
    .local v0, "error":Ljava/lang/Exception;
    :goto_8
    :try_start_8
    const-string v7, "MinishMap"

    const-string v8, "Full-map decode failed"

    move-object v9, v0

    check-cast v9, Ljava/lang/Throwable;

    invoke-static {v7, v8, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 385
    nop

    .end local v0    # "error":Ljava/lang/Exception;
    :goto_9
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 386
    nop

    .line 387
    return-void

    .line 385
    :catchall_5
    move-exception v0

    :goto_a
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v0
.end method

.method private final scheduleMapFingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)V
    .locals 9
    .param p1, "live"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "identity"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .param p3, "generation"    # J

    .line 316
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 317
    :cond_0
    nop

    .line 318
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda0;

    move-object v3, v1

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    move-wide v7, p3

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 333
    :catch_0
    move-exception v0

    .line 334
    .local v0, "error":Ljava/lang/RuntimeException;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 335
    const-string v1, "Could not schedule full-map fingerprint"

    move-object v2, v0

    check-cast v2, Ljava/lang/Throwable;

    const-string v3, "MinishMap"

    invoke-static {v3, v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 337
    .end local v0    # "error":Ljava/lang/RuntimeException;
    :goto_0
    return-void
.end method

.method private static final scheduleMapFingerprint$lambda$15(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)V
    .locals 6
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .param p1, "$live"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .param p2, "$identity"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .param p3, "$generation"    # J

    .line 319
    nop

    .line 320
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapDecoder:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;

    invoke-virtual {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;->fingerprint(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 321
    .local v1, "fingerprint":I
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomStateLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    .line 322
    .local v3, "$i$a$-synchronized-MinishCapTrackingView$scheduleMapFingerprint$1$1":I
    :try_start_1
    invoke-direct {p0, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapResultIsCurrentLocked(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;J)Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapContentFingerprint:I

    if-eq v1, v4, :cond_0

    .line 323
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapContentFingerprint:I

    .line 324
    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->nextMapDecodeAt:J

    .line 326
    :cond_0
    nop

    .end local v3    # "$i$a$-synchronized-MinishCapTrackingView$scheduleMapFingerprint$1$1":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    :try_start_2
    monitor-exit v2

    .line 330
    .end local v1    # "fingerprint":I
    goto :goto_0

    .line 321
    .restart local v1    # "fingerprint":I
    :catchall_0
    move-exception v3

    monitor-exit v2

    .end local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .end local p1    # "$live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .end local p2    # "$identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .end local p3    # "$generation":J
    throw v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 330
    .end local v1    # "fingerprint":I
    .restart local p0    # "this$0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;
    .restart local p1    # "$live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .restart local p2    # "$identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    .restart local p3    # "$generation":J
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 320
    return-void

    .line 330
    :catchall_1
    move-exception v1

    goto :goto_1

    .line 327
    :catch_0
    move-exception v1

    .line 328
    .local v1, "error":Ljava/lang/Exception;
    :try_start_3
    const-string v2, "MinishMap"

    const-string v3, "Full-map fingerprint failed"

    move-object v4, v1

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v2, v3, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 330
    nop

    .end local v1    # "error":Ljava/lang/Exception;
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 331
    nop

    .line 332
    return-void

    .line 330
    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorkInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v1
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 113
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 25

    .line 559
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    const/16 v8, 0x1e

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1

    .line 560
    .local v1, "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    :cond_0
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v2

    const/16 v3, 0x22

    if-ne v2, v3, :cond_1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v2

    const/16 v3, 0x11

    if-ne v2, v3, :cond_1

    const-string v2, "Link\'s House"

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Area %02X \u2022 Room %02X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "format(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 561
    .local v2, "location":Ljava/lang/String;
    :goto_0
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getChests()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 688
    .local v4, "$i$f$count":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_2

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x0

    goto :goto_2

    .line 689
    :cond_2
    const/4 v5, 0x0

    .line 690
    .local v5, "count$iv":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    const/4 v10, 0x0

    .line 561
    .local v10, "$i$a$-count-MinishCapTrackingView$hudTelemetry$unopened$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;->getOpen()Z

    move-result v11

    .line 690
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    .end local v10    # "$i$a$-count-MinishCapTrackingView$hudTelemetry$unopened$1":I
    if-nez v11, :cond_3

    add-int/lit8 v5, v5, 0x1

    if-gez v5, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_1

    .line 691
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_4
    nop

    .line 561
    .end local v3    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$count":I
    .end local v5    # "count$iv":I
    :goto_2
    move v3, v5

    .line 562
    .local v3, "unopened":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getCollectibles()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 563
    .local v4, "collectibles":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getActors()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 692
    .local v7, "$i$f$count":I
    instance-of v8, v5, Ljava/util/Collection;

    const/4 v9, 0x1

    if-eqz v8, :cond_5

    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    const/4 v8, 0x0

    goto :goto_5

    .line 693
    :cond_5
    const/4 v8, 0x0

    .line 694
    .local v8, "count$iv":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_6
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_8

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v13, 0x0

    .line 563
    .local v13, "$i$a$-count-MinishCapTrackingView$hudTelemetry$mobs$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v14

    const/4 v15, 0x3

    if-ne v14, v15, :cond_7

    move v12, v9

    goto :goto_4

    :cond_7
    const/4 v12, 0x0

    .line 694
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v13    # "$i$a$-count-MinishCapTrackingView$hudTelemetry$mobs$1":I
    :goto_4
    if-eqz v12, :cond_6

    add-int/lit8 v8, v8, 0x1

    if-gez v8, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_3

    .line 695
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_8
    nop

    .line 563
    .end local v5    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$count":I
    .end local v8    # "count$iv":I
    :goto_5
    move v5, v8

    .line 564
    .local v5, "mobs":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getActors()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 696
    .local v8, "$i$f$count":I
    instance-of v10, v7, Ljava/util/Collection;

    if-eqz v10, :cond_9

    move-object v10, v7

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_9

    const/4 v6, 0x0

    goto :goto_8

    .line 697
    :cond_9
    const/4 v10, 0x0

    .line 698
    .local v10, "count$iv":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_a
    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v14, 0x0

    .line 564
    .local v14, "$i$a$-count-MinishCapTrackingView$hudTelemetry$npcs$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v15

    const/4 v6, 0x7

    if-ne v15, v6, :cond_b

    move v6, v9

    goto :goto_7

    :cond_b
    const/4 v6, 0x0

    .line 698
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v14    # "$i$a$-count-MinishCapTrackingView$hudTelemetry$npcs$1":I
    :goto_7
    if-eqz v6, :cond_a

    add-int/lit8 v10, v10, 0x1

    if-gez v10, :cond_a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_6

    .line 699
    .end local v12    # "element$iv":Ljava/lang/Object;
    :cond_c
    move v6, v10

    .line 564
    .end local v7    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$count":I
    .end local v10    # "count$iv":I
    :goto_8
    nop

    .line 565
    .local v6, "npcs":I
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v7

    move-object v8, v7

    .local v8, "$this$hudTelemetry_u24lambda_u2436":Ljava/util/List;
    const/4 v10, 0x0

    .line 566
    .local v10, "$i$a$-buildList-MinishCapTrackingView$hudTelemetry$details$1":I
    const-string v11, ""

    const-string v12, "s"

    if-lez v3, :cond_e

    if-ne v3, v9, :cond_d

    move-object v13, v11

    goto :goto_9

    :cond_d
    move-object v13, v12

    :goto_9
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " Chest"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 567
    :cond_e
    if-lez v4, :cond_10

    if-ne v4, v9, :cond_f

    move-object v13, v11

    goto :goto_a

    :cond_f
    move-object v13, v12

    :goto_a
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " Item"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 568
    :cond_10
    if-lez v6, :cond_12

    if-ne v6, v9, :cond_11

    move-object v13, v11

    goto :goto_b

    :cond_11
    move-object v13, v12

    :goto_b
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " NPC"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 569
    :cond_12
    if-lez v5, :cond_14

    if-ne v5, v9, :cond_13

    goto :goto_c

    :cond_13
    move-object v11, v12

    :goto_c
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " Mob"

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 570
    :cond_14
    nop

    .line 565
    .end local v8    # "$this$hudTelemetry_u24lambda_u2436":Ljava/util/List;
    .end local v10    # "$i$a$-buildList-MinishCapTrackingView$hudTelemetry$details$1":I
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Iterable;

    .line 570
    const-string v7, " \u00b7 "

    move-object v9, v7

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v20

    .line 565
    nop

    .line 571
    .local v20, "details":Ljava/lang/String;
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerX()I

    move-result v9

    div-int/lit8 v9, v9, 0x8

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerY()I

    move-result v10

    div-int/lit8 v10, v10, 0x8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "  X "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, "  Y "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v19

    const/16 v23, 0x18

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, v7

    move-object/from16 v18, v8

    invoke-direct/range {v17 .. v24}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v7
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 22
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->onCompanionSettingsChanged(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 8

    .line 600
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->entryGeneration:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 601
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 602
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 603
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 604
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapClient:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 605
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 635
    const/4 v1, 0x0

    .line 605
    .local v1, "$i$a$-synchronized-MinishCapTrackingView$onDetachedFromWindow$1":I
    :try_start_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->roomBitmaps:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    const-string v3, "<get-values>(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 700
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Landroid/graphics/Bitmap;

    .local v6, "it":Landroid/graphics/Bitmap;
    const/4 v7, 0x0

    .line 605
    .local v7, "$i$a$-forEach-MinishCapTrackingView$onDetachedFromWindow$1$1":I
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 700
    .end local v6    # "it":Landroid/graphics/Bitmap;
    .end local v7    # "$i$a$-forEach-MinishCapTrackingView$onDetachedFromWindow$1$1":I
    nop

    .end local v5    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 701
    :cond_0
    nop

    .line 605
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    nop

    .end local v1    # "$i$a$-synchronized-MinishCapTrackingView$onDetachedFromWindow$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    .line 606
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 607
    return-void

    .line 605
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "canvas"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 411
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 412
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->renderFrame:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;

    if-nez v0, :cond_0

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    invoke-direct {v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->drawMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V

    return-void

    :cond_0
    move-object v9, v0

    .line 413
    .local v9, "frame":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->getState()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v10

    .line 414
    .local v10, "live":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 415
    .local v11, "fitScale":F
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    mul-float v12, v11, v0

    .line 416
    .local v12, "scale":F
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    .line 417
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getArea()I

    move-result v1

    .line 418
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getRoom()I

    move-result v2

    .line 419
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginX()I

    move-result v3

    .line 420
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getOriginY()I

    move-result v4

    .line 421
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v5

    .line 422
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v6

    .line 416
    move-object v0, v13

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;-><init>(IIIIII)V

    .line 424
    .local v13, "identity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 425
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerX()I

    move-result v0

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followedPlayerX:I

    if-ne v0, v2, :cond_2

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerY()I

    move-result v0

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followedPlayerY:I

    if-eq v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 424
    :goto_1
    move v14, v0

    .line 426
    .local v14, "playerMoved":Z
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    const/high16 v3, 0x40000000    # 2.0f

    if-lez v0, :cond_4

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->recenterOnPlayer:Z

    if-nez v0, :cond_3

    if-eqz v14, :cond_4

    .line 429
    :cond_3
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerX()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    mul-float/2addr v0, v12

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    .line 430
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerY()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v0, v2

    mul-float/2addr v0, v12

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    .line 431
    invoke-direct {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->clampPan(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;)V

    .line 432
    iput-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->recenterOnPlayer:Z

    goto :goto_2

    .line 433
    :cond_4
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_5

    .line 434
    const/4 v0, 0x0

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    .line 435
    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    .line 437
    :cond_5
    :goto_2
    iput-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    .line 438
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerX()I

    move-result v0

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followedPlayerX:I

    .line 439
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerY()I

    move-result v0

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->followedPlayerY:I

    .line 440
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v12

    sub-float/2addr v0, v2

    div-float/2addr v0, v3

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panX:F

    add-float v15, v0, v2

    .line 441
    .local v15, "left":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v12

    sub-float/2addr v0, v2

    div-float/2addr v0, v3

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->panY:F

    add-float v6, v0, v2

    .line 442
    .local v6, "top":F
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v12

    add-float/2addr v2, v15

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v12

    add-float/2addr v3, v6

    invoke-direct {v0, v15, v6, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v5, v0

    .line 444
    .local v5, "room":Landroid/graphics/RectF;
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 445
    .local v4, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v4, :cond_14

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_14

    iget-wide v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapBitmapGeneration:J

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->getGeneration()J

    move-result-wide v16

    cmp-long v0, v2, v16

    if-nez v0, :cond_14

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->mapIdentity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$RoomIdentity;

    invoke-static {v0, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    move-object/from16 v22, v4

    move-object/from16 v23, v5

    move/from16 v25, v6

    goto/16 :goto_b

    .line 448
    :cond_6
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 449
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v8, v4, v1, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 450
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->getLivePieces()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 662
    .local v2, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .local v16, "element$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;

    .local v17, "piece":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;
    const/16 v18, 0x0

    .line 451
    .local v18, "$i$a$-forEach-MinishCapTrackingView$onDraw$1":I
    nop

    .line 452
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 453
    nop

    .line 454
    move-object/from16 v20, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v20, "$this$forEach$iv":Ljava/lang/Iterable;
    new-instance v0, Landroid/graphics/RectF;

    .line 455
    move/from16 v21, v2

    .end local v2    # "$i$f$forEach":I
    .local v21, "$i$f$forEach":I
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getX()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v12

    add-float/2addr v2, v15

    .line 456
    move-object/from16 v22, v3

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getY()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v12

    add-float/2addr v3, v6

    .line 457
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getX()I

    move-result v23

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v24

    move-object/from16 v25, v4

    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .local v25, "bitmap":Landroid/graphics/Bitmap;
    add-int v4, v23, v24

    int-to-float v4, v4

    mul-float/2addr v4, v12

    add-float/2addr v4, v15

    .line 458
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getY()I

    move-result v23

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v24

    move-object/from16 v26, v5

    .end local v5    # "room":Landroid/graphics/RectF;
    .local v26, "room":Landroid/graphics/RectF;
    add-int v5, v23, v24

    int-to-float v5, v5

    mul-float/2addr v5, v12

    add-float/2addr v5, v6

    .line 454
    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 460
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->paint:Landroid/graphics/Paint;

    .line 451
    const/4 v3, 0x0

    invoke-virtual {v8, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 462
    nop

    .line 662
    .end local v17    # "piece":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$LivePiece;
    .end local v18    # "$i$a$-forEach-MinishCapTrackingView$onDraw$1":I
    move-object v1, v3

    move-object/from16 v0, v20

    move/from16 v2, v21

    move-object/from16 v3, v22

    move-object/from16 v4, v25

    move-object/from16 v5, v26

    .end local v16    # "element$iv":Ljava/lang/Object;
    goto :goto_3

    .line 663
    .end local v20    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$forEach":I
    .end local v25    # "bitmap":Landroid/graphics/Bitmap;
    .end local v26    # "room":Landroid/graphics/RectF;
    .restart local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$forEach":I
    .restart local v4    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v5    # "room":Landroid/graphics/RectF;
    :cond_7
    move-object/from16 v20, v0

    move/from16 v21, v2

    move-object/from16 v25, v4

    move-object/from16 v26, v5

    .line 463
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "room":Landroid/graphics/RectF;
    .restart local v25    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v26    # "room":Landroid/graphics/RectF;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getCollectibles()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapTo$iv":Ljava/lang/Iterable;
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv":Ljava/util/Collection;
    const/4 v2, 0x0

    .line 664
    .local v2, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 665
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/16 v16, 0x0

    .line 463
    .local v16, "$i$a$-mapTo-MinishCapTrackingView$onDraw$collectibleAddresses$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v16

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v16    # "$i$a$-mapTo-MinishCapTrackingView$onDraw$collectibleAddresses$1":I
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 665
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 666
    .end local v4    # "item$iv":Ljava/lang/Object;
    :cond_8
    nop

    .line 463
    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv":Ljava/util/Collection;
    .end local v2    # "$i$f$mapTo":I
    move-object v5, v1

    check-cast v5, Ljava/util/HashSet;

    .line 464
    .local v5, "collectibleAddresses":Ljava/util/HashSet;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getObjects()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 667
    .local v1, "$i$f$filterNot":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 668
    .local v4, "$i$f$filterNotTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_5
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_a

    move-object/from16 v17, v0

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v17, "$this$filterNot$iv":Ljava/lang/Iterable;
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v0

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v19, 0x0

    .line 464
    .local v19, "$i$a$-filterNot-MinishCapTrackingView$onDraw$2":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v20

    move/from16 v22, v1

    .end local v1    # "$i$f$filterNot":I
    .local v22, "$i$f$filterNot":I
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 668
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v19    # "$i$a$-filterNot-MinishCapTrackingView$onDraw$2":I
    if-nez v1, :cond_9

    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_9
    move-object/from16 v0, v17

    move/from16 v1, v22

    goto :goto_5

    .line 669
    .end local v17    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$filterNot":I
    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$filterNot":I
    :cond_a
    move-object/from16 v17, v0

    move/from16 v22, v1

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo":I
    .restart local v17    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v22    # "$i$f$filterNot":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 667
    nop

    .end local v17    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$filterNot":I
    check-cast v0, Ljava/util/Collection;

    .line 464
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getActors()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 465
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 670
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 671
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 672
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_c

    move-object/from16 v16, v0

    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .local v16, "$this$distinctBy$iv":Ljava/lang/Iterable;
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 673
    .local v0, "e$iv":Ljava/lang/Object;
    move-object/from16 v17, v0

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v17, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v18, 0x0

    .line 465
    .local v18, "$i$a$-distinctBy-MinishCapTrackingView$onDraw$3":I
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v17

    .end local v17    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v18    # "$i$a$-distinctBy-MinishCapTrackingView$onDraw$3":I
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    .line 673
    move-object/from16 v18, v17

    .line 674
    .local v18, "key$iv":Ljava/lang/Object;
    move/from16 v17, v1

    move-object/from16 v1, v18

    .end local v18    # "key$iv":Ljava/lang/Object;
    .local v1, "key$iv":Ljava/lang/Object;
    .local v17, "$i$f$distinctBy":I
    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_b

    .line 675
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v16

    move/from16 v1, v17

    goto :goto_6

    .line 674
    :cond_b
    move-object/from16 v0, v16

    move/from16 v1, v17

    goto :goto_6

    .line 677
    .end local v16    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$distinctBy":I
    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$distinctBy":I
    :cond_c
    move-object/from16 v16, v0

    move/from16 v17, v1

    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .restart local v16    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .restart local v17    # "$i$f$distinctBy":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    .end local v16    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$distinctBy":I
    check-cast v0, Ljava/lang/Iterable;

    .line 466
    nop

    .local v0, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 678
    .local v1, "$i$f$sortedBy":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$onDraw$$inlined$sortedBy$1;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$onDraw$$inlined$sortedBy$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedBy":I
    check-cast v0, Ljava/lang/Iterable;

    .line 467
    move-object/from16 v16, v0

    .local v16, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 679
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_7
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v20, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v21, 0x0

    .line 467
    .local v21, "$i$a$-forEach-MinishCapTrackingView$onDraw$5":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->getActorSprites()Ljava/util/Map;

    move-result-object v0

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v20

    move-object/from16 v22, v25

    .end local v25    # "bitmap":Landroid/graphics/Bitmap;
    .local v22, "bitmap":Landroid/graphics/Bitmap;
    move v4, v15

    move-object/from16 v24, v5

    move-object/from16 v23, v26

    .end local v5    # "collectibleAddresses":Ljava/util/HashSet;
    .end local v26    # "room":Landroid/graphics/RectF;
    .local v23, "room":Landroid/graphics/RectF;
    .local v24, "collectibleAddresses":Ljava/util/HashSet;
    move v5, v6

    move/from16 v25, v6

    .end local v6    # "top":F
    .local v25, "top":F
    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->drawActor(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;FFF)V

    .line 679
    .end local v20    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v21    # "$i$a$-forEach-MinishCapTrackingView$onDraw$5":I
    move-object/from16 v5, v24

    move/from16 v6, v25

    move-object/from16 v25, v22

    .end local v19    # "element$iv":Ljava/lang/Object;
    goto :goto_7

    .line 680
    .end local v22    # "bitmap":Landroid/graphics/Bitmap;
    .end local v23    # "room":Landroid/graphics/RectF;
    .end local v24    # "collectibleAddresses":Ljava/util/HashSet;
    .restart local v5    # "collectibleAddresses":Ljava/util/HashSet;
    .restart local v6    # "top":F
    .local v25, "bitmap":Landroid/graphics/Bitmap;
    .restart local v26    # "room":Landroid/graphics/RectF;
    :cond_d
    move-object/from16 v24, v5

    move-object/from16 v22, v25

    move-object/from16 v23, v26

    move/from16 v25, v6

    .line 468
    .end local v5    # "collectibleAddresses":Ljava/util/HashSet;
    .end local v6    # "top":F
    .end local v16    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    .end local v26    # "room":Landroid/graphics/RectF;
    .restart local v22    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v23    # "room":Landroid/graphics/RectF;
    .restart local v24    # "collectibleAddresses":Ljava/util/HashSet;
    .local v25, "top":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->getActorSprites()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 469
    .local v16, "renderedPlayer":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    if-eqz v16, :cond_e

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 472
    :cond_e
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerX()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v12

    add-float/2addr v0, v15

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getPlayerY()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v12

    add-float v6, v25, v1

    invoke-direct {v7, v8, v0, v6, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->drawPlayer(Landroid/graphics/Canvas;FFF)V

    .line 474
    :cond_f
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getChests()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 681
    .local v1, "$i$f$filterNot":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 682
    .restart local v4    # "$i$f$filterNotTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_10
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v6

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;

    .local v17, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    const/16 v18, 0x0

    .line 474
    .local v18, "$i$a$-filterNot-MinishCapTrackingView$onDraw$6":I
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;->getOpen()Z

    move-result v17

    .line 682
    .end local v17    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    .end local v18    # "$i$a$-filterNot-MinishCapTrackingView$onDraw$6":I
    if-nez v17, :cond_10

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 683
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_11
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo":I
    check-cast v2, Ljava/util/List;

    .line 681
    nop

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot":I
    check-cast v2, Ljava/lang/Iterable;

    .line 474
    move-object v6, v2

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 684
    .local v17, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_9
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .restart local v19    # "element$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;

    .local v20, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    const/16 v21, 0x0

    .line 474
    .local v21, "$i$a$-forEach-MinishCapTrackingView$onDraw$7":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v20

    move v3, v15

    move/from16 v4, v25

    move v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->drawChest(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;FFF)V

    .line 684
    .end local v20    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;
    .end local v21    # "$i$a$-forEach-MinishCapTrackingView$onDraw$7":I
    nop

    .end local v19    # "element$iv":Ljava/lang/Object;
    goto :goto_9

    .line 685
    :cond_12
    nop

    .line 475
    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;->getCollectibles()Ljava/util/List;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/Iterable;

    .local v17, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 686
    .local v18, "$i$f$forEach":I
    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_a
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv":Ljava/lang/Object;
    move-object/from16 v21, v20

    check-cast v21, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v21, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/16 v26, 0x0

    .line 475
    .local v26, "$i$a$-forEach-MinishCapTrackingView$onDraw$8":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView$LiveRenderFrame;->getActorSprites()Ljava/util/Map;

    move-result-object v0

    invoke-virtual/range {v21 .. v21}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v21

    move v4, v15

    move/from16 v5, v25

    move v6, v12

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->drawCollectible(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;FFF)V

    .line 686
    .end local v21    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v26    # "$i$a$-forEach-MinishCapTrackingView$onDraw$8":I
    nop

    .end local v20    # "element$iv":Ljava/lang/Object;
    goto :goto_a

    .line 687
    :cond_13
    nop

    .line 476
    .end local v17    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$forEach":I
    return-void

    .line 445
    .end local v16    # "renderedPlayer":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .end local v22    # "bitmap":Landroid/graphics/Bitmap;
    .end local v23    # "room":Landroid/graphics/RectF;
    .end local v24    # "collectibleAddresses":Ljava/util/HashSet;
    .end local v25    # "top":F
    .local v4, "bitmap":Landroid/graphics/Bitmap;
    .local v5, "room":Landroid/graphics/RectF;
    .local v6, "top":F
    :cond_14
    move-object/from16 v22, v4

    move-object/from16 v23, v5

    move/from16 v25, v6

    .line 446
    .end local v4    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "room":Landroid/graphics/RectF;
    .end local v6    # "top":F
    .restart local v22    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v23    # "room":Landroid/graphics/RectF;
    .restart local v25    # "top":F
    :goto_b
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->message:Ljava/lang/String;

    invoke-direct {v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->drawMessage(Landroid/graphics/Canvas;Ljava/lang/String;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .line 581
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 582
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->zoom:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->recenterOnPlayer:Z

    .line 583
    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 575
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 576
    .local v0, "scaled":Z
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    .line 577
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

    .line 22
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->setHudEmbedded(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;Z)V

    return-void
.end method
