.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;
.super Landroid/view/View;
.source "OdysseyTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOdysseyTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OdysseyTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,683:1\n1#2:684\n1#2:735\n1557#3:685\n1628#3,3:686\n1863#3,2:689\n1863#3,2:691\n774#3:693\n865#3,2:694\n1863#3,2:696\n774#3:698\n865#3,2:699\n1863#3,2:701\n774#3:703\n865#3,2:704\n774#3:706\n865#3,2:707\n1557#3:709\n1628#3,3:710\n1557#3:713\n1628#3,3:714\n1557#3:717\n1628#3,3:718\n1557#3:721\n1628#3,3:722\n1611#3,9:725\n1863#3:734\n1864#3:736\n1620#3:737\n1062#3:738\n1782#3,4:739\n1782#3,4:743\n1557#3:747\n1628#3,3:748\n*S KotlinDebug\n*F\n+ 1 OdysseyTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView\n*L\n563#1:735\n215#1:685\n215#1:686,3\n386#1:689,2\n403#1:691,2\n411#1:693\n411#1:694,2\n411#1:696,2\n433#1:698\n433#1:699,2\n443#1:701,2\n458#1:703\n458#1:704,2\n459#1:706\n459#1:707,2\n467#1:709\n467#1:710,3\n477#1:713\n477#1:714,3\n494#1:717\n494#1:718,3\n548#1:721\n548#1:722,3\n563#1:725,9\n563#1:734\n563#1:736\n563#1:737\n566#1:738\n648#1:739,4\n649#1:743,4\n660#1:747\n660#1:748,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b0\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u00012\u00020\u0002:\u0002\u0098\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010a\u001a\u00020bH\u0002J\"\u0010c\u001a\u00020@2\u0008\u0010d\u001a\u0004\u0018\u0001072\u0006\u0010e\u001a\u00020G2\u0006\u0010f\u001a\u00020@H\u0002J\u0010\u0010g\u001a\u00020b2\u0006\u0010h\u001a\u00020iH\u0014J\u001a\u0010j\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0008\u0010e\u001a\u0004\u0018\u00010GH\u0002J0\u0010k\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0006\u0010e\u001a\u00020G2\u0006\u0010l\u001a\u00020:2\u0006\u0010m\u001a\u00020:2\u0006\u0010n\u001a\u00020:H\u0002J(\u0010o\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0006\u0010p\u001a\u00020:2\u0006\u0010q\u001a\u00020:2\u0006\u0010n\u001a\u00020:H\u0002J6\u0010r\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u000c\u0010s\u001a\u0008\u0012\u0004\u0012\u00020P0B2\u0006\u0010p\u001a\u00020:2\u0006\u0010q\u001a\u00020:2\u0006\u0010n\u001a\u00020:H\u0002J(\u0010t\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0006\u0010p\u001a\u00020:2\u0006\u0010q\u001a\u00020:2\u0006\u0010n\u001a\u00020:H\u0002J(\u0010u\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0006\u0010p\u001a\u00020:2\u0006\u0010q\u001a\u00020:2\u0006\u0010n\u001a\u00020:H\u0002J\u0010\u0010v\u001a\u00020b2\u0006\u0010h\u001a\u00020iH\u0002J\u0010\u0010w\u001a\u00020b2\u0006\u0010h\u001a\u00020iH\u0002J@\u0010x\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0006\u0010y\u001a\u00020*2\u0006\u0010z\u001a\u00020C2\u0006\u0010{\u001a\u00020C2\u0006\u0010p\u001a\u00020:2\u0006\u0010q\u001a\u00020:2\u0006\u0010n\u001a\u00020:H\u0002J \u0010|\u001a\u00020b2\u0006\u0010h\u001a\u00020i2\u0006\u0010}\u001a\u0002072\u0006\u0010~\u001a\u000207H\u0002J\u0010\u0010\u007f\u001a\u00020b2\u0006\u0010h\u001a\u00020iH\u0002J.\u0010\u0080\u0001\u001a\u0015\u0012\u0011\u0012\u000f\u0012\u0004\u0012\u00020C\u0012\u0004\u0012\u00020:0\u0081\u00010B2\u0007\u0010\u0082\u0001\u001a\u00020C2\u0007\u0010\u0083\u0001\u001a\u00020CH\u0002J\u001b\u0010\u0084\u0001\u001a\u00020:2\u0007\u0010\u0085\u0001\u001a\u00020C2\u0007\u0010\u0086\u0001\u001a\u00020CH\u0002J\u0012\u0010\u0087\u0001\u001a\u0002072\u0007\u0010\u0088\u0001\u001a\u00020CH\u0002J\u0013\u0010\u0089\u0001\u001a\u00020@2\u0008\u0010\u008a\u0001\u001a\u00030\u008b\u0001H\u0016J\t\u0010\u008c\u0001\u001a\u00020@H\u0016J\u0007\u0010\u008d\u0001\u001a\u00020@J\u0012\u0010\u008e\u0001\u001a\u00020b2\u0007\u0010\u008f\u0001\u001a\u00020@H\u0016J\t\u0010\u0090\u0001\u001a\u00020bH\u0016J\t\u0010\u0091\u0001\u001a\u000207H\u0002J\n\u0010\u0092\u0001\u001a\u00030\u0093\u0001H\u0016J\t\u0010\u0094\u0001\u001a\u00020bH\u0014J\u0012\u0010\u0095\u0001\u001a\u00020:2\u0007\u0010\u0096\u0001\u001a\u00020:H\u0002J\u0012\u0010\u0097\u0001\u001a\u00020:2\u0007\u0010\u0096\u0001\u001a\u00020:H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\'\u001a\u0004\u0018\u00010(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010)\u001a\n +*\u0004\u0018\u00010*0*X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010,R\u0018\u0010-\u001a\n +*\u0004\u0018\u00010.0.X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010/R\u000e\u00100\u001a\u000201X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u000203X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u000205X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00106\u001a\u0004\u0018\u000107X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000107X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010<\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020:X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010A\u001a\n\u0012\u0004\u0012\u00020C\u0018\u00010BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u00010GX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010H\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010I\u001a\u0004\u0018\u00010*X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010J\u001a\u0008\u0012\u0004\u0012\u00020K0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010L\u001a\u0008\u0012\u0004\u0012\u00020K0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010M\u001a\u0008\u0012\u0004\u0012\u00020N0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010O\u001a\u0008\u0012\u0004\u0012\u00020P0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010Q\u001a\u000e\u0012\u0004\u0012\u00020C\u0012\u0004\u0012\u00020C0RX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010S\u001a\u0004\u0018\u00010TX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010U\u001a\u0008\u0012\u0004\u0012\u00020V0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010W\u001a\u0004\u0018\u00010XX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010Y\u001a\u0008\u0012\u0004\u0012\u00020Z0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010[\u001a\u0008\u0012\u0004\u0012\u00020\\0BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010^\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020`X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0099\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "stateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;",
        "playerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "liveObjectReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;",
        "dynamicGraphicsReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;",
        "mapObjectCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;",
        "flagReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;",
        "encounterCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;",
        "battleDexCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;",
        "partyReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "battleDexReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;",
        "encounterSurfaceReader",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;",
        "possibleCatchesPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
        "shinyStarterEnforcer",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;",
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
        "selectedOpponent",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;",
        "mapBitmap",
        "playerBitmap",
        "mapItems",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;",
        "unclaimedMapItems",
        "mapObjects",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;",
        "liveMapSprites",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;",
        "dynamicGraphicsIds",
        "",
        "flagSnapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;",
        "encounterSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "battleOpponents",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;",
        "party",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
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
        "drawBattleDex",
        "weaknesses",
        "Lkotlin/Pair;",
        "type1",
        "type2",
        "effectiveness",
        "attack",
        "defense",
        "typeName",
        "type",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "performClick",
        "hasDetectedGame",
        "setHudEmbedded",
        "enabled",
        "onCompanionSettingsChanged",
        "mapViewMode",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "onDetachedFromWindow",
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

.field private final battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

.field private final battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;

.field private volatile battleOpponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private volatile dynamicGraphicsIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;

.field private embeddedHud:Z

.field private final encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;

.field private volatile encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

.field private volatile encounters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;",
            ">;"
        }
    .end annotation
.end field

.field private final flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

.field private volatile flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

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
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;

.field private loadedDataKey:Ljava/lang/String;

.field private loadedMapPath:Ljava/lang/String;

.field private volatile location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;

.field private volatile mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

.field private volatile mapObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;",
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

.field private final shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;

.field private final stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;

.field private volatile status:Ljava/lang/String;

.field private volatile unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$D7BXZF_h5rUQBz1CYqkoF4sKsN8(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$H1-il0XPvJ1GTEBHjwXJUeThgWc(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->poll$lambda$4(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$HfBtVzfpvO-e35RjBkAgiNIDFcs(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawAuthoredObjects$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$IK4id76Ytm7WgFru2osWeSgIbAo(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$JwgSY-mQlEvnw5WQ4x3KmvKHhtk(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$N5azDtfFdDF0WTQjJRbYS5JLf8g(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$h4LO52eUIZG_xW6IhBJeHM44j3o(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->poll$lambda$5(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 18
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 42
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-direct {v0, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 43
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;

    .line 44
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v7, 0x2

    invoke-direct {v0, v6, v3, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    .line 45
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;

    .line 46
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;

    .line 47
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;

    .line 48
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

    .line 49
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

    .line 50
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    .line 52
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 53
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 54
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 52
    const/16 v15, 0x20

    const/16 v16, 0x0

    const-wide/32 v8, 0x2024029

    const-wide/32 v10, 0x2024284

    const/16 v12, 0x64

    const/4 v14, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 56
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;

    .line 57
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 58
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    sget-object v12, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 57
    const/16 v16, 0xe0

    const/16 v17, 0x0

    const-wide/32 v8, 0x2036dfc

    const/16 v10, 0x280

    const/16 v11, 0x3ff

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v17}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 60
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-direct {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;-><init>(FF)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V

    .line 61
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->Companion:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;->shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 62
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;

    .line 63
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    const-string v3, "pokemon_odyssey"

    invoke-virtual {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 65
    nop

    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/pokemon_odyssey/items/hidden_item.png"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    .line 65
    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .line 684
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v6, 0x0

    .local v6, "$i$f$hiddenItemIcon$stub_for_inlining":I
    const/4 v7, 0x0

    .line 65
    .local v7, "$i$a$-use-OdysseyTrackingView$hiddenItemIcon$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v6    # "$i$f$hiddenItemIcon$stub_for_inlining":I
    .end local v7    # "$i$a$-use-OdysseyTrackingView$hiddenItemIcon$1":I
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 66
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->renderLock:Ljava/lang/Object;

    .line 68
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    .line 72
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    .line 85
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItems:Ljava/util/List;

    .line 86
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 87
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjects:Ljava/util/List;

    .line 88
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveMapSprites:Ljava/util/List;

    .line 89
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    .line 91
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounters:Ljava/util/List;

    .line 93
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 94
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->party:Ljava/util/List;

    .line 95
    const-string v0, "Waiting for Pok\u00e9mon Odyssey v4.1"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 98
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$scaleDetector$1;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;)V

    check-cast v3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v0, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 111
    nop

    .line 112
    const/16 v0, 0xe

    const/16 v3, 0x16

    invoke-static {v5, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->setBackgroundColor(I)V

    .line 113
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;)V

    const-wide/16 v7, 0x14

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 114
    nop

    .line 35
    return-void

    .line 65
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

.method public static final synthetic access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    return-object v0
.end method

.method public static final synthetic access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    return v0
.end method

.method public static final synthetic access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;
    .param p1, "<set-?>"    # F

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    return-void
.end method

.method public static final synthetic access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;
    .param p1, "<set-?>"    # F

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    return-void
.end method

.method public static final synthetic access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;
    .param p1, "<set-?>"    # F

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    return-void
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 680
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawAuthoredObjects(Landroid/graphics/Canvas;FFF)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 378
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    .line 379
    .local v9, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda3;-><init>()V

    .line 380
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda4;-><init>()V

    .line 381
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 382
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    .line 379
    move-object v10, v0

    .line 383
    .local v10, "unclaimedPickupIds":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v11

    .line 384
    .local v11, "pickupIds":Ljava/util/Set;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "show_pickup_items"

    const/4 v12, 0x1

    invoke-virtual {v0, v1, v2, v12}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v13

    .line 385
    .local v13, "showPickups":Z
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveMapSprites:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$drawAuthoredObjects$liveIds$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$drawAuthoredObjects$liveIds$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v14

    .line 386
    .local v14, "liveIds":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjects:Ljava/util/List;

    move-object v15, v0

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 689
    .local v16, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;

    .local v19, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;
    const/16 v20, 0x0

    .line 387
    .local v20, "$i$a$-forEach-OdysseyTrackingView$drawAuthoredObjects$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getFlag()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    if-eqz v9, :cond_0

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getFlag()I

    move-result v1

    invoke-virtual {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->isSet(I)Z

    move-result v1

    if-ne v1, v12, :cond_0

    move v0, v12

    :cond_0
    if-nez v0, :cond_6

    .line 388
    :cond_1
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v13, :cond_2

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    goto :goto_2

    .line 389
    :cond_3
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 390
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_4
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getGraphicsId()I

    move-result v0

    :goto_1
    move v7, v0

    .line 391
    .local v7, "graphicsId":I
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_5

    goto :goto_2

    .line 392
    .local v2, "sprite":Landroid/graphics/Bitmap;
    :cond_5
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getX()I

    move-result v3

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getY()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v21, v7

    .end local v7    # "graphicsId":I
    .local v21, "graphicsId":I
    move/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 393
    nop

    .line 689
    .end local v2    # "sprite":Landroid/graphics/Bitmap;
    .end local v19    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;
    .end local v20    # "$i$a$-forEach-OdysseyTrackingView$drawAuthoredObjects$1":I
    .end local v21    # "graphicsId":I
    :cond_6
    :goto_2
    nop

    .end local v18    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 690
    :cond_7
    nop

    .line 394
    .end local v15    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$forEach":I
    return-void
.end method

.method private static final drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 380
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 381
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 383
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 383
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private final drawBattleDex(Landroid/graphics/Canvas;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 546
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 547
    .local v1, "opponents":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 548
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 721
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

    .line 722
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 723
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;

    .local v9, "opponent":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;
    const/4 v10, 0x0

    .line 549
    .local v10, "$i$a$-map-OdysseyTrackingView$drawBattleDex$entries$1":I
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    .line 550
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getSpecies()I

    move-result v12

    .line 551
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getSpecies()I

    move-result v13

    invoke-virtual {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseySpecies;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseySpecies;->getName()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_2

    :cond_1
    const-string v11, "Unknown"

    :cond_2
    move-object v13, v11

    .line 552
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getType1()I

    move-result v14

    .line 553
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getType2()I

    move-result v16

    .line 554
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getLevel()I

    move-result v17

    .line 555
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getCaught()Z

    move-result v18

    .line 556
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    move-object/from16 v19, v1

    .end local v1    # "opponents":Ljava/util/List;
    .local v19, "opponents":Ljava/util/List;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;->getSpecies()I

    move-result v1

    invoke-virtual {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 549
    move-object v11, v15

    move-object/from16 v20, v2

    move-object v2, v15

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .local v20, "$this$map$iv":Ljava/lang/Iterable;
    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v1

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;-><init>(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V

    .line 557
    nop

    .line 723
    .end local v9    # "opponent":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleOpponent;
    .end local v10    # "$i$a$-map-OdysseyTrackingView$drawBattleDex$entries$1":I
    invoke-interface {v4, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    goto :goto_0

    .line 724
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    .end local v19    # "opponents":Ljava/util/List;
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v1    # "opponents":Ljava/util/List;
    .restart local v2    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_3
    move-object/from16 v19, v1

    move-object/from16 v20, v2

    .end local v1    # "opponents":Ljava/util/List;
    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo":I
    .restart local v19    # "opponents":Ljava/util/List;
    .restart local v20    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 721
    nop

    .line 548
    .end local v3    # "$i$f$map":I
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 559
    .local v1, "entries":Ljava/util/List;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->selectedOpponent:I

    move-object/from16 v5, p1

    invoke-virtual {v2, v5, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/util/List;I)V

    .line 560
    return-void
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "detail"    # Ljava/lang/String;

    .line 533
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 534
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 535
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 536
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 537
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 538
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 539
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->sp(F)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 540
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xa0

    const/16 v4, 0xaa

    const/16 v5, 0x9b

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 541
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 542
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 543
    return-void
.end method

.method private final drawEncounterPanel(Landroid/graphics/Canvas;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 489
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_wild_encounters"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 490
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 491
    return-void

    .line 493
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 494
    .local v1, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounters:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 717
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

    .line 718
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 719
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;

    .local v9, "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;
    const/4 v10, 0x0

    .line 495
    .local v10, "$i$a$-map-OdysseyTrackingView$drawEncounterPanel$rows$1":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 496
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseySpecies;

    move-result-object v12

    if-eqz v12, :cond_1

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseySpecies;->getName()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2

    :cond_1
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getSpecies()I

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

    .line 497
    :cond_2
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getMinLevel()I

    move-result v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getMaxLevel()I

    move-result v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getChance()I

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

    .line 498
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 499
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getCaught()Z

    move-result v13

    .line 495
    invoke-direct {v11, v12, v2, v3, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getSpecies()I

    move-result v13

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pokemon(Ljava/lang/Object;I)V

    .line 500
    nop

    .line 719
    .end local v9    # "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;
    .end local v10    # "$i$a$-map-OdysseyTrackingView$drawEncounterPanel$rows$1":I
    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v16

    move/from16 v3, v17

    goto/16 :goto_0

    .line 720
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

    .line 717
    nop

    .line 494
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    nop

    .line 502
    .local v2, "rows":Ljava/util/List;
    if-eqz v1, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v6, p1

    goto :goto_1

    .line 506
    :cond_4
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getLabel()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-virtual {v3, v6, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V

    .line 507
    return-void

    .line 502
    :cond_5
    move-object/from16 v6, p1

    .line 503
    :goto_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 504
    return-void
.end method

.method private final drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 343
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 344
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 345
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 346
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pok\u00e9mon Odyssey"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 347
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 348
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 349
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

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

    .line 350
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 351
    if-eqz p2, :cond_2

    .line 352
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 353
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapNumber()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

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

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 354
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    const v2, 0x3f8147ae    # 1.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 355
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 356
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 357
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 360
    :cond_2
    return-void
.end method

.method private final drawHiddenItems(Landroid/graphics/Canvas;FFF)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 409
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 410
    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p4

    .line 411
    .local v1, "tileSize":F
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 693
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 694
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v11, 0x0

    .line 411
    .local v11, "$i$a$-filter-OdysseyTrackingView$drawHiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 694
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v11    # "$i$a$-filter-OdysseyTrackingView$drawHiddenItems$1":I
    if-eqz v10, :cond_1

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 695
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 693
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 411
    move-object v2, v5

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 696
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

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v8, 0x0

    .line 412
    .local v8, "$i$a$-forEach-OdysseyTrackingView$drawHiddenItems$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getX()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v9, p2, v9

    .line 413
    .local v9, "centerX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v1

    add-float v10, p3, v11

    .line 414
    .local v10, "centerY":F
    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float/2addr v11, v1

    .line 415
    .local v11, "markerSize":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 416
    nop

    .line 417
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 418
    nop

    .line 419
    new-instance v13, Landroid/graphics/RectF;

    .line 420
    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v9, v15

    .line 421
    div-float v16, v11, v14

    sub-float v4, v10, v16

    .line 422
    div-float v16, v11, v14

    move/from16 v17, v1

    .end local v1    # "tileSize":F
    .local v17, "tileSize":F
    add-float v1, v9, v16

    .line 423
    div-float v14, v11, v14

    add-float/2addr v14, v10

    .line 419
    invoke-direct {v13, v15, v4, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 425
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    .line 416
    const/4 v4, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v12, v4, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 427
    nop

    .line 696
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v8    # "$i$a$-forEach-OdysseyTrackingView$drawHiddenItems$2":I
    .end local v9    # "centerX":F
    .end local v10    # "centerY":F
    .end local v11    # "markerSize":F
    move/from16 v1, v17

    const/4 v4, 0x1

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 697
    .end local v17    # "tileSize":F
    .restart local v1    # "tileSize":F
    :cond_3
    nop

    .line 428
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

    .line 431
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "show_pickup_items"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 432
    .local v1, "showPickups":Z
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    invoke-virtual {v2, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 433
    .local v2, "showHidden":Z
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 698
    .local v4, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 699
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

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v12, 0x0

    .line 434
    .local v12, "$i$a$-filter-OdysseyTrackingView$drawItemPulses$items$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "pickup"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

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

    .line 699
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v12    # "$i$a$-filter-OdysseyTrackingView$drawItemPulses$items$1":I
    :goto_1
    if-eqz v13, :cond_0

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 700
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v5, v6

    check-cast v5, Ljava/util/List;

    .line 698
    nop

    .line 433
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 436
    .local v3, "items":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    return-void

    .line 437
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x4b0

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x44960000    # 1200.0f

    div-float/2addr v4, v5

    .line 438
    .local v4, "phase":F
    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, p4

    .line 439
    .local v5, "tileSize":F
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 440
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v8, v8, p4

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 441
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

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

    .line 442
    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v4

    const v7, 0x3f147ae1    # 0.58f

    add-float/2addr v6, v7

    mul-float/2addr v6, v5

    .line 443
    .local v6, "radius":F
    move-object v7, v3

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 701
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

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v12, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v13, 0x0

    .line 444
    .local v13, "$i$a$-forEach-OdysseyTrackingView$drawItemPulses$1":I
    nop

    .line 445
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getX()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    mul-float/2addr v14, v5

    add-float v14, p2, v14

    .line 446
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getY()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v15

    mul-float/2addr v10, v5

    add-float v10, p3, v10

    .line 447
    nop

    .line 448
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    .line 444
    move/from16 v16, v1

    move-object/from16 v1, p1

    .end local v1    # "showPickups":Z
    .local v16, "showPickups":Z
    invoke-virtual {v1, v14, v10, v6, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 450
    nop

    .line 701
    .end local v12    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v13    # "$i$a$-forEach-OdysseyTrackingView$drawItemPulses$1":I
    move/from16 v1, v16

    const/16 v10, 0xff

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 702
    .end local v16    # "showPickups":Z
    .restart local v1    # "showPickups":Z
    :cond_6
    nop

    .line 451
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 452
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 453
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 454
    const-wide/16 v7, 0x21

    invoke-virtual {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidateDelayed(J)V

    .line 455
    return-void
.end method

.method private final drawLiveObjects(Landroid/graphics/Canvas;Ljava/util/List;FFF)V
    .locals 14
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
            "Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 403
    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 691
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;

    .local v4, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;
    const/4 v5, 0x0

    .line 404
    .local v5, "$i$a$-forEach-OdysseyTrackingView$drawLiveObjects$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;->getMapX()I

    move-result v9

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;->getMapY()I

    move-result v10

    move-object v6, p0

    move-object v7, p1

    move/from16 v11, p3

    move/from16 v12, p4

    move/from16 v13, p5

    invoke-direct/range {v6 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 405
    nop

    .line 691
    .end local v4    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveMapSprite;
    .end local v5    # "$i$a$-forEach-OdysseyTrackingView$drawLiveObjects$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 692
    :cond_0
    nop

    .line 406
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    return-void
.end method

.method private final drawMapItemCount(Landroid/graphics/Canvas;)V
    .locals 31
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 458
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 703
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 704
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

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v10, 0x0

    .line 458
    .local v10, "$i$a$-filter-OdysseyTrackingView$drawMapItemCount$fieldItems$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "pickup"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 704
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v10    # "$i$a$-filter-OdysseyTrackingView$drawMapItemCount$fieldItems$1":I
    if-eqz v9, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 705
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 703
    nop

    .line 458
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    move-object v2, v4

    .line 459
    .local v2, "fieldItems":Ljava/util/List;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 706
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 707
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v11, 0x0

    .line 459
    .local v11, "$i$a$-filter-OdysseyTrackingView$drawMapItemCount$hiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 707
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v11    # "$i$a$-filter-OdysseyTrackingView$drawMapItemCount$hiddenItems$1":I
    if-eqz v10, :cond_2

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 708
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 706
    nop

    .line 459
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 460
    .local v3, "hiddenItems":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    return-void

    .line 461
    :cond_4
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 462
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->sp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 463
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 464
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v8, v6, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 465
    const/high16 v4, 0x42b00000    # 88.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v4

    .line 466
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

    .line 467
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 709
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

    .line 710
    .local v16, "$i$f$mapTo":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .line 711
    .local v18, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/16 v20, 0x0

    .line 467
    .local v20, "$i$a$-map-OdysseyTrackingView$drawMapItemCount$names$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v13

    .line 711
    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v20    # "$i$a$-map-OdysseyTrackingView$drawMapItemCount$names$1":I
    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v13, 0xa

    goto :goto_2

    .line 712
    .end local v18    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 709
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$map":I
    check-cast v6, Ljava/lang/Iterable;

    .line 467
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

    .line 468
    .local v5, "names":Ljava/lang/String;
    nop

    .line 469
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

    .line 470
    const/high16 v13, 0x41900000    # 18.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v14

    .line 471
    nop

    .line 472
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    .line 468
    invoke-virtual {v1, v6, v14, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 474
    const/high16 v6, 0x41a80000    # 21.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    .line 476
    .end local v5    # "names":Ljava/lang/String;
    :cond_7
    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    .line 477
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 713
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

    .line 714
    .local v15, "$i$f$mapTo":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 715
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/16 v19, 0x0

    .line 477
    .local v19, "$i$a$-map-OdysseyTrackingView$drawMapItemCount$names$2":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v10

    .line 715
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v19    # "$i$a$-map-OdysseyTrackingView$drawMapItemCount$names$2":I
    invoke-interface {v13, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    goto :goto_4

    .line 716
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapTo":I
    move-object v10, v13

    check-cast v10, Ljava/util/List;

    .line 713
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v10, Ljava/lang/Iterable;

    .line 477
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

    .line 478
    .local v5, "names":Ljava/lang/String;
    nop

    .line 479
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

    .line 480
    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v7

    .line 481
    nop

    .line 482
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    .line 478
    invoke-virtual {v1, v6, v7, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 485
    .end local v5    # "names":Ljava/lang/String;
    :cond_a
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 486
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

    .line 518
    move-object v0, p0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p7

    .line 519
    .local v1, "tileSize":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p7

    .line 520
    .local v2, "width":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p7

    .line 521
    .local v3, "height":F
    move/from16 v4, p3

    int-to-float v5, v4

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float v5, p5, v5

    .line 522
    .local v5, "centerX":F
    move/from16 v6, p4

    int-to-float v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v1

    add-float v7, p6, v7

    .line 523
    .local v7, "feetY":F
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 524
    nop

    .line 525
    nop

    .line 526
    nop

    .line 527
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v2, v9

    sub-float v10, v5, v10

    sub-float v11, v7, v3

    div-float v9, v2, v9

    add-float/2addr v9, v5

    invoke-direct {v8, v10, v11, v9, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 528
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    .line 524
    const/4 v10, 0x0

    move-object v11, p1

    move-object v12, p2

    invoke-virtual {p1, p2, v10, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 530
    return-void
.end method

.method private final drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;FFF)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "scale"    # F

    .line 363
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 364
    .local v0, "player":Landroid/graphics/Bitmap;
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr v1, p3

    .line 365
    .local v1, "centerX":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    mul-float/2addr v3, p5

    add-float/2addr v3, p4

    .line 366
    .local v3, "feetY":F
    if-nez v0, :cond_0

    .line 367
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xa6

    const/16 v5, 0xff

    const/16 v6, 0x58

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 368
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p5

    sub-float v2, v3, v2

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, p5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 369
    return-void

    .line 371
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p5

    .line 372
    .local v2, "width":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p5

    .line 373
    .local v4, "height":F
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 374
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v6, 0x40000000    # 2.0f

    div-float v7, v2, v6

    sub-float v7, v1, v7

    sub-float v8, v3, v4

    div-float v6, v2, v6

    add-float/2addr v6, v1

    invoke-direct {v5, v7, v8, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {p1, v0, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 375
    return-void
.end method

.method private final effectiveness(II)F
    .locals 23
    .param p1, "attack"    # I
    .param p2, "defense"    # I

    .line 569
    const/4 v0, 0x6

    .line 572
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 569
    new-array v2, v0, [Lkotlin/Pair;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v2, v3

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    aput-object v9, v2, v7

    const/4 v9, 0x3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0x8

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v10, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    const/4 v14, 0x2

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v13, v2, v14

    const/4 v13, 0x4

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v17

    aput-object v17, v2, v9

    const/16 v17, 0xd

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v19

    aput-object v19, v2, v13

    const/16 v19, 0xe

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v20, 0x11

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v0, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v21

    const/16 v22, 0x5

    .line 572
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 569
    aput-object v21, v2, v22

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 570
    .local v2, "immune":Ljava/util/Set;
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v14, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v0, 0x0

    return v0

    .line 572
    :cond_0
    const/16 v7, 0x2e

    new-array v7, v7, [Lkotlin/Pair;

    invoke-static {v8, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v7, v3

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v7, v4

    invoke-static {v8, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v7, v4

    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v8, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x3

    aput-object v4, v7, v14

    invoke-static {v8, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x4

    aput-object v4, v7, v14

    invoke-static {v15, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v7, v22

    invoke-static {v15, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x6

    aput-object v4, v7, v14

    const/16 v4, 0xc

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v15, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v18, 0x7

    aput-object v14, v7, v18

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v10, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v16, 0x8

    aput-object v14, v7, v16

    .line 573
    invoke-static {v11, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v16, 0x9

    aput-object v14, v7, v16

    .line 572
    nop

    .line 573
    invoke-static {v11, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v16, 0xa

    aput-object v14, v7, v16

    .line 572
    nop

    .line 573
    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v18, 0xb

    aput-object v14, v7, v18

    .line 572
    nop

    .line 573
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v11, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v4

    .line 572
    nop

    .line 573
    invoke-static {v11, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v17

    .line 572
    nop

    .line 573
    invoke-static {v9, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v19

    .line 572
    nop

    .line 573
    invoke-static {v9, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v3

    .line 572
    nop

    .line 573
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v17, 0x10

    aput-object v14, v7, v17

    .line 572
    nop

    .line 573
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v20

    .line 572
    nop

    .line 574
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v1, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x12

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x13

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static {v1, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x14

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x15

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static {v6, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x16

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static {v12, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x17

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x18

    aput-object v14, v7, v19

    .line 572
    nop

    .line 574
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v14, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v14, 0x19

    aput-object v1, v7, v14

    .line 572
    nop

    .line 574
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1a

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1b

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1c

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1d

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1e

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1f

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x20

    aput-object v1, v7, v12

    .line 572
    nop

    .line 575
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v9, 0x21

    aput-object v1, v7, v9

    .line 572
    nop

    .line 575
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v9, 0x22

    aput-object v1, v7, v9

    .line 572
    nop

    .line 576
    invoke-static {v5, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v9, 0x23

    aput-object v1, v7, v9

    .line 572
    nop

    .line 576
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x24

    aput-object v1, v7, v5

    .line 572
    nop

    .line 576
    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x25

    aput-object v1, v7, v5

    .line 572
    nop

    .line 576
    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x26

    aput-object v1, v7, v5

    .line 572
    nop

    .line 576
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x27

    aput-object v1, v7, v5

    .line 572
    nop

    .line 576
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x28

    aput-object v1, v7, v5

    .line 572
    nop

    .line 576
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x29

    aput-object v1, v7, v4

    .line 572
    nop

    .line 576
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2a

    aput-object v1, v7, v3

    .line 572
    nop

    .line 577
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2b

    aput-object v1, v7, v3

    .line 572
    nop

    .line 577
    invoke-static {v13, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2c

    aput-object v1, v7, v3

    .line 572
    nop

    .line 577
    invoke-static {v13, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2d

    aput-object v0, v7, v1

    .line 572
    nop

    .line 571
    invoke-static {v7}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 579
    .local v0, "strong":Ljava/util/Set;
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x40000000    # 2.0f

    goto :goto_0

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    return v1
.end method

.method private final loadMap(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Z)Z
    .locals 8
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .param p3, "clearScene"    # Z

    .line 238
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 239
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 240
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 241
    .local v1, "$i$a$-synchronized-OdysseyTrackingView$loadMap$1":I
    if-eqz p3, :cond_1

    :try_start_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveMapSprites:Ljava/util/List;

    .line 242
    :cond_1
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 243
    nop

    .end local v1    # "$i$a$-synchronized-OdysseyTrackingView$loadMap$1":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 240
    monitor-exit v0

    .line 244
    return v2

    .line 240
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    .line 246
    :cond_2
    nop

    .line 248
    nop

    .line 247
    const/4 v1, 0x0

    :try_start_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v6, "games/pokemon_odyssey/"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {p1, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 248
    if-eqz v3, :cond_3

    .line 247
    check-cast v3, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 248
    :try_start_2
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 684
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$f$loadMap$stub_for_inlining$9":I
    const/4 v6, 0x0

    .line 248
    .local v6, "$i$a$-use-OdysseyTrackingView$loadMap$next$1":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$f$loadMap$stub_for_inlining$9":I
    .end local v6    # "$i$a$-use-OdysseyTrackingView$loadMap$next$1":I
    :try_start_3
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catchall_1
    move-exception v4

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .end local p3    # "clearScene":Z
    :try_start_4
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .restart local p3    # "clearScene":Z
    :catchall_2
    move-exception v5

    :try_start_5
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .end local p3    # "clearScene":Z
    throw v5
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_0

    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .restart local p3    # "clearScene":Z
    :cond_3
    move-object v7, v1

    goto :goto_0

    .line 249
    :catch_0
    move-exception v3

    .line 250
    .local v3, "<unused var>":Ljava/io/FileNotFoundException;
    move-object v7, v1

    .line 246
    .end local v3    # "<unused var>":Ljava/io/FileNotFoundException;
    :goto_0
    if-nez v7, :cond_4

    .line 251
    return v0

    .line 246
    :cond_4
    move-object v0, v7

    .line 252
    .local v0, "next":Landroid/graphics/Bitmap;
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    .line 253
    const/4 v3, 0x0

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    .line 254
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    .line 255
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 256
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v3, 0x0

    .line 257
    .local v3, "$i$a$-synchronized-OdysseyTrackingView$loadMap$2":I
    :try_start_6
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 258
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->loadedMapPath:Ljava/lang/String;

    .line 259
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveMapSprites:Ljava/util/List;

    .line 260
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 261
    nop

    .end local v3    # "$i$a$-synchronized-OdysseyTrackingView$loadMap$2":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 256
    monitor-exit v1

    .line 262
    return v2

    .line 256
    :catchall_3
    move-exception v2

    monitor-exit v1

    throw v2
.end method

.method private final mapViewMode()Ljava/lang/String;
    .locals 5

    .line 639
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pokemon_odyssey"

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 640
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 641
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 642
    nop

    .line 643
    nop

    .line 640
    const-string v2, "full"

    invoke-virtual {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 644
    :cond_0
    return-object v0
.end method

.method private final poll()V
    .locals 32

    .line 117
    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    .line 118
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyStateReader;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    move-result-object v2

    .line 119
    .local v2, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    const/16 v0, 0x40

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_5

    .line 120
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->read()Ljava/util/List;

    move-result-object v5

    .line 121
    .local v5, "opponents":Ljava/util/List;
    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    .line 122
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    .line 121
    :cond_1
    :goto_0
    move v0, v3

    .line 123
    .local v0, "hasBattleVisual":Z
    if-eqz v0, :cond_2

    .line 124
    iput-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 125
    const-string v3, "Battle Dex"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 126
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidate()V

    .line 127
    return-void

    .line 129
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 130
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->gameplayStarted:Z

    if-nez v3, :cond_3

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    if-nez v3, :cond_3

    .line 131
    const-string v3, "Start Odyssey in RetroArch and enable Network Commands"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    goto :goto_1

    .line 132
    :cond_3
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->gameplayStarted:Z

    if-eqz v3, :cond_4

    .line 133
    const-string v3, "Transition"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 135
    :cond_4
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidate()V

    .line 136
    return-void

    .line 138
    .end local v0    # "hasBattleVisual":Z
    .end local v5    # "opponents":Ljava/util/List;
    :cond_5
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 139
    .local v5, "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    if-eqz v5, :cond_7

    .line 140
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapGroup()I

    move-result v6

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapGroup()I

    move-result v7

    if-ne v6, v7, :cond_7

    .line 141
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapNumber()I

    move-result v6

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapNumber()I

    move-result v7

    if-ne v6, v7, :cond_7

    .line 142
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    goto :goto_2

    :cond_6
    move v6, v4

    goto :goto_3

    :cond_7
    :goto_2
    move v6, v3

    .line 139
    :goto_3
    nop

    .line 143
    .local v6, "mapIdentityChanged":Z
    iget-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->gameplayStarted:Z

    if-eqz v7, :cond_9

    if-eqz v6, :cond_8

    goto :goto_4

    :cond_8
    move v7, v4

    goto :goto_5

    :cond_9
    :goto_4
    move v7, v3

    .line 144
    .local v7, "requiresIdentityConfirmation":Z
    :goto_5
    const-wide/16 v8, 0x4

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    if-nez v7, :cond_a

    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    rem-long/2addr v13, v8

    cmp-long v13, v13, v11

    if-eqz v13, :cond_a

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    if-nez v13, :cond_12

    .line 145
    :cond_a
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->read()Landroid/graphics/Bitmap;

    move-result-object v13

    .line 146
    .local v13, "decoded":Landroid/graphics/Bitmap;
    if-eqz v13, :cond_c

    .line 147
    if-eqz v7, :cond_b

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;

    invoke-virtual {v14, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)Z

    move-result v14

    if-eqz v14, :cond_c

    :cond_b
    move v14, v3

    goto :goto_6

    :cond_c
    move v14, v4

    .line 146
    :goto_6
    nop

    .line 148
    .local v14, "playerConfirmed":Z
    if-nez v14, :cond_11

    .line 149
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->read()Ljava/util/List;

    move-result-object v8

    .line 150
    .local v8, "opponents":Ljava/util/List;
    move-object v9, v8

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_d

    .line 151
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v9, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_7

    :cond_d
    move v3, v4

    .line 150
    :cond_e
    :goto_7
    move v0, v3

    .line 152
    .restart local v0    # "hasBattleVisual":Z
    if-eqz v0, :cond_f

    .line 153
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 154
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->selectedOpponent:I

    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v9

    invoke-static {v3, v4, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->selectedOpponent:I

    .line 155
    const-string v3, "Battle Dex"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 156
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidate()V

    .line 157
    return-void

    .line 159
    :cond_f
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 160
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->gameplayStarted:Z

    if-nez v3, :cond_10

    .line 161
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 162
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 163
    const-string v3, "Waiting for Odyssey gameplay\u2026"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    goto :goto_8

    .line 165
    :cond_10
    const-string v3, "Transition"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 167
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidate()V

    .line 168
    return-void

    .line 170
    .end local v0    # "hasBattleVisual":Z
    .end local v8    # "opponents":Ljava/util/List;
    :cond_11
    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 171
    iput-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->gameplayStarted:Z

    .line 172
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    .line 175
    .end local v13    # "decoded":Landroid/graphics/Bitmap;
    .end local v14    # "playerConfirmed":Z
    :cond_12
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->gameplayStarted:Z

    if-nez v0, :cond_13

    return-void

    .line 176
    :cond_13
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapCatalog;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapCatalog;->path(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->loadMap(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Z)Z

    move-result v0

    if-nez v0, :cond_14

    .line 177
    const-string v0, "Transition"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 178
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidate()V

    .line 179
    return-void

    .line 181
    :cond_14
    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    const-wide/16 v15, 0xc

    rem-long/2addr v13, v15

    cmp-long v0, v13, v11

    if-nez v0, :cond_16

    .line 182
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;

    .line 183
    sget-object v13, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 184
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getContext()Landroid/content/Context;

    move-result-object v14

    const-string v15, "getContext(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    const-string v15, "pokemon_odyssey"

    .line 186
    const-string v10, "force_shiny_starter"

    .line 187
    nop

    .line 183
    invoke-virtual {v13, v14, v15, v10, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    .line 182
    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer;->poll(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;

    move-result-object v0

    if-nez v0, :cond_15

    const/4 v0, -0x1

    goto :goto_9

    :cond_15
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyShinyStarterEnforcer$Result;->ordinal()I

    move-result v0

    aget v0, v10, v0

    :goto_9
    packed-switch v0, :pswitch_data_0

    :pswitch_0
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 192
    :pswitch_1
    const-string v0, "Could not update starters"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    goto :goto_a

    .line 191
    :pswitch_2
    const-string v0, "Shiny starters + max IVs verified"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    goto :goto_a

    .line 190
    :pswitch_3
    const-string v0, "Applying shiny starters + max IVs\u2026"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    goto :goto_a

    .line 193
    :pswitch_4
    nop

    .line 196
    :cond_16
    :goto_a
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->loadedDataKey:Ljava/lang/String;

    invoke-static {v0, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v3

    move v3, v0

    .line 197
    .local v3, "mapChanged":Z
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v18

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v19

    const/16 v21, 0x4

    const/16 v22, 0x0

    const/16 v20, 0x0

    move-object/from16 v17, v0

    invoke-static/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v10

    .line 198
    .local v10, "currentSurface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    if-eqz v3, :cond_19

    .line 199
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemCatalog;->items(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItems:Ljava/util/List;

    .line 200
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;->objects(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjects:Ljava/util/List;

    .line 201
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    .line 202
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;->read()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    .line 203
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    if-eqz v0, :cond_17

    .line 684
    nop

    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    const/4 v13, 0x0

    .line 203
    .local v13, "$i$a$-let-OdysseyTrackingView$poll$1":I
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v14, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .end local v13    # "$i$a$-let-OdysseyTrackingView$poll$1":I
    if-nez v0, :cond_18

    :cond_17
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItems:Ljava/util/List;

    :cond_18
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 204
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->loadedDataKey:Ljava/lang/String;

    goto :goto_b

    .line 205
    :cond_19
    iget-wide v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    const-wide/16 v17, 0x14

    rem-long v13, v13, v17

    cmp-long v0, v13, v11

    if-nez v0, :cond_1a

    .line 206
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyDynamicGraphicsReader;->read()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    .line 207
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    move-result-object v0

    if-eqz v0, :cond_1a

    .local v0, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    const/4 v13, 0x0

    .line 208
    .local v13, "$i$a$-let-OdysseyTrackingView$poll$2":I
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    .line 209
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v14, v15, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;)Ljava/util/List;

    move-result-object v14

    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 210
    nop

    .line 207
    .end local v0    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .end local v13    # "$i$a$-let-OdysseyTrackingView$poll$2":I
    nop

    .line 212
    :cond_1a
    :goto_b
    if-nez v3, :cond_1b

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-eq v10, v0, :cond_1f

    .line 213
    :cond_1b
    iput-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 214
    if-eqz v10, :cond_1d

    move-object v0, v10

    .local v0, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v13, 0x0

    .line 215
    .local v13, "$i$a$-let-OdysseyTrackingView$poll$3":I
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;

    invoke-virtual {v14, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounterCatalog;->forSurface(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v14

    check-cast v14, Ljava/lang/Iterable;

    .local v14, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 685
    .local v15, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v14, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v4, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v14

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 686
    .local v12, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_c
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_1c

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .line 687
    .local v21, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v30, v21

    check-cast v30, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;

    .local v30, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;
    const/16 v31, 0x0

    .line 215
    .local v31, "$i$a$-map-OdysseyTrackingView$poll$3$1":I
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;

    invoke-virtual/range {v30 .. v30}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->getSpecies()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexReader;->isCaught(I)Z

    move-result v27

    const/16 v28, 0xf

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v22, v30

    invoke-static/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;IIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;

    move-result-object v8

    .line 687
    .end local v30    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyEncounter;
    .end local v31    # "$i$a$-map-OdysseyTrackingView$poll$3$1":I
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-wide/16 v8, 0x4

    goto :goto_c

    .line 688
    .end local v21    # "item$iv$iv":Ljava/lang/Object;
    :cond_1c
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    check-cast v4, Ljava/util/List;

    .line 685
    nop

    .line 215
    .end local v14    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$map":I
    nop

    .line 214
    .end local v0    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v13    # "$i$a$-let-OdysseyTrackingView$poll$3":I
    goto :goto_d

    :cond_1d
    const/4 v4, 0x0

    .line 216
    :goto_d
    if-nez v4, :cond_1e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 214
    :cond_1e
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->encounters:Ljava/util/List;

    .line 218
    :cond_1f
    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    const-wide/16 v11, 0x4

    rem-long/2addr v8, v11

    const-wide/16 v11, 0x0

    cmp-long v0, v8, v11

    if-nez v0, :cond_20

    .line 219
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjects:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda1;-><init>()V

    .line 220
    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 221
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;)V

    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 225
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$poll$characterIds$3;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$poll$characterIds$3;

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 226
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    .line 219
    move-object v4, v0

    .line 227
    .local v4, "characterIds":Ljava/util/Set;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;

    invoke-virtual {v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Ljava/util/Set;)Ljava/util/List;

    move-result-object v8

    .line 228
    .local v8, "sprites":Ljava/util/List;
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v9

    .line 684
    const/4 v0, 0x0

    .line 228
    .local v0, "$i$a$-synchronized-OdysseyTrackingView$poll$4":I
    :try_start_0
    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveMapSprites:Ljava/util/List;

    .end local v0    # "$i$a$-synchronized-OdysseyTrackingView$poll$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v9

    goto :goto_e

    :catchall_0
    move-exception v0

    monitor-exit v9

    throw v0

    .line 230
    .end local v4    # "characterIds":Ljava/util/Set;
    .end local v8    # "sprites":Ljava/util/List;
    :cond_20
    :goto_e
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    const-string v4, "Applying "

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v11, 0x0

    invoke-static {v0, v4, v11, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    const-string v4, "Shiny "

    invoke-static {v0, v4, v11, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    const-string v4, "Could not"

    invoke-static {v0, v4, v11, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 231
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_21

    const-string v0, "Map asset not extracted yet"

    goto :goto_f

    :cond_21
    const-string v0, "Live"

    :goto_f
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 233
    :cond_22
    iget-wide v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->pollNumber:J

    const-wide/16 v11, 0x19

    rem-long/2addr v8, v11

    const-wide/16 v11, 0x0

    cmp-long v0, v8, v11

    if-nez v0, :cond_23

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 684
    .local v0, "it":Ljava/util/List;
    const/4 v4, 0x0

    .line 233
    .local v4, "$i$a$-let-OdysseyTrackingView$poll$5":I
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->party:Ljava/util/List;

    .line 234
    .end local v0    # "it":Ljava/util/List;
    .end local v4    # "$i$a$-let-OdysseyTrackingView$poll$5":I
    :cond_23
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->postInvalidate()V

    .line 235
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static final poll$lambda$4(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;)Z
    .locals 3
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x5c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v2

    return v0
.end method

.method private static final poll$lambda$5(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;)Z
    .locals 5
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 222
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getGraphicsId()I

    move-result v0

    .line 223
    .local v0, "resolved":I
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/16 v4, 0x20

    if-ne v1, v4, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    if-nez v1, :cond_3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectDefinition;->getGraphicsId()I

    move-result v1

    const/16 v4, 0xf0

    if-ge v1, v4, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :cond_3
    :goto_2
    return v2
.end method

.method private final sp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 681
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final typeName(I)Ljava/lang/String;
    .locals 6
    .param p1, "type"    # I

    .line 583
    const/16 v0, 0x13

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "NORMAL"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "FIGHT"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "FLYING"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "POISON"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "GROUND"

    aput-object v5, v1, v2

    const/4 v2, 0x5

    const-string v5, "ROCK"

    aput-object v5, v1, v2

    const/4 v2, 0x6

    const-string v5, "BUG"

    aput-object v5, v1, v2

    const/4 v2, 0x7

    const-string v5, "GHOST"

    aput-object v5, v1, v2

    const/16 v2, 0x8

    const-string v5, "STEEL"

    aput-object v5, v1, v2

    .line 584
    const-string v2, "???"

    const/16 v5, 0x9

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "FIRE"

    const/16 v5, 0xa

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "WATER"

    const/16 v5, 0xb

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "GRASS"

    const/16 v5, 0xc

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "ELECTRIC"

    const/16 v5, 0xd

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "PSYCHIC"

    const/16 v5, 0xe

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "ICE"

    const/16 v5, 0xf

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "DRAGON"

    const/16 v5, 0x10

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "DARK"

    const/16 v5, 0x11

    aput-object v2, v1, v5

    .line 583
    nop

    .line 584
    const-string v2, "FAIRY"

    const/16 v5, 0x12

    aput-object v2, v1, v5

    .line 583
    nop

    .line 585
    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    move v3, v4

    :cond_0
    if-eqz v3, :cond_1

    aget-object v0, v1, p1

    goto :goto_0

    :cond_1
    move v0, p1

    .line 684
    .local v0, "it":I
    const/4 v1, 0x0

    .line 585
    .local v1, "$i$a$-getOrElse-OdysseyTrackingView$typeName$1":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TYPE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .end local v0    # "it":I
    .end local v1    # "$i$a$-getOrElse-OdysseyTrackingView$typeName$1":I
    :goto_0
    return-object v0
.end method

.method private final weaknesses(II)Ljava/util/List;
    .locals 19
    .param p1, "type1"    # I
    .param p2, "type2"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Float;",
            ">;>;"
        }
    .end annotation

    .line 563
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Lkotlin/ranges/IntRange;

    const/4 v4, 0x0

    const/16 v5, 0x11

    invoke-direct {v3, v4, v5}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 725
    .local v4, "$i$f$mapNotNull":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 733
    .local v7, "$i$f$mapNotNullTo":I
    move-object v8, v6

    .local v8, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 734
    .local v9, "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    move-object v11, v10

    check-cast v11, Lkotlin/collections/IntIterator;

    invoke-virtual {v11}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v11

    .local v11, "element$iv$iv$iv":I
    move v12, v11

    .local v12, "element$iv$iv":I
    const/4 v13, 0x0

    .line 733
    .local v13, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v14, v12

    .local v14, "attack":I
    const/4 v15, 0x0

    .line 564
    .local v15, "$i$a$-mapNotNull-OdysseyTrackingView$weaknesses$1":I
    invoke-direct {v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->effectiveness(II)F

    move-result v16

    const/high16 v17, 0x3f800000    # 1.0f

    if-ne v2, v1, :cond_0

    move/from16 v18, v17

    goto :goto_1

    :cond_0
    invoke-direct {v0, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->effectiveness(II)F

    move-result v18

    :goto_1
    mul-float v16, v16, v18

    .line 565
    .local v16, "multiplier":F
    cmpl-float v17, v16, v17

    if-lez v17, :cond_1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    .line 733
    .end local v14    # "attack":I
    .end local v15    # "$i$a$-mapNotNull-OdysseyTrackingView$weaknesses$1":I
    .end local v16    # "multiplier":F
    :goto_2
    if-eqz v0, :cond_2

    .line 735
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 733
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v5, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 734
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v12    # "element$iv$iv":I
    .end local v13    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2
    move-object/from16 v0, p0

    move/from16 v1, p1

    .end local v11    # "element$iv$iv$iv":I
    goto :goto_0

    .line 736
    :cond_3
    nop

    .line 737
    .end local v8    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNullTo":I
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 725
    nop

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 566
    nop

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 738
    .local v1, "$i$f$sortedByDescending":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$weaknesses$$inlined$sortedByDescending$1;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$weaknesses$$inlined$sortedByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 566
    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedByDescending":I
    return-object v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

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
    .locals 22

    .line 647
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    .line 648
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 739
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

    .line 740
    :cond_0
    const/4 v4, 0x0

    .line 741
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

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v9, 0x0

    .line 648
    .local v9, "$i$a$-count-OdysseyTrackingView$hudTelemetry$field$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v10

    const-string v11, "pickup"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 741
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v9    # "$i$a$-count-OdysseyTrackingView$hudTelemetry$field$1":I
    if-eqz v8, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-gez v4, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 742
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_2
    nop

    .line 648
    .end local v2    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$count":I
    .end local v4    # "count$iv":I
    :goto_1
    move v2, v4

    .line 649
    .local v2, "field":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 743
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

    .line 744
    :cond_3
    const/4 v6, 0x0

    .line 745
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

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    const/4 v10, 0x0

    .line 649
    .local v10, "$i$a$-count-OdysseyTrackingView$hudTelemetry$hidden$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "hidden"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 745
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyMapItemDefinition;
    .end local v10    # "$i$a$-count-OdysseyTrackingView$hudTelemetry$hidden$1":I
    if-eqz v9, :cond_4

    add-int/lit8 v6, v6, 0x1

    if-gez v6, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_2

    .line 746
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_5
    nop

    .line 649
    .end local v3    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$count":I
    .end local v6    # "count$iv":I
    :goto_3
    move v3, v6

    .line 650
    .local v3, "hidden":I
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    .line 651
    .local v4, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    nop

    .line 652
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->status:Ljava/lang/String;

    .line 653
    const/4 v6, 0x0

    if-eqz v1, :cond_6

    .line 684
    move-object v8, v1

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    const/4 v9, 0x0

    .line 653
    .local v9, "$i$a$-let-OdysseyTrackingView$hudTelemetry$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapGroup()I

    move-result v10

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapNumber()I

    move-result v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v12

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Map "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, ":"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "   X "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "   Y "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .end local v9    # "$i$a$-let-OdysseyTrackingView$hudTelemetry$1":I
    goto :goto_4

    :cond_6
    move-object v8, v6

    :goto_4
    if-nez v8, :cond_7

    const-string v8, ""

    .line 655
    :cond_7
    const/4 v9, 0x2

    new-array v9, v9, [Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 684
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 655
    .local v12, "$i$a$-takeIf-OdysseyTrackingView$hudTelemetry$2":I
    const/4 v13, 0x1

    if-lez v11, :cond_8

    move v11, v13

    goto :goto_5

    :cond_8
    move v11, v5

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-OdysseyTrackingView$hudTelemetry$2":I
    :goto_5
    if-eqz v11, :cond_9

    goto :goto_6

    :cond_9
    move-object v10, v6

    :goto_6
    if-eqz v10, :cond_a

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 684
    nop

    .local v10, "it":I
    const/4 v11, 0x0

    .line 655
    .local v11, "$i$a$-let-OdysseyTrackingView$hudTelemetry$3":I
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " Field"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .end local v10    # "it":I
    .end local v11    # "$i$a$-let-OdysseyTrackingView$hudTelemetry$3":I
    goto :goto_7

    :cond_a
    move-object v10, v6

    :goto_7
    aput-object v10, v9, v5

    .line 656
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 684
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 656
    .local v12, "$i$a$-takeIf-OdysseyTrackingView$hudTelemetry$4":I
    if-lez v11, :cond_b

    move v11, v13

    goto :goto_8

    :cond_b
    move v11, v5

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-OdysseyTrackingView$hudTelemetry$4":I
    :goto_8
    if-eqz v11, :cond_c

    goto :goto_9

    :cond_c
    move-object v10, v6

    :goto_9
    if-eqz v10, :cond_d

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 684
    nop

    .local v6, "it":I
    const/4 v10, 0x0

    .line 656
    .local v10, "$i$a$-let-OdysseyTrackingView$hudTelemetry$5":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " Hidden"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .end local v6    # "it":I
    .end local v10    # "$i$a$-let-OdysseyTrackingView$hudTelemetry$5":I
    :cond_d
    aput-object v6, v9, v13

    .line 655
    nop

    .line 654
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    move-object v9, v6

    check-cast v9, Ljava/lang/Iterable;

    .line 657
    const-string v6, "  \u00b7  "

    move-object v10, v6

    check-cast v10, Ljava/lang/CharSequence;

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 659
    const/16 v5, 0x8

    new-array v10, v5, [Z

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;

    if-eqz v5, :odyssey_badges_done

    const/4 v6, 0x0

    :odyssey_badges_next
    add-int/lit16 v12, v6, 0x820

    invoke-virtual {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;->isSet(I)Z

    move-result v12

    aput-boolean v12, v10, v6

    add-int/lit8 v6, v6, 0x1

    const/16 v12, 0x8

    if-lt v6, v12, :odyssey_badges_next

    :odyssey_badges_done

    .line 660
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->party:Ljava/util/List;

    check-cast v5, Ljava/lang/Iterable;

    const/4 v6, 0x6

    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 747
    .local v6, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v5, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v5

    .local v12, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 748
    .local v13, "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_a
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_10

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 749
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v16, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/16 v17, 0x0

    .line 661
    .local v17, "$i$a$-map-OdysseyTrackingView$hudTelemetry$6":I
    move-object/from16 v18, v1

    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .local v18, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    .line 662
    .local v1, "id":I
    move/from16 v19, v2

    .end local v2    # "field":I
    .local v19, "field":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    .line 663
    nop

    .line 664
    move/from16 v20, v3

    .end local v3    # "hidden":I
    .local v20, "hidden":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseySpecies;

    move-result-object v3

    if-eqz v3, :cond_f

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseySpecies;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_e

    goto :goto_b

    :cond_e
    move-object/from16 v21, v4

    goto :goto_c

    :cond_f
    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v4

    .end local v4    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .local v21, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 665
    :goto_c
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v0

    invoke-virtual {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 666
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v4

    .line 662
    invoke-direct {v2, v1, v3, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;Z)V

    move-object/from16 v0, v16
    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eqz v0, :party_member_ready
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->forEgg()Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    move-result-object v2
    :party_member_ready

    .line 667
    nop

    .line 749
    .end local v1    # "id":I
    .end local v16    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v17    # "$i$a$-map-OdysseyTrackingView$hudTelemetry$6":I
    invoke-interface {v11, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move/from16 v2, v19

    move/from16 v3, v20

    move-object/from16 v4, v21

    goto :goto_a

    .line 750
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    .end local v18    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .end local v19    # "field":I
    .end local v20    # "hidden":I
    .end local v21    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .restart local v2    # "field":I
    .restart local v3    # "hidden":I
    .restart local v4    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyFlagSnapshot;
    :cond_10
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    check-cast v11, Ljava/util/List;

    .line 747
    nop

    .line 651
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 631
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    .line 632
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    .line 633
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    .line 634
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 635
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->invalidate()V

    .line 636
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 673
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 674
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 675
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLiveObjectReader;->close()V

    .line 676
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyBattleDexCatalog;->close()V

    .line 677
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 678
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 35
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "canvas"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 267
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 268
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 269
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawBattleDex(Landroid/graphics/Canvas;)V

    .line 270
    return-void

    .line 272
    :cond_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    .line 684
    const/4 v0, 0x0

    .line 272
    .local v0, "$i$a$-synchronized-OdysseyTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->liveMapSprites:Ljava/util/List;

    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;Landroid/graphics/Bitmap;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "$i$a$-synchronized-OdysseyTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v2

    .line 273
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    move-result-object v9

    .line 274
    .local v9, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;

    move-result-object v10

    .line 275
    .local v10, "map":Landroid/graphics/Bitmap;
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->embeddedHud:Z

    if-nez v1, :cond_1

    invoke-direct {v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;)V

    .line 276
    :cond_1
    if-nez v9, :cond_2

    .line 277
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 278
    const-string v1, "Waiting for game"

    const-string v2, "The live map opens when Odyssey gameplay is detected."

    invoke-direct {v7, v8, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    return-void

    .line 281
    :cond_2
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v10, :cond_7

    .line 282
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 283
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getLayoutOffset()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 684
    .local v5, "it":I
    const/4 v6, 0x0

    .line 283
    .local v6, "$i$a$-takeIf-OdysseyTrackingView$onDraw$layout$1":I
    if-ltz v5, :cond_3

    goto :goto_0

    :cond_3
    move v2, v3

    .end local v5    # "it":I
    .end local v6    # "$i$a$-takeIf-OdysseyTrackingView$onDraw$layout$1":I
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

    .line 284
    .local v1, "layout":Ljava/lang/String;
    :cond_6
    const-string v2, "Map not available"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing Odyssey layout "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v8, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    return-void

    .line 288
    .end local v1    # "layout":Ljava/lang/String;
    :cond_7
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->embeddedHud:Z

    const/4 v5, 0x0

    if-eqz v4, :cond_8

    move v4, v5

    goto :goto_2

    :cond_8
    const/high16 v4, 0x42900000    # 72.0f

    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v4

    :goto_2
    move v11, v4

    .line 289
    .local v11, "contentTop":F
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->embeddedHud:Z

    const/high16 v6, 0x40000000    # 2.0f

    if-eqz v4, :cond_9

    move v4, v6

    goto :goto_3

    :cond_9
    const/high16 v4, 0x41400000    # 12.0f

    :goto_3
    invoke-direct {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v12

    .line 290
    .local v12, "margin":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float v13, v12, v6

    const/high16 v14, 0x3f800000    # 1.0f

    add-float/2addr v13, v14

    cmpg-float v4, v4, v13

    if-lez v4, :cond_14

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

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

    .line 291
    :cond_a
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Integer;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapGroup()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v3

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getMapNumber()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v2

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v15, 0x2

    aput-object v13, v4, v15

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v16, 0x3

    aput-object v13, v4, v16

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 292
    .local v13, "playerPosition":Ljava/util/List;
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastCenteredPlayer:Ljava/util/List;

    invoke-static {v13, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 293
    iput v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    .line 294
    iput v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    .line 295
    iput-object v13, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 297
    :cond_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    int-to-float v15, v15

    mul-float/2addr v15, v12

    sub-float/2addr v4, v15

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float v15, v4, v15

    .line 298
    .local v15, "horizontalScale":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v11

    sub-float/2addr v4, v12

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v4, v2

    .line 299
    .local v4, "verticalScale":F
    iget-boolean v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->embeddedHud:Z

    if-eqz v2, :cond_c

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapViewMode()Ljava/lang/String;

    move-result-object v2

    const-string v14, "fit"

    invoke-static {v2, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 300
    invoke-static {v15, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_4

    .line 302
    :cond_c
    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 299
    :goto_4
    move v14, v2

    .line 304
    .local v14, "baseScale":F
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    mul-float/2addr v2, v14

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v17

    .line 684
    .local v17, "it":F
    const/16 v18, 0x0

    .line 304
    .local v18, "$i$a$-takeIf-OdysseyTrackingView$onDraw$scale$1":I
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
    .end local v18    # "$i$a$-takeIf-OdysseyTrackingView$onDraw$scale$1":I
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

    .line 305
    .local v5, "scale":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v16, v2, v5

    .line 306
    .local v16, "mapWidth":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v17, v2, v5

    .line 307
    .local v17, "mapHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v18, v12, v6

    sub-float v18, v2, v18

    .line 308
    .local v18, "viewportWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v11

    sub-float v19, v2, v12

    .line 309
    .local v19, "viewportHeight":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getX()I

    move-result v2

    int-to-float v2, v2

    const/high16 v20, 0x3f000000    # 0.5f

    add-float v2, v2, v20

    const/high16 v21, 0x41800000    # 16.0f

    mul-float v2, v2, v21

    mul-float v22, v2, v5

    .line 310
    .local v22, "playerCenterX":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;->getY()I

    move-result v2

    int-to-float v2, v2

    add-float v2, v2, v20

    mul-float v2, v2, v21

    mul-float v20, v2, v5

    .line 311
    .local v20, "playerCenterY":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v6

    sub-float v2, v2, v22

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    add-float/2addr v2, v1

    .line 312
    .local v2, "desiredLeft":F
    div-float v1, v19, v6

    add-float/2addr v1, v11

    sub-float v1, v1, v20

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    add-float/2addr v3, v1

    .line 313
    .local v3, "desiredTop":F
    cmpg-float v1, v16, v18

    if-gtz v1, :cond_10

    .line 314
    sub-float v1, v18, v16

    div-float/2addr v1, v6

    add-float/2addr v1, v12

    goto :goto_8

    .line 315
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v12

    sub-float v1, v1, v16

    invoke-static {v2, v1, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 313
    :goto_8
    nop

    .line 316
    .local v1, "left":F
    cmpg-float v24, v17, v19

    if-gtz v24, :cond_11

    .line 317
    sub-float v24, v19, v17

    div-float v24, v24, v6

    add-float v24, v11, v24

    goto :goto_9

    .line 318
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v12

    sub-float v6, v6, v17

    invoke-static {v3, v6, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v24

    .line 316
    :goto_9
    move/from16 v6, v24

    .line 319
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

    .line 321
    .local v4, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 322
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v12

    invoke-virtual {v8, v12, v11, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 323
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 324
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v8, v10, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 325
    invoke-virtual {v8, v4}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 326
    invoke-direct {v7, v8, v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawAuthoredObjects(Landroid/graphics/Canvas;FFF)V

    .line 327
    invoke-direct {v7, v8, v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawHiddenItems(Landroid/graphics/Canvas;FFF)V

    .line 328
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;->getSprites()Ljava/util/List;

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
    .local v26, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
    move/from16 v4, v23

    move/from16 v27, v5

    .end local v5    # "scale":F
    .local v27, "scale":F
    move v5, v6

    move/from16 v28, v6

    .end local v6    # "top":F
    .local v28, "top":F
    move/from16 v6, v27

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawLiveObjects(Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    .line 329
    move-object v3, v9

    move/from16 v5, v28

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;FFF)V

    .line 330
    move/from16 v2, v23

    move/from16 v1, v27

    move/from16 v3, v28

    .end local v23    # "left":F
    .end local v27    # "scale":F
    .end local v28    # "top":F
    .local v1, "scale":F
    .restart local v2    # "left":F
    .local v3, "top":F
    invoke-direct {v7, v8, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawItemPulses(Landroid/graphics/Canvas;FFF)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->unclaimedMapItems:Ljava/util/List;

    move-object/from16 v29, v7

    move-object/from16 v30, v8

    move-object/from16 v31, v4

    move/from16 v32, v2

    move/from16 v33, v3

    move/from16 v34, v1

    invoke-static/range {v29 .. v34}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    .line 331
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 332
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->embeddedHud:Z

    if-nez v4, :cond_12

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawMapItemCount(Landroid/graphics/Canvas;)V

    .line 333
    :cond_12
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->drawEncounterPanel(Landroid/graphics/Canvas;)V

    .line 335
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 336
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 337
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0x55

    const/16 v6, 0x60

    move/from16 v27, v1

    .end local v1    # "scale":F
    .restart local v27    # "scale":F
    const/16 v1, 0x41

    invoke-static {v1, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 338
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 339
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 340
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->draw(Landroid/view/View;Landroid/graphics/Canvas;)V

    return-void

    .line 304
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
    .end local v26    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
    .end local v27    # "scale":F
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
    .local v4, "verticalScale":F
    :cond_13
    return-void

    .line 290
    .end local v4    # "verticalScale":F
    .end local v13    # "playerPosition":Ljava/util/List;
    .end local v14    # "baseScale":F
    .end local v15    # "horizontalScale":F
    :cond_14
    move-object/from16 v26, v0

    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
    .restart local v26    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
    :goto_a
    return-void

    .line 272
    .end local v9    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;
    .end local v10    # "map":Landroid/graphics/Bitmap;
    .end local v11    # "contentTop":F
    .end local v12    # "margin":F
    .end local v26    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView$RenderState;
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

    .line 588
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 589
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->invalidate()V

    .line 590
    return v1

    .line 592
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->selectedOpponent:I

    invoke-static {p0, p1, v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyBattleDexNavigation;->touch(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Object;Ljava/util/List;I)Z

    move-result v0

    if-eqz v0, :odyssey_battledex_touch_continue

    return v1

    :odyssey_battledex_touch_continue
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 593
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 594
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->selectedOpponent:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->selectedOpponent:I

    .line 595
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->invalidate()V

    .line 596
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->performClick()Z

    .line 597
    return v1

    .line 599
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :odyssey_item_touch_skip

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

    if-eqz v0, :odyssey_item_touch_skip

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :odyssey_item_touch_skip

    return v1

    :odyssey_item_touch_skip
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 605
    :pswitch_1
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->panning:Z

    goto :goto_1

    .line 606
    :pswitch_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->panning:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v0

    if-nez v0, :cond_3

    .line 607
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastPanX:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    .line 608
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastPanY:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    .line 609
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastPanX:F

    .line 610
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastPanY:F

    .line 611
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->invalidate()V

    goto :goto_1

    .line 613
    :pswitch_3
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->panning:Z

    goto :goto_1

    .line 601
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastPanX:F

    .line 602
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->lastPanY:F

    .line 603
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    const v3, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->panning:Z

    .line 615
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyLocation;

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

.method public performClick()Z
    .locals 1

    .line 618
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 623
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->embeddedHud:Z

    .line 624
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapZoom:F

    .line 625
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanX:F

    .line 626
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->mapPanY:F

    .line 627
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonodyssey/OdysseyTrackingView;->invalidate()V

    .line 628
    return-void
.end method
