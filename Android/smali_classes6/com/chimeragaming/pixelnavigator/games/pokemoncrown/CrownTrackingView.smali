.class public final Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;
.super Landroid/view/View;
.source "CrownTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCrownTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CrownTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,681:1\n1#2:682\n1557#3:683\n1628#3,3:684\n1863#3,2:687\n1863#3,2:689\n774#3:691\n865#3,2:692\n1863#3,2:694\n774#3:696\n865#3,2:697\n1863#3,2:699\n774#3:701\n865#3,2:702\n774#3:704\n865#3,2:705\n1557#3:707\n1628#3,3:708\n1557#3:711\n1628#3,3:712\n1557#3:715\n1628#3,3:716\n1557#3:719\n1628#3,3:720\n1782#3,4:723\n1782#3,4:727\n1557#3:731\n1628#3,3:732\n*S KotlinDebug\n*F\n+ 1 CrownTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView\n*L\n220#1:683\n220#1:684,3\n396#1:687,2\n412#1:689,2\n441#1:691\n441#1:692,2\n441#1:694,2\n463#1:696\n463#1:697,2\n473#1:699,2\n488#1:701\n488#1:702,2\n489#1:704\n489#1:705,2\n497#1:707\n497#1:708,3\n507#1:711\n507#1:712,3\n524#1:715\n524#1:716,3\n615#1:719\n615#1:720,3\n654#1:723,4\n655#1:727,4\n667#1:731\n667#1:732,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a4\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u00012\u00020\u0002:\u0002\u008b\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010]\u001a\u00020^H\u0002J\"\u0010_\u001a\u00020>2\u0008\u0010`\u001a\u0004\u0018\u0001052\u0006\u0010a\u001a\u00020D2\u0006\u0010b\u001a\u00020>H\u0002J\u0010\u0010c\u001a\u00020^2\u0006\u0010d\u001a\u00020eH\u0014J\u001a\u0010f\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0008\u0010a\u001a\u0004\u0018\u00010DH\u0002J0\u0010g\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0006\u0010a\u001a\u00020D2\u0006\u0010h\u001a\u0002082\u0006\u0010i\u001a\u0002082\u0006\u0010j\u001a\u000208H\u0002J(\u0010k\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0006\u0010l\u001a\u0002082\u0006\u0010m\u001a\u0002082\u0006\u0010j\u001a\u000208H\u0002J6\u0010n\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u000c\u0010o\u001a\u0008\u0012\u0004\u0012\u00020M0@2\u0006\u0010l\u001a\u0002082\u0006\u0010m\u001a\u0002082\u0006\u0010j\u001a\u000208H\u0002J(\u0010p\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0006\u0010l\u001a\u0002082\u0006\u0010m\u001a\u0002082\u0006\u0010j\u001a\u000208H\u0002J(\u0010q\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0006\u0010l\u001a\u0002082\u0006\u0010m\u001a\u0002082\u0006\u0010j\u001a\u000208H\u0002J\u0010\u0010r\u001a\u00020^2\u0006\u0010d\u001a\u00020eH\u0002J\u0010\u0010s\u001a\u00020^2\u0006\u0010d\u001a\u00020eH\u0002J@\u0010t\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0006\u0010u\u001a\u00020(2\u0006\u0010v\u001a\u00020A2\u0006\u0010w\u001a\u00020A2\u0006\u0010l\u001a\u0002082\u0006\u0010m\u001a\u0002082\u0006\u0010j\u001a\u000208H\u0002J \u0010x\u001a\u00020^2\u0006\u0010d\u001a\u00020e2\u0006\u0010y\u001a\u0002052\u0006\u0010z\u001a\u000205H\u0002J\u0010\u0010{\u001a\u00020>2\u0006\u0010|\u001a\u00020}H\u0016J\u0008\u0010~\u001a\u00020^H\u0014J\u0006\u0010\u007f\u001a\u00020>J\u0010\u0010\u0080\u0001\u001a\t\u0012\u0005\u0012\u00030\u0081\u00010@H\u0002J\u0012\u0010\u0082\u0001\u001a\u00020^2\u0007\u0010\u0083\u0001\u001a\u00020>H\u0016J\t\u0010\u0084\u0001\u001a\u00020^H\u0016J\t\u0010\u0085\u0001\u001a\u000205H\u0002J\n\u0010\u0086\u0001\u001a\u00030\u0087\u0001H\u0016J\u0012\u0010\u0088\u0001\u001a\u0002082\u0007\u0010\u0089\u0001\u001a\u000208H\u0002J\u0012\u0010\u008a\u0001\u001a\u0002082\u0007\u0010\u0089\u0001\u001a\u000208H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010\'\u001a\n )*\u0004\u0018\u00010(0(X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010*R\u0018\u0010+\u001a\n )*\u0004\u0018\u00010,0,X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010-R\u000e\u0010.\u001a\u00020/X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00100\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00104\u001a\u0004\u0018\u000105X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u000105X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u000208X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010?\u001a\n\u0012\u0004\u0012\u00020A\u0018\u00010@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010C\u001a\u0004\u0018\u00010DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010E\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010G\u001a\u0008\u0012\u0004\u0012\u00020H0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010I\u001a\u0008\u0012\u0004\u0012\u00020H0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010J\u001a\u0008\u0012\u0004\u0012\u00020K0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010L\u001a\u0008\u0012\u0004\u0012\u00020M0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010N\u001a\u0004\u0018\u00010OX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010P\u001a\u0008\u0012\u0004\u0012\u00020Q0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010R\u001a\u0004\u0018\u00010SX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010T\u001a\u0008\u0012\u0004\u0012\u00020U0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010V\u001a\u0008\u0012\u0004\u0012\u00020W0@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010X\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Y\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010Z\u001a\u00020>X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010[\u001a\u00020\\X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u008c\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "stateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;",
        "playerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "liveObjectReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;",
        "mapObjectCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;",
        "flagReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;",
        "encounterCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;",
        "battleDexCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;",
        "battleDexReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
        "shinyStarterEnforcer",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;",
        "partyReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "encounterSurfaceReader",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;",
        "possibleCatchesPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;",
        "assetPack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "hiddenItemIcon",
        "Landroid/graphics/Bitmap;",
        "kotlin.jvm.PlatformType",
        "Landroid/graphics/Bitmap;",
        "worker",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "Ljava/util/concurrent/ScheduledExecutorService;",
        "renderLock",
        "",
        "paint",
        "Landroid/graphics/Paint;",
        "pollNumber",
        "",
        "loadedMapPath",
        "",
        "loadedDataKey",
        "mapZoom",
        "",
        "mapPanX",
        "mapPanY",
        "lastPanX",
        "lastPanY",
        "panning",
        "",
        "lastCenteredPlayer",
        "",
        "",
        "gameplayStarted",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;",
        "mapBitmap",
        "playerBitmap",
        "mapItems",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;",
        "unclaimedMapItems",
        "mapObjects",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;",
        "liveMapSprites",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;",
        "flagSnapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;",
        "encounterSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "party",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
        "battleOpponents",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
        "selectedOpponent",
        "status",
        "embeddedHud",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "poll",
        "",
        "loadMap",
        "path",
        "current",
        "clearScene",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawHeader",
        "drawPlayer",
        "left",
        "top",
        "scale",
        "drawAuthoredObjects",
        "mapLeft",
        "mapTop",
        "drawLiveObjects",
        "sprites",
        "drawHiddenItems",
        "drawItemPulses",
        "drawMapItemCount",
        "drawEncounterPanel",
        "drawMapSprite",
        "bitmap",
        "mapX",
        "mapY",
        "drawCenteredMessage",
        "title",
        "detail",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "onDetachedFromWindow",
        "hasDetectedGame",
        "battleEntries",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;",
        "setHudEmbedded",
        "enabled",
        "onCompanionSettingsChanged",
        "mapViewMode",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "dp",
        "value",
        "sp",
        "RenderState",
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


# instance fields
.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

.field private final battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

.field private volatile battleOpponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private embeddedHud:Z

.field private final encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;

.field private volatile encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

.field private volatile encounters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;",
            ">;"
        }
    .end annotation
.end field

.field private final flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

.field private volatile flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

.field private gameplayStarted:Z

.field private final hiddenItemIcon:Landroid/graphics/Bitmap;

.field private lastCenteredPlayer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private lastPanX:F

.field private lastPanY:F

.field private volatile liveMapSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;

.field private loadedDataKey:Ljava/lang/String;

.field private loadedMapPath:Ljava/lang/String;

.field private volatile location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;

.field private volatile mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;

.field private volatile mapObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private mapPanX:F

.field private mapPanY:F

.field private mapZoom:F

.field private final paint:Landroid/graphics/Paint;

.field private panning:Z

.field private volatile party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation
.end field

.field private final partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

.field private volatile playerBitmap:Landroid/graphics/Bitmap;

.field private final playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

.field private pollNumber:J

.field private final possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

.field private final renderLock:Ljava/lang/Object;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private selectedOpponent:I

.field private final shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;

.field private final stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;

.field private volatile status:Ljava/lang/String;

.field private volatile unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$9iahSAll6YvSlGvETOogoJje6Qg(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$S6h3-w312eaYIcVH0ceobhzmDdw(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawAuthoredObjects$lambda$13(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZslCOUQ0e6svqx4YG-vn5Ishkrk(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$jjDBcN6etYtcmHAfCpIa3lhsG4g(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vMrvhD89u_xUyqRMSYuia4BgGfc(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 32
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 45
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-direct {v0, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 46
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;

    .line 47
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v7, 0x2

    invoke-direct {v0, v6, v3, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    .line 48
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;

    .line 49
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;

    .line 50
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

    .line 52
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;

    .line 53
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    .line 54
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 55
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 56
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-object v6, v14

    .line 57
    nop

    .line 58
    nop

    .line 59
    nop

    .line 60
    nop

    .line 61
    nop

    .line 62
    nop

    .line 63
    nop

    .line 64
    const-wide/32 v7, 0x2023bcc

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    .line 65
    nop

    .line 56
    const v30, 0xffe00

    const/16 v31, 0x0

    const-wide/32 v7, 0x2023be4

    const/16 v9, 0x58

    const/4 v10, 0x0

    const/16 v11, 0x15

    const/16 v12, 0x16

    const/16 v13, 0x2a

    const/16 v16, 0x2c

    move-object v5, v14

    move/from16 v14, v16

    const-wide/32 v16, 0x3005008

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-direct/range {v6 .. v31}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;-><init>(JIIIIIILjava/lang/Long;JJIILjava/lang/Integer;Ljava/lang/Long;ILjava/lang/Long;[ILjava/lang/Long;ILkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 54
    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    .line 68
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->Companion:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;->shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 69
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;

    .line 70
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 71
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 72
    nop

    .line 73
    nop

    .line 74
    nop

    .line 70
    const/16 v14, 0x30

    const/4 v15, 0x0

    const-wide/32 v7, 0x2024029

    const-wide/32 v9, 0x2024284

    const/16 v11, 0x64

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v5, v0

    invoke-direct/range {v5 .. v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 76
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 77
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    sget-object v22, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 76
    # Crown uses its own grass behaviors (0xd3-0xd8), verified against the
    # native 3:19 map at the player's position. Keep the standard GBA grass
    # behaviors for other tilesets in the same ROM.
    const/16 v4, 0xd

    new-array v4, v4, [Ljava/lang/Integer;

    const/4 v5, 0x0
    const/4 v6, 0x2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x1
    const/4 v6, 0x3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x2
    const/4 v6, 0x6
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x3
    const/16 v6, 0x8
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x4
    const/16 v6, 0xb
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x5
    const/16 v6, 0x24
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x6
    const/16 v6, 0x25
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/4 v5, 0x7
    const/16 v6, 0xd3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/16 v5, 0x8
    const/16 v6, 0xd4
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/16 v5, 0x9
    const/16 v6, 0xd5
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/16 v5, 0xa
    const/16 v6, 0xd6
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/16 v5, 0xb
    const/16 v6, 0xd7
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    const/16 v5, 0xc
    const/16 v6, 0xd8
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    aput-object v6, v4, v5

    invoke-static/range {v4 .. v4}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v4

    move-object/from16 v23, v4

    const/4 v4, 0x0

    const/16 v26, 0xc0

    const-wide/32 v18, 0x2036dfc

    const/16 v20, 0x280

    const/16 v21, 0x3ff

    const/16 v25, 0x0

    move-object/from16 v16, v0

    move-object/from16 v17, v3

    invoke-direct/range {v16 .. v27}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 79
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-direct {v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;-><init>(FF)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V

    .line 80
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    const-string v3, "pokemon_crown"

    invoke-virtual {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 82
    nop

    .line 81
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/pokemon_crown/items/hidden_item.png"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    .line 82
    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .line 682
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$f$hiddenItemIcon$stub_for_inlining":I
    const/4 v6, 0x0

    .line 82
    .local v6, "$i$a$-use-CrownTrackingView$hiddenItemIcon$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$f$hiddenItemIcon$stub_for_inlining":I
    .end local v6    # "$i$a$-use-CrownTrackingView$hiddenItemIcon$1":I
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 83
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 84
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->renderLock:Ljava/lang/Object;

    .line 85
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 89
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    .line 101
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItems:Ljava/util/List;

    .line 102
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 103
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapObjects:Ljava/util/List;

    .line 104
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveMapSprites:Ljava/util/List;

    .line 106
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounters:Ljava/util/List;

    .line 108
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->party:Ljava/util/List;

    .line 109
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    .line 111
    const-string v0, "Waiting for Pok\u00e9mon Crown Beta 1 v9"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 114
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)V

    check-cast v3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v0, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 127
    nop

    .line 128
    const/16 v0, 0xe

    const/16 v3, 0x16

    const/4 v4, 0x3

    invoke-static {v4, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->setBackgroundColor(I)V

    .line 129
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)V

    const-wide/16 v7, 0x14

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 130
    nop

    .line 38
    return-void

    .line 82
    :catchall_0
    move-exception v0

    move-object v4, v0

    .end local p1    # "context":Landroid/content/Context;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v0

    move-object v5, v0

    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v5
.end method

.method public static final synthetic access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    .line 38
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    return-object v0
.end method

.method public static final synthetic access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;

    .line 38
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    return v0
.end method

.method public static final synthetic access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;
    .param p1, "<set-?>"    # F

    .line 38
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    return-void
.end method

.method public static final synthetic access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;
    .param p1, "<set-?>"    # F

    .line 38
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    return-void
.end method

.method public static final synthetic access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;
    .param p1, "<set-?>"    # F

    .line 38
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    return-void
.end method

.method private final battleEntries()Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;",
            ">;"
        }
    .end annotation

    .line 615
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 719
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

    .line 720
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 721
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;

    .local v8, "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    const/4 v9, 0x0

    .line 616
    .local v9, "$i$a$-map-CrownTrackingView$battleEntries$1":I
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;

    move-result-object v10

    .line 617
    .local v10, "species":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    .line 618
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v12

    .line 619
    if-eqz v10, :cond_0

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;->getName()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_1

    :cond_0
    const-string v11, "Unknown"

    :cond_1
    move-object v13, v11

    .line 620
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getType1()I

    move-result v14

    .line 621
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getType2()I

    move-result v16

    .line 622
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getLevel()I

    move-result v17

    .line 623
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getCaught()Z

    move-result v18

    .line 624
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v0

    invoke-virtual {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 617
    move-object v11, v15

    move-object/from16 v19, v1

    move-object v1, v15

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v19, "$this$map$iv":Ljava/lang/Iterable;
    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v0

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;-><init>(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V

    .line 625
    nop

    .line 721
    .end local v8    # "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    .end local v9    # "$i$a$-map-CrownTrackingView$battleEntries$1":I
    .end local v10    # "species":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;
    invoke-interface {v3, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    goto :goto_0

    .line 722
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    .end local v19    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 719
    nop

    .line 626
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    return-object v0
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 678
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawAuthoredObjects(Landroid/graphics/Canvas;FFF)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 388
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    .line 389
    .local v9, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda1;-><init>()V

    .line 390
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda2;-><init>()V

    .line 391
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 392
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    .line 389
    move-object v10, v0

    .line 393
    .local v10, "unclaimedPickupIds":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v11

    .line 394
    .local v11, "pickupIds":Ljava/util/Set;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "show_pickup_items"

    const/4 v12, 0x1

    invoke-virtual {v0, v1, v2, v12}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v13

    .line 395
    .local v13, "showPickups":Z
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveMapSprites:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$drawAuthoredObjects$liveIds$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$drawAuthoredObjects$liveIds$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v14

    .line 396
    .local v14, "liveIds":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapObjects:Ljava/util/List;

    move-object v15, v0

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 687
    .local v16, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;

    .local v19, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;
    const/16 v20, 0x0

    .line 397
    .local v20, "$i$a$-forEach-CrownTrackingView$drawAuthoredObjects$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getFlag()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    if-eqz v9, :cond_0

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getFlag()I

    move-result v1

    invoke-virtual {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;->isSet(I)Z

    move-result v1

    if-ne v1, v12, :cond_0

    move v0, v12

    :cond_0
    if-nez v0, :cond_5

    .line 398
    :cond_1
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v13, :cond_2

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    goto :goto_1

    .line 399
    :cond_3
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 400
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 401
    .local v2, "sprite":Landroid/graphics/Bitmap;
    :cond_4
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getX()I

    move-result v3

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;->getY()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 402
    nop

    .line 687
    .end local v2    # "sprite":Landroid/graphics/Bitmap;
    .end local v19    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectDefinition;
    .end local v20    # "$i$a$-forEach-CrownTrackingView$drawAuthoredObjects$1":I
    :cond_5
    :goto_1
    nop

    .end local v18    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 688
    :cond_6
    nop

    .line 403
    .end local v15    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$forEach":I
    return-void
.end method

.method private static final drawAuthoredObjects$lambda$13(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 390
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 391
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 393
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 393
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "detail"    # Ljava/lang/String;

    .line 563
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 564
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 565
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 566
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 567
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 568
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 569
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->sp(F)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 570
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xa0

    const/16 v4, 0xaa

    const/16 v5, 0x9b

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 571
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 572
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 573
    return-void
.end method

.method private final drawEncounterPanel(Landroid/graphics/Canvas;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 519
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_wild_encounters"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 520
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 521
    return-void

    .line 523
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 524
    .local v1, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounters:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 715
    .local v3, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 716
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 717
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;

    .local v9, "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;
    const/4 v10, 0x0

    .line 525
    .local v10, "$i$a$-map-CrownTrackingView$drawEncounterPanel$rows$1":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 526
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;

    move-result-object v12

    if-eqz v12, :cond_1

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;->getName()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2

    :cond_1
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getSpecies()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Species "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 527
    :cond_2
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getMinLevel()I

    move-result v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getMaxLevel()I

    move-result v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getChance()I

    move-result v15

    move-object/from16 v16, v2

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .local v16, "$this$map$iv":Ljava/lang/Iterable;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v3

    .end local v3    # "$i$f$map":I
    .local v17, "$i$f$map":I
    const-string v3, "Lv "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u2022  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 528
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 529
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getCaught()Z

    move-result v13

    .line 525
    invoke-direct {v11, v12, v2, v3, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getSpecies()I

    move-result v13

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pokemon(Ljava/lang/Object;I)V

    .line 530
    nop

    .line 717
    .end local v9    # "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;
    .end local v10    # "$i$a$-map-CrownTrackingView$drawEncounterPanel$rows$1":I
    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v16

    move/from16 v3, v17

    goto/16 :goto_0

    .line 718
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    .restart local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$map":I
    :cond_3
    move-object/from16 v16, v2

    move/from16 v17, v3

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map":I
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo":I
    .restart local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v17    # "$i$f$map":I
    move-object v2, v4

    check-cast v2, Ljava/util/List;

    .line 715
    nop

    .line 524
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    nop

    .line 532
    .local v2, "rows":Ljava/util/List;
    if-eqz v1, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v6, p1

    goto :goto_1

    .line 536
    :cond_4
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getLabel()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-virtual {v3, v6, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V

    .line 537
    return-void

    .line 532
    :cond_5
    move-object/from16 v6, p1

    .line 533
    :goto_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 534
    return-void
.end method

.method private final drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    .line 353
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 354
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 355
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 356
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pok\u00e9mon Crown"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 357
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 358
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 359
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0xbe

    const/16 v3, 0x64

    const/16 v4, 0x46

    goto :goto_1

    :cond_1
    :goto_0
    const/16 v2, 0xaa

    const/16 v3, 0x28

    const/16 v4, 0xf0

    :goto_1
    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 360
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 361
    if-eqz p2, :cond_2

    .line 362
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 363
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapNumber()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Map "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, ":"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    X "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "    Y "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x43660000    # 230.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 364
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    const v2, 0x3f8147ae    # 1.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 365
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 366
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "format(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Zoom "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u00d7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 367
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 370
    :cond_2
    return-void
.end method

.method private final drawHiddenItems(Landroid/graphics/Canvas;FFF)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 439
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 440
    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p4

    .line 441
    .local v1, "tileSize":F
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 691
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 692
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v11, 0x0

    .line 441
    .local v11, "$i$a$-filter-CrownTrackingView$drawHiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 692
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v11    # "$i$a$-filter-CrownTrackingView$drawHiddenItems$1":I
    if-eqz v10, :cond_1

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 693
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 691
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 441
    move-object v2, v5

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 694
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v8, 0x0

    .line 442
    .local v8, "$i$a$-forEach-CrownTrackingView$drawHiddenItems$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getX()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v9, p2, v9

    .line 443
    .local v9, "centerX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v1

    add-float v10, p3, v11

    .line 444
    .local v10, "centerY":F
    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float/2addr v11, v1

    .line 445
    .local v11, "markerSize":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 446
    nop

    .line 447
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 448
    nop

    .line 449
    new-instance v13, Landroid/graphics/RectF;

    .line 450
    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v9, v15

    .line 451
    div-float v16, v11, v14

    sub-float v4, v10, v16

    .line 452
    div-float v16, v11, v14

    move/from16 v17, v1

    .end local v1    # "tileSize":F
    .local v17, "tileSize":F
    add-float v1, v9, v16

    .line 453
    div-float v14, v11, v14

    add-float/2addr v14, v10

    .line 449
    invoke-direct {v13, v15, v4, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 455
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 446
    const/4 v4, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v12, v4, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 457
    nop

    .line 694
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v8    # "$i$a$-forEach-CrownTrackingView$drawHiddenItems$2":I
    .end local v9    # "centerX":F
    .end local v10    # "centerY":F
    .end local v11    # "markerSize":F
    move/from16 v1, v17

    const/4 v4, 0x1

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 695
    .end local v17    # "tileSize":F
    .restart local v1    # "tileSize":F
    :cond_3
    nop

    .line 458
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    return-void
.end method

.method private final drawItemPulses(Landroid/graphics/Canvas;FFF)V
    .locals 17
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 461
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "show_pickup_items"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 462
    .local v1, "showPickups":Z
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    invoke-virtual {v2, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 463
    .local v2, "showHidden":Z
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 696
    .local v4, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 697
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_0
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v12, 0x0

    .line 464
    .local v12, "$i$a$-filter-CrownTrackingView$drawItemPulses$items$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "pickup"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "hidden"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    if-eqz v2, :cond_3

    :cond_2
    move v13, v5

    goto :goto_1

    :cond_3
    const/4 v13, 0x0

    .line 697
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v12    # "$i$a$-filter-CrownTrackingView$drawItemPulses$items$1":I
    :goto_1
    if-eqz v13, :cond_0

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 698
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v5, v6

    check-cast v5, Ljava/util/List;

    .line 696
    nop

    .line 463
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 466
    .local v3, "items":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    return-void

    .line 467
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x4b0

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x44960000    # 1200.0f

    div-float/2addr v4, v5

    .line 468
    .local v4, "phase":F
    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, p4

    .line 469
    .local v5, "tileSize":F
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 470
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v8, v8, p4

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 471
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v4

    const/high16 v8, 0x43660000    # 230.0f

    mul-float/2addr v7, v8

    float-to-int v7, v7

    const/16 v8, 0xc1

    const/16 v9, 0x1c

    const/16 v10, 0xff

    invoke-static {v7, v10, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 472
    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v4

    const v7, 0x3f147ae1    # 0.58f

    add-float/2addr v6, v7

    mul-float/2addr v6, v5

    .line 473
    .local v6, "radius":F
    move-object v7, v3

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 699
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v12, "item":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v13, 0x0

    .line 474
    .local v13, "$i$a$-forEach-CrownTrackingView$drawItemPulses$1":I
    nop

    .line 475
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getX()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    mul-float/2addr v14, v5

    add-float v14, p2, v14

    .line 476
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getY()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v15

    mul-float/2addr v10, v5

    add-float v10, p3, v10

    .line 477
    nop

    .line 478
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 474
    move/from16 v16, v1

    move-object/from16 v1, p1

    .end local v1    # "showPickups":Z
    .local v16, "showPickups":Z
    invoke-virtual {v1, v14, v10, v6, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 480
    nop

    .line 699
    .end local v12    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v13    # "$i$a$-forEach-CrownTrackingView$drawItemPulses$1":I
    move/from16 v1, v16

    const/16 v10, 0xff

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 700
    .end local v16    # "showPickups":Z
    .restart local v1    # "showPickups":Z
    :cond_6
    nop

    .line 481
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 482
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 483
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 484
    const-wide/16 v7, 0x21

    invoke-virtual {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidateDelayed(J)V

    .line 485
    return-void
.end method

.method private final drawLiveObjects(Landroid/graphics/Canvas;Ljava/util/List;FFF)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "sprites"    # Ljava/util/List;
    .param p3, "mapLeft"    # F
    .param p4, "mapTop"    # F
    .param p5, "scale"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 412
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 689
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;

    .local v13, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;
    const/4 v14, 0x0

    .line 413
    .local v14, "$i$a$-forEach-CrownTrackingView$drawLiveObjects$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getMapX()I

    move-result v3

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getMapY()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 414
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getMarker()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;

    move-result-object v0

    if-eqz v0, :cond_0

    .local v0, "marker":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;
    const/4 v1, 0x0

    .line 415
    .local v1, "$i$a$-let-CrownTrackingView$drawLiveObjects$1$1":I
    const/high16 v2, 0x41800000    # 16.0f

    mul-float v2, v2, p5

    .line 416
    .local v2, "tileSize":F
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getMapX()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    add-float v3, p3, v3

    .line 417
    .local v3, "characterCenterX":F
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;->getMapY()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    mul-float/2addr v4, v2

    add-float v4, p4, v4

    .line 418
    .local v4, "characterFeetY":F
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, p5

    .line 419
    .local v5, "markerWidth":F
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, p5

    .line 420
    .local v6, "markerHeight":F
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;->getCenterOffsetX()F

    move-result v7

    mul-float v7, v7, p5

    add-float/2addr v7, v3

    .line 421
    .local v7, "markerCenterX":F
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;->getBottomOffsetY()F

    move-result v15

    mul-float v15, v15, p5

    add-float/2addr v15, v4

    .line 422
    .local v15, "markerBottomY":F
    move/from16 v16, v1

    .end local v1    # "$i$a$-let-CrownTrackingView$drawLiveObjects$1$1":I
    .local v16, "$i$a$-let-CrownTrackingView$drawLiveObjects$1$1":I
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    move/from16 v17, v2

    .end local v2    # "tileSize":F
    .local v17, "tileSize":F
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 423
    nop

    .line 424
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 425
    nop

    .line 426
    new-instance v2, Landroid/graphics/RectF;

    .line 427
    const/high16 v18, 0x40000000    # 2.0f

    div-float v19, v5, v18

    move-object/from16 v20, v0

    .end local v0    # "marker":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;
    .local v20, "marker":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;
    sub-float v0, v7, v19

    .line 428
    move/from16 v19, v3

    .end local v3    # "characterCenterX":F
    .local v19, "characterCenterX":F
    sub-float v3, v15, v6

    .line 429
    div-float v18, v5, v18

    move/from16 v21, v4

    .end local v4    # "characterFeetY":F
    .local v21, "characterFeetY":F
    add-float v4, v7, v18

    .line 430
    nop

    .line 426
    invoke-direct {v2, v0, v3, v4, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 432
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 423
    const/4 v3, 0x0

    move-object/from16 v4, p1

    invoke-virtual {v4, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 434
    nop

    .end local v5    # "markerWidth":F
    .end local v6    # "markerHeight":F
    .end local v7    # "markerCenterX":F
    .end local v15    # "markerBottomY":F
    .end local v16    # "$i$a$-let-CrownTrackingView$drawLiveObjects$1$1":I
    .end local v17    # "tileSize":F
    .end local v19    # "characterCenterX":F
    .end local v20    # "marker":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMarker;
    .end local v21    # "characterFeetY":F
    goto :goto_1

    .line 414
    :cond_0
    move-object/from16 v4, p1

    :goto_1
    nop

    .line 435
    nop

    .line 689
    .end local v13    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveMapSprite;
    .end local v14    # "$i$a$-forEach-CrownTrackingView$drawLiveObjects$1":I
    nop

    .end local v12    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 690
    :cond_1
    move-object/from16 v4, p1

    .line 436
    .end local v9    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    return-void
.end method

.method private final drawMapItemCount(Landroid/graphics/Canvas;)V
    .locals 31
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 488
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 701
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 702
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v10, 0x0

    .line 488
    .local v10, "$i$a$-filter-CrownTrackingView$drawMapItemCount$fieldItems$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "pickup"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 702
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v10    # "$i$a$-filter-CrownTrackingView$drawMapItemCount$fieldItems$1":I
    if-eqz v9, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 703
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 701
    nop

    .line 488
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    move-object v2, v4

    .line 489
    .local v2, "fieldItems":Ljava/util/List;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 704
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 705
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_2
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v11, 0x0

    .line 489
    .local v11, "$i$a$-filter-CrownTrackingView$drawMapItemCount$hiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 705
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v11    # "$i$a$-filter-CrownTrackingView$drawMapItemCount$hiddenItems$1":I
    if-eqz v10, :cond_2

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 706
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 704
    nop

    .line 489
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 490
    .local v3, "hiddenItems":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    return-void

    .line 491
    :cond_4
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 492
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->sp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 493
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 494
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v8, v6, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 495
    const/high16 v4, 0x42b00000    # 88.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v4

    .line 496
    .local v4, "y":F
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    const-string v7, " Unclaimed  \u00b7  "

    const-string v8, "Item"

    const-string v9, "Items"

    const/4 v10, 0x1

    const-string v11, ", "

    const/4 v12, 0x3

    const/16 v13, 0xa

    if-nez v5, :cond_7

    .line 497
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 707
    .local v14, "$i$f$map":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-static {v5, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v15, v6}, Ljava/util/ArrayList;-><init>(I)V

    move-object v6, v15

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v15, v5

    .local v15, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 708
    .local v16, "$i$f$mapTo":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .line 709
    .local v18, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/16 v20, 0x0

    .line 497
    .local v20, "$i$a$-map-CrownTrackingView$drawMapItemCount$names$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v13

    .line 709
    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v20    # "$i$a$-map-CrownTrackingView$drawMapItemCount$names$1":I
    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v13, 0xa

    goto :goto_2

    .line 710
    .end local v18    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 707
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$map":I
    check-cast v6, Ljava/lang/Iterable;

    .line 497
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5, v12}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    move-object/from16 v22, v5

    check-cast v22, Ljava/lang/Iterable;

    move-object/from16 v23, v11

    check-cast v23, Ljava/lang/CharSequence;

    const/16 v29, 0x3e

    const/16 v30, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-static/range {v22 .. v30}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 498
    .local v5, "names":Ljava/lang/String;
    nop

    .line 499
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v13

    if-ne v13, v10, :cond_6

    move-object v13, v8

    goto :goto_3

    :cond_6
    move-object v13, v9

    :goto_3
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v14, " Field "

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 500
    const/high16 v13, 0x41900000    # 18.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v14

    .line 501
    nop

    .line 502
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 498
    invoke-virtual {v1, v6, v14, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 504
    const/high16 v6, 0x41a80000    # 21.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    .line 506
    .end local v5    # "names":Ljava/lang/String;
    :cond_7
    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    .line 507
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 711
    .local v6, "$i$f$map":I
    new-instance v13, Ljava/util/ArrayList;

    const/16 v14, 0xa

    invoke-static {v5, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v14

    invoke-direct {v13, v14}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v13, Ljava/util/Collection;

    .local v13, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v5

    .local v14, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 712
    .local v15, "$i$f$mapTo":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 713
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/16 v19, 0x0

    .line 507
    .local v19, "$i$a$-map-CrownTrackingView$drawMapItemCount$names$2":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v10

    .line 713
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v19    # "$i$a$-map-CrownTrackingView$drawMapItemCount$names$2":I
    invoke-interface {v13, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    goto :goto_4

    .line 714
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapTo":I
    move-object v10, v13

    check-cast v10, Ljava/util/List;

    .line 711
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v10, Ljava/lang/Iterable;

    .line 507
    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5, v12}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    move-object/from16 v21, v5

    check-cast v21, Ljava/lang/Iterable;

    move-object/from16 v22, v11

    check-cast v22, Ljava/lang/CharSequence;

    const/16 v28, 0x3e

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-static/range {v21 .. v29}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 508
    .local v5, "names":Ljava/lang/String;
    nop

    .line 509
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v10

    const/4 v11, 0x1

    if-ne v10, v11, :cond_9

    goto :goto_5

    :cond_9
    move-object v8, v9

    :goto_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, " Hidden "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 510
    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v7

    .line 511
    nop

    .line 512
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 508
    invoke-virtual {v1, v6, v7, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 515
    .end local v5    # "names":Ljava/lang/String;
    :cond_a
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 516
    return-void
.end method

.method private final drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V
    .locals 13
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "bitmap"    # Landroid/graphics/Bitmap;
    .param p3, "mapX"    # I
    .param p4, "mapY"    # I
    .param p5, "mapLeft"    # F
    .param p6, "mapTop"    # F
    .param p7, "scale"    # F

    .line 548
    move-object v0, p0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p7

    .line 549
    .local v1, "tileSize":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p7

    .line 550
    .local v2, "width":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p7

    .line 551
    .local v3, "height":F
    move/from16 v4, p3

    int-to-float v5, v4

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float v5, p5, v5

    .line 552
    .local v5, "centerX":F
    move/from16 v6, p4

    int-to-float v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v1

    add-float v7, p6, v7

    .line 553
    .local v7, "feetY":F
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 554
    nop

    .line 555
    nop

    .line 556
    nop

    .line 557
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v2, v9

    sub-float v10, v5, v10

    sub-float v11, v7, v3

    div-float v9, v2, v9

    add-float/2addr v9, v5

    invoke-direct {v8, v10, v11, v9, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 558
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    .line 554
    const/4 v10, 0x0

    move-object v11, p1

    move-object v12, p2

    invoke-virtual {p1, p2, v10, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 560
    return-void
.end method

.method private final drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;FFF)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "scale"    # F

    .line 373
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 374
    .local v0, "player":Landroid/graphics/Bitmap;
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr v1, p3

    .line 375
    .local v1, "centerX":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    mul-float/2addr v3, p5

    add-float/2addr v3, p4

    .line 376
    .local v3, "feetY":F
    if-nez v0, :cond_0

    .line 377
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xa6

    const/16 v5, 0xff

    const/16 v6, 0x58

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p5

    sub-float v2, v3, v2

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, p5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 379
    return-void

    .line 381
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p5

    .line 382
    .local v2, "width":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p5

    .line 383
    .local v4, "height":F
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 384
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v6, 0x40000000    # 2.0f

    div-float v7, v2, v6

    sub-float v7, v1, v7

    sub-float v8, v3, v4

    div-float v6, v2, v6

    add-float/2addr v6, v1

    invoke-direct {v5, v7, v8, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {p1, v0, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 385
    return-void
.end method

.method private final loadMap(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Z)Z
    .locals 8
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .param p3, "clearScene"    # Z

    .line 248
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 249
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 250
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 251
    .local v1, "$i$a$-synchronized-CrownTrackingView$loadMap$1":I
    if-eqz p3, :cond_1

    :try_start_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveMapSprites:Ljava/util/List;

    .line 252
    :cond_1
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    .line 253
    nop

    .end local v1    # "$i$a$-synchronized-CrownTrackingView$loadMap$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 250
    monitor-exit v0

    .line 254
    return v2

    .line 250
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 256
    :cond_2
    nop

    .line 258
    nop

    .line 257
    const/4 v1, 0x0

    :try_start_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v6, "games/pokemon_crown/"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {p1, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 258
    if-eqz v3, :cond_3

    .line 257
    check-cast v3, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 258
    :try_start_2
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 682
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$f$loadMap$stub_for_inlining$8":I
    const/4 v6, 0x0

    .line 258
    .local v6, "$i$a$-use-CrownTrackingView$loadMap$next$1":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$f$loadMap$stub_for_inlining$8":I
    .end local v6    # "$i$a$-use-CrownTrackingView$loadMap$next$1":I
    :try_start_3
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catchall_1
    move-exception v4

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .end local p3    # "clearScene":Z
    :try_start_4
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .restart local p3    # "clearScene":Z
    :catchall_2
    move-exception v5

    :try_start_5
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .end local p3    # "clearScene":Z
    throw v5
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_0

    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .restart local p3    # "clearScene":Z
    :cond_3
    move-object v7, v1

    goto :goto_0

    .line 259
    :catch_0
    move-exception v3

    .line 260
    .local v3, "<unused var>":Ljava/io/FileNotFoundException;
    move-object v7, v1

    .line 256
    .end local v3    # "<unused var>":Ljava/io/FileNotFoundException;
    :goto_0
    if-nez v7, :cond_4

    .line 261
    return v0

    .line 256
    :cond_4
    move-object v0, v7

    .line 262
    .local v0, "next":Landroid/graphics/Bitmap;
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    .line 263
    const/4 v3, 0x0

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    .line 264
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    .line 265
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 266
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v3, 0x0

    .line 267
    .local v3, "$i$a$-synchronized-CrownTrackingView$loadMap$2":I
    :try_start_6
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 268
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->loadedMapPath:Ljava/lang/String;

    .line 269
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveMapSprites:Ljava/util/List;

    .line 270
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    .line 271
    nop

    .end local v3    # "$i$a$-synchronized-CrownTrackingView$loadMap$2":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 266
    monitor-exit v1

    .line 272
    return v2

    .line 266
    :catchall_3
    move-exception v2

    monitor-exit v1

    throw v2
.end method

.method private final mapViewMode()Ljava/lang/String;
    .locals 5

    .line 645
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pokemon_crown"

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 646
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 647
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 648
    nop

    .line 649
    nop

    .line 646
    const-string v2, "full"

    invoke-virtual {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 650
    :cond_0
    return-object v0
.end method

.method private final poll()V
    .locals 36

    .line 133
    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->poll(Ljava/lang/Object;)V

    .line 134
    const/4 v0, 0x0

    .line 135
    .local v0, "decodedPlayer":Landroid/graphics/Bitmap;
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    const-wide/16 v4, 0x4

    rem-long/2addr v2, v4

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    const/16 v3, 0x40

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 136
    :cond_0
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->read()Ljava/util/List;

    move-result-object v2

    .line 137
    .local v2, "opponents":Ljava/util/List;
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->read()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 138
    move-object v10, v2

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_2

    .line 139
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v10, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v10

    if-eqz v10, :cond_2

    :cond_1
    move v10, v8

    goto :goto_0

    :cond_2
    move v10, v9

    .line 138
    :goto_0
    nop

    .line 140
    .local v10, "hasBattleVisual":Z
    move-object v11, v2

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    if-nez v0, :cond_3

    if-eqz v10, :cond_3

    .line 141
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    .line 142
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v4

    invoke-static {v4, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    invoke-static {v3, v9, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    .line 143
    const-string v3, "Battle Dex"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 144
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 145
    return-void

    .line 147
    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v11

    iput-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    .line 149
    .end local v2    # "opponents":Ljava/util/List;
    .end local v10    # "hasBattleVisual":Z
    :cond_4
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownStateReader;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    move-result-object v2

    .line 150
    .local v2, "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    if-nez v2, :cond_7

    .line 151
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    if-nez v3, :cond_5

    .line 152
    const-string v3, "Start Crown in RetroArch and enable Network Commands"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    goto :goto_1

    .line 153
    :cond_5
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    if-eqz v3, :cond_6

    .line 154
    const-string v3, "Transition"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 156
    :cond_6
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 157
    return-void

    .line 159
    :cond_7
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    .line 160
    .local v10, "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    if-eqz v10, :cond_9

    .line 161
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapGroup()I

    move-result v11

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapGroup()I

    move-result v12

    if-ne v11, v12, :cond_9

    .line 162
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapNumber()I

    move-result v11

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapNumber()I

    move-result v12

    if-ne v11, v12, :cond_9

    .line 163
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_8

    goto :goto_2

    :cond_8
    move v11, v9

    goto :goto_3

    :cond_9
    :goto_2
    move v11, v8

    .line 160
    :goto_3
    nop

    .line 164
    .local v11, "mapIdentityChanged":Z
    iget-boolean v12, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    if-eqz v12, :cond_b

    if-nez v11, :cond_b

    iget-wide v12, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    rem-long/2addr v12, v4

    cmp-long v12, v12, v6

    if-eqz v12, :cond_b

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    if-nez v12, :cond_a

    goto :goto_4

    :cond_a
    move v12, v9

    goto :goto_5

    :cond_b
    :goto_4
    move v12, v8

    .line 165
    .local v12, "shouldReadPlayer":Z
    :goto_5
    if-nez v0, :cond_c

    if-eqz v12, :cond_c

    .line 166
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->read()Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v13, v0

    goto :goto_6

    .line 168
    :cond_c
    move-object v13, v0

    .end local v0    # "decodedPlayer":Landroid/graphics/Bitmap;
    .local v13, "decodedPlayer":Landroid/graphics/Bitmap;
    :goto_6
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    if-eqz v0, :cond_e

    if-eqz v11, :cond_d

    goto :goto_7

    :cond_d
    move v0, v9

    goto :goto_8

    :cond_e
    :goto_7
    move v0, v8

    :goto_8
    move v14, v0

    .line 169
    .local v14, "requiresIdentityConfirmation":Z
    if-eqz v13, :cond_10

    .line 170
    if-eqz v14, :cond_f

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_f
    move v0, v8

    goto :goto_9

    :cond_10
    move v0, v9

    .line 169
    :goto_9
    move v15, v0

    .line 171
    .local v15, "playerConfirmed":Z
    const/4 v0, 0x0

    if-nez v15, :cond_16

    if-eqz v14, :cond_16

    .line 172
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->read()Ljava/util/List;

    move-result-object v4

    .line 173
    .local v4, "opponents":Ljava/util/List;
    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_11

    .line 174
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_12

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v3

    if-eqz v3, :cond_11

    goto :goto_a

    :cond_11
    move v8, v9

    .line 173
    :cond_12
    :goto_a
    move v3, v8

    .line 175
    .local v3, "hasBattleVisual":Z
    if-eqz v3, :cond_13

    .line 176
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    .line 177
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v5

    invoke-static {v5, v9}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {v0, v9, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    .line 178
    const-string v0, "Battle Dex"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 179
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 180
    return-void

    .line 182
    :cond_13
    iget-boolean v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    if-nez v5, :cond_14

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    .line 183
    :cond_14
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    if-eqz v0, :cond_15

    const-string v0, "Transition"

    goto :goto_b

    :cond_15
    const-string v0, "Waiting for Crown gameplay\u2026"

    :goto_b
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 184
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 185
    return-void

    .line 187
    .end local v3    # "hasBattleVisual":Z
    .end local v4    # "opponents":Ljava/util/List;
    :cond_16
    if-nez v13, :cond_17

    if-eqz v12, :cond_17

    .line 188
    const-string v0, "Transition"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 189
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 190
    return-void

    .line 192
    :cond_17
    if-eqz v13, :cond_18

    move-object v3, v13

    .local v3, "it":Landroid/graphics/Bitmap;
    const/16 v16, 0x0

    .line 193
    .local v16, "$i$a$-let-CrownTrackingView$poll$1":I
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 194
    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    .line 195
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    .line 196
    nop

    .line 192
    .end local v3    # "it":Landroid/graphics/Bitmap;
    .end local v16    # "$i$a$-let-CrownTrackingView$poll$1":I
    nop

    .line 197
    :cond_18
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->gameplayStarted:Z

    if-nez v0, :cond_19

    return-void

    .line 198
    :cond_19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapCatalog;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapCatalog;->path(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->loadMap(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Z)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 199
    const-string v0, "Transition"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 200
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 201
    return-void

    .line 203
    :cond_1a
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->loadedDataKey:Ljava/lang/String;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v8

    move v3, v0

    .line 204
    .local v3, "mapChanged":Z
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v18

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v19

    const/16 v21, 0x4

    const/16 v22, 0x0

    const/16 v20, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v8

    .line 205
    .local v8, "currentSurface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    if-eqz v3, :cond_1d

    .line 206
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemCatalog;->items(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItems:Ljava/util/List;

    .line 207
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapObjectCatalog;->objects(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapObjects:Ljava/util/List;

    .line 208
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    .line 209
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    if-eqz v0, :cond_1b

    .line 682
    nop

    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    const/16 v16, 0x0

    .line 209
    .local v16, "$i$a$-let-CrownTrackingView$poll$2":I
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v9, v4, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    .end local v16    # "$i$a$-let-CrownTrackingView$poll$2":I
    if-nez v0, :cond_1c

    :cond_1b
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItems:Ljava/util/List;

    :cond_1c
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 210
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->loadedDataKey:Ljava/lang/String;

    goto :goto_c

    .line 211
    :cond_1d
    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    const-wide/16 v20, 0x14

    rem-long v4, v4, v20

    cmp-long v0, v4, v6

    if-nez v0, :cond_1e

    .line 212
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    move-result-object v0

    if-eqz v0, :cond_1e

    .local v0, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    const/4 v4, 0x0

    .line 213
    .local v4, "$i$a$-let-CrownTrackingView$poll$3":I
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    .line 214
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v5, v9, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;)Ljava/util/List;

    move-result-object v5

    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 215
    nop

    .line 212
    .end local v0    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    .end local v4    # "$i$a$-let-CrownTrackingView$poll$3":I
    nop

    .line 217
    :cond_1e
    :goto_c
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownItemFix;->refresh(Ljava/lang/Object;)V

    if-nez v3, :cond_20

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-eq v8, v0, :cond_1f

    goto :goto_d

    :cond_1f
    move/from16 v35, v3

    goto/16 :goto_10

    .line 218
    :cond_20
    :goto_d
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 219
    if-eqz v8, :cond_22

    move-object v0, v8

    .local v0, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v4, 0x0

    .line 220
    .local v4, "$i$a$-let-CrownTrackingView$poll$4":I
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;

    invoke-virtual {v5, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounterCatalog;->forSurface(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 683
    .local v9, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v5

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 684
    .local v16, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_e
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_21

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    .line 685
    .local v23, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v32, v23

    check-cast v32, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;

    .local v32, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;
    const/16 v33, 0x0

    .line 220
    .local v33, "$i$a$-map-CrownTrackingView$poll$4$1":I
    move-object/from16 v34, v0

    .end local v0    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .local v34, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    move/from16 v35, v3

    .end local v3    # "mapChanged":Z
    .local v35, "mapChanged":Z
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->getSpecies()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->isCaught(I)Z

    move-result v29

    const/16 v30, 0xf

    const/16 v31, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v24, v32

    invoke-static/range {v24 .. v31}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;IIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;

    move-result-object v0

    .line 685
    .end local v32    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownEncounter;
    .end local v33    # "$i$a$-map-CrownTrackingView$poll$4$1":I
    invoke-interface {v6, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v34

    move/from16 v3, v35

    goto :goto_e

    .line 686
    .end local v23    # "item$iv$iv":Ljava/lang/Object;
    .end local v34    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v35    # "mapChanged":Z
    .restart local v0    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v3    # "mapChanged":Z
    :cond_21
    move-object/from16 v34, v0

    move/from16 v35, v3

    .end local v0    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v3    # "mapChanged":Z
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    .restart local v34    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v35    # "mapChanged":Z
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 683
    nop

    .line 220
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    nop

    .line 219
    .end local v4    # "$i$a$-let-CrownTrackingView$poll$4":I
    .end local v34    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    goto :goto_f

    .end local v35    # "mapChanged":Z
    .restart local v3    # "mapChanged":Z
    :cond_22
    move/from16 v35, v3

    .end local v3    # "mapChanged":Z
    .restart local v35    # "mapChanged":Z
    const/4 v0, 0x0

    .line 221
    :goto_f
    if-nez v0, :cond_23

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 219
    :cond_23
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->encounters:Ljava/util/List;

    .line 223
    :goto_10
    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    const-wide/16 v5, 0x4

    rem-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_24

    .line 224
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)Ljava/util/List;

    move-result-object v3

    .line 225
    .local v3, "sprites":Ljava/util/List;
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v4

    .line 682
    const/4 v0, 0x0

    .line 225
    .local v0, "$i$a$-synchronized-CrownTrackingView$poll$5":I
    :try_start_0
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveMapSprites:Ljava/util/List;

    .end local v0    # "$i$a$-synchronized-CrownTrackingView$poll$5":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v4

    goto :goto_11

    :catchall_0
    move-exception v0

    monitor-exit v4

    throw v0

    .line 227
    .end local v3    # "sprites":Ljava/util/List;
    :cond_24
    :goto_11
    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    const-wide/16 v5, 0x5

    rem-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_25

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->read(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_25

    .line 682
    .local v0, "it":Ljava/util/List;
    const/4 v3, 0x0

    .line 227
    .local v3, "$i$a$-let-CrownTrackingView$poll$6":I
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->party:Ljava/util/List;

    .line 228
    .end local v0    # "it":Ljava/util/List;
    .end local v3    # "$i$a$-let-CrownTrackingView$poll$6":I
    :cond_25
    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->pollNumber:J

    const-wide/16 v5, 0xa

    rem-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-nez v0, :cond_26

    .line 229
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;

    .line 230
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 231
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    const-string v5, "pokemon_crown"

    .line 233
    const-string v6, "force_shiny_starter"

    .line 234
    nop

    .line 230
    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    .line 229
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer;->poll(Z)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer$Result;

    move-result-object v0

    goto :goto_12

    .line 237
    :cond_26
    const/4 v0, 0x0

    .line 228
    :goto_12
    nop

    .line 238
    .local v0, "shinyResult":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer$Result;
    if-nez v0, :cond_27

    const/4 v3, -0x1

    goto :goto_13

    :cond_27
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownShinyStarterEnforcer$Result;->ordinal()I

    move-result v4

    aget v3, v3, v4

    :goto_13
    packed-switch v3, :pswitch_data_0

    :pswitch_0
    new-instance v3, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v3}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v3

    .line 241
    :pswitch_1
    const-string v3, "Could not update starter"

    goto :goto_14

    .line 240
    :pswitch_2
    const-string v3, "Shiny starter + max EVs verified"

    goto :goto_14

    .line 239
    :pswitch_3
    const-string v3, "Applying shiny starter + max EVs\u2026"

    goto :goto_14

    .line 242
    :pswitch_4
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v3, :cond_28

    const-string v3, "Map asset not extracted yet"

    goto :goto_14

    :cond_28
    const-string v3, "Live"

    .line 238
    :goto_14
    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 244
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->postInvalidate()V

    .line 245
    return-void

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private final sp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 679
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 613
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 25

    .line 653
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    .line 654
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 723
    .local v3, "$i$f$count":I
    instance-of v4, v2, Ljava/util/Collection;

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v5

    goto :goto_1

    .line 724
    :cond_0
    const/4 v4, 0x0

    .line 725
    .local v4, "count$iv":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v9, 0x0

    .line 654
    .local v9, "$i$a$-count-CrownTrackingView$hudTelemetry$field$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v10

    const-string v11, "pickup"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 725
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v9    # "$i$a$-count-CrownTrackingView$hudTelemetry$field$1":I
    if-eqz v8, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-gez v4, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 726
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_2
    nop

    .line 654
    .end local v2    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$count":I
    .end local v4    # "count$iv":I
    :goto_1
    move v2, v4

    .line 655
    .local v2, "field":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 727
    .local v4, "$i$f$count":I
    instance-of v6, v3, Ljava/util/Collection;

    if-eqz v6, :cond_3

    move-object v6, v3

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v5

    goto :goto_3

    .line 728
    :cond_3
    const/4 v6, 0x0

    .line 729
    .local v6, "count$iv":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_4
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    const/4 v10, 0x0

    .line 655
    .local v10, "$i$a$-count-CrownTrackingView$hudTelemetry$hidden$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "hidden"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 729
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownMapItemDefinition;
    .end local v10    # "$i$a$-count-CrownTrackingView$hudTelemetry$hidden$1":I
    if-eqz v9, :cond_4

    add-int/lit8 v6, v6, 0x1

    if-gez v6, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_2

    .line 730
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_5
    nop

    .line 655
    .end local v3    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$count":I
    .end local v6    # "count$iv":I
    :goto_3
    move v3, v6

    .line 656
    .local v3, "hidden":I
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v4

    move-object v6, v4

    .local v6, "$this$hudTelemetry_u24lambda_u2432":Ljava/util/List;
    const/4 v7, 0x0

    .line 657
    .local v7, "$i$a$-buildList-CrownTrackingView$hudTelemetry$items$1":I
    if-lez v2, :cond_6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " Field"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 658
    :cond_6
    if-lez v3, :cond_7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " Hidden"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 659
    :cond_7
    nop

    .line 656
    .end local v6    # "$this$hudTelemetry_u24lambda_u2432":Ljava/util/List;
    .end local v7    # "$i$a$-buildList-CrownTrackingView$hudTelemetry$items$1":I
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    .line 659
    const-string v4, "  \u00b7  "

    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    const/16 v13, 0x3e

    const/4 v14, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v6 .. v14}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    .line 656
    nop

    .line 660
    .local v18, "items":Ljava/lang/String;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;

    .line 661
    .local v4, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    nop

    .line 662
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->status:Ljava/lang/String;

    .line 663
    if-eqz v1, :cond_8

    .line 682
    move-object v7, v1

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    const/4 v8, 0x0

    .line 663
    .local v8, "$i$a$-let-CrownTrackingView$hudTelemetry$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapGroup()I

    move-result v9

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapNumber()I

    move-result v10

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v11

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Map "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, ":"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "   X "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "   Y "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .end local v8    # "$i$a$-let-CrownTrackingView$hudTelemetry$1":I
    goto :goto_4

    :cond_8
    const/4 v7, 0x0

    :goto_4
    if-nez v7, :cond_9

    const-string v7, ""

    :cond_9
    move-object/from16 v17, v7

    .line 664
    nop

    .line 666
    const/16 v7, 0xa
    new-array v7, v7, [Z
    if-eqz v4, :crown_badges_done
    const/4 v8, 0x0
    :crown_badge_loop
    const/16 v9, 0x820
    add-int/2addr v9, v8
    const/16 v10, 0x8
    if-lt v8, v10, :crown_badge_flag
    const/16 v9, 0x961
    add-int/2addr v9, v8
    :crown_badge_flag
    invoke-virtual {v4, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;->isSet(I)Z
    move-result v10
    aput-boolean v10, v7, v8
    add-int/lit8 v8, v8, 0x1
    const/16 v9, 0xa
    if-lt v8, v9, :crown_badge_loop
    :crown_badges_done

    .line 667
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->party:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    const/4 v8, 0x6

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 731
    .local v8, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v5, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v5

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 732
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 733
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v14, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/4 v15, 0x0

    .line 668
    .local v15, "$i$a$-map-CrownTrackingView$hudTelemetry$2":I
    move-object/from16 v21, v1

    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .local v21, "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    .line 669
    .local v1, "speciesId":I
    move/from16 v22, v2

    .end local v2    # "field":I
    .local v22, "field":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    .line 670
    nop

    .line 671
    move/from16 v23, v3

    .end local v3    # "hidden":I
    .local v23, "hidden":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownSpecies;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_b

    goto :goto_7

    :cond_b
    move-object/from16 v24, v4

    goto :goto_8

    :cond_c
    :goto_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v4

    .end local v4    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    .local v24, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 672
    :goto_8
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v0

    invoke-virtual {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v4

    .line 669
    invoke-direct {v2, v1, v3, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;Z)V

    iget-boolean v0, v14, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eqz v0, :party_member_ready
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->forEgg()Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    move-result-object v2
    :party_member_ready

    .line 673
    nop

    .line 733
    .end local v1    # "speciesId":I
    .end local v14    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v15    # "$i$a$-map-CrownTrackingView$hudTelemetry$2":I
    invoke-interface {v9, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move/from16 v2, v22

    move/from16 v3, v23

    move-object/from16 v4, v24

    goto :goto_6

    .line 734
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    .end local v21    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .end local v22    # "field":I
    .end local v23    # "hidden":I
    .end local v24    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .restart local v2    # "field":I
    .restart local v3    # "hidden":I
    .restart local v4    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownFlagSnapshot;
    :cond_d
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    move-object/from16 v20, v9

    check-cast v20, Ljava/util/List;

    .line 731
    nop

    .line 661
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-object v15, v0

    move-object/from16 v16, v6

    move-object/from16 v19, v7

    invoke-direct/range {v15 .. v20}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 637
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    .line 638
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    .line 639
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    .line 640
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 641
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->invalidate()V

    .line 642
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 606
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 607
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 608
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLiveObjectReader;->close()V

    .line 609
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownBattleDexCatalog;->close()V

    .line 610
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 611
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 29
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "canvas"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 276
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->draw(Landroid/view/View;Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_crown_live_map

    return-void

    :cond_crown_live_map

    .line 277
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 278
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 279
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleEntries()Ljava/util/List;

    move-result-object v2

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    invoke-virtual {v0, v8, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/util/List;I)V

    .line 280
    return-void

    .line 282
    :cond_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    .line 682
    const/4 v0, 0x0

    .line 282
    .local v0, "$i$a$-synchronized-CrownTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->liveMapSprites:Ljava/util/List;

    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;Landroid/graphics/Bitmap;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "$i$a$-synchronized-CrownTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v2

    .line 283
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    move-result-object v9

    .line 284
    .local v9, "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;

    move-result-object v10

    .line 285
    .local v10, "map":Landroid/graphics/Bitmap;
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->embeddedHud:Z

    if-nez v1, :cond_1

    invoke-direct {v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;)V

    .line 286
    :cond_1
    if-nez v9, :cond_2

    .line 287
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 288
    const-string v1, "Waiting for game"

    const-string v2, "The live map opens when Crown gameplay is detected."

    invoke-direct {v7, v8, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    return-void

    .line 291
    :cond_2
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v10, :cond_7

    .line 292
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 293
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getLayoutOffset()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 682
    .local v5, "it":I
    const/4 v6, 0x0

    .line 293
    .local v6, "$i$a$-takeIf-CrownTrackingView$onDraw$layout$1":I
    if-ltz v5, :cond_3

    goto :goto_0

    :cond_3
    move v2, v3

    .end local v5    # "it":I
    .end local v6    # "$i$a$-takeIf-CrownTrackingView$onDraw$layout$1":I
    :goto_0
    if-eqz v2, :cond_4

    move-object v1, v4

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x10

    invoke-static {v2}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v1, :cond_5

    const/4 v2, 0x6

    const/16 v3, 0x30

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    :cond_5
    const-string v1, "unknown"

    .line 294
    .local v1, "layout":Ljava/lang/String;
    :cond_6
    const-string v2, "Map not available"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing Crown layout "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v8, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    return-void

    .line 298
    .end local v1    # "layout":Ljava/lang/String;
    :cond_7
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->embeddedHud:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_8

    move v4, v5

    goto :goto_2

    :cond_8
    const/high16 v4, 0x42900000    # 72.0f

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v4

    :goto_2
    move v11, v4

    .line 299
    .local v11, "contentTop":F
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->embeddedHud:Z

    const/high16 v6, 0x40000000    # 2.0f

    if-eqz v4, :cond_9

    move v4, v6

    goto :goto_3

    :cond_9
    const/high16 v4, 0x41400000    # 12.0f

    :goto_3
    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v12

    .line 300
    .local v12, "margin":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float v13, v12, v6

    const/high16 v14, 0x3f800000    # 1.0f

    add-float/2addr v13, v14

    cmpg-float v4, v4, v13

    if-lez v4, :cond_14

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    add-float v13, v11, v12

    add-float/2addr v13, v14

    cmpg-float v4, v4, v13

    if-lez v4, :cond_14

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    if-lez v4, :cond_14

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-gtz v4, :cond_a

    move-object/from16 v26, v0

    goto/16 :goto_a

    .line 301
    :cond_a
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Integer;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapGroup()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v3

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getMapNumber()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v2

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v15, 0x2

    aput-object v13, v4, v15

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v16, 0x3

    aput-object v13, v4, v16

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 302
    .local v13, "playerPosition":Ljava/util/List;
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastCenteredPlayer:Ljava/util/List;

    invoke-static {v13, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 303
    iput v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    .line 304
    iput v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    .line 305
    iput-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 307
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    int-to-float v15, v15

    mul-float/2addr v15, v12

    sub-float/2addr v4, v15

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float v15, v4, v15

    .line 308
    .local v15, "horizontalScale":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v11

    sub-float/2addr v4, v12

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v4, v2

    .line 309
    .local v4, "verticalScale":F
    iget-boolean v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->embeddedHud:Z

    if-eqz v2, :cond_c

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapViewMode()Ljava/lang/String;

    move-result-object v2

    const-string v14, "fit"

    invoke-static {v2, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 310
    invoke-static {v15, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_4

    .line 312
    :cond_c
    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 309
    :goto_4
    move v14, v2

    .line 314
    .local v14, "baseScale":F
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    mul-float/2addr v2, v14

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v17

    .line 682
    .local v17, "it":F
    const/16 v18, 0x0

    .line 314
    .local v18, "$i$a$-takeIf-CrownTrackingView$onDraw$scale$1":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v19

    if-nez v19, :cond_d

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isNaN(F)Z

    move-result v19

    if-nez v19, :cond_d

    const/16 v19, 0x1

    goto :goto_5

    :cond_d
    move/from16 v19, v3

    :goto_5
    if-eqz v19, :cond_e

    cmpl-float v5, v17, v5

    if-lez v5, :cond_e

    const/16 v16, 0x1

    goto :goto_6

    :cond_e
    move/from16 v16, v3

    .end local v17    # "it":F
    .end local v18    # "$i$a$-takeIf-CrownTrackingView$onDraw$scale$1":I
    :goto_6
    if-eqz v16, :cond_f

    goto :goto_7

    :cond_f
    const/4 v2, 0x0

    :goto_7
    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    move v5, v2

    .line 315
    .local v5, "scale":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v16, v2, v5

    .line 316
    .local v16, "mapWidth":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v17, v2, v5

    .line 317
    .local v17, "mapHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v18, v12, v6

    sub-float v18, v2, v18

    .line 318
    .local v18, "viewportWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v11

    sub-float v19, v2, v12

    .line 319
    .local v19, "viewportHeight":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getX()I

    move-result v2

    int-to-float v2, v2

    const/high16 v20, 0x3f000000    # 0.5f

    add-float v2, v2, v20

    const/high16 v21, 0x41800000    # 16.0f

    mul-float v2, v2, v21

    mul-float v22, v2, v5

    .line 320
    .local v22, "playerCenterX":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;->getY()I

    move-result v2

    int-to-float v2, v2

    add-float v2, v2, v20

    mul-float v2, v2, v21

    mul-float v20, v2, v5

    .line 321
    .local v20, "playerCenterY":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v6

    sub-float v2, v2, v22

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    add-float/2addr v2, v1

    .line 322
    .local v2, "desiredLeft":F
    div-float v1, v19, v6

    add-float/2addr v1, v11

    sub-float v1, v1, v20

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    add-float/2addr v3, v1

    .line 323
    .local v3, "desiredTop":F
    cmpg-float v1, v16, v18

    if-gtz v1, :cond_10

    .line 324
    sub-float v1, v18, v16

    div-float/2addr v1, v6

    add-float/2addr v1, v12

    goto :goto_8

    .line 325
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v12

    sub-float v1, v1, v16

    invoke-static {v2, v1, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 323
    :goto_8
    nop

    .line 326
    .local v1, "left":F
    cmpg-float v24, v17, v19

    if-gtz v24, :cond_11

    .line 327
    sub-float v24, v19, v17

    div-float v24, v24, v6

    add-float v24, v11, v24

    goto :goto_9

    .line 328
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v12

    sub-float v6, v6, v17

    invoke-static {v3, v6, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v24

    .line 326
    :goto_9
    move/from16 v6, v24

    .line 329
    .local v6, "top":F
    move/from16 v24, v2

    .end local v2    # "desiredLeft":F
    .local v24, "desiredLeft":F
    new-instance v2, Landroid/graphics/RectF;

    move/from16 v25, v3

    .end local v3    # "desiredTop":F
    .local v25, "desiredTop":F
    add-float v3, v1, v16

    move/from16 v26, v4

    .end local v4    # "verticalScale":F
    .local v26, "verticalScale":F
    add-float v4, v6, v17

    invoke-direct {v2, v1, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v4, v2

    .line 331
    .local v4, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 332
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v12

    invoke-virtual {v8, v12, v11, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 333
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 334
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->bitmap(Landroid/view/View;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-virtual {v8, v10, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 335
    invoke-virtual {v8, v4}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 336
    invoke-direct {v7, v8, v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawAuthoredObjects(Landroid/graphics/Canvas;FFF)V

    .line 337
    invoke-direct {v7, v8, v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawHiddenItems(Landroid/graphics/Canvas;FFF)V

    .line 338
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v3

    move v2, v1

    .end local v1    # "left":F
    .local v2, "left":F
    move-object/from16 v1, p0

    move/from16 v23, v2

    move/from16 v21, v24

    .end local v2    # "left":F
    .end local v24    # "desiredLeft":F
    .local v21, "desiredLeft":F
    .local v23, "left":F
    move-object/from16 v2, p1

    move/from16 v24, v25

    .end local v25    # "desiredTop":F
    .local v24, "desiredTop":F
    move/from16 v25, v26

    move-object/from16 v26, v0

    move-object v0, v4

    .end local v4    # "destination":Landroid/graphics/RectF;
    .local v0, "destination":Landroid/graphics/RectF;
    .local v25, "verticalScale":F
    .local v26, "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
    move/from16 v4, v23

    move/from16 v27, v5

    .end local v5    # "scale":F
    .local v27, "scale":F
    move v5, v6

    move/from16 v28, v6

    .end local v6    # "top":F
    .local v28, "top":F
    move/from16 v6, v27

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawLiveObjects(Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    .line 339
    move-object v3, v9

    move/from16 v5, v28

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;FFF)V

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;->draw(Landroid/graphics/Canvas;)V

    .line 340
    move/from16 v2, v23

    move/from16 v1, v27

    move/from16 v3, v28

    .end local v23    # "left":F
    .end local v27    # "scale":F
    .end local v28    # "top":F
    .local v1, "scale":F
    .restart local v2    # "left":F
    .local v3, "top":F
    invoke-direct {v7, v8, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawItemPulses(Landroid/graphics/Canvas;FFF)V

    invoke-static {v7, v8, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->update(Landroid/view/View;Landroid/graphics/Canvas;FFF)V

    .line 341
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 342
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->embeddedHud:Z

    if-nez v4, :cond_12

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawMapItemCount(Landroid/graphics/Canvas;)V

    .line 343
    :cond_12
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->drawEncounterPanel(Landroid/graphics/Canvas;)V

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->drawLabel(Landroid/view/View;Landroid/graphics/Canvas;)V

    .line 345
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 346
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 347
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0x55

    const/16 v6, 0x60

    move/from16 v27, v1

    .end local v1    # "scale":F
    .restart local v27    # "scale":F
    const/16 v1, 0x41

    invoke-static {v1, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 348
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 349
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 350
    return-void

    .line 314
    .end local v2    # "left":F
    .end local v3    # "top":F
    .end local v16    # "mapWidth":F
    .end local v17    # "mapHeight":F
    .end local v18    # "viewportWidth":F
    .end local v19    # "viewportHeight":F
    .end local v20    # "playerCenterY":F
    .end local v21    # "desiredLeft":F
    .end local v22    # "playerCenterX":F
    .end local v24    # "desiredTop":F
    .end local v25    # "verticalScale":F
    .end local v26    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
    .end local v27    # "scale":F
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
    .local v4, "verticalScale":F
    :cond_13
    return-void

    .line 300
    .end local v4    # "verticalScale":F
    .end local v13    # "playerPosition":Ljava/util/List;
    .end local v14    # "baseScale":F
    .end local v15    # "horizontalScale":F
    :cond_14
    move-object/from16 v26, v0

    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
    .restart local v26    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
    :goto_a
    return-void

    .line 282
    .end local v9    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;
    .end local v10    # "map":Landroid/graphics/Bitmap;
    .end local v11    # "contentTop":F
    .end local v12    # "margin":F
    .end local v26    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView$RenderState;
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

    .line 576
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 577
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->selectedOpponent:I

    .line 578
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->invalidate()V

    .line 579
    return v1

    .line 581
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 582
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->invalidate()V

    .line 583
    return v1

    .line 585
    :cond_1
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_crown_touch_continue

    return v1

    :cond_crown_touch_continue
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 586
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 592
    :pswitch_1
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->panning:Z

    goto :goto_1

    .line 593
    :pswitch_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->panning:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v0

    if-nez v0, :cond_3

    .line 594
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastPanX:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    .line 595
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastPanY:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    .line 596
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastPanX:F

    .line 597
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastPanY:F

    .line 598
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->invalidate()V

    goto :goto_1

    .line 600
    :pswitch_3
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->panning:Z

    goto :goto_1

    .line 588
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastPanX:F

    .line 589
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->lastPanY:F

    .line 590
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    const v3, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->panning:Z

    .line 602
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownLocation;

    if-nez v0, :cond_5

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    move v1, v2

    :cond_5
    :goto_2
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public setHudEmbedded(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 629
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->embeddedHud:Z

    .line 630
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapZoom:F

    .line 631
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanX:F

    .line 632
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->mapPanY:F

    .line 633
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrown/CrownTrackingView;->invalidate()V

    .line 634
    return-void
.end method
