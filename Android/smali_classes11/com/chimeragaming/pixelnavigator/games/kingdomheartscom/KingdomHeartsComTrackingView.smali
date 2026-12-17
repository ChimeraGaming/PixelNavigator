.class public final Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
.super Landroid/view/View;
.source "KingdomHeartsComTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKingdomHeartsComTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KingdomHeartsComTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 5 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,303:1\n1#2:304\n774#3:305\n865#3,2:306\n827#3:308\n855#3,2:309\n1863#3:318\n774#3:319\n865#3,2:320\n827#3:322\n855#3,2:323\n774#3:325\n865#3,2:326\n2341#3,14:328\n1864#3:342\n2632#3,3:349\n1863#3,2:352\n1755#3,3:354\n381#4,7:311\n607#5:343\n1317#5,2:344\n618#5:346\n1317#5,2:347\n*S KotlinDebug\n*F\n+ 1 KingdomHeartsComTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView\n*L\n134#1:305\n134#1:306,2\n135#1:308\n135#1:309,2\n138#1:318\n140#1:319\n140#1:320,2\n141#1:322\n141#1:323,2\n142#1:325\n142#1:326,2\n143#1:328,14\n138#1:342\n248#1:349,3\n119#1:352,2\n209#1:354,3\n136#1:311,7\n210#1:343\n211#1:344,2\n223#1:346\n223#1:347,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b2\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 G2\u00020\u00012\u00020\u0002:\u0001GB\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0006\u00102\u001a\u00020\u001aJ\u0008\u00103\u001a\u000204H\u0002J\u001e\u00105\u001a\u0002042\u0006\u00106\u001a\u00020\u001e2\u000c\u00107\u001a\u0008\u0012\u0004\u0012\u00020#0\"H\u0002J\u0018\u00108\u001a\u00020\u001a2\u0006\u00109\u001a\u00020#2\u0006\u0010:\u001a\u00020#H\u0002J\u0018\u0010;\u001a\u00020+2\u0006\u00109\u001a\u00020#2\u0006\u0010:\u001a\u00020#H\u0002J\u0018\u0010<\u001a\u00020\u001a2\u0006\u0010=\u001a\u00020#2\u0006\u00106\u001a\u00020\u001eH\u0002J\u0010\u0010>\u001a\u0002042\u0006\u0010?\u001a\u00020@H\u0014J\u0010\u0010A\u001a\u00020\u001a2\u0006\u0010B\u001a\u00020CH\u0016J\u0008\u0010D\u001a\u00020EH\u0016J\u0008\u0010F\u001a\u000204H\u0014R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0014R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001f\u001a\u0004\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010!\u001a\u0008\u0012\u0004\u0012\u00020#0\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010$\u001a\u0008\u0012\u0004\u0012\u00020#0\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R6\u0010%\u001a*\u0012\u0004\u0012\u00020\'\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020#0(0&j\u0014\u0012\u0004\u0012\u00020\'\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020#0(`)X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010,\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020+X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020/X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006H"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "reader",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;",
        "renderer",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;",
        "spriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;",
        "authoredSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "kotlin.jvm.PlatformType",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "paint",
        "Landroid/graphics/Paint;",
        "arrow",
        "Landroid/graphics/Path;",
        "detected",
        "",
        "message",
        "",
        "state",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;",
        "room",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;",
        "liveSprites",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
        "authoredSprites",
        "learnedSprites",
        "Ljava/util/LinkedHashMap;",
        "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;",
        "",
        "Lkotlin/collections/LinkedHashMap;",
        "zoom",
        "",
        "panX",
        "panY",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "hasDetectedGame",
        "poll",
        "",
        "applyLiveSprites",
        "fresh",
        "next",
        "compatible",
        "a",
        "b",
        "distance",
        "insideViewport",
        "sprite",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "onDetachedFromWindow",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$Companion;

.field public static final GBA_HEIGHT:F = 160.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GBA_WIDTH:F = 240.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final VIEWPORT_GRACE:F = 4.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final arrow:Landroid/graphics/Path;

.field private final authoredSpriteReader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;

.field private volatile authoredSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private volatile detected:Z

.field private final gestureDetector:Landroid/view/GestureDetector;

.field private final learnedSprites:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;>;"
        }
    .end annotation
.end field

.field private volatile liveSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private volatile message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final reader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;

.field private final renderer:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;

.field private volatile room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private final spriteReader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;

.field private volatile state:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;

.field private zoom:F


# direct methods
.method public static synthetic $r8$lambda$B07BGhMG-cD3bCWrEsOZyRwZIVA(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->poll$lambda$3(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EpX4Q5xULLDjvjfm8yV0R7uHfDg(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$JamXAfVqZsrZuk1A51GwSwmhaUs(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->onDraw$lambda$16(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$QE1fNQK1_WyY5BFXYTDAQn9Asg0(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->onDraw$lambda$14(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$Companion;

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

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 24
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;

    .line 25
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;

    .line 26
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->spriteReader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;

    .line 27
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->authoredSpriteReader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;

    .line 28
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 29
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 304
    move-object v2, v0

    .local v2, "$this$paint_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v4, 0x0

    .line 29
    .local v4, "$i$a$-apply-KingdomHeartsComTrackingView$paint$1":I
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .end local v2    # "$this$paint_u24lambda_u240":Landroid/graphics/Paint;
    .end local v4    # "$i$a$-apply-KingdomHeartsComTrackingView$paint$1":I
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    .line 30
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    .line 32
    const-string v0, "Waiting for Kingdom Hearts: Chain of Memories"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 35
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->liveSprites:Ljava/util/List;

    .line 36
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->authoredSprites:Ljava/util/List;

    .line 37
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->learnedSprites:Ljava/util/LinkedHashMap;

    .line 38
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->zoom:F

    .line 42
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$scaleDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)V

    check-cast v1, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 49
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$gestureDetector$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)V

    check-cast v1, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 66
    nop

    .line 67
    const/16 v0, 0xe

    const/16 v1, 0x16

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->setBackgroundColor(I)V

    .line 68
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)V

    const-wide/16 v5, 0x8

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x0

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 69
    nop

    .line 22
    return-void
.end method

.method public static final synthetic access$getPanX$p(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panX:F

    return v0
.end method

.method public static final synthetic access$getPanY$p(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panY:F

    return v0
.end method

.method public static final synthetic access$getZoom$p(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->zoom:F

    return v0
.end method

.method public static final synthetic access$setPanX$p(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .param p1, "<set-?>"    # F

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panX:F

    return-void
.end method

.method public static final synthetic access$setPanY$p(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .param p1, "<set-?>"    # F

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panY:F

    return-void
.end method

.method public static final synthetic access$setZoom$p(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .param p1, "<set-?>"    # F

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->zoom:F

    return-void
.end method

.method private final applyLiveSprites(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Ljava/util/List;)V
    .locals 24
    .param p1, "fresh"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .param p2, "next"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;",
            ">;)V"
        }
    .end annotation

    .line 134
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 305
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 306
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/4 v9, 0x0

    .line 134
    .local v9, "$i$a$-filter-KingdomHeartsComTrackingView$applyLiveSprites$player$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->isPlayerPart()Z

    move-result v8

    .line 306
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v9    # "$i$a$-filter-KingdomHeartsComTrackingView$applyLiveSprites$player$1":I
    if-eqz v8, :cond_0

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 307
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 305
    nop

    .line 134
    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    move-object v1, v3

    .line 135
    .local v1, "player":Ljava/util/List;
    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 308
    .local v3, "$i$f$filterNot":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 309
    .local v6, "$i$f$filterNotTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_2
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/4 v10, 0x0

    .line 135
    .local v10, "$i$a$-filterNot-KingdomHeartsComTrackingView$applyLiveSprites$props$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->isPlayerPart()Z

    move-result v9

    .line 309
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v10    # "$i$a$-filterNot-KingdomHeartsComTrackingView$applyLiveSprites$props$1":I
    if-nez v9, :cond_2

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 310
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterNotTo":I
    check-cast v4, Ljava/util/List;

    .line 308
    nop

    .line 135
    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filterNot":I
    move-object v2, v4

    .line 136
    .local v2, "props":Ljava/util/List;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->learnedSprites:Ljava/util/LinkedHashMap;

    check-cast v3, Ljava/util/Map;

    .local v3, "$this$getOrPut$iv":Ljava/util/Map;
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v4

    .local v4, "key$iv":Ljava/lang/Object;
    const/4 v5, 0x0

    .line 311
    .local v5, "$i$f$getOrPut":I
    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 312
    .local v6, "value$iv":Ljava/lang/Object;
    if-nez v6, :cond_4

    .line 313
    const/4 v7, 0x0

    .line 136
    .local v7, "$i$a$-getOrPut-KingdomHeartsComTrackingView$applyLiveSprites$cache$1":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/List;

    .line 313
    .end local v7    # "$i$a$-getOrPut-KingdomHeartsComTrackingView$applyLiveSprites$cache$1":I
    move-object v7, v8

    .line 314
    .local v7, "answer$iv":Ljava/lang/Object;
    invoke-interface {v3, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    nop

    .end local v7    # "answer$iv":Ljava/lang/Object;
    goto :goto_2

    .line 317
    :cond_4
    move-object v7, v6

    .line 312
    :goto_2
    nop

    .line 136
    .end local v3    # "$this$getOrPut$iv":Ljava/util/Map;
    .end local v4    # "key$iv":Ljava/lang/Object;
    .end local v5    # "$i$f$getOrPut":I
    .end local v6    # "value$iv":Ljava/lang/Object;
    move-object v3, v7

    check-cast v3, Ljava/util/List;

    .line 137
    .local v3, "cache":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Z

    .line 138
    .local v4, "matched":[Z
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 318
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_16

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v9, "sprite":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/4 v10, 0x0

    .line 144
    .local v10, "$i$a$-forEach-KingdomHeartsComTrackingView$applyLiveSprites$1":I
    nop

    .line 139
    move-object v11, v3

    check-cast v11, Ljava/util/Collection;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .line 140
    nop

    .local v11, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 319
    .local v12, "$i$f$filter":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/Collection;

    .local v13, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v11

    .local v14, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 320
    .local v15, "$i$f$filterTo":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    const/16 v18, 0x1

    const/16 v19, 0x0

    if-eqz v17, :cond_7

    move-object/from16 v17, v2

    .end local v2    # "props":Ljava/util/List;
    .local v17, "props":Ljava/util/List;
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v20, v2

    check-cast v20, Ljava/lang/Number;

    move-object/from16 v21, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v21, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "it":I
    const/16 v20, 0x0

    .line 140
    .local v20, "$i$a$-filter-KingdomHeartsComTrackingView$applyLiveSprites$1$match$1":I
    move/from16 v22, v6

    .end local v6    # "$i$f$forEach":I
    .local v22, "$i$f$forEach":I
    array-length v6, v4

    if-ge v5, v6, :cond_5

    goto :goto_5

    :cond_5
    move/from16 v18, v19

    .line 320
    .end local v5    # "it":I
    .end local v20    # "$i$a$-filter-KingdomHeartsComTrackingView$applyLiveSprites$1$match$1":I
    :goto_5
    if-eqz v18, :cond_6

    invoke-interface {v13, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_6
    move-object/from16 v2, v17

    move-object/from16 v5, v21

    move/from16 v6, v22

    goto :goto_4

    .line 321
    .end local v17    # "props":Ljava/util/List;
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$forEach":I
    .local v2, "props":Ljava/util/List;
    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_7
    move-object/from16 v17, v2

    move-object/from16 v21, v5

    move/from16 v22, v6

    .end local v2    # "props":Ljava/util/List;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$filterTo":I
    .restart local v17    # "props":Ljava/util/List;
    .restart local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v22    # "$i$f$forEach":I
    move-object v2, v13

    check-cast v2, Ljava/util/List;

    .line 319
    nop

    .line 140
    .end local v11    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 141
    nop

    .local v2, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 322
    .local v5, "$i$f$filterNot":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v2

    .local v11, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 323
    .local v12, "$i$f$filterNotTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .local v15, "it":I
    const/16 v16, 0x0

    .line 141
    .local v16, "$i$a$-filterNot-KingdomHeartsComTrackingView$applyLiveSprites$1$match$2":I
    if-ltz v15, :cond_8

    move-object/from16 v20, v2

    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v20, "$this$filterNot$iv":Ljava/lang/Iterable;
    array-length v2, v4

    if-ge v15, v2, :cond_9

    move/from16 v2, v18

    goto :goto_7

    .end local v20    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    :cond_8
    move-object/from16 v20, v2

    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v20    # "$this$filterNot$iv":Ljava/lang/Iterable;
    :cond_9
    move/from16 v2, v19

    :goto_7
    if-eqz v2, :cond_a

    aget-boolean v2, v4, v15

    goto :goto_8

    :cond_a
    move v2, v15

    .line 304
    .local v2, "it":I
    const/16 v23, 0x0

    .line 141
    .local v23, "$i$a$-getOrElse-KingdomHeartsComTrackingView$applyLiveSprites$1$match$2$1":I
    move/from16 v2, v19

    .line 323
    .end local v2    # "it":I
    .end local v15    # "it":I
    .end local v16    # "$i$a$-filterNot-KingdomHeartsComTrackingView$applyLiveSprites$1$match$2":I
    .end local v23    # "$i$a$-getOrElse-KingdomHeartsComTrackingView$applyLiveSprites$1$match$2$1":I
    :goto_8
    if-nez v2, :cond_b

    invoke-interface {v6, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object/from16 v2, v20

    goto :goto_6

    .line 324
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v20    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v2, "$this$filterNot$iv":Ljava/lang/Iterable;
    :cond_c
    move-object/from16 v20, v2

    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filterNotTo":I
    .restart local v20    # "$this$filterNot$iv":Ljava/lang/Iterable;
    move-object v2, v6

    check-cast v2, Ljava/util/List;

    .line 322
    nop

    .line 141
    .end local v5    # "$i$f$filterNot":I
    .end local v20    # "$this$filterNot$iv":Ljava/lang/Iterable;
    check-cast v2, Ljava/lang/Iterable;

    .line 142
    nop

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 325
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .restart local v6    # "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v2

    .local v11, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 326
    .local v12, "$i$f$filterTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .restart local v14    # "element$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .restart local v15    # "it":I
    const/16 v16, 0x0

    .line 142
    .local v16, "$i$a$-filter-KingdomHeartsComTrackingView$applyLiveSprites$1$match$3":I
    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v23, v2

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v23, "$this$filter$iv":Ljava/lang/Iterable;
    move-object/from16 v2, v20

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    invoke-direct {v0, v2, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->compatible(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z

    move-result v2

    .line 326
    .end local v15    # "it":I
    .end local v16    # "$i$a$-filter-KingdomHeartsComTrackingView$applyLiveSprites$1$match$3":I
    if-eqz v2, :cond_d

    invoke-interface {v6, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_d
    move-object/from16 v2, v23

    goto :goto_9

    .line 327
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v23    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    :cond_e
    move-object/from16 v23, v2

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filterTo":I
    .restart local v23    # "$this$filter$iv":Ljava/lang/Iterable;
    move-object v2, v6

    check-cast v2, Ljava/util/List;

    .line 325
    nop

    .line 142
    .end local v5    # "$i$f$filter":I
    .end local v23    # "$this$filter$iv":Ljava/lang/Iterable;
    check-cast v2, Ljava/lang/Iterable;

    .line 143
    nop

    .local v2, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 328
    .local v5, "$i$f$minByOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .line 329
    .local v6, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_f

    const/4 v11, 0x0

    goto :goto_a

    .line 330
    :cond_f
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 331
    .local v11, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-nez v13, :cond_10

    goto :goto_a

    .line 332
    :cond_10
    move-object v13, v11

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    .local v13, "it":I
    const/4 v14, 0x0

    .line 143
    .local v14, "$i$a$-minByOrNull-KingdomHeartsComTrackingView$applyLiveSprites$1$match$4":I
    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    invoke-direct {v0, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->distance(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)F

    move-result v13

    .line 332
    .end local v13    # "it":I
    .end local v14    # "$i$a$-minByOrNull-KingdomHeartsComTrackingView$applyLiveSprites$1$match$4":I
    nop

    .line 334
    .local v13, "minValue$iv":F
    :cond_11
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 335
    .local v14, "e$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v15

    .restart local v15    # "it":I
    const/16 v16, 0x0

    .line 143
    .local v16, "$i$a$-minByOrNull-KingdomHeartsComTrackingView$applyLiveSprites$1$match$4":I
    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v12, v20

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    invoke-direct {v0, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->distance(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)F

    move-result v12

    .line 335
    .end local v15    # "it":I
    .end local v16    # "$i$a$-minByOrNull-KingdomHeartsComTrackingView$applyLiveSprites$1$match$4":I
    nop

    .line 336
    .local v12, "v$iv":F
    invoke-static {v13, v12}, Ljava/lang/Float;->compare(FF)I

    move-result v15

    if-lez v15, :cond_12

    .line 337
    move-object v11, v14

    .line 338
    move v13, v12

    .line 340
    .end local v12    # "v$iv":F
    .end local v14    # "e$iv":Ljava/lang/Object;
    :cond_12
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_11

    .line 341
    nop

    .line 143
    .end local v2    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$minByOrNull":I
    .end local v6    # "iterator$iv":Ljava/util/Iterator;
    .end local v11    # "minElem$iv":Ljava/lang/Object;
    .end local v13    # "minValue$iv":F
    :goto_a
    check-cast v11, Ljava/lang/Integer;

    .line 144
    if-eqz v11, :cond_14

    .line 139
    nop

    .line 144
    move-object v2, v11

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 304
    .local v2, "it":I
    const/4 v5, 0x0

    .line 144
    .local v5, "$i$a$-takeIf-KingdomHeartsComTrackingView$applyLiveSprites$1$match$5":I
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    invoke-direct {v0, v6, v9}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->distance(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)F

    move-result v6

    const/high16 v12, 0x42900000    # 72.0f

    cmpg-float v6, v6, v12

    if-gtz v6, :cond_13

    move/from16 v19, v18

    .end local v2    # "it":I
    .end local v5    # "$i$a$-takeIf-KingdomHeartsComTrackingView$applyLiveSprites$1$match$5":I
    :cond_13
    if-eqz v19, :cond_14

    move-object v12, v11

    goto :goto_b

    :cond_14
    const/4 v12, 0x0

    .line 139
    :goto_b
    move-object v2, v12

    .line 145
    .local v2, "match":Ljava/lang/Integer;
    if-nez v2, :cond_15

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 146
    :cond_15
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v3, v5, v9}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 147
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput-boolean v18, v4, v5

    .line 149
    :goto_c
    nop

    .line 318
    .end local v2    # "match":Ljava/lang/Integer;
    .end local v9    # "sprite":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v10    # "$i$a$-forEach-KingdomHeartsComTrackingView$applyLiveSprites$1":I
    move-object/from16 v2, v17

    move-object/from16 v5, v21

    move/from16 v6, v22

    .end local v8    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_3

    .line 342
    .end local v17    # "props":Ljava/util/List;
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$forEach":I
    .local v2, "props":Ljava/util/List;
    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v6, "$i$f$forEach":I
    :cond_16
    move-object/from16 v17, v2

    move-object/from16 v21, v5

    move/from16 v22, v6

    .line 150
    .end local v2    # "props":Ljava/util/List;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    .restart local v17    # "props":Ljava/util/List;
    invoke-static {v4}, Lkotlin/collections/ArraysKt;->getLastIndex([Z)I

    move-result v2

    .local v2, "index":I
    :goto_d
    const/4 v5, -0x1

    if-ge v5, v2, :cond_19

    .line 151
    aget-boolean v5, v4, v2

    if-nez v5, :cond_17

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    move-object/from16 v6, p1

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->insideViewport(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_e

    :cond_17
    move-object/from16 v6, p1

    .line 150
    :cond_18
    :goto_e
    add-int/lit8 v2, v2, -0x1

    goto :goto_d

    :cond_19
    move-object/from16 v6, p1

    .line 153
    .end local v2    # "index":I
    move-object v2, v3

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->liveSprites:Ljava/util/List;

    .line 154
    :goto_f
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->learnedSprites:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->size()I

    move-result v2

    const/16 v5, 0x8

    if-le v2, v5, :cond_1a

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->learnedSprites:Ljava/util/LinkedHashMap;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->learnedSprites:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    const-string v7, "<get-keys>(...)"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->first(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 155
    :cond_1a
    return-void
.end method

.method private final compatible(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z
    .locals 2
    .param p1, "a"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .param p2, "b"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .line 158
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWidth()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getHeight()I

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getHeight()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getPalette()I

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getPalette()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final distance(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)F
    .locals 3
    .param p1, "a"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .param p2, "b"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .line 161
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldX()F

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldY()F

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v0, v1

    return v0
.end method

.method private final insideViewport(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)Z
    .locals 6
    .param p1, "sprite"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .param p2, "fresh"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    .line 164
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraX()F

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    sub-float/2addr v0, v1

    .line 165
    .local v0, "left":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraY()F

    move-result v2

    sub-float/2addr v2, v1

    .line 166
    .local v2, "top":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraX()F

    move-result v3

    const/high16 v4, 0x43700000    # 240.0f

    add-float/2addr v3, v4

    add-float/2addr v3, v1

    .line 167
    .local v3, "right":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getCameraY()F

    move-result v4

    const/high16 v5, 0x43200000    # 160.0f

    add-float/2addr v4, v5

    add-float/2addr v4, v1

    .line 168
    .local v4, "bottom":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldX()F

    move-result v1

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldX()F

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWidth()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v1, v5

    cmpl-float v1, v1, v0

    if-lez v1, :cond_0

    .line 169
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldY()F

    move-result v1

    cmpg-float v1, v1, v4

    if-gez v1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldY()F

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getHeight()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v1, v5

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 168
    :goto_0
    return v1
.end method

.method private static final onDraw$lambda$14(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .param p1, "$live"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .param p2, "it"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 208
    invoke-direct {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->insideViewport(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)Z

    move-result v0

    return v0
.end method

.method private static final onDraw$lambda$16(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)Z
    .locals 10
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .param p1, "authored"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    const-string v0, "authored"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->liveSprites:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 354
    .local v1, "$i$f$any":I
    instance-of v2, v0, Ljava/util/Collection;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 355
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/4 v6, 0x0

    .line 209
    .local v6, "$i$a$-any-KingdomHeartsComTrackingView$onDraw$2$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->isPlayerPart()Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_2

    invoke-direct {p0, v5, p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->distance(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;)F

    move-result v7

    const/high16 v9, 0x41400000    # 12.0f

    cmpg-float v7, v7, v9

    if-gez v7, :cond_2

    move v5, v8

    goto :goto_0

    :cond_2
    move v5, v3

    .line 355
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v6    # "$i$a$-any-KingdomHeartsComTrackingView$onDraw$2$1":I
    :goto_0
    if-eqz v5, :cond_1

    move v3, v8

    goto :goto_1

    .line 356
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 209
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$any":I
    :goto_1
    return v3
.end method

.method private final poll()V
    .locals 6

    .line 74
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->headerMatches()Ljava/lang/Boolean;

    move-result-object v0

    .line 75
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 76
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->detected:Z

    .line 77
    const-string v0, "Start Kingdom Hearts: Chain of Memories (USA)"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 78
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->postInvalidate()V

    .line 79
    return-void

    .line 81
    :cond_0
    if-nez v0, :cond_2

    .line 82
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->detected:Z

    if-nez v0, :cond_1

    const-string v0, "Connecting to RetroArch"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 83
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->postInvalidate()V

    .line 84
    return-void

    .line 86
    :cond_2
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->detected:Z

    .line 88
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->read()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    move-result-object v0

    if-nez v0, :cond_4

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;

    .local v0, "$this$poll_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    const/4 v1, 0x0

    .line 89
    .local v1, "$i$a$-run-KingdomHeartsComTrackingView$poll$fresh$1":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    if-nez v2, :cond_3

    const-string v2, "Waiting for a field room"

    goto :goto_0

    :cond_3
    const-string v2, "Transition"

    :goto_0
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 90
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->postInvalidate()V

    .line 91
    return-void

    .end local v0    # "$this$poll_u24lambda_u241":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .end local v1    # "$i$a$-run-KingdomHeartsComTrackingView$poll$fresh$1":I
    :cond_4
    nop

    .line 93
    .local v0, "fresh":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    # Publish a new room's state with its confirmed map, not over the old map.
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    if-eqz v1, :defer_room_state

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :defer_room_state

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    :defer_room_state

    .line 94
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v1

    goto :goto_1

    :cond_5
    move-object v1, v2

    :goto_1
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 95
    const-string v1, "Building full room"

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 96
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->postInvalidate()V

    .line 97
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->renderer:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomRenderer;->render(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    move-result-object v1

    .line 98
    .local v1, "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->reader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->read()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    move-result-object v3

    .line 99
    .local v3, "confirmed":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    if-eqz v1, :cond_7

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v4

    goto :goto_2

    :cond_6
    move-object v4, v2

    :goto_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 100
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    .line 101
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    .line 102
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;
    move-result-object v4
    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->isKey(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;)Z
    move-result v4
    if-eqz v4, :authored_procedural
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v4
    goto :authored_ready
    :authored_procedural
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->authoredSpriteReader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComAuthoredSpriteReader;->read()Ljava/util/List;

    move-result-object v4

    :authored_ready
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->authoredSprites:Ljava/util/List;

    .line 103
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->liveSprites:Ljava/util/List;

    .line 104
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->zoom:F

    .line 105
    const/4 v4, 0x0

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panX:F

    .line 106
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panY:F

    .line 111
    .end local v1    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .end local v3    # "confirmed":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    :cond_7
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->refresh(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;)Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    move-result-object v1
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;


    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v1

    goto :goto_3

    :cond_8
    move-object v1, v2

    :goto_3
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getUiOverlayActive()Z

    move-result v1

    if-nez v1, :cond_9

    .line 112
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->spriteReader:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSpriteReader;->read(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)Ljava/util/List;

    move-result-object v1

    .line 113
    .local v1, "nextSprites":Ljava/util/List;
    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    .line 114
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Ljava/util/List;)V

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 124
    .end local v1    # "nextSprites":Ljava/util/List;
    :cond_9
    nop

    .line 125
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v2

    :cond_a
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "Generating room"

    goto :goto_4

    .line 126
    :cond_b
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getUiOverlayActive()Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v1, "Paused"

    goto :goto_4

    .line 127
    :cond_c
    const-string v1, "Live"

    .line 124
    :goto_4
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 129
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->postInvalidate()V

    .line 130
    return-void

    .line 74
    .end local v0    # "fresh":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    :cond_d
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0
.end method

.method private static final poll$lambda$3(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Ljava/util/List;)V
    .locals 7
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;
    .param p1, "$fresh"    # Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .param p2, "$nextSprites"    # Ljava/util/List;

    .line 115
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->applyLiveSprites(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;Ljava/util/List;)V

    .line 117
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->invalidate()V

    goto :goto_2

    .line 119
    :cond_1
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 352
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/4 v5, 0x0

    .line 119
    .local v5, "$i$a$-forEach-KingdomHeartsComTrackingView$poll$1$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    .line 352
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v5    # "$i$a$-forEach-KingdomHeartsComTrackingView$poll$1$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 353
    :cond_2
    nop

    .line 121
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    :goto_2
    return-void
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 71
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 11

    .line 279
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    const/16 v7, 0x1c

    const/4 v8, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0

    .line 280
    .local v0, "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComMemoryReader$Companion;->getWORLD_NAMES()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWorldId()I

    move-result v2

    const/4 v3, 0x0

    if-ltz v2, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_1

    const/4 v3, 0x1

    :cond_1
    if-eqz v3, :cond_2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_2
    move v1, v2

    .local v1, "it":I
    const/4 v2, 0x0

    .line 281
    .local v2, "$i$a$-getOrElse-KingdomHeartsComTrackingView$hudTelemetry$world$1":I
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getWorldId()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "World "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 280
    .end local v1    # "it":I
    .end local v2    # "$i$a$-getOrElse-KingdomHeartsComTrackingView$hudTelemetry$world$1":I
    nop

    :goto_0
    check-cast v1, Ljava/lang/String;

    .line 283
    .local v1, "world":Ljava/lang/String;
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    .line 284
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    .line 285
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getFloor()I

    move-result v2

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;->getRoomId()I

    move-result v4

    .line 286
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerX()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerY()F

    move-result v6

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerZ()F

    move-result v7

    add-float/2addr v6, v7

    float-to-int v6, v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "  F"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " R"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "  X "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " Y "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 283
    const/16 v8, 0x1c

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v10

    invoke-direct/range {v2 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v10
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 22
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->onCompanionSettingsChanged(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 292
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComWoodField;->release(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 293
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 294
    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 295
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 28
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 174
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->room:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;

    .line 175
    .local v2, "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->state:Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;

    .line 176
    .local v3, "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v2, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v5

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getRoomKey()Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRoomKey;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    move-object/from16 v20, v2

    move-object/from16 v16, v3

    goto/16 :goto_7

    .line 184
    :cond_0
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    .line 185
    .local v5, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getHeight()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 186
    .local v6, "fit":F
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->zoom:F

    mul-float/2addr v7, v6

    .line 187
    .local v7, "scale":F
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerX()F

    move-result v8

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getCropLeft()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v8, v9

    .line 188
    .local v8, "playerMapX":F
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerY()F

    move-result v9

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getPlayerZ()F

    move-result v10

    add-float/2addr v9, v10

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getCropTop()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v9, v10

    .line 189
    .local v9, "playerMapY":F
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->zoom:F

    const v11, 0x3f8020c5    # 1.001f

    cmpl-float v10, v10, v11

    if-lez v10, :cond_1

    const/4 v10, 0x1

    goto :goto_0

    :cond_1
    const/4 v10, 0x0

    .line 190
    .local v10, "followPlayer":Z
    :goto_0
    if-eqz v10, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getWidth()I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v4

    mul-float v14, v8, v7

    sub-float/2addr v13, v14

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panX:F

    add-float/2addr v13, v14

    goto :goto_1

    .line 191
    :cond_2
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getWidth()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v7

    sub-float/2addr v13, v14

    div-float/2addr v13, v4

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panX:F

    add-float/2addr v13, v14

    .line 190
    :goto_1
    nop

    .line 192
    .local v13, "left":F
    if-eqz v10, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getHeight()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v4

    mul-float v4, v9, v7

    sub-float/2addr v14, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panY:F

    add-float/2addr v14, v4

    goto :goto_2

    .line 193
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getHeight()I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v7

    sub-float/2addr v14, v15

    div-float/2addr v14, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->panY:F

    add-float/2addr v14, v4

    .line 192
    :goto_2
    move v4, v14

    .line 197
    .local v4, "top":F
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v15, 0xff

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 198
    nop

    .line 199
    nop

    .line 200
    nop

    .line 201
    new-instance v14, Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v7

    add-float/2addr v11, v13

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v7

    add-float/2addr v12, v4

    invoke-direct {v14, v13, v4, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 202
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    .line 198
    const/4 v12, 0x0

    invoke-virtual {v1, v5, v12, v14, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 207
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->authoredSprites:Ljava/util/List;

    check-cast v11, Ljava/lang/Iterable;

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 208
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v14, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;)V

    invoke-static {v11, v14}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 209
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v14, v0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;)V

    invoke-static {v11, v14}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 210
    nop

    .local v11, "$this$sortedBy$iv":Lkotlin/sequences/Sequence;
    const/4 v14, 0x0

    .line 343
    .local v14, "$i$f$sortedBy":I
    new-instance v18, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$onDraw$$inlined$sortedBy$1;

    invoke-direct/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$onDraw$$inlined$sortedBy$1;-><init>()V

    move-object/from16 v15, v18

    check-cast v15, Ljava/util/Comparator;

    invoke-static {v11, v15}, Lkotlin/sequences/SequencesKt;->sortedWith(Lkotlin/sequences/Sequence;Ljava/util/Comparator;)Lkotlin/sequences/Sequence;

    move-result-object v11

    .line 211
    .end local v11    # "$this$sortedBy$iv":Lkotlin/sequences/Sequence;
    .end local v14    # "$i$f$sortedBy":I
    nop

    .local v11, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v14, 0x0

    .line 344
    .local v14, "$i$f$forEach":I
    invoke-interface {v11}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_4

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v19, "sprite":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/16 v20, 0x0

    .line 212
    .local v20, "$i$a$-forEach-KingdomHeartsComTrackingView$onDraw$4":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldX()F

    move-result v21

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getCropLeft()I

    move-result v12

    int-to-float v12, v12

    sub-float v21, v21, v12

    mul-float v21, v21, v7

    add-float v12, v13, v21

    .line 213
    .local v12, "spriteLeft":F
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldY()F

    move-result v21

    move-object/from16 v23, v5

    .end local v5    # "bitmap":Landroid/graphics/Bitmap;
    .local v23, "bitmap":Landroid/graphics/Bitmap;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getCropTop()I

    move-result v5

    int-to-float v5, v5

    sub-float v21, v21, v5

    mul-float v21, v21, v7

    add-float v5, v4, v21

    .line 214
    .local v5, "spriteTop":F
    move/from16 v21, v6

    .end local v6    # "fit":F
    .local v21, "fit":F
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    move/from16 v24, v10

    .end local v10    # "followPlayer":Z
    .local v24, "followPlayer":Z
    new-instance v10, Landroid/graphics/RectF;

    .line 215
    nop

    .line 216
    move-object/from16 v25, v11

    .end local v11    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v25, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWidth()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v7

    add-float/2addr v11, v12

    .line 217
    move/from16 v26, v14

    .end local v14    # "$i$f$forEach":I
    .local v26, "$i$f$forEach":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getHeight()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v7

    add-float/2addr v14, v5

    .line 214
    invoke-direct {v10, v12, v5, v11, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 218
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    .line 214
    const/4 v14, 0x0

    invoke-virtual {v1, v6, v14, v10, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 219
    nop

    .line 344
    .end local v5    # "spriteTop":F
    .end local v12    # "spriteLeft":F
    .end local v19    # "sprite":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v20    # "$i$a$-forEach-KingdomHeartsComTrackingView$onDraw$4":I
    move/from16 v6, v21

    move-object/from16 v5, v23

    move/from16 v10, v24

    move-object/from16 v11, v25

    move/from16 v14, v26

    const/4 v12, 0x0

    .end local v18    # "element$iv":Ljava/lang/Object;
    goto :goto_3

    .line 345
    .end local v21    # "fit":F
    .end local v23    # "bitmap":Landroid/graphics/Bitmap;
    .end local v24    # "followPlayer":Z
    .end local v25    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v26    # "$i$f$forEach":I
    .local v5, "bitmap":Landroid/graphics/Bitmap;
    .restart local v6    # "fit":F
    .restart local v10    # "followPlayer":Z
    .restart local v11    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v14    # "$i$f$forEach":I
    :cond_4
    move-object/from16 v23, v5

    move/from16 v21, v6

    move/from16 v24, v10

    move-object/from16 v25, v11

    move/from16 v26, v14

    .line 223
    .end local v5    # "bitmap":Landroid/graphics/Bitmap;
    .end local v6    # "fit":F
    .end local v10    # "followPlayer":Z
    .end local v11    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v14    # "$i$f$forEach":I
    .restart local v21    # "fit":F
    .restart local v23    # "bitmap":Landroid/graphics/Bitmap;
    .restart local v24    # "followPlayer":Z
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->liveSprites:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .local v5, "$this$sortedByDescending$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 346
    .local v6, "$i$f$sortedByDescending":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$onDraw$$inlined$sortedByDescending$1;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView$onDraw$$inlined$sortedByDescending$1;-><init>()V

    check-cast v10, Ljava/util/Comparator;

    invoke-static {v5, v10}, Lkotlin/sequences/SequencesKt;->sortedWith(Lkotlin/sequences/Sequence;Ljava/util/Comparator;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 223
    .end local v5    # "$this$sortedByDescending$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$sortedByDescending":I
    nop

    .local v5, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 347
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v12, "sprite":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/4 v14, 0x0

    .line 224
    .local v14, "$i$a$-forEach-KingdomHeartsComTrackingView$onDraw$6":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldX()F

    move-result v15

    move-object/from16 v18, v5

    .end local v5    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v18, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getCropLeft()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v15, v5

    mul-float/2addr v15, v7

    add-float/2addr v15, v13

    .line 225
    .local v15, "spriteLeft":F
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWorldY()F

    move-result v5

    move/from16 v19, v6

    .end local v6    # "$i$f$forEach":I
    .local v19, "$i$f$forEach":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;->getCropTop()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    mul-float/2addr v5, v7

    add-float/2addr v5, v4

    .line 226
    .local v5, "spriteTop":F
    nop

    .line 227
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    .line 228
    nop

    .line 229
    move-object/from16 v20, v2

    .end local v2    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .local v20, "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    new-instance v2, Landroid/graphics/RectF;

    .line 230
    nop

    .line 231
    nop

    .line 232
    move-object/from16 v25, v10

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getWidth()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v7

    add-float/2addr v10, v15

    .line 233
    move-object/from16 v26, v11

    .end local v11    # "element$iv":Ljava/lang/Object;
    .local v26, "element$iv":Ljava/lang/Object;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->getHeight()I

    move-result v11

    int-to-float v11, v11

    mul-float/2addr v11, v7

    add-float/2addr v11, v5

    .line 229
    invoke-direct {v2, v15, v5, v10, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 235
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    .line 226
    const/4 v11, 0x0

    invoke-virtual {v1, v6, v11, v2, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 237
    nop

    .line 347
    .end local v5    # "spriteTop":F
    .end local v12    # "sprite":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v14    # "$i$a$-forEach-KingdomHeartsComTrackingView$onDraw$6":I
    .end local v15    # "spriteLeft":F
    move-object/from16 v5, v18

    move/from16 v6, v19

    move-object/from16 v2, v20

    move-object/from16 v10, v25

    .end local v26    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 348
    .end local v18    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v19    # "$i$f$forEach":I
    .end local v20    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .restart local v2    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .local v5, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v6    # "$i$f$forEach":I
    :cond_5
    move-object/from16 v20, v2

    move-object/from16 v18, v5

    move/from16 v19, v6

    .line 239
    .end local v2    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .end local v5    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$forEach":I
    .restart local v20    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    mul-float v2, v8, v7

    add-float/2addr v2, v13

    .line 240
    .local v2, "x":F
    mul-float v5, v9, v7

    add-float/2addr v5, v4

    .line 241
    .local v5, "y":F
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v10

    const-wide/16 v14, 0x514

    rem-long/2addr v10, v14

    long-to-float v6, v10

    const v10, 0x44a28000    # 1300.0f

    div-float/2addr v6, v10

    .line 242
    .local v6, "pulse":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->density:F

    const/high16 v11, 0x40a00000    # 5.0f

    mul-float/2addr v10, v11

    const/high16 v11, 0x40400000    # 3.0f

    mul-float/2addr v11, v7

    invoke-static {v10, v11}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 243
    .local v10, "radius":F
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 244
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->density:F

    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float/2addr v12, v14

    invoke-static {v12, v7}, Ljava/lang/Math;->max(FF)F

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 245
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v12, v6

    const/16 v14, 0x96

    int-to-float v14, v14

    mul-float/2addr v12, v14

    float-to-int v12, v12

    const/16 v14, 0x42

    const/16 v15, 0xd2

    move/from16 v18, v4

    const/16 v4, 0xff

    .end local v4    # "top":F
    .local v18, "top":F
    invoke-static {v12, v14, v15, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 246
    const v4, 0x3fb33333    # 1.4f

    mul-float/2addr v4, v10

    const/high16 v11, 0x41200000    # 10.0f

    mul-float/2addr v11, v6

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v11, v12

    add-float/2addr v4, v11

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v4, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 248
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->liveSprites:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 349
    .local v11, "$i$f$none":I
    instance-of v12, v4, Ljava/util/Collection;

    if-eqz v12, :cond_6

    move-object v12, v4

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_6

    const/4 v11, 0x1

    goto :goto_5

    .line 350
    :cond_6
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_7
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;

    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    const/16 v19, 0x0

    .line 248
    .local v19, "$i$a$-none-KingdomHeartsComTrackingView$onDraw$7":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;->isPlayerPart()Z

    move-result v15

    .line 350
    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveSprite;
    .end local v19    # "$i$a$-none-KingdomHeartsComTrackingView$onDraw$7":I
    if-eqz v15, :cond_7

    const/4 v11, 0x0

    goto :goto_5

    .line 351
    .end local v14    # "element$iv":Ljava/lang/Object;
    :cond_8
    const/4 v11, 0x1

    .line 248
    .end local v4    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$none":I
    :goto_5
    if-eqz v11, :cond_9

    .line 250
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;->getFacing()I

    move-result v4

    int-to-double v11, v4

    const-wide/high16 v14, 0x4070000000000000L    # 256.0

    div-double/2addr v11, v14

    const-wide v14, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v11, v14

    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    mul-double/2addr v11, v14

    .line 251
    .local v11, "radians":D
    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v4, v14

    .line 252
    .local v4, "dx":F
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    .line 253
    .local v14, "dy":F
    mul-float v15, v4, v10

    const v16, 0x3ff33333    # 1.9f

    mul-float v15, v15, v16

    add-float/2addr v15, v2

    .line 254
    .local v15, "tipX":F
    mul-float v17, v14, v10

    mul-float v17, v17, v16

    move-object/from16 v16, v3

    .end local v3    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .local v16, "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    add-float v3, v5, v17

    .line 255
    .local v3, "tipY":F
    move/from16 v17, v6

    .end local v6    # "pulse":F
    .local v17, "pulse":F
    neg-float v6, v14

    mul-float/2addr v6, v10

    const v19, 0x3f4ccccd    # 0.8f

    mul-float v6, v6, v19

    .line 256
    .local v6, "sideX":F
    mul-float v22, v4, v10

    mul-float v22, v22, v19

    .line 257
    .local v22, "sideY":F
    move/from16 v19, v7

    .end local v7    # "scale":F
    .local v19, "scale":F
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    .line 258
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v7, v15, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 259
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    mul-float v25, v4, v10

    sub-float v25, v2, v25

    move/from16 v26, v3

    .end local v3    # "tipY":F
    .local v26, "tipY":F
    add-float v3, v25, v6

    mul-float v25, v14, v10

    sub-float v25, v5, v25

    move/from16 v27, v8

    .end local v8    # "playerMapX":F
    .local v27, "playerMapX":F
    add-float v8, v25, v22

    invoke-virtual {v7, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 260
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    mul-float v7, v4, v10

    sub-float v7, v2, v7

    sub-float/2addr v7, v6

    mul-float v8, v14, v10

    sub-float v8, v5, v8

    sub-float v8, v8, v22

    invoke-virtual {v3, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 261
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 262
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 263
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v7, 0x36

    const/16 v8, 0xcd

    move/from16 v25, v2

    const/16 v2, 0xff

    .end local v2    # "x":F
    .local v25, "x":F
    invoke-static {v7, v8, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 264
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 265
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 266
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    const v7, 0x3f99999a    # 1.2f

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 267
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 268
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->arrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_6

    .line 248
    .end local v4    # "dx":F
    .end local v11    # "radians":D
    .end local v14    # "dy":F
    .end local v15    # "tipX":F
    .end local v16    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .end local v17    # "pulse":F
    .end local v19    # "scale":F
    .end local v22    # "sideY":F
    .end local v25    # "x":F
    .end local v26    # "tipY":F
    .end local v27    # "playerMapX":F
    .restart local v2    # "x":F
    .local v3, "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .local v6, "pulse":F
    .restart local v7    # "scale":F
    .restart local v8    # "playerMapX":F
    :cond_9
    move/from16 v25, v2

    move-object/from16 v16, v3

    move/from16 v17, v6

    move/from16 v19, v7

    move/from16 v27, v8

    .line 270
    .end local v2    # "x":F
    .end local v3    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .end local v6    # "pulse":F
    .end local v7    # "scale":F
    .end local v8    # "playerMapX":F
    .restart local v16    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .restart local v17    # "pulse":F
    .restart local v19    # "scale":F
    .restart local v25    # "x":F
    .restart local v27    # "playerMapX":F
    :goto_6
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 271
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 272
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->postInvalidateOnAnimation()V

    .line 273
    return-void

    .line 176
    .end local v5    # "y":F
    .end local v9    # "playerMapY":F
    .end local v10    # "radius":F
    .end local v13    # "left":F
    .end local v16    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .end local v17    # "pulse":F
    .end local v18    # "top":F
    .end local v19    # "scale":F
    .end local v20    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .end local v21    # "fit":F
    .end local v23    # "bitmap":Landroid/graphics/Bitmap;
    .end local v24    # "followPlayer":Z
    .end local v25    # "x":F
    .end local v27    # "playerMapX":F
    .local v2, "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .restart local v3    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    :cond_a
    move-object/from16 v20, v2

    move-object/from16 v16, v3

    .line 177
    .end local v2    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    .end local v3    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .restart local v16    # "live":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComLiveState;
    .restart local v20    # "rendered":Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComRenderedRoom;
    :goto_7
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0x333334

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 179
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 180
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->message:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 181
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 182
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/kingdomheartscom/KingdomHeartsComTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0
    .param p1, "enabled"    # Z

    .line 22
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource$DefaultImpls;->setHudEmbedded(Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;Z)V

    return-void
.end method
