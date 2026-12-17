.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
.super Landroid/view/View;
.source "UnboundTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;
.implements Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnboundTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnboundTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,698:1\n1#2:699\n678#3:700\n708#3,4:701\n1557#4:705\n1628#4,3:706\n1863#4,2:709\n1863#4:711\n295#4,2:712\n1864#4:714\n774#4:715\n865#4,2:716\n1863#4,2:718\n774#4:720\n865#4,2:721\n1863#4,2:723\n774#4:725\n865#4,2:726\n774#4:728\n865#4,2:729\n1557#4:731\n1628#4,3:732\n1557#4:735\n1628#4,3:736\n1557#4:739\n1628#4,3:740\n1557#4:743\n1628#4,3:744\n1782#4,4:747\n1782#4,4:751\n1557#4:755\n1628#4,3:756\n*S KotlinDebug\n*F\n+ 1 UnboundTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView\n*L\n281#1:700\n281#1:701,4\n285#1:705\n285#1:706,3\n402#1:709,2\n412#1:711\n413#1:712,2\n412#1:714\n422#1:715\n422#1:716,2\n422#1:718,2\n444#1:720\n444#1:721,2\n454#1:723,2\n469#1:725\n469#1:726,2\n470#1:728\n470#1:729,2\n478#1:731\n478#1:732,3\n488#1:735\n488#1:736,3\n505#1:739\n505#1:740,3\n559#1:743\n559#1:744,3\n655#1:747,4\n656#1:751,4\n665#1:755\n665#1:756,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b8\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u0000 \u009f\u00012\u00020\u00012\u00020\u00022\u00020\u0003:\u0004\u009e\u0001\u009f\u0001B\u000f\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0008\u0010`\u001a\u00020MH\u0002J\u001a\u0010a\u001a\u0004\u0018\u00010O2\u0006\u0010Q\u001a\u00020\u000e2\u0006\u0010b\u001a\u00020cH\u0002J\u001a\u0010d\u001a\u0004\u0018\u00010O2\u0006\u0010Q\u001a\u00020\u000e2\u0006\u0010b\u001a\u00020cH\u0002J\u0014\u0010e\u001a\u0004\u0018\u0001022\u0008\u0010f\u001a\u0004\u0018\u00010=H\u0002J\"\u0010g\u001a\u000e\u0012\u0004\u0012\u00020I\u0012\u0004\u0012\u00020i0h2\u000c\u0010j\u001a\u0008\u0012\u0004\u0012\u00020i0HH\u0002J \u0010k\u001a\u0008\u0012\u0004\u0012\u00020l0H2\u0006\u0010Q\u001a\u00020\u000e2\u0008\u0010m\u001a\u0004\u0018\u00010nH\u0002J\u0010\u0010o\u001a\u00020M2\u0006\u0010p\u001a\u00020qH\u0014J\"\u0010r\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0008\u0010s\u001a\u0004\u0018\u00010\u000e2\u0006\u0010t\u001a\u00020FH\u0002J0\u0010u\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020O2\u0006\u0010w\u001a\u00020@2\u0006\u0010x\u001a\u00020@2\u0006\u0010y\u001a\u00020@H\u0002J0\u0010z\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020O2\u0006\u0010{\u001a\u00020@2\u0006\u0010|\u001a\u00020@2\u0006\u0010y\u001a\u00020@H\u0002J0\u0010}\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020O2\u0006\u0010{\u001a\u00020@2\u0006\u0010|\u001a\u00020@2\u0006\u0010y\u001a\u00020@H\u0002J0\u0010~\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020O2\u0006\u0010{\u001a\u00020@2\u0006\u0010|\u001a\u00020@2\u0006\u0010y\u001a\u00020@H\u0002J0\u0010\u007f\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020O2\u0006\u0010{\u001a\u00020@2\u0006\u0010|\u001a\u00020@2\u0006\u0010y\u001a\u00020@H\u0002J\u0019\u0010\u0080\u0001\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020OH\u0002J\u0019\u0010\u0081\u0001\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0006\u0010v\u001a\u00020OH\u0002JD\u0010\u0082\u0001\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0007\u0010\u0083\u0001\u001a\u0002022\u0007\u0010\u0084\u0001\u001a\u00020I2\u0007\u0010\u0085\u0001\u001a\u00020I2\u0006\u0010{\u001a\u00020@2\u0006\u0010|\u001a\u00020@2\u0006\u0010y\u001a\u00020@H\u0002J#\u0010\u0086\u0001\u001a\u00020M2\u0006\u0010p\u001a\u00020q2\u0007\u0010\u0087\u0001\u001a\u00020=2\u0007\u0010\u0088\u0001\u001a\u00020=H\u0002J\u0011\u0010\u0089\u0001\u001a\u00020M2\u0006\u0010p\u001a\u00020qH\u0002J\u0013\u0010\u008a\u0001\u001a\u00020F2\u0008\u0010\u008b\u0001\u001a\u00030\u008c\u0001H\u0016J\t\u0010\u008d\u0001\u001a\u00020MH\u0014J\u0007\u0010\u008e\u0001\u001a\u00020FJ2\u0010\u008f\u0001\u001a\u00020M2\'\u0010\u0090\u0001\u001a\"\u0012\u0016\u0012\u00140I\u00a2\u0006\u000f\u0008\u0091\u0001\u0012\n\u0008\u0092\u0001\u0012\u0005\u0008\u0008(\u0093\u0001\u0012\u0004\u0012\u00020M\u0018\u00010LH\u0016J\u0012\u0010\u0094\u0001\u001a\u00020M2\u0007\u0010\u0095\u0001\u001a\u00020FH\u0016J\t\u0010\u0096\u0001\u001a\u00020MH\u0016J\t\u0010\u0097\u0001\u001a\u00020MH\u0002J\t\u0010\u0098\u0001\u001a\u00020=H\u0002J\n\u0010\u0099\u0001\u001a\u00030\u009a\u0001H\u0016J\u0012\u0010\u009b\u0001\u001a\u00020@2\u0007\u0010\u009c\u0001\u001a\u00020@H\u0002J\u0012\u0010\u009d\u0001\u001a\u00020@2\u0007\u0010\u009c\u0001\u001a\u00020@H\u0002R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u000c\u001a\u0014\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010/\u001a\u0004\u0018\u000100X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u00101\u001a\n 3*\u0004\u0018\u00010202X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00104R\u0018\u00105\u001a\n 3*\u0004\u0018\u00010606X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00107R\u000e\u00108\u001a\u000209X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010:\u001a\u00020;X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010<\u001a\u0004\u0018\u00010=X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020;X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010C\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010D\u001a\u00020@X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010E\u001a\u00020FX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010G\u001a\n\u0012\u0004\u0012\u00020I\u0018\u00010HX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010J\u001a\u00020IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010K\u001a\u0010\u0012\u0004\u0012\u00020I\u0012\u0004\u0012\u00020M\u0018\u00010LX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010N\u001a\u0004\u0018\u00010OX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010P\u001a\u00020FX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010Q\u001a\u0004\u0018\u00010\u000e8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008R\u0010SR\u001a\u0010T\u001a\u0008\u0012\u0004\u0012\u00020\u000f0H8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008U\u0010VR\u001a\u0010W\u001a\u0008\u0012\u0004\u0012\u00020\u00100H8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008X\u0010VR\u0014\u0010Y\u001a\u00020=8BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008Z\u0010[R\u000e\u0010\\\u001a\u00020]X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010^\u001a\u00020_X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00a0\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexNavigationSource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "liveContract",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;",
        "runtime",
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
        "stateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;",
        "playerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "liveObjectReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;",
        "mapObjectCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;",
        "flagReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;",
        "encounterCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;",
        "battleDexCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;",
        "battleDexReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;",
        "partyReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "badgeReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;",
        "shinyStarterEnforcer",
        "Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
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
        "paint",
        "Landroid/graphics/Paint;",
        "pollNumber",
        "",
        "failedMapKey",
        "",
        "retryMapAfter",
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
        "selectedOpponent",
        "onBattleDexSpeciesSelected",
        "Lkotlin/Function1;",
        "",
        "displayedMap",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;",
        "embeddedHud",
        "location",
        "getLocation",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "battleOpponents",
        "getBattleOpponents",
        "()Ljava/util/List;",
        "party",
        "getParty",
        "status",
        "getStatus",
        "()Ljava/lang/String;",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "gestureDetector",
        "Landroid/view/GestureDetector;",
        "poll",
        "stageDisplayedMap",
        "playerFrame",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;",
        "buildDisplayedMap",
        "loadMapBitmap",
        "path",
        "charactersFor",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
        "objects",
        "encountersFor",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
        "surface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawHeader",
        "current",
        "hasMap",
        "drawPlayer",
        "scene",
        "left",
        "top",
        "scale",
        "drawAuthoredObjects",
        "mapLeft",
        "mapTop",
        "drawLiveObjects",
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
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "onDetachedFromWindow",
        "hasDetectedGame",
        "setOnBattleDexSpeciesSelected",
        "listener",
        "Lkotlin/ParameterName;",
        "name",
        "speciesId",
        "setHudEmbedded",
        "enabled",
        "onCompanionSettingsChanged",
        "resetMapViewport",
        "mapViewMode",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "dp",
        "value",
        "sp",
        "DisplayedMap",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$Companion;

.field public static final MAP_LOAD_RETRY_MS:J = 0x1f4L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

.field private final battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

.field private final battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private volatile displayedMap:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

.field private embeddedHud:Z

.field private final encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;

.field private final encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

.field private failedMapKey:Ljava/lang/String;

.field private final flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

.field private final gestureDetector:Landroid/view/GestureDetector;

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

.field private final liveContract:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

.field private final liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;

.field private final mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;

.field private mapPanX:F

.field private mapPanY:F

.field private mapZoom:F

.field private onBattleDexSpeciesSelected:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final paint:Landroid/graphics/Paint;

.field private panning:Z

.field private final partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

.field private final playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

.field private pollNumber:J

.field private final possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

.field private retryMapAfter:J

.field private final runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation
.end field

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private selectedOpponent:I

.field private final shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;

.field private final stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$5WxpsWQqLLzgRJjMYc74No9QtKI(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EZj2pLm6O0ScK7bNvXhvZ7o5S94(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawAuthoredObjects$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$KEcQyRJG_rKGCe8CWhk04dEnyvs(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$_jfj5IxzZJouZaapwU5dSLKBIyk(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$gQN4hgKJNw-eIG6KGGaL8aW5aOQ(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$pLNaUIZ-_URCeAeai9TdE5_erCU(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->charactersFor$lambda$9(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 20
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 43
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-direct {v0, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 44
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;

    const-string v6, "pokemon_unbound"

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContracts;->find(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    move-result-object v0

    if-eqz v0, :cond_0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveContract:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    .line 45
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    .line 46
    nop

    .line 47
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveContract:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->getBadges()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    move-result-object v7

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->getFlags()[I

    move-result-object v7

    array-length v7, v7

    .line 45
    const-string v8, "Waiting for Pok\u00e9mon Unbound v2.1.1.1"

    invoke-direct {v0, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;-><init>(Ljava/lang/String;I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    .line 49
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;

    .line 50
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v8, 0x2

    invoke-direct {v0, v7, v3, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    .line 52
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;

    .line 53
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;

    .line 54
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

    .line 55
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;

    .line 56
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    .line 57
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveContract:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->getBattle()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;

    move-result-object v9

    invoke-direct {v0, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleLayout;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    const-string v9, "pokemon_unbound"
    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->gameId:Ljava/lang/String;

    .line 58
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveContract:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->getParty()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    move-result-object v0

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->reader(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    const-string v7, "pokemon_unbound"
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->gameId:Ljava/lang/String;

    .line 59
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveContract:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveContract;->getBadges()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    move-result-object v0

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->reader(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    .line 60
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;

    .line 61
    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 62
    nop

    .line 63
    nop

    .line 64
    nop

    .line 65
    new-array v7, v5, [Ljava/lang/Integer;

    const/16 v9, 0xf6

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v3

    const/16 v3, 0x18e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v15, 0x1

    aput-object v3, v7, v15

    const/16 v3, 0x1f0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v7, v8

    invoke-static {v7}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v16

    .line 66
    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 60
    const-wide/32 v11, 0x2024029

    const-wide/32 v13, 0x2024284

    const/16 v3, 0x64

    move-object v9, v0

    move v7, v15

    move v15, v3

    invoke-direct/range {v9 .. v17}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILjava/util/Set;Ljava/lang/Integer;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;

    .line 68
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->Companion:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;->shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 69
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 70
    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    sget-object v14, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 69
    const/16 v18, 0xe0

    const/16 v19, 0x0

    const-wide/32 v10, 0x2036dfc

    const/16 v12, 0x280

    const/16 v13, 0x3ff

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v8, v0

    invoke-direct/range {v8 .. v19}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 72
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-direct {v0, v3, v8}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;-><init>(FF)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V

    .line 73
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    invoke-virtual {v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 75
    nop

    .line 74
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/pokemon_unbound/items/hidden_item.png"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    .line 75
    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .line 699
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v6, 0x0

    .local v6, "$i$f$hiddenItemIcon$stub_for_inlining":I
    const/4 v8, 0x0

    .line 75
    .local v8, "$i$a$-use-UnboundTrackingView$hiddenItemIcon$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v6    # "$i$f$hiddenItemIcon$stub_for_inlining":I
    .end local v8    # "$i$a$-use-UnboundTrackingView$hiddenItemIcon$1":I
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 76
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 77
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v7}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    .line 81
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    .line 99
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$scaleDetector$1;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V

    check-cast v3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v0, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 111
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$gestureDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V

    check-cast v3, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v0, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    .line 121
    nop

    .line 122
    const/16 v0, 0xe

    const/16 v3, 0x16

    invoke-static {v5, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->setBackgroundColor(I)V

    .line 123
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundPollLoop;->start(Landroid/view/View;Ljava/util/concurrent/ScheduledExecutorService;)V

    .line 124
    nop

    .line 42
    return-void

    .line 75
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

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v3, "Required value was null."

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final synthetic access$getBattleOpponents(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .line 42
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getLocation(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .line 42
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .line 42
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    return v0
.end method

.method public static final synthetic access$resetMapViewport(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .line 42
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->resetMapViewport()V

    return-void
.end method

.method public static final synthetic access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    .param p1, "<set-?>"    # F

    .line 42
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    return-void
.end method

.method public static final synthetic access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    .param p1, "<set-?>"    # F

    .line 42
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    return-void
.end method

.method public static final synthetic access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    .param p1, "<set-?>"    # F

    .line 42
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    return-void
.end method

.method private final buildDisplayedMap(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .locals 22
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p2, "playerFrame"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;

    .line 231
    move-object/from16 v0, p0

    move-object/from16 v13, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 232
    .local v14, "now":J
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->failedMapKey:Ljava/lang/String;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->retryMapAfter:J

    cmp-long v1, v14, v3

    if-gez v1, :cond_0

    return-object v2

    .line 233
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;

    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;->path(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->loadMapBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .local v1, "$this$buildDisplayedMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    const/4 v3, 0x0

    .line 234
    .local v3, "$i$a$-run-UnboundTrackingView$buildDisplayedMap$bitmap$1":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->failedMapKey:Ljava/lang/String;

    .line 235
    const-wide/16 v4, 0x1f4

    add-long/2addr v4, v14

    iput-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->retryMapAfter:J

    .line 236
    return-object v2

    .end local v1    # "$this$buildDisplayedMap_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    .end local v3    # "$i$a$-run-UnboundTrackingView$buildDisplayedMap$bitmap$1":I
    :cond_1
    nop

    .line 238
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->failedMapKey:Ljava/lang/String;

    .line 239
    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->retryMapAfter:J

    .line 241
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;

    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemCatalog;->items(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;)Ljava/util/List;

    move-result-object v12

    .line 242
    .local v12, "items":Ljava/util/List;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;

    invoke-virtual {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;->objects(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;)Ljava/util/List;

    move-result-object v11

    .line 243
    .local v11, "objects":Ljava/util/List;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    move-result-object v16

    .line 244
    .local v16, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v6

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v10

    .line 245
    .local v10, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->charactersFor(Ljava/util/List;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;->getIdentity()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;

    move-result-object v5

    invoke-virtual {v1, v13, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;)Ljava/util/List;

    move-result-object v17

    .line 247
    .local v17, "liveSprites":Ljava/util/List;
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    .line 248
    const/4 v1, 0x0

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    .line 249
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    .line 250
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 251
    nop

    .line 252
    nop

    .line 253
    nop

    .line 254
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 255
    nop

    .line 256
    if-eqz v16, :cond_3

    .line 699
    move-object/from16 v1, v16

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    const/4 v2, 0x0

    .line 256
    .local v2, "$i$a$-let-UnboundTrackingView$buildDisplayedMap$1":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

    invoke-virtual {v5, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;)Ljava/util/List;

    move-result-object v1

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    .end local v2    # "$i$a$-let-UnboundTrackingView$buildDisplayedMap$1":I
    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    move-object v6, v1

    goto :goto_1

    :cond_3
    :goto_0
    move-object v6, v12

    .line 257
    :goto_1
    nop

    .line 258
    nop

    .line 259
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->authoredIdsToSuppress()Ljava/util/Set;

    move-result-object v9

    .line 260
    nop

    .line 261
    invoke-direct {v0, v13, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encountersFor(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v18

    .line 262
    nop

    .line 251
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    move-object/from16 v1, v19

    move-object/from16 v2, p1

    move-object v5, v12

    move-object v7, v11

    move-object/from16 v8, v17

    move-object/from16 v20, v10

    .end local v10    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .local v20, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    move-object/from16 v10, v16

    move-object/from16 v21, v11

    .end local v11    # "objects":Ljava/util/List;
    .local v21, "objects":Ljava/util/List;
    move-object/from16 v11, v18

    move-object/from16 v18, v12

    .end local v12    # "items":Ljava/util/List;
    .local v18, "items":Ljava/util/List;
    move-object/from16 v12, v20

    invoke-direct/range {v1 .. v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)V

    return-object v19
.end method

.method private final charactersFor(Ljava/util/List;)Ljava/util/Map;
    .locals 10
    .param p1, "objects"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;"
        }
    .end annotation

    .line 275
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 276
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 281
    nop

    .local v0, "$this$associateBy$iv":Lkotlin/sequences/Sequence;
    const/4 v1, 0x0

    .line 700
    .local v1, "$i$f$associateBy":I
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v2, Ljava/util/Map;

    .local v2, "destination$iv$iv":Ljava/util/Map;
    move-object v3, v0

    .local v3, "$this$associateByTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v4, 0x0

    .line 701
    .local v4, "$i$f$associateByTo":I
    invoke-interface {v3}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 702
    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;

    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    const/4 v8, 0x0

    .local v8, "$i$f$charactersFor$stub_for_inlining$10":I
    const/4 v9, 0x0

    .line 281
    .local v9, "$i$a$-associateBy-UnboundTrackingView$charactersFor$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getLocalId()I

    move-result v7

    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    .end local v8    # "$i$f$charactersFor$stub_for_inlining$10":I
    .end local v9    # "$i$a$-associateBy-UnboundTrackingView$charactersFor$2":I
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 702
    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 704
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .line 700
    .end local v2    # "destination$iv$iv":Ljava/util/Map;
    .end local v3    # "$this$associateByTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v4    # "$i$f$associateByTo":I
    nop

    .line 281
    .end local v0    # "$this$associateBy$iv":Lkotlin/sequences/Sequence;
    .end local v1    # "$i$f$associateBy":I
    return-object v2
.end method

.method private static final charactersFor$lambda$9(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;)Z
    .locals 6
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;

    const-string v0, "objectEvent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 277
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .local v0, "sprite":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .line 278
    .local v2, "$i$a$-let-UnboundTrackingView$charactersFor$1$1":I
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/16 v4, 0x20

    const/4 v5, 0x1

    if-ne v3, v4, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    if-ne v3, v4, :cond_0

    move v0, v5

    goto :goto_0

    :cond_0
    move v0, v1

    .line 277
    .end local v0    # "sprite":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-let-UnboundTrackingView$charactersFor$1$1":I
    :goto_0
    nop

    .line 279
    nop

    .line 277
    if-ne v0, v5, :cond_1

    move v1, v5

    .line 279
    :cond_1
    return v1
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 677
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawAuthoredObjects(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .param p3, "mapLeft"    # F
    .param p4, "mapTop"    # F
    .param p5, "scale"    # F

    .line 393
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getFlagSnapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    move-result-object v0

    .line 394
    .local v0, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda2;-><init>()V

    .line 395
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda3;-><init>()V

    .line 396
    invoke-static {v1, v2}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 397
    invoke-static {v1}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v1

    .line 394
    nop

    .line 398
    .local v1, "unclaimedPickupIds":Ljava/util/Set;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getMapItems()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v2, v3}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v2, v3}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v2

    .line 399
    .local v2, "pickupIds":Ljava/util/Set;
    sget-object v3, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "show_pickup_items"

    const/4 v6, 0x1

    invoke-virtual {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v3

    .line 400
    .local v3, "showPickups":Z
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLiveMapSprites()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v4

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$drawAuthoredObjects$liveIds$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$drawAuthoredObjects$liveIds$1;

    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    invoke-static {v4}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v4

    .line 401
    .local v4, "liveIds":Ljava/util/Set;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getSuppressedAuthoredIds()Ljava/util/Set;

    move-result-object v5

    .line 402
    .local v5, "suppressedIds":Ljava/util/Set;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getMapObjects()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 709
    .local v8, "$i$f$forEach":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;

    .local v11, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    const/4 v12, 0x0

    .line 403
    .local v12, "$i$a$-forEach-UnboundTrackingView$drawAuthoredObjects$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getFlag()I

    move-result v13

    if-lez v13, :cond_2

    const/4 v13, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getFlag()I

    move-result v14

    invoke-virtual {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;->isSet(I)Z

    move-result v14

    if-ne v14, v6, :cond_0

    move v13, v6

    :cond_0
    if-nez v13, :cond_1

    goto :goto_1

    :cond_1
    move-object/from16 v13, p0

    goto/16 :goto_2

    .line 404
    :cond_2
    :goto_1
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getLocalId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v2, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    if-eqz v3, :cond_3

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getLocalId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    :cond_3
    move-object/from16 v13, p0

    goto :goto_2

    .line 405
    :cond_4
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getLocalId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_7

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getLocalId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v5, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    move-object/from16 v13, p0

    goto :goto_2

    .line 406
    :cond_5
    move-object/from16 v13, p0

    # Player templates and script-only objects require a confirmed live sprite.
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getGraphicsId()I
    move-result v14
    const/4 v15, 0x1
    if-le v14, v15, :goto_2
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getMovementType()I
    move-result v14
    const/16 v15, 0xff
    if-eq v14, v15, :goto_2

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getGraphicsId()I

    move-result v15

    invoke-virtual {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v16

    if-nez v16, :cond_6

    goto :goto_2

    .line 407
    .local v16, "sprite":Landroid/graphics/Bitmap;
    :cond_6
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getX()I

    move-result v17

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getY()I

    move-result v18

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move/from16 v19, p3

    move/from16 v20, p4

    move/from16 v21, p5

    invoke-direct/range {v14 .. v21}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 408
    goto :goto_2

    .line 405
    .end local v16    # "sprite":Landroid/graphics/Bitmap;
    :cond_7
    move-object/from16 v13, p0

    .line 709
    .end local v11    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    .end local v12    # "$i$a$-forEach-UnboundTrackingView$drawAuthoredObjects$1":I
    :goto_2
    nop

    .end local v10    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 710
    :cond_8
    move-object/from16 v13, p0

    .line 409
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    return-void
.end method

.method private static final drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 395
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 396
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 398
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 398
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private final drawBattleDex(Landroid/graphics/Canvas;)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 557
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v1

    .line 558
    .local v1, "opponents":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 559
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 743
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

    .line 744
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 745
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;

    .local v9, "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    const/4 v10, 0x0

    .line 560
    .local v10, "$i$a$-map-UnboundTrackingView$drawBattleDex$entries$1":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;

    move-result-object v11

    .line 561
    .local v11, "species":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    .line 562
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v13

    .line 563
    if-eqz v11, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;->getName()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2

    :cond_1
    const-string v12, "Unknown"

    :cond_2
    move-object v14, v12

    .line 566
    if-eqz v11, :cond_3

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;->getType1()I

    move-result v12

    goto :goto_1

    :cond_3
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getType1()I

    move-result v12

    :goto_1
    move/from16 v16, v12

    .line 567
    if-eqz v11, :cond_4

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;->getType2()I

    move-result v12

    goto :goto_2

    :cond_4
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getType2()I

    move-result v12

    :goto_2
    move/from16 v17, v12

    .line 568
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getLevel()I

    move-result v18

    .line 569
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getCaught()Z

    move-result v19

    .line 570
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    move-object/from16 v20, v1

    .end local v1    # "opponents":Ljava/util/List;
    .local v20, "opponents":Ljava/util/List;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v1

    invoke-virtual {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 561
    move-object v12, v15

    move-object/from16 v21, v2

    move-object v2, v15

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .local v21, "$this$map$iv":Ljava/lang/Iterable;
    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move-object/from16 v19, v1

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;-><init>(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V

    .line 571
    nop

    .line 745
    .end local v9    # "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    .end local v10    # "$i$a$-map-UnboundTrackingView$drawBattleDex$entries$1":I
    .end local v11    # "species":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;
    invoke-interface {v4, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    goto :goto_0

    .line 746
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    .end local v20    # "opponents":Ljava/util/List;
    .end local v21    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v1    # "opponents":Ljava/util/List;
    .restart local v2    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_5
    move-object/from16 v20, v1

    move-object/from16 v21, v2

    .end local v1    # "opponents":Ljava/util/List;
    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo":I
    .restart local v20    # "opponents":Ljava/util/List;
    .restart local v21    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 743
    nop

    .line 559
    .end local v3    # "$i$f$map":I
    .end local v21    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 573
    .local v1, "entries":Ljava/util/List;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->selectedOpponent:I

    move-object/from16 v5, p1

    invoke-virtual {v2, v5, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/util/List;I)V

    .line 574
    return-void
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "detail"    # Ljava/lang/String;

    .line 544
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 545
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 546
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 547
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 548
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 549
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 550
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->sp(F)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 551
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xa0

    const/16 v4, 0xaa

    const/16 v5, 0x9b

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 552
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 553
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 554
    return-void
.end method

.method private final drawEncounterPanel(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    .line 500
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_wild_encounters"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 501
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 502
    return-void

    .line 504
    :cond_0
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getEncounterSurface()Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v1

    .line 505
    .local v1, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getEncounters()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 739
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

    .line 740
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 741
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;

    .local v9, "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;
    const/4 v10, 0x0

    .line 506
    .local v10, "$i$a$-map-UnboundTrackingView$drawEncounterPanel$rows$1":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 507
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;

    move-result-object v12

    if-eqz v12, :cond_1

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;->getName()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2

    :cond_1
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getSpecies()I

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

    .line 508
    :cond_2
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getMinLevel()I

    move-result v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getMaxLevel()I

    move-result v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getChance()I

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

    .line 509
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 510
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getCaught()Z

    move-result v13

    .line 506
    invoke-direct {v11, v12, v2, v3, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getSpecies()I

    move-result v13

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pokemon(Ljava/lang/Object;I)V

    .line 511
    nop

    .line 741
    .end local v9    # "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;
    .end local v10    # "$i$a$-map-UnboundTrackingView$drawEncounterPanel$rows$1":I
    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v16

    move/from16 v3, v17

    goto/16 :goto_0

    .line 742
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

    .line 739
    nop

    .line 505
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    nop

    .line 513
    .local v2, "rows":Ljava/util/List;
    if-eqz v1, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v6, p1

    goto :goto_1

    .line 517
    :cond_4
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getLabel()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-virtual {v3, v6, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V

    .line 518
    return-void

    .line 513
    :cond_5
    move-object/from16 v6, p1

    .line 514
    :goto_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 515
    return-void
.end method

.method private final drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Z)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p3, "hasMap"    # Z

    .line 362
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 363
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 364
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 365
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pok\u00e9mon Unbound"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 366
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 367
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 368
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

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

    .line 369
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getStatus()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 370
    if-eqz p2, :cond_2

    .line 371
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 372
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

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

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 373
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    const v2, 0x3f8147ae    # 1.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 374
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 375
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 376
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 379
    :cond_2
    return-void
.end method

.method private final drawHiddenItems(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .param p3, "mapLeft"    # F
    .param p4, "mapTop"    # F
    .param p5, "scale"    # F

    .line 420
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 421
    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p5

    .line 422
    .local v1, "tileSize":F
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 715
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 716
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v11, 0x0

    .line 422
    .local v11, "$i$a$-filter-UnboundTrackingView$drawHiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 716
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v11    # "$i$a$-filter-UnboundTrackingView$drawHiddenItems$1":I
    if-eqz v10, :cond_1

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 717
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 715
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 422
    move-object v2, v5

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 718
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

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v8, 0x0

    .line 423
    .local v8, "$i$a$-forEach-UnboundTrackingView$drawHiddenItems$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getX()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v9, p3, v9

    .line 424
    .local v9, "centerX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v1

    add-float v10, p4, v11

    .line 425
    .local v10, "centerY":F
    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float/2addr v11, v1

    .line 426
    .local v11, "markerSize":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 427
    nop

    .line 428
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 429
    nop

    .line 430
    new-instance v13, Landroid/graphics/RectF;

    .line 431
    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v9, v15

    .line 432
    div-float v16, v11, v14

    sub-float v4, v10, v16

    .line 433
    div-float v16, v11, v14

    move/from16 v17, v1

    .end local v1    # "tileSize":F
    .local v17, "tileSize":F
    add-float v1, v9, v16

    .line 434
    div-float v14, v11, v14

    add-float/2addr v14, v10

    .line 430
    invoke-direct {v13, v15, v4, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 436
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    .line 427
    const/4 v4, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v12, v4, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 438
    nop

    .line 718
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v8    # "$i$a$-forEach-UnboundTrackingView$drawHiddenItems$2":I
    .end local v9    # "centerX":F
    .end local v10    # "centerY":F
    .end local v11    # "markerSize":F
    move/from16 v1, v17

    const/4 v4, 0x1

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 719
    .end local v17    # "tileSize":F
    .restart local v1    # "tileSize":F
    :cond_3
    nop

    .line 439
    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    return-void
.end method

.method private final drawItemPulses(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V
    .locals 17
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .param p3, "mapLeft"    # F
    .param p4, "mapTop"    # F
    .param p5, "scale"    # F

    .line 442
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "show_pickup_items"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 443
    .local v1, "showPickups":Z
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    invoke-virtual {v2, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 444
    .local v2, "showHidden":Z
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 720
    .local v4, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 721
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

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v12, 0x0

    .line 445
    .local v12, "$i$a$-filter-UnboundTrackingView$drawItemPulses$items$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "pickup"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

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

    .line 721
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v12    # "$i$a$-filter-UnboundTrackingView$drawItemPulses$items$1":I
    :goto_1
    if-eqz v13, :cond_0

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 722
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v5, v6

    check-cast v5, Ljava/util/List;

    .line 720
    nop

    .line 444
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 447
    .local v3, "items":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    return-void

    .line 448
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x4b0

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x44960000    # 1200.0f

    div-float/2addr v4, v5

    .line 449
    .local v4, "phase":F
    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, p5

    .line 450
    .local v5, "tileSize":F
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 451
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v8, v8, p5

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 452
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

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

    .line 453
    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v4

    const v7, 0x3f147ae1    # 0.58f

    add-float/2addr v6, v7

    mul-float/2addr v6, v5

    .line 454
    .local v6, "radius":F
    move-object v7, v3

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 723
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

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v12, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v13, 0x0

    .line 455
    .local v13, "$i$a$-forEach-UnboundTrackingView$drawItemPulses$1":I
    nop

    .line 456
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getX()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    mul-float/2addr v14, v5

    add-float v14, p3, v14

    .line 457
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getY()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v15

    mul-float/2addr v10, v5

    add-float v10, p4, v10

    .line 458
    nop

    .line 459
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    .line 455
    move/from16 v16, v1

    move-object/from16 v1, p1

    .end local v1    # "showPickups":Z
    .local v16, "showPickups":Z
    invoke-virtual {v1, v14, v10, v6, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 461
    nop

    .line 723
    .end local v12    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v13    # "$i$a$-forEach-UnboundTrackingView$drawItemPulses$1":I
    move/from16 v1, v16

    const/16 v10, 0xff

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 724
    .end local v16    # "showPickups":Z
    .restart local v1    # "showPickups":Z
    :cond_6
    nop

    .line 462
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 463
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 464
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 465
    const-wide/16 v7, 0x21

    invoke-virtual {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->postInvalidateDelayed(J)V

    .line 466
    return-void
.end method

.method private final drawLiveObjects(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V
    .locals 19
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .param p3, "mapLeft"    # F
    .param p4, "mapTop"    # F
    .param p5, "scale"    # F

    .line 412
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLiveMapSprites()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 711
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    .local v4, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    const/4 v5, 0x0

    .line 413
    .local v5, "$i$a$-forEach-UnboundTrackingView$drawLiveObjects$1":I
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getMapObjects()Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 712
    .local v7, "$i$f$firstOrNull":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v9, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v12, v9

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    const/4 v13, 0x0

    .line 413
    .local v13, "$i$a$-firstOrNull-UnboundTrackingView$drawLiveObjects$1$authored$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getLocalId()I

    move-result v14

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->getLocalId()I

    move-result v15

    if-ne v14, v15, :cond_1

    move v12, v10

    goto :goto_1

    :cond_1
    move v12, v11

    .line 712
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    .end local v13    # "$i$a$-firstOrNull-UnboundTrackingView$drawLiveObjects$1$authored$1":I
    :goto_1
    if-eqz v12, :cond_0

    goto :goto_2

    .line 713
    .end local v9    # "element$iv":Ljava/lang/Object;
    :cond_2
    const/4 v9, 0x0

    .line 413
    .end local v6    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$firstOrNull":I
    :goto_2
    move-object v6, v9

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;

    .line 414
    .local v6, "authored":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getFlag()I

    move-result v7

    if-lez v7, :cond_4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getFlagSnapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;->getFlag()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;->isSet(I)Z

    move-result v7

    if-ne v7, v10, :cond_3

    goto :goto_3

    :cond_3
    move v10, v11

    :goto_3
    if-nez v10, :cond_5

    .line 415
    :cond_4
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->getMapX()I

    move-result v14

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->getMapY()I

    move-result v15

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move/from16 v16, p3

    move/from16 v17, p4

    move/from16 v18, p5

    invoke-direct/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 416
    nop

    .line 711
    .end local v4    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    .end local v5    # "$i$a$-forEach-UnboundTrackingView$drawLiveObjects$1":I
    .end local v6    # "authored":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;
    :cond_5
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 714
    :cond_6
    nop

    .line 417
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    return-void
.end method

.method private final drawMapItemCount(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;)V
    .locals 31
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    .line 469
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 725
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 726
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

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v10, 0x0

    .line 469
    .local v10, "$i$a$-filter-UnboundTrackingView$drawMapItemCount$fieldItems$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "pickup"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 726
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v10    # "$i$a$-filter-UnboundTrackingView$drawMapItemCount$fieldItems$1":I
    if-eqz v9, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 727
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 725
    nop

    .line 469
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    move-object v2, v4

    .line 470
    .local v2, "fieldItems":Ljava/util/List;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 728
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 729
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v11, 0x0

    .line 470
    .local v11, "$i$a$-filter-UnboundTrackingView$drawMapItemCount$hiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 729
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v11    # "$i$a$-filter-UnboundTrackingView$drawMapItemCount$hiddenItems$1":I
    if-eqz v10, :cond_2

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 730
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 728
    nop

    .line 470
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 471
    .local v3, "hiddenItems":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    return-void

    .line 472
    :cond_4
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 473
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->sp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 474
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 475
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v4, v5, v8, v6, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 476
    const/high16 v4, 0x42b00000    # 88.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v4

    .line 477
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

    .line 478
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 731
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

    .line 732
    .local v16, "$i$f$mapTo":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .line 733
    .local v18, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/16 v20, 0x0

    .line 478
    .local v20, "$i$a$-map-UnboundTrackingView$drawMapItemCount$names$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v13

    .line 733
    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v20    # "$i$a$-map-UnboundTrackingView$drawMapItemCount$names$1":I
    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v13, 0xa

    goto :goto_2

    .line 734
    .end local v18    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 731
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$map":I
    check-cast v6, Ljava/lang/Iterable;

    .line 478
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

    .line 479
    .local v5, "names":Ljava/lang/String;
    nop

    .line 480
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

    .line 481
    const/high16 v13, 0x41900000    # 18.0f

    invoke-direct {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v14

    .line 482
    nop

    .line 483
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    .line 479
    invoke-virtual {v1, v6, v14, v4, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 485
    const/high16 v6, 0x41a80000    # 21.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v6

    add-float/2addr v4, v6

    .line 487
    .end local v5    # "names":Ljava/lang/String;
    :cond_7
    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_a

    .line 488
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 735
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

    .line 736
    .local v15, "$i$f$mapTo":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 737
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/16 v19, 0x0

    .line 488
    .local v19, "$i$a$-map-UnboundTrackingView$drawMapItemCount$names$2":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v10

    .line 737
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v19    # "$i$a$-map-UnboundTrackingView$drawMapItemCount$names$2":I
    invoke-interface {v13, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    goto :goto_4

    .line 738
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapTo":I
    move-object v10, v13

    check-cast v10, Ljava/util/List;

    .line 735
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v10, Ljava/lang/Iterable;

    .line 488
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

    .line 489
    .local v5, "names":Ljava/lang/String;
    nop

    .line 490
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

    .line 491
    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v7

    .line 492
    nop

    .line 493
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    .line 489
    invoke-virtual {v1, v6, v7, v4, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 496
    .end local v5    # "names":Ljava/lang/String;
    :cond_a
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 497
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

    .line 529
    move-object v0, p0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p7

    .line 530
    .local v1, "tileSize":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p7

    .line 531
    .local v2, "width":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p7

    .line 532
    .local v3, "height":F
    move/from16 v4, p3

    int-to-float v5, v4

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float v5, p5, v5

    .line 533
    .local v5, "centerX":F
    move/from16 v6, p4

    int-to-float v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v1

    add-float v7, p6, v7

    .line 534
    .local v7, "feetY":F
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 535
    nop

    .line 536
    nop

    .line 537
    nop

    .line 538
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v2, v9

    sub-float v10, v5, v10

    sub-float v11, v7, v3

    div-float v9, v2, v9

    add-float/2addr v9, v5

    invoke-direct {v8, v10, v11, v9, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 539
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    .line 535
    const/4 v10, 0x0

    move-object v11, p1

    move-object v12, p2

    invoke-virtual {p1, p2, v10, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 541
    return-void
.end method

.method private final drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V
    .locals 10
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "scene"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "scale"    # F

    .line 382
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    .line 383
    .local v0, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getPlayerBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 384
    .local v1, "player":Landroid/graphics/Bitmap;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    mul-float/2addr v2, p5

    add-float/2addr v2, p3

    .line 385
    .local v2, "centerX":F
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    mul-float/2addr v4, v3

    mul-float/2addr v4, p5

    add-float/2addr v4, p4

    .line 386
    .local v4, "feetY":F
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p5

    .line 387
    .local v3, "width":F
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, p5

    .line 388
    .local v5, "height":F
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 389
    new-instance v6, Landroid/graphics/RectF;

    const/high16 v7, 0x40000000    # 2.0f

    div-float v8, v3, v7

    sub-float v8, v2, v8

    sub-float v9, v4, v5

    div-float v7, v3, v7

    add-float/2addr v7, v2

    invoke-direct {v6, v8, v9, v7, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {p1, v1, v8, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 390
    return-void
.end method

.method private final encountersFor(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;
    .locals 21
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p2, "surface"    # Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;",
            ">;"
        }
    .end annotation

    .line 284
    move-object/from16 v0, p0

    if-eqz p2, :cond_1

    move-object/from16 v1, p2

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v2, 0x0

    .line 285
    .local v2, "$i$a$-let-UnboundTrackingView$encountersFor$1":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;

    move-object/from16 v4, p1

    invoke-virtual {v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounterCatalog;->forSurface(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 705
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v3, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 706
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 707
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v10

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;

    .local v19, "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;
    const/16 v20, 0x0

    .line 286
    .local v20, "$i$a$-map-UnboundTrackingView$encountersFor$1$1":I
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->getSpecies()I

    move-result v12

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/UnboundCaughtFlags;->isCaught(Ljava/lang/Object;I)Z

    move-result v16

    const/16 v17, 0xf

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v11, v19

    invoke-static/range {v11 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;IIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;

    move-result-object v11

    .line 707
    .end local v19    # "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundEncounter;
    .end local v20    # "$i$a$-map-UnboundTrackingView$encountersFor$1$1":I
    invoke-interface {v6, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 708
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 705
    nop

    .line 287
    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    nop

    .line 284
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v2    # "$i$a$-let-UnboundTrackingView$encountersFor$1":I
    goto :goto_1

    :cond_1
    move-object/from16 v4, p1

    const/4 v6, 0x0

    .line 288
    :goto_1
    if-nez v6, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    :cond_2
    return-object v6
.end method

.method private final hasBattleVisual(Ljava/util/List;)Z
    .locals 2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :no_battle

    # Battle memory survives menus. Require the current hardware opponent sprite.
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;
    const/16 v1, 0x40
    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z
    move-result v0
    return v0

    :no_battle
    const/4 v0, 0x0
    return v0
.end method

.method private final getBattleOpponents()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;",
            ">;"
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getOpponents()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->displayedMap:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private final getParty()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getParty()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final getStatus()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getStatus()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final loadMapBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 8
    .param p1, "path"    # Ljava/lang/String;

    .line 266
    nop

    .line 267
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move-object v1, p1

    .local v1, "it":Ljava/lang/String;
    const/4 v2, 0x0

    .line 269
    .local v2, "$i$a$-let-UnboundTrackingView$loadMapBitmap$1":I
    nop

    .line 268
    :try_start_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v6, "games/pokemon_unbound/"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v1, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 269
    if-eqz v3, :cond_0

    .line 268
    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 269
    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 699
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-UnboundTrackingView$loadMapBitmap$1$1":I
    const/4 v6, 0x0

    .line 269
    .local v6, "$i$f$loadMapBitmap$lambda$7$stub_for_inlining$6":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-UnboundTrackingView$loadMapBitmap$1$1":I
    .end local v6    # "$i$f$loadMapBitmap$lambda$7$stub_for_inlining$6":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, v7

    goto :goto_0

    :catchall_0
    move-exception v4

    .end local v1    # "it":Ljava/lang/String;
    .end local v2    # "$i$a$-let-UnboundTrackingView$loadMapBitmap$1":I
    .end local p1    # "path":Ljava/lang/String;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "it":Ljava/lang/String;
    .restart local v2    # "$i$a$-let-UnboundTrackingView$loadMapBitmap$1":I
    .restart local p1    # "path":Ljava/lang/String;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "path":Ljava/lang/String;
    throw v5
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 271
    .end local v1    # "it":Ljava/lang/String;
    .end local v2    # "$i$a$-let-UnboundTrackingView$loadMapBitmap$1":I
    .restart local p1    # "path":Ljava/lang/String;
    :catch_0
    move-exception v1

    .line 272
    .local v1, "<unused var>":Ljava/io/IOException;
    goto :goto_1

    .line 267
    .end local v1    # "<unused var>":Ljava/io/IOException;
    :cond_0
    :goto_0
    nop

    .line 273
    :goto_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static {v2, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapLayers;->apply(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method private final mapViewMode()Ljava/lang/String;
    .locals 5

    .line 644
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pokemon_unbound"

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 645
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 646
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 647
    nop

    .line 648
    nop

    .line 645
    const-string v2, "full"

    invoke-virtual {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 649
    :cond_0
    return-object v0
.end method

.method private final poll()V
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->begin(Ljava/lang/Object;)V
    :frame_start
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->readMapChanges(Landroid/view/View;)V
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->pollFrame()V
    :frame_end
    .catchall {:frame_start .. :frame_end} :frame_failed
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->end()V
    return-void
    :frame_failed
    move-exception v0
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->end()V
    throw v0
.end method

.method private final pollFrame()V
    .locals 14

    .line 127
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->pollNumber:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->pollNumber:J

    .line 130
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->pollNumber:J

    const-wide/16 v2, 0x4

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 131
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;

    .line 132
    sget-object v4, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 133
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "getContext(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    nop

    .line 135
    nop

    .line 136
    nop

    .line 132
    const-string v6, "pokemon_unbound"

    const-string v7, "force_shiny_starter"

    invoke-virtual {v4, v5, v6, v7, v1}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    .line 131
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/UnboundStarterRepair;->poll(Ljava/lang/Object;Z)Z
    move-result v5
    if-nez v5, :starter_checked
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/CompressedExpansionShinyStarterEnforcer;->poll(Z)V
    :starter_checked


    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getContext()Landroid/content/Context;
    move-result-object v4
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->refresh(Landroid/content/Context;Ljava/lang/Object;)V

    .line 139
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    .line 699
    .local v0, "p0":Ljava/util/List;
    const/4 v5, 0x0

    .local v5, "$i$f$poll$stub_for_inlining$0":I
    const/4 v6, 0x0

    .line 139
    .local v6, "$i$a$-let-UnboundTrackingView$poll$1":I
    invoke-virtual {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->updateParty(Ljava/util/List;)V

    .line 140
    .end local v0    # "p0":Ljava/util/List;
    .end local v5    # "$i$f$poll$stub_for_inlining$0":I
    .end local v6    # "$i$a$-let-UnboundTrackingView$poll$1":I
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->readOrNull()[Z

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    .line 699
    .local v0, "p0":[Z
    const/4 v5, 0x0

    .local v5, "$i$f$poll$stub_for_inlining$1":I
    const/4 v6, 0x0

    .line 140
    .local v6, "$i$a$-let-UnboundTrackingView$poll$2":I
    invoke-virtual {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->updateBadges([Z)V

    .line 143
    .end local v0    # "p0":[Z
    .end local v5    # "$i$f$poll$stub_for_inlining$1":I
    .end local v6    # "$i$a$-let-UnboundTrackingView$poll$2":I
    :cond_1
    const/4 v4, 0x1
    const/4 v0, 0x1
    const/4 v5, 0x0

    if-eqz v0, :cond_4

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundStateReader;->readOverworldState()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;

    move-result-object v8

    goto :goto_2

    :cond_4
    move-object v8, v5

    .line 145
    .local v8, "state":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;
    :goto_2
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v9

    goto :goto_3

    :cond_5
    move-object v9, v5

    .line 146
    .local v9, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    :goto_3
    if-eqz v0, :cond_6

    if-eqz v8, :cond_6

    .line 147
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundOverworldState;->getPlayerSpriteId()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readPlayerFrame(I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;

    move-result-object v10

    goto :goto_4

    .line 148
    :cond_6
    move-object v10, v5

    .line 146
    :goto_4
    nop

    .line 149
    .local v10, "playerFrame":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;
    if-eqz v9, :cond_7

    if-eqz v10, :cond_7

    move v11, v4

    goto :goto_5

    :cond_7
    move v11, v1

    .line 155
    .local v11, "overworldConfirmed":Z
    :goto_5
    const/4 v3, 0x2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleDexReader;->read()Ljava/util/List;

    move-result-object v2

    .line 157
    .local v2, "opponents":Ljava/util/List;
    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->hasBattleVisual(Ljava/util/List;)Z

    move-result v6

    .line 159
    .local v6, "hasBattleVisual":Z
    move-object v7, v2

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_b

    if-nez v11, :cond_b

    if-nez v6, :battle_confirmed

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_b

    :battle_confirmed
    .line 160
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-static {v4, v2, v5, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->enterBattle$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;Ljava/util/List;Ljava/lang/String;ILjava/lang/Object;)V

    .line 161
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->selectedOpponent:I

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v4

    invoke-static {v3, v1, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->selectedOpponent:I

    .line 162
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->postInvalidate()V

    .line 163
    return-void

    .line 165
    :cond_b
    :cond_c
    if-nez v11, :cond_f

    # Opponent sprites can disappear during moves. Only a confirmed field player ends battle.
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :battle_finished_or_waiting

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->postInvalidate()V

    return-void

    :battle_finished_or_waiting
    .line 171
    if-nez v0, :cond_d

    return-void

    .line 172
    :cond_d
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getHasSeenGameplay()Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v1, "Transition"

    goto :goto_7

    .line 173
    :cond_e
    const-string v1, "Start Unbound in RetroArch and enable Network Commands"

    .line 172
    :goto_7
    nop

    .line 174
    .local v1, "message":Ljava/lang/String;
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->retainMapDuringTransition(Ljava/lang/String;)V

    .line 175
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->postInvalidate()V

    .line 176
    return-void

    .line 179
    .end local v1    # "message":Ljava/lang/String;
    :cond_f
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->stageDisplayedMap(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    move-result-object v1

    if-nez v1, :cond_10

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;

    .local v1, "$this$poll_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    const/4 v2, 0x0

    .line 180
    .local v2, "$i$a$-run-UnboundTrackingView$poll$nextMap$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    const-string v4, "Map asset not extracted yet"

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->retainMapDuringTransition(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->postInvalidate()V

    .line 182
    return-void

    .end local v1    # "$this$poll_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;
    .end local v2    # "$i$a$-run-UnboundTrackingView$poll$nextMap$1":I
    :cond_10
    nop

    .line 187
    .local v1, "nextMap":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->displayedMap:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    .line 188
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v4

    invoke-static {v2, v4, v5, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->confirmOverworld$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;)V

    .line 189
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->postInvalidate()V

    .line 190
    return-void
.end method

.method private final resetMapViewport()V
    .locals 1

    .line 636
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    .line 637
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    .line 638
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    .line 639
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 640
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->invalidate()V

    .line 641
    return-void
.end method

.method private final sp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 678
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final stageDisplayedMap(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .locals 22
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p2, "playerFrame"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;

    .line 196
    move-object/from16 v0, p0

    move-object/from16 v15, p1

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->displayedMap:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    .line 197
    .local v14, "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    if-eqz v14, :cond_9

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    move-object/from16 v19, v14

    goto/16 :goto_5

    .line 201
    :cond_0
    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->pollNumber:J

    const-wide/16 v3, 0x1

    rem-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getFlagSnapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    move-result-object v1

    goto :goto_0

    .line 202
    :cond_1
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getFlagSnapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;

    move-result-object v1

    .line 201
    :cond_2
    :goto_0
    move-object/from16 v16, v1

    .line 203
    .local v16, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    if-eqz v16, :cond_3

    move-object/from16 v1, v16

    .line 699
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    const/4 v2, 0x0

    .line 203
    .local v2, "$i$a$-let-UnboundTrackingView$stageDisplayedMap$unclaimed$1":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getMapItems()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;)Ljava/util/List;

    move-result-object v1

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    .end local v2    # "$i$a$-let-UnboundTrackingView$stageDisplayedMap$unclaimed$1":I
    if-nez v1, :cond_4

    :cond_3
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v1

    :cond_4
    move-object v6, v1

    .line 204
    .local v6, "unclaimed":Ljava/util/List;
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v9

    const/4 v11, 0x4

    const/4 v12, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v13

    .line 205
    .local v13, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I

    move-result v2

    if-ne v1, v2, :cond_6

    .line 206
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I

    move-result v2

    if-eq v1, v2, :cond_5

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    goto :goto_2

    :cond_6
    :goto_1
    const/4 v1, 0x1

    .line 205
    :goto_2
    move/from16 v17, v1

    .line 207
    .local v17, "encounterMapChanged":Z
    invoke-direct {v0, v15, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->encountersFor(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v11

    .line 210
    .local v11, "encounters":Ljava/util/List;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    .line 211
    nop

    .line 212
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getMapObjects()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->charactersFor(Ljava/util/List;)Ljava/util/Map;

    move-result-object v2

    .line 213
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;->getIdentity()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;

    move-result-object v3

    .line 210
    invoke-virtual {v1, v15, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;)Ljava/util/List;

    move-result-object v18

    .line 215
    .local v18, "liveSprites":Ljava/util/List;
    nop

    .line 216
    nop

    .line 215
    nop

    .line 217
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 215
    nop

    .line 218
    nop

    .line 215
    nop

    .line 219
    nop

    .line 220
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->authoredIdsToSuppress()Ljava/util/Set;

    move-result-object v9

    .line 221
    nop

    .line 222
    nop

    .line 223
    nop

    .line 215
    const/16 v19, 0x2a

    const/16 v20, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v1, v14

    move-object/from16 v2, p1

    move-object/from16 v8, v18

    move-object/from16 v10, v16

    move-object v12, v13

    move-object/from16 v21, v13

    .end local v13    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .local v21, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    move/from16 v13, v19

    move-object/from16 v19, v14

    .end local v14    # "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .local v19, "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    move-object/from16 v14, v20

    invoke-static/range {v1 .. v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    move-result-object v1

    return-object v1

    .line 197
    .end local v6    # "unclaimed":Ljava/util/List;
    .end local v11    # "encounters":Ljava/util/List;
    .end local v16    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundFlagSnapshot;
    .end local v17    # "encounterMapChanged":Z
    .end local v18    # "liveSprites":Ljava/util/List;
    .end local v19    # "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .end local v21    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v14    # "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    :cond_9
    move-object/from16 v19, v14

    .line 198
    .end local v14    # "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .restart local v19    # "previous":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    :goto_5
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->buildDisplayedMap(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 622
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v0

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
    .locals 23

    .line 652
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->runtime:Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveStateCoordinator;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;

    move-result-object v1

    .line 653
    .local v1, "live":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->displayedMap:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    .line 654
    .local v2, "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 655
    .local v4, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    :goto_0
    const/4 v5, 0x0

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v6

    if-eqz v6, :cond_4

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 747
    .local v7, "$i$f$count":I
    instance-of v8, v6, Ljava/util/Collection;

    if-eqz v8, :cond_1

    move-object v8, v6

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    move v8, v5

    goto :goto_2

    .line 748
    :cond_1
    const/4 v8, 0x0

    .line 749
    .local v8, "count$iv":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v12, 0x0

    .line 655
    .local v12, "$i$a$-count-UnboundTrackingView$hudTelemetry$field$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "pickup"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    .line 749
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v12    # "$i$a$-count-UnboundTrackingView$hudTelemetry$field$1":I
    if-eqz v11, :cond_2

    add-int/lit8 v8, v8, 0x1

    if-gez v8, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_1

    .line 750
    .end local v10    # "element$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 655
    .end local v6    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$count":I
    .end local v8    # "count$iv":I
    :goto_2
    goto :goto_3

    :cond_4
    move v8, v5

    :goto_3
    move v6, v8

    .line 656
    .local v6, "field":I
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getUnclaimedMapItems()Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_8

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 751
    .local v8, "$i$f$count":I
    instance-of v9, v7, Ljava/util/Collection;

    if-eqz v9, :cond_5

    move-object v9, v7

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_5

    move v9, v5

    goto :goto_5

    .line 752
    :cond_5
    const/4 v9, 0x0

    .line 753
    .local v9, "count$iv":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_6
    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    const/4 v13, 0x0

    .line 656
    .local v13, "$i$a$-count-UnboundTrackingView$hudTelemetry$hidden$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v14

    const-string v15, "hidden"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    .line 753
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapItemDefinition;
    .end local v13    # "$i$a$-count-UnboundTrackingView$hudTelemetry$hidden$1":I
    if-eqz v12, :cond_6

    add-int/lit8 v9, v9, 0x1

    if-gez v9, :cond_6

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_4

    .line 754
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_7
    nop

    .line 656
    .end local v7    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$count":I
    .end local v9    # "count$iv":I
    :goto_5
    goto :goto_6

    :cond_8
    move v9, v5

    :goto_6
    move v7, v9

    .line 657
    .local v7, "hidden":I
    nop

    .line 658
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getStatus()Ljava/lang/String;

    move-result-object v9

    .line 659
    if-eqz v4, :cond_9

    .line 699
    move-object v8, v4

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    const/4 v10, 0x0

    .line 659
    .local v10, "$i$a$-let-UnboundTrackingView$hudTelemetry$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I

    move-result v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I

    move-result v12

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v13

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Map "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, ":"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, "   X "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, "   Y "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .end local v10    # "$i$a$-let-UnboundTrackingView$hudTelemetry$1":I
    goto :goto_7

    :cond_9
    const/4 v3, 0x0

    :goto_7
    if-nez v3, :cond_a

    const-string v3, ""

    :cond_a
    move-object v10, v3

    .line 661
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 699
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 661
    .local v12, "$i$a$-takeIf-UnboundTrackingView$hudTelemetry$2":I
    const/4 v13, 0x1

    if-lez v11, :cond_b

    move v11, v13

    goto :goto_8

    :cond_b
    move v11, v5

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-UnboundTrackingView$hudTelemetry$2":I
    :goto_8
    if-eqz v11, :cond_c

    goto :goto_9

    :cond_c
    const/4 v8, 0x0

    :goto_9
    if-eqz v8, :cond_d

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .line 699
    nop

    .local v8, "it":I
    const/4 v11, 0x0

    .line 661
    .local v11, "$i$a$-let-UnboundTrackingView$hudTelemetry$3":I
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " Field"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .end local v8    # "it":I
    .end local v11    # "$i$a$-let-UnboundTrackingView$hudTelemetry$3":I
    goto :goto_a

    :cond_d
    const/4 v8, 0x0

    :goto_a
    aput-object v8, v3, v5

    .line 662
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object v11, v8

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 699
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 662
    .local v12, "$i$a$-takeIf-UnboundTrackingView$hudTelemetry$4":I
    if-lez v11, :cond_e

    move v5, v13

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-UnboundTrackingView$hudTelemetry$4":I
    :cond_e
    if-eqz v5, :cond_f

    goto :goto_b

    :cond_f
    const/4 v8, 0x0

    :goto_b
    if-eqz v8, :cond_10

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 699
    nop

    .local v5, "it":I
    const/4 v8, 0x0

    .line 662
    .local v8, "$i$a$-let-UnboundTrackingView$hudTelemetry$5":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " Hidden"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v16, v5

    .end local v5    # "it":I
    .end local v8    # "$i$a$-let-UnboundTrackingView$hudTelemetry$5":I
    goto :goto_c

    :cond_10
    const/16 v16, 0x0

    :goto_c
    aput-object v16, v3, v13

    .line 661
    nop

    .line 660
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Ljava/lang/Iterable;

    .line 663
    const-string v3, "  \u00b7  "

    move-object v12, v3

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 664
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getBadges()[Z

    move-result-object v3

    array-length v5, v3

    invoke-static {v3, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v12

    const-string v3, "copyOf(...)"

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 665
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;->getParty()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    const/4 v5, 0x6

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 755
    .local v5, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v13, 0xa

    invoke-static {v3, v13}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v8, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v3

    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 756
    .local v14, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_d
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_13

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .line 757
    .local v16, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v16

    check-cast v17, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v17, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/16 v18, 0x0

    .line 666
    .local v18, "$i$a$-map-UnboundTrackingView$hudTelemetry$6":I
    move-object/from16 v19, v1

    .end local v1    # "live":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .local v19, "live":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    .line 667
    .local v1, "id":I
    move-object/from16 v20, v2

    .end local v2    # "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .local v20, "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    .line 668
    nop

    .line 669
    move-object/from16 v21, v3

    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .local v21, "$this$map$iv":Ljava/lang/Iterable;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;

    move-result-object v3

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundSpecies;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_11

    goto :goto_e

    :cond_11
    move-object/from16 v22, v4

    goto :goto_f

    :cond_12
    :goto_e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v4

    .end local v4    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .local v22, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 670
    :goto_f
    move-object/from16 v4, v17
    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/UnboundNames;->partyName(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v0

    invoke-virtual {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 671
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v4

    .line 667
    invoke-direct {v2, v1, v3, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;Z)V

    move-object/from16 v0, v17
    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eqz v0, :party_member_ready
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->forEgg()Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    move-result-object v2
    :party_member_ready

    .line 672
    nop

    .line 757
    .end local v1    # "id":I
    .end local v17    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v18    # "$i$a$-map-UnboundTrackingView$hudTelemetry$6":I
    invoke-interface {v8, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    goto :goto_d

    .line 758
    .end local v16    # "item$iv$iv":Ljava/lang/Object;
    .end local v19    # "live":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .end local v20    # "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .end local v21    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v22    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .local v1, "live":Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonLiveSnapshot;
    .restart local v2    # "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    .restart local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v4    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    :cond_13
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    move-object v13, v8

    check-cast v13, Ljava/util/List;

    .line 755
    nop

    .line 657
    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 633
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->resetMapViewport()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 615
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 616
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 617
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->close()V

    .line 618
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundBattleDexCatalog;->close()V

    .line 619
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 620
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 29
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    const-string v0, "canvas"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->clear(Landroid/view/View;)V

    .line 291
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 292
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->cancel(Landroid/view/View;)V

    .line 293
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 294
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawBattleDex(Landroid/graphics/Canvas;)V

    .line 295
    return-void

    .line 297
    :cond_0
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->displayedMap:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;

    invoke-static {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->draw(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :map_browser_live

    return-void

    :map_browser_live
    .line 298
    .local v8, "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->embeddedHud:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_3

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v8, :cond_2

    move v4, v2

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    invoke-direct {v6, v7, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Z)V

    .line 299
    :cond_3
    if-nez v8, :cond_4

    .line 300
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 301
    const-string v0, "Waiting for game"

    const-string v1, "The live map opens when Unbound gameplay is detected."

    invoke-direct {v6, v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    return-void

    .line 304
    :cond_4
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v9

    .line 305
    .local v9, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v10

    .line 307
    .local v10, "map":Landroid/graphics/Bitmap;
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->embeddedHud:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_5

    move v0, v4

    goto :goto_2

    :cond_5
    const/high16 v0, 0x42900000    # 72.0f

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v0

    :goto_2
    move v11, v0

    .line 308
    .local v11, "contentTop":F
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->embeddedHud:Z

    const/high16 v5, 0x40000000    # 2.0f

    if-eqz v0, :cond_6

    move v0, v5

    goto :goto_3

    :cond_6
    const/high16 v0, 0x41400000    # 12.0f

    :goto_3
    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v12

    .line 309
    .local v12, "margin":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v13, v12, v5

    const/high16 v14, 0x3f800000    # 1.0f

    add-float/2addr v13, v14

    cmpg-float v0, v0, v13

    if-lez v0, :cond_11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    add-float v13, v11, v12

    add-float/2addr v13, v14

    cmpg-float v0, v0, v13

    if-lez v0, :cond_11

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_11

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-gtz v0, :cond_7

    move-object/from16 v26, v9

    goto/16 :goto_a

    .line 310
    :cond_7
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Integer;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v0, v3

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v0, v2

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v15, 0x2

    aput-object v13, v0, v15

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/16 v16, 0x3

    aput-object v13, v0, v16

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 311
    .local v13, "playerPosition":Ljava/util/List;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastCenteredPlayer:Ljava/util/List;

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 312
    iput v4, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    .line 313
    iput v4, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    .line 314
    iput-object v13, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 316
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    int-to-float v15, v15

    mul-float/2addr v15, v12

    sub-float/2addr v0, v15

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float v15, v0, v15

    .line 317
    .local v15, "horizontalScale":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v11

    sub-float/2addr v0, v12

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v0, v2

    .line 318
    .local v2, "verticalScale":F
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->embeddedHud:Z

    if-eqz v0, :cond_9

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapViewMode()Ljava/lang/String;

    move-result-object v0

    const-string v14, "fit"

    invoke-static {v0, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 319
    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_4

    .line 321
    :cond_9
    invoke-static {v15, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 318
    :goto_4
    move v14, v0

    .line 323
    .local v14, "baseScale":F
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    mul-float/2addr v0, v14

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->floatValue()F

    move-result v17

    .line 699
    .local v17, "it":F
    const/16 v18, 0x0

    .line 323
    .local v18, "$i$a$-takeIf-UnboundTrackingView$onDraw$scale$1":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v19

    if-nez v19, :cond_a

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->isNaN(F)Z

    move-result v19

    if-nez v19, :cond_a

    const/16 v19, 0x1

    goto :goto_5

    :cond_a
    move/from16 v19, v3

    :goto_5
    if-eqz v19, :cond_b

    cmpl-float v4, v17, v4

    if-lez v4, :cond_b

    const/16 v16, 0x1

    goto :goto_6

    :cond_b
    move/from16 v16, v3

    .end local v17    # "it":F
    .end local v18    # "$i$a$-takeIf-UnboundTrackingView$onDraw$scale$1":I
    :goto_6
    if-eqz v16, :cond_c

    goto :goto_7

    :cond_c
    const/4 v0, 0x0

    :goto_7
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    move/from16 v16, v0

    .line 324
    .local v16, "scale":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v17, v0, v16

    .line 325
    .local v17, "mapWidth":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float v18, v0, v16

    .line 326
    .local v18, "mapHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float v4, v12, v5

    sub-float v19, v0, v4

    .line 327
    .local v19, "viewportWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v11

    sub-float v20, v0, v12

    .line 328
    .local v20, "viewportHeight":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v0

    int-to-float v0, v0

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v0, v4

    const/high16 v21, 0x41800000    # 16.0f

    mul-float v0, v0, v21

    mul-float v22, v0, v16

    .line 329
    .local v22, "playerCenterX":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v4

    mul-float v0, v0, v21

    mul-float v21, v0, v16

    .line 330
    .local v21, "playerCenterY":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    sub-float v0, v0, v22

    iget v4, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    add-float/2addr v4, v0

    .line 331
    .local v4, "desiredLeft":F
    div-float v0, v20, v5

    add-float/2addr v0, v11

    sub-float v0, v0, v21

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    add-float/2addr v1, v0

    .line 332
    .local v1, "desiredTop":F
    cmpg-float v0, v17, v19

    if-gtz v0, :cond_d

    .line 333
    sub-float v0, v19, v17

    div-float/2addr v0, v5

    add-float/2addr v0, v12

    goto :goto_8

    .line 334
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v12

    sub-float v0, v0, v17

    invoke-static {v4, v0, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 332
    :goto_8
    nop

    .line 335
    .local v0, "left":F
    cmpg-float v24, v18, v20

    if-gtz v24, :cond_e

    .line 336
    sub-float v24, v20, v18

    div-float v24, v24, v5

    add-float v24, v11, v24

    goto :goto_9

    .line 337
    :cond_e
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v12

    sub-float v5, v5, v18

    invoke-static {v1, v5, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v24

    .line 335
    :goto_9
    move/from16 v5, v24

    .line 338
    .local v5, "top":F
    new-instance v3, Landroid/graphics/RectF;

    move/from16 v25, v1

    .end local v1    # "desiredTop":F
    .local v25, "desiredTop":F
    add-float v1, v0, v17

    move/from16 v26, v2

    .end local v2    # "verticalScale":F
    .local v26, "verticalScale":F
    add-float v2, v5, v18

    invoke-direct {v3, v0, v5, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 340
    .local v3, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 341
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v12

    invoke-virtual {v7, v12, v11, v1, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 342
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 343
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v7, v10, v2, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 344
    invoke-virtual {v7, v3}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 345
    move/from16 v23, v0

    .end local v0    # "left":F
    .local v23, "left":F
    move-object/from16 v0, p0

    move/from16 v24, v25

    .end local v25    # "desiredTop":F
    .local v24, "desiredTop":F
    move-object/from16 v1, p1

    move/from16 v25, v26

    .end local v26    # "verticalScale":F
    .local v25, "verticalScale":F
    move-object v2, v8

    move-object/from16 v26, v9

    move-object v9, v3

    .end local v3    # "destination":Landroid/graphics/RectF;
    .local v9, "destination":Landroid/graphics/RectF;
    .local v26, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    move/from16 v3, v23

    move/from16 v27, v4

    .end local v4    # "desiredLeft":F
    .local v27, "desiredLeft":F
    move v4, v5

    move/from16 v28, v5

    .end local v5    # "top":F
    .local v28, "top":F
    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawAuthoredObjects(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V

    .line 346
    move/from16 v4, v28

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawHiddenItems(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V

    .line 347
    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawLiveObjects(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V

    .line 348
    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V

    .line 349
    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawItemPulses(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;FFF)V

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/lang/Object;FFF)V

    .line 350
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 351
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->embeddedHud:Z

    if-nez v0, :cond_f

    invoke-direct {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawMapItemCount(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;)V

    .line 352
    :cond_f
    invoke-direct {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->drawEncounterPanel(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView$DisplayedMap;)V

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->draw(Landroid/view/View;Landroid/graphics/Canvas;)V

    .line 354
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 355
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->dp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 356
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x55

    const/16 v2, 0x60

    const/16 v3, 0x41

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 357
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v9, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 358
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 359
    return-void

    .line 323
    .end local v16    # "scale":F
    .end local v17    # "mapWidth":F
    .end local v18    # "mapHeight":F
    .end local v19    # "viewportWidth":F
    .end local v20    # "viewportHeight":F
    .end local v21    # "playerCenterY":F
    .end local v22    # "playerCenterX":F
    .end local v23    # "left":F
    .end local v24    # "desiredTop":F
    .end local v25    # "verticalScale":F
    .end local v26    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .end local v27    # "desiredLeft":F
    .end local v28    # "top":F
    .restart local v2    # "verticalScale":F
    .local v9, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    :cond_10
    return-void

    .line 309
    .end local v2    # "verticalScale":F
    .end local v13    # "playerPosition":Ljava/util/List;
    .end local v14    # "baseScale":F
    .end local v15    # "horizontalScale":F
    :cond_11
    move-object/from16 v26, v9

    .end local v9    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .restart local v26    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    :goto_a
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 577
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 578
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->invalidate()V

    .line 579
    return v1

    .line 581
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :map_browser_continue

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return v1

    :map_browser_continue
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :map_item_continue

    return v1

    :map_item_continue
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 582
    .local v0, "gestured":Z
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v2, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 583
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    invoke-virtual {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handlesSpecies(Landroid/view/MotionEvent;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 584
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->selectedOpponent:I

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v5

    invoke-static {v4, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;

    .line 585
    .local v2, "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->onBattleDexSpeciesSelected:Lkotlin/jvm/functions/Function1;

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;->getSpecies()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 586
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->performClick()Z

    .line 587
    return v1

    .line 589
    .end local v2    # "opponent":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BattleOpponent;
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 590
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->selectedOpponent:I

    add-int/2addr v2, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr v2, v3

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->selectedOpponent:I

    .line 591
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->invalidate()V

    .line 592
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->performClick()Z

    .line 593
    return v1

    .line 595
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 601
    :pswitch_1
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->panning:Z

    goto :goto_1

    .line 602
    :pswitch_2
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->panning:Z

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v2}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v2

    if-nez v2, :cond_5

    .line 603
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastPanX:F

    sub-float/2addr v4, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanX:F

    .line 604
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastPanY:F

    sub-float/2addr v4, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapPanY:F

    .line 605
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastPanX:F

    .line 606
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastPanY:F

    .line 607
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->invalidate()V

    goto :goto_1

    .line 609
    :pswitch_3
    iput-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->panning:Z

    goto :goto_1

    .line 597
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastPanX:F

    .line 598
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->lastPanY:F

    .line 599
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->mapZoom:F

    const v4, 0x3f8147ae    # 1.01f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    move v2, v1

    goto :goto_0

    :cond_4
    move v2, v3

    :goto_0
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->panning:Z

    .line 611
    :cond_5
    :goto_1
    if-nez v0, :cond_7

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getBattleOpponents()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    move-result-object v2

    if-nez v2, :cond_7

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_2

    :cond_6
    move v1, v3

    :cond_7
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
    .locals 0
    .param p1, "enabled"    # Z

    .line 629
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->embeddedHud:Z

    .line 630
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->resetMapViewport()V

    .line 631
    return-void
.end method

.method public setOnBattleDexSpeciesSelected(Lkotlin/jvm/functions/Function1;)V
    .locals 0
    .param p1, "listener"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 625
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundTrackingView;->onBattleDexSpeciesSelected:Lkotlin/jvm/functions/Function1;

    .line 626
    return-void
.end method
