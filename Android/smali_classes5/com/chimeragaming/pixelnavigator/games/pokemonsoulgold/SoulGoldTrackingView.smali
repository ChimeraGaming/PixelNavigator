.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;
.super Landroid/view/View;
.source "SoulGoldTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSoulGoldTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SoulGoldTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,756:1\n1#2:757\n1#2:811\n1557#3:758\n1628#3,3:759\n1863#3,2:762\n1863#3,2:764\n774#3:766\n865#3,2:767\n1863#3,2:769\n774#3:771\n865#3,2:772\n1863#3,2:774\n774#3:776\n865#3,2:777\n774#3:779\n865#3,2:780\n1557#3:782\n1628#3,3:783\n1557#3:786\n1628#3,3:787\n827#3:790\n855#3,2:791\n1557#3:793\n1628#3,3:794\n1557#3:797\n1628#3,3:798\n1611#3,9:801\n1863#3:810\n1864#3:812\n1620#3:813\n1062#3:814\n1782#3,4:815\n1782#3,4:819\n1557#3:827\n1628#3,3:828\n11165#4:823\n11500#4,3:824\n*S KotlinDebug\n*F\n+ 1 SoulGoldTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView\n*L\n618#1:811\n220#1:758\n220#1:759,3\n405#1:762,2\n437#1:764,2\n445#1:766\n445#1:767,2\n445#1:769,2\n467#1:771\n467#1:772,2\n480#1:774,2\n496#1:776\n496#1:777,2\n497#1:779\n497#1:780,2\n505#1:782\n505#1:783,3\n515#1:786\n515#1:787,3\n535#1:790\n535#1:791,2\n549#1:793\n549#1:794,3\n603#1:797\n603#1:798,3\n618#1:801,9\n618#1:810\n618#1:812\n618#1:813\n621#1:814\n704#1:815,4\n705#1:819,4\n717#1:827\n717#1:828,3\n714#1:823\n714#1:824,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00be\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0018\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u0000 \u009f\u00012\u00020\u00012\u00020\u0002:\u0004\u009e\u0001\u009f\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010f\u001a\u00020gH\u0002J\"\u0010h\u001a\u00020B2\u0008\u0010i\u001a\u0004\u0018\u0001092\u0006\u0010j\u001a\u00020I2\u0006\u0010k\u001a\u00020BH\u0002J\u0010\u0010l\u001a\u00020g2\u0006\u0010m\u001a\u00020nH\u0014J\u001a\u0010o\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0008\u0010j\u001a\u0004\u0018\u00010IH\u0002J0\u0010p\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0006\u0010j\u001a\u00020I2\u0006\u0010q\u001a\u00020<2\u0006\u0010r\u001a\u00020<2\u0006\u0010s\u001a\u00020<H\u0002J(\u0010t\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0006\u0010u\u001a\u00020<2\u0006\u0010v\u001a\u00020<2\u0006\u0010s\u001a\u00020<H\u0002J6\u0010w\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u000c\u0010x\u001a\u0008\u0012\u0004\u0012\u00020R0D2\u0006\u0010u\u001a\u00020<2\u0006\u0010v\u001a\u00020<2\u0006\u0010s\u001a\u00020<H\u0002J(\u0010y\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0006\u0010u\u001a\u00020<2\u0006\u0010v\u001a\u00020<2\u0006\u0010s\u001a\u00020<H\u0002J(\u0010z\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0006\u0010u\u001a\u00020<2\u0006\u0010v\u001a\u00020<2\u0006\u0010s\u001a\u00020<H\u0002J\u0010\u0010{\u001a\u00020g2\u0006\u0010m\u001a\u00020nH\u0002J\u000e\u0010|\u001a\u0008\u0012\u0004\u0012\u00020M0DH\u0002J\u0010\u0010}\u001a\u00020g2\u0006\u0010m\u001a\u00020nH\u0002JB\u0010~\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0006\u0010\u007f\u001a\u00020,2\u0007\u0010\u0080\u0001\u001a\u00020E2\u0007\u0010\u0081\u0001\u001a\u00020E2\u0006\u0010u\u001a\u00020<2\u0006\u0010v\u001a\u00020<2\u0006\u0010s\u001a\u00020<H\u0002J#\u0010\u0082\u0001\u001a\u00020g2\u0006\u0010m\u001a\u00020n2\u0007\u0010\u0083\u0001\u001a\u0002092\u0007\u0010\u0084\u0001\u001a\u000209H\u0002J\u0011\u0010\u0085\u0001\u001a\u00020g2\u0006\u0010m\u001a\u00020nH\u0002J.\u0010\u0086\u0001\u001a\u0015\u0012\u0011\u0012\u000f\u0012\u0004\u0012\u00020E\u0012\u0004\u0012\u00020<0\u0087\u00010D2\u0007\u0010\u0088\u0001\u001a\u00020E2\u0007\u0010\u0089\u0001\u001a\u00020EH\u0002J\u001b\u0010\u008a\u0001\u001a\u00020<2\u0007\u0010\u008b\u0001\u001a\u00020E2\u0007\u0010\u008c\u0001\u001a\u00020EH\u0002J\u0012\u0010\u008d\u0001\u001a\u0002092\u0007\u0010\u008e\u0001\u001a\u00020EH\u0002J\u0013\u0010\u008f\u0001\u001a\u00020B2\u0008\u0010\u0090\u0001\u001a\u00030\u0091\u0001H\u0016J\t\u0010\u0092\u0001\u001a\u00020BH\u0016J\u0007\u0010\u0093\u0001\u001a\u00020BJ\u0012\u0010\u0094\u0001\u001a\u00020g2\u0007\u0010\u0095\u0001\u001a\u00020BH\u0016J\t\u0010\u0096\u0001\u001a\u00020gH\u0016J\t\u0010\u0097\u0001\u001a\u000209H\u0002J\n\u0010\u0098\u0001\u001a\u00030\u0099\u0001H\u0016J\t\u0010\u009a\u0001\u001a\u00020gH\u0014J\u0012\u0010\u009b\u0001\u001a\u00020<2\u0007\u0010\u009c\u0001\u001a\u00020<H\u0002J\u0012\u0010\u009d\u0001\u001a\u00020<2\u0007\u0010\u009c\u0001\u001a\u00020<H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010)\u001a\u0004\u0018\u00010*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010+\u001a\n -*\u0004\u0018\u00010,0,X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010.R\u0018\u0010/\u001a\n -*\u0004\u0018\u00010000X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00101R\u000e\u00102\u001a\u000203X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00104\u001a\u000205X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000109X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010:\u001a\u0004\u0018\u000109X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010A\u001a\u00020BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010C\u001a\n\u0012\u0004\u0012\u00020E\u0018\u00010DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010F\u001a\u00020BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010G\u001a\u00020EX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010H\u001a\u0004\u0018\u00010IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010J\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010K\u001a\u0004\u0018\u00010,X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010L\u001a\u0008\u0012\u0004\u0012\u00020M0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010N\u001a\u0008\u0012\u0004\u0012\u00020M0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010O\u001a\u0008\u0012\u0004\u0012\u00020P0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010Q\u001a\u0008\u0012\u0004\u0012\u00020R0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010S\u001a\u0008\u0012\u0004\u0012\u00020E0TX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010U\u001a\u00020BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010V\u001a\u000e\u0012\u0004\u0012\u00020E\u0012\u0004\u0012\u00020E0WX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010X\u001a\u0004\u0018\u00010YX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010Z\u001a\u0008\u0012\u0004\u0012\u00020[0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\\\u001a\u0004\u0018\u00010]X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010^\u001a\u0008\u0012\u0004\u0012\u00020_0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010`\u001a\u0008\u0012\u0004\u0012\u00020a0DX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010b\u001a\u000209X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010c\u001a\u00020BX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010d\u001a\u00020eX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00a0\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;",
        "Landroid/view/View;",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "stateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;",
        "mapCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;",
        "playerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "liveObjectReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;",
        "dynamicGraphicsReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;",
        "mapObjectCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;",
        "flagReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;",
        "encounterCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;",
        "battleDexCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;",
        "partyReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "battleDexReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;",
        "encounterSurfaceReader",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;",
        "possibleCatchesPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
        "shinyStarterEnforcer",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;",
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
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;",
        "mapBitmap",
        "playerBitmap",
        "mapItems",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
        "unclaimedMapItems",
        "mapObjects",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;",
        "liveMapSprites",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
        "activeMapObjectIds",
        "",
        "activeMapObjectSnapshotReady",
        "dynamicGraphicsIds",
        "",
        "flagSnapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;",
        "encounterSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "battleOpponents",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;",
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
        "effectiveUnclaimedMapItems",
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
.field public static final ACTIVE_VIEW_RADIUS_X:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ACTIVE_VIEW_RADIUS_Y:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$Companion;

.field private static final SOULGOLD_BADGE_FLAGS:[Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private volatile activeMapObjectIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private volatile activeMapObjectSnapshotReady:Z

.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

.field private final battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;

.field private volatile battleOpponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;",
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

.field private final dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;

.field private embeddedHud:Z

.field private final encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;

.field private volatile encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

.field private volatile encounters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;",
            ">;"
        }
    .end annotation
.end field

.field private final flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

.field private volatile flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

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
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;

.field private loadedDataKey:Ljava/lang/String;

.field private loadedMapPath:Ljava/lang/String;

.field private volatile location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private final mapCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;

.field private volatile mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

.field private volatile mapObjects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;",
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

.field private final shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;

.field private final stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;

.field private volatile status:Ljava/lang/String;

.field private volatile unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$3aL3sUD5d6DCokNOcS_uQHUvjuw(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$4eQZIMMCZ2zgwU_-PhKw2ewbL6Q(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$Ks2AXC3yjfilYHcrVp01Wd3wegY(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Q7EqrqdbehTkI6d1T8zQYNR38wk(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$RveP6aJuCXGnHUTQqgAwQga_gKs(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->poll$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$U1EAyyJHUiwhp8JFofDZ4lfTZ9g(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawAuthoredObjects$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$it9T--DUhoH9DdYGTCEndUyjmg0(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->poll$lambda$4(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$kClX2plvLaSVh43oRrEpAtoUQrA(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->poll$lambda$5(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$Companion;

    .line 748
    nop

    .line 749
    const/16 v0, 0x10

    new-array v0, v0, [Lkotlin/Pair;

    const/16 v1, 0x993

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x994

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x995

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/16 v1, 0x996

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 750
    const/16 v1, 0x997

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 749
    nop

    .line 750
    const/16 v1, 0x998

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 749
    nop

    .line 750
    const/16 v1, 0x999

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 749
    nop

    .line 750
    const/16 v1, 0x99a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x4f7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 749
    nop

    .line 751
    const/16 v1, 0xa11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x26d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 749
    nop

    .line 751
    const/16 v1, 0xa12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x26e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 749
    nop

    .line 751
    const/16 v1, 0xa13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x26f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    .line 749
    nop

    .line 751
    const/16 v1, 0xa14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x270

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xb

    aput-object v1, v0, v2

    .line 749
    nop

    .line 752
    const/16 v1, 0xa15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x271

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 749
    nop

    .line 752
    const/16 v1, 0xa16

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x272

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v0, v2

    .line 749
    nop

    .line 752
    const/16 v1, 0xa17

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x273

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xe

    aput-object v1, v0, v2

    .line 749
    nop

    .line 752
    const/16 v1, 0xa18

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x274

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v2, 0xf

    aput-object v1, v0, v2

    .line 749
    nop

    .line 748
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->SOULGOLD_BADGE_FLAGS:[Lkotlin/Pair;

    return-void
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

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 43
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;

    .line 44
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;

    .line 45
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v7, 0x2

    invoke-direct {v0, v6, v3, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    .line 46
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;

    .line 47
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;

    .line 48
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;

    .line 49
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    .line 50
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

    .line 51
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;

    .line 52
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    .line 53
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 54
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 55
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->EXPANSION_COMPRESSED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 53
    const/16 v15, 0x20

    const/16 v16, 0x0

    const-wide/32 v8, 0x2038dd5

    const-wide/32 v10, 0x203901c

    const/16 v12, 0x60

    const/4 v14, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 57
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;

    .line 58
    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 59
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    sget-object v12, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->EMERALD:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 58
    const/16 v16, 0xe0

    const/16 v17, 0x0

    const-wide/32 v8, 0x2003828

    const/16 v10, 0x400

    const/16 v11, 0x7ff

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object v6, v0

    invoke-direct/range {v6 .. v17}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 61
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-direct {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;-><init>(FF)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V

    .line 62
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->Companion:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;->shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 63
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;

    .line 64
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    const-string v3, "pokemon_soulgold"

    invoke-virtual {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 66
    nop

    .line 65
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "games/pokemon_soulgold/items/hidden_item.png"

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/io/Closeable;

    .line 66
    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/InputStream;

    .line 757
    .local v0, "p0":Ljava/io/InputStream;
    const/4 v6, 0x0

    .local v6, "$i$f$hiddenItemIcon$stub_for_inlining":I
    const/4 v7, 0x0

    .line 66
    .local v7, "$i$a$-use-SoulGoldTrackingView$hiddenItemIcon$1":I
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "p0":Ljava/io/InputStream;
    .end local v6    # "$i$f$hiddenItemIcon$stub_for_inlining":I
    .end local v7    # "$i$a$-use-SoulGoldTrackingView$hiddenItemIcon$1":I
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 67
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->renderLock:Ljava/lang/Object;

    .line 69
    new-instance v0, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    .line 73
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    .line 86
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItems:Ljava/util/List;

    .line 87
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 88
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjects:Ljava/util/List;

    .line 89
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveMapSprites:Ljava/util/List;

    .line 90
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectIds:Ljava/util/Set;

    .line 92
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    .line 94
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounters:Ljava/util/List;

    .line 96
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 97
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->party:Ljava/util/List;

    .line 98
    const-string v0, "Waiting for Pok\u00e9mon SoulGold v1.4"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 101
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$scaleDetector$1;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;)V

    check-cast v3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v0, v2, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 114
    nop

    .line 115
    const/16 v0, 0xe

    const/16 v3, 0x16

    invoke-static {v5, v0, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->setBackgroundColor(I)V

    .line 116
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;)V

    const-wide/16 v7, 0x14

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 117
    nop

    .line 35
    return-void

    .line 66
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

.method public static final synthetic access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;

    .line 35
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    return-object v0
.end method

.method public static final synthetic access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    return v0
.end method

.method public static final synthetic access$getSOULGOLD_BADGE_FLAGS$cp()[Lkotlin/Pair;
    .locals 1

    .line 35
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->SOULGOLD_BADGE_FLAGS:[Lkotlin/Pair;

    return-object v0
.end method

.method public static final synthetic access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;
    .param p1, "<set-?>"    # F

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    return-void
.end method

.method public static final synthetic access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;
    .param p1, "<set-?>"    # F

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    return-void
.end method

.method public static final synthetic access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;
    .param p1, "<set-?>"    # F

    .line 35
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    return-void
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 737
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawAuthoredObjects(Landroid/graphics/Canvas;FFF)V
    .locals 23
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 396
    move-object/from16 v8, p0

    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    .line 397
    .local v9, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda1;-><init>()V

    .line 398
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda2;-><init>()V

    .line 399
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 400
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    .line 397
    move-object v10, v0

    .line 401
    .local v10, "unclaimedPickupIds":Ljava/util/Set;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v11

    .line 402
    .local v11, "pickupIds":Ljava/util/Set;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "show_pickup_items"

    const/4 v12, 0x1

    invoke-virtual {v0, v1, v2, v12}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v13

    .line 403
    .local v13, "showPickups":Z
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveMapSprites:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$drawAuthoredObjects$liveIds$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$drawAuthoredObjects$liveIds$1;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v14

    .line 404
    .local v14, "liveIds":Ljava/util/Set;
    iget-object v15, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 405
    .local v15, "player":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjects:Ljava/util/List;

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/Iterable;

    .local v16, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 762
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;

    .local v20, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;
    const/16 v21, 0x0

    .line 406
    .local v21, "$i$a$-forEach-SoulGoldTrackingView$drawAuthoredObjects$1":I
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getFlag()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    if-eqz v9, :cond_0

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getFlag()I

    move-result v1

    invoke-virtual {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->isSet(I)Z

    move-result v1

    if-ne v1, v12, :cond_0

    move v0, v12

    :cond_0
    if-nez v0, :cond_8

    .line 407
    :cond_1
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    if-eqz v13, :cond_2

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v10, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    goto/16 :goto_2

    .line 408
    :cond_3
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x6

    const/16 v2, 0x8

    if-eqz v0, :cond_4

    .line 409
    if-eqz v15, :cond_4

    .line 410
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getX()I

    move-result v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v2, :cond_4

    .line 411
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getY()I

    move-result v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_4

    .line 412
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectIds:Ljava/util/Set;

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getLocalId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 413
    goto/16 :goto_2

    .line 414
    :cond_4
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 419
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getMovementType()Ljava/lang/String;

    move-result-object v0

    const-string v3, "MOVEMENT_TYPE_NONE"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 420
    if-eqz v15, :cond_5

    .line 421
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getX()I

    move-result v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v2, :cond_5

    .line 422
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getY()I

    move-result v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_5

    .line 423
    goto :goto_2

    .line 424
    :cond_5
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_6
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getGraphicsId()I

    move-result v0

    :goto_1
    move v7, v0

    .line 425
    .local v7, "graphicsId":I
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    invoke-virtual {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-nez v2, :cond_7

    goto :goto_2

    .line 426
    .local v2, "sprite":Landroid/graphics/Bitmap;
    :cond_7
    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getX()I

    move-result v3

    invoke-virtual/range {v20 .. v20}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getY()I

    move-result v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v22, v7

    .end local v7    # "graphicsId":I
    .local v22, "graphicsId":I
    move/from16 v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 427
    nop

    .line 762
    .end local v2    # "sprite":Landroid/graphics/Bitmap;
    .end local v20    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;
    .end local v21    # "$i$a$-forEach-SoulGoldTrackingView$drawAuthoredObjects$1":I
    .end local v22    # "graphicsId":I
    :cond_8
    :goto_2
    nop

    .end local v19    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 763
    :cond_9
    nop

    .line 428
    .end local v16    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    return-void
.end method

.method private static final drawAuthoredObjects$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 398
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 399
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$16(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 401
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final drawAuthoredObjects$lambda$17(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;)I
    .locals 1
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 401
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getLocalId()I

    move-result v0

    return v0
.end method

.method private final drawBattleDex(Landroid/graphics/Canvas;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 601
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 602
    .local v1, "opponents":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 603
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 797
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

    .line 798
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 799
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;

    .local v9, "opponent":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;
    const/4 v10, 0x0

    .line 604
    .local v10, "$i$a$-map-SoulGoldTrackingView$drawBattleDex$entries$1":I
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    .line 605
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getSpecies()I

    move-result v12

    .line 606
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getSpecies()I

    move-result v13

    invoke-virtual {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;->getName()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_2

    :cond_1
    const-string v11, "Unknown"

    :cond_2
    move-object v13, v11

    .line 607
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getType1()I

    move-result v14

    .line 608
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getType2()I

    move-result v16

    .line 609
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getLevel()I

    move-result v17

    .line 610
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getCaught()Z

    move-result v18

    .line 611
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    move-object/from16 v19, v1

    .end local v1    # "opponents":Ljava/util/List;
    .local v19, "opponents":Ljava/util/List;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;->getSpecies()I

    move-result v1

    invoke-virtual {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 604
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

    .line 612
    nop

    .line 799
    .end local v9    # "opponent":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleOpponent;
    .end local v10    # "$i$a$-map-SoulGoldTrackingView$drawBattleDex$entries$1":I
    invoke-interface {v4, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    goto :goto_0

    .line 800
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

    .line 797
    nop

    .line 603
    .end local v3    # "$i$f$map":I
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 614
    .local v1, "entries":Ljava/util/List;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    move-object/from16 v5, p1

    invoke-virtual {v2, v5, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/util/List;I)V

    .line 615
    return-void
.end method

.method private final drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "detail"    # Ljava/lang/String;

    .line 588
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 589
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 590
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 591
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 592
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 593
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 594
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->sp(F)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 595
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xa0

    const/16 v4, 0xaa

    const/16 v5, 0x9b

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 596
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 597
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 598
    return-void
.end method

.method private final drawEncounterPanel(Landroid/graphics/Canvas;)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 544
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_wild_encounters"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 545
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 546
    return-void

    .line 548
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 549
    .local v1, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounters:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 793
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

    .line 794
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 795
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    .local v9, "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
    const/4 v10, 0x0

    .line 550
    .local v10, "$i$a$-map-SoulGoldTrackingView$drawEncounterPanel$rows$1":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 551
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;

    move-result-object v12

    if-eqz v12, :cond_1

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;->getName()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2

    :cond_1
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getSpecies()I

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

    .line 552
    :cond_2
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getMinLevel()I

    move-result v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getMaxLevel()I

    move-result v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getChance()I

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

    .line 553
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getSpecies()I

    move-result v13

    invoke-virtual {v3, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 554
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getCaught()Z

    move-result v13

    .line 550
    invoke-direct {v11, v12, v2, v3, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getSpecies()I

    move-result v13

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pokemon(Ljava/lang/Object;I)V

    .line 555
    nop

    .line 795
    .end local v9    # "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
    .end local v10    # "$i$a$-map-SoulGoldTrackingView$drawEncounterPanel$rows$1":I
    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v16

    move/from16 v3, v17

    goto/16 :goto_0

    .line 796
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

    .line 793
    nop

    .line 549
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    nop

    .line 557
    .local v2, "rows":Ljava/util/List;
    if-eqz v1, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v6, p1

    goto :goto_1

    .line 561
    :cond_4
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getLabel()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-virtual {v3, v6, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V

    .line 562
    return-void

    .line 557
    :cond_5
    move-object/from16 v6, p1

    .line 558
    :goto_1
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 559
    return-void
.end method

.method private final drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 361
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 362
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 363
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 364
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pok\u00e9mon SoulGold"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 365
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 366
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 367
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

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

    .line 368
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 369
    if-eqz p2, :cond_2

    .line 370
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 371
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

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

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 372
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    const v2, 0x3f8147ae    # 1.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 373
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 374
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 375
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 378
    :cond_2
    return-void
.end method

.method private final drawHiddenItems(Landroid/graphics/Canvas;FFF)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 443
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 444
    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p4

    .line 445
    .local v1, "tileSize":F
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 766
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 767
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v11, 0x0

    .line 445
    .local v11, "$i$a$-filter-SoulGoldTrackingView$drawHiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 767
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v11    # "$i$a$-filter-SoulGoldTrackingView$drawHiddenItems$1":I
    if-eqz v10, :cond_1

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 768
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 766
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 445
    move-object v2, v5

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 769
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

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v8, 0x0

    .line 446
    .local v8, "$i$a$-forEach-SoulGoldTrackingView$drawHiddenItems$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getX()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v9, p2, v9

    .line 447
    .local v9, "centerX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v1

    add-float v10, p3, v11

    .line 448
    .local v10, "centerY":F
    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float/2addr v11, v1

    .line 449
    .local v11, "markerSize":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 450
    nop

    .line 451
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 452
    nop

    .line 453
    new-instance v13, Landroid/graphics/RectF;

    .line 454
    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v9, v15

    .line 455
    div-float v16, v11, v14

    sub-float v4, v10, v16

    .line 456
    div-float v16, v11, v14

    move/from16 v17, v1

    .end local v1    # "tileSize":F
    .local v17, "tileSize":F
    add-float v1, v9, v16

    .line 457
    div-float v14, v11, v14

    add-float/2addr v14, v10

    .line 453
    invoke-direct {v13, v15, v4, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 459
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    .line 450
    const/4 v4, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v12, v4, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 461
    nop

    .line 769
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v8    # "$i$a$-forEach-SoulGoldTrackingView$drawHiddenItems$2":I
    .end local v9    # "centerX":F
    .end local v10    # "centerY":F
    .end local v11    # "markerSize":F
    move/from16 v1, v17

    const/4 v4, 0x1

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 770
    .end local v17    # "tileSize":F
    .restart local v1    # "tileSize":F
    :cond_3
    nop

    .line 462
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

    .line 465
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "show_pickup_items"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 466
    .local v1, "showPickups":Z
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    invoke-virtual {v2, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 467
    .local v2, "showHidden":Z
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->effectiveUnclaimedMapItems()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 771
    .local v4, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 772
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

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v12, 0x0

    .line 468
    .local v12, "$i$a$-filter-SoulGoldTrackingView$drawItemPulses$items$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "pickup"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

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

    .line 772
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v12    # "$i$a$-filter-SoulGoldTrackingView$drawItemPulses$items$1":I
    :goto_1
    if-eqz v13, :cond_0

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 773
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v5, v6

    check-cast v5, Ljava/util/List;

    .line 771
    nop

    .line 467
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 470
    .local v3, "items":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    return-void

    .line 471
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x4b0

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x44960000    # 1200.0f

    div-float/2addr v4, v5

    .line 472
    .local v4, "phase":F
    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, p4

    .line 473
    .local v5, "tileSize":F
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 474
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v8, v8, p4

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 478
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v4

    const/high16 v8, 0x431e0000    # 158.0f

    mul-float/2addr v7, v8

    const/high16 v8, 0x42900000    # 72.0f

    add-float/2addr v7, v8

    float-to-int v7, v7

    const/16 v8, 0xc1

    const/16 v9, 0x1c

    const/16 v10, 0xff

    invoke-static {v7, v10, v8, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 479
    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v4

    const v7, 0x3f147ae1    # 0.58f

    add-float/2addr v6, v7

    mul-float/2addr v6, v5

    .line 480
    .local v6, "radius":F
    move-object v7, v3

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 774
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

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v12, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v13, 0x0

    .line 481
    .local v13, "$i$a$-forEach-SoulGoldTrackingView$drawItemPulses$1":I
    nop

    .line 482
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getX()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    mul-float/2addr v14, v5

    add-float v14, p2, v14

    .line 483
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getY()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v15

    mul-float/2addr v10, v5

    add-float v10, p3, v10

    .line 484
    nop

    .line 485
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    .line 481
    move/from16 v16, v1

    move-object/from16 v1, p1

    .end local v1    # "showPickups":Z
    .local v16, "showPickups":Z
    invoke-virtual {v1, v14, v10, v6, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 487
    nop

    .line 774
    .end local v12    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v13    # "$i$a$-forEach-SoulGoldTrackingView$drawItemPulses$1":I
    move/from16 v1, v16

    const/16 v10, 0xff

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 775
    .end local v16    # "showPickups":Z
    .restart local v1    # "showPickups":Z
    :cond_6
    nop

    .line 488
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 489
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 490
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 491
    const-wide/16 v7, 0x21

    invoke-virtual {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidateDelayed(J)V

    .line 492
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
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 437
    move-object/from16 v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 764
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

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;

    .local v4, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;
    const/4 v5, 0x0

    .line 438
    .local v5, "$i$a$-forEach-SoulGoldTrackingView$drawLiveObjects$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;->getMapX()I

    move-result v9

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;->getMapY()I

    move-result v10

    move-object v6, p0

    move-object v7, p1

    move/from16 v11, p3

    move/from16 v12, p4

    move/from16 v13, p5

    invoke-direct/range {v6 .. v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawMapSprite(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;IIFFF)V

    .line 439
    nop

    .line 764
    .end local v4    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveMapSprite;
    .end local v5    # "$i$a$-forEach-SoulGoldTrackingView$drawLiveObjects$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 765
    :cond_0
    nop

    .line 440
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    return-void
.end method

.method private final drawMapItemCount(Landroid/graphics/Canvas;)V
    .locals 31
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 495
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->effectiveUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    .line 496
    .local v2, "effectiveItems":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 776
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 777
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v11, 0x0

    .line 496
    .local v11, "$i$a$-filter-SoulGoldTrackingView$drawMapItemCount$fieldItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "pickup"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 777
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v11    # "$i$a$-filter-SoulGoldTrackingView$drawMapItemCount$fieldItems$1":I
    if-eqz v10, :cond_0

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 778
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 776
    nop

    .line 496
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 497
    .local v3, "fieldItems":Ljava/util/List;
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 779
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 780
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v12, 0x0

    .line 497
    .local v12, "$i$a$-filter-SoulGoldTrackingView$drawMapItemCount$hiddenItems$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "hidden"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    .line 780
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v12    # "$i$a$-filter-SoulGoldTrackingView$drawMapItemCount$hiddenItems$1":I
    if-eqz v11, :cond_2

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 781
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    check-cast v6, Ljava/util/List;

    .line 779
    nop

    .line 497
    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    move-object v4, v6

    .line 498
    .local v4, "hiddenItems":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    return-void

    .line 499
    :cond_4
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 500
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->sp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 501
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 502
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, -0x1000000

    const/4 v9, 0x0

    invoke-virtual {v5, v6, v9, v7, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 503
    const/high16 v5, 0x42b00000    # 88.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v5

    .line 504
    .local v5, "y":F
    move-object v6, v3

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    const-string v8, " Unclaimed  \u00b7  "

    const-string v9, "Item"

    const-string v10, "Items"

    const-string v12, ", "

    const/4 v13, 0x3

    const/16 v14, 0xa

    if-nez v6, :cond_7

    .line 505
    move-object v6, v3

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 782
    .local v15, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v7, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v6

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 783
    .local v16, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .line 784
    .local v18, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v19, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/16 v20, 0x0

    .line 505
    .local v20, "$i$a$-map-SoulGoldTrackingView$drawMapItemCount$names$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v14

    .line 784
    .end local v19    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v20    # "$i$a$-map-SoulGoldTrackingView$drawMapItemCount$names$1":I
    invoke-interface {v7, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v14, 0xa

    goto :goto_2

    .line 785
    .end local v18    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    check-cast v7, Ljava/util/List;

    .line 782
    nop

    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$map":I
    check-cast v7, Ljava/lang/Iterable;

    .line 505
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6, v13}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v6

    move-object/from16 v22, v6

    check-cast v22, Ljava/lang/Iterable;

    move-object/from16 v23, v12

    check-cast v23, Ljava/lang/CharSequence;

    const/16 v29, 0x3e

    const/16 v30, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-static/range {v22 .. v30}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 506
    .local v6, "names":Ljava/lang/String;
    nop

    .line 507
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    const/4 v14, 0x1

    if-ne v11, v14, :cond_6

    move-object v11, v9

    goto :goto_3

    :cond_6
    move-object v11, v10

    :goto_3
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v14, " Field "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 508
    const/high16 v11, 0x41900000    # 18.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v14

    .line 509
    nop

    .line 510
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    .line 506
    invoke-virtual {v1, v7, v14, v5, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 512
    const/high16 v7, 0x41a80000    # 21.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v7

    add-float/2addr v5, v7

    .line 514
    .end local v6    # "names":Ljava/lang/String;
    :cond_7
    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_a

    .line 515
    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 786
    .local v7, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v14, 0xa

    invoke-static {v6, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v14

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v6

    .local v14, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 787
    .local v15, "$i$f$mapTo":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_8

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 788
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v18, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/16 v19, 0x0

    .line 515
    .local v19, "$i$a$-map-SoulGoldTrackingView$drawMapItemCount$names$2":I
    invoke-virtual/range {v18 .. v18}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v13

    .line 788
    .end local v18    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v19    # "$i$a$-map-SoulGoldTrackingView$drawMapItemCount$names$2":I
    invoke-interface {v11, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v13, 0x3

    goto :goto_4

    .line 789
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$mapTo":I
    check-cast v11, Ljava/util/List;

    .line 786
    nop

    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map":I
    check-cast v11, Ljava/lang/Iterable;

    .line 515
    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    const/4 v7, 0x3

    invoke-static {v6, v7}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v6

    move-object/from16 v16, v6

    check-cast v16, Ljava/lang/Iterable;

    move-object/from16 v17, v12

    check-cast v17, Ljava/lang/CharSequence;

    const/16 v23, 0x3e

    const/16 v24, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v16 .. v24}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 516
    .local v6, "names":Ljava/lang/String;
    nop

    .line 517
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_9

    goto :goto_5

    :cond_9
    move-object v9, v10

    :goto_5
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " Hidden "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 518
    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v8

    .line 519
    nop

    .line 520
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    .line 516
    invoke-virtual {v1, v7, v8, v5, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 523
    .end local v6    # "names":Ljava/lang/String;
    :cond_a
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 524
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

    .line 573
    move-object v0, p0

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p7

    .line 574
    .local v1, "tileSize":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p7

    .line 575
    .local v2, "width":F
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p7

    .line 576
    .local v3, "height":F
    move/from16 v4, p3

    int-to-float v5, v4

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    mul-float/2addr v5, v1

    add-float v5, p5, v5

    .line 577
    .local v5, "centerX":F
    move/from16 v6, p4

    int-to-float v7, v6

    const/high16 v8, 0x3f800000    # 1.0f

    add-float/2addr v7, v8

    mul-float/2addr v7, v1

    add-float v7, p6, v7

    .line 578
    .local v7, "feetY":F
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 579
    nop

    .line 580
    nop

    .line 581
    nop

    .line 582
    new-instance v8, Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float v10, v2, v9

    sub-float v10, v5, v10

    sub-float v11, v7, v3

    div-float v9, v2, v9

    add-float/2addr v9, v5

    invoke-direct {v8, v10, v11, v9, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 583
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    .line 579
    const/4 v10, 0x0

    move-object v11, p1

    move-object v12, p2

    invoke-virtual {p1, p2, v10, v8, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 585
    return-void
.end method

.method private final drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;FFF)V
    .locals 9
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "scale"    # F

    .line 381
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 382
    .local v0, "player":Landroid/graphics/Bitmap;
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    mul-float/2addr v1, p5

    add-float/2addr v1, p3

    .line 383
    .local v1, "centerX":F
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float/2addr v3, v2

    mul-float/2addr v3, p5

    add-float/2addr v3, p4

    .line 384
    .local v3, "feetY":F
    if-nez v0, :cond_0

    .line 385
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xa6

    const/16 v5, 0xff

    const/16 v6, 0x58

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 386
    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, p5

    sub-float v2, v3, v2

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, p5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 387
    return-void

    .line 389
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p5

    .line 390
    .local v2, "width":F
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p5

    .line 391
    .local v4, "height":F
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 392
    new-instance v5, Landroid/graphics/RectF;

    const/high16 v6, 0x40000000    # 2.0f

    div-float v7, v2, v6

    sub-float v7, v1, v7

    sub-float v8, v3, v4

    div-float v6, v2, v6

    add-float/2addr v6, v1

    invoke-direct {v5, v7, v8, v6, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {p1, v0, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 393
    return-void
.end method

.method private final effectiveUnclaimedMapItems()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;",
            ">;"
        }
    .end annotation

    .line 533
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    return-object v0

    .line 534
    .local v0, "player":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    :cond_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectSnapshotReady:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    return-object v1

    .line 535
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 790
    .local v2, "$i$f$filterNot":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 791
    .local v5, "$i$f$filterNotTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v8, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v9, 0x0

    .line 536
    .local v9, "$i$a$-filterNot-SoulGoldTrackingView$effectiveUnclaimedMapItems$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v10

    const-string v11, "pickup"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 537
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getX()I

    move-result v10

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v11

    sub-int/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    const/16 v11, 0x8

    if-gt v10, v11, :cond_3

    .line 538
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getY()I

    move-result v10

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v11

    sub-int/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    const/4 v11, 0x6

    if-gt v10, v11, :cond_3

    .line 539
    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectIds:Ljava/util/Set;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getLocalId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    const/4 v10, 0x1

    goto :goto_1

    :cond_3
    const/4 v10, 0x0

    .line 791
    .end local v8    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v9    # "$i$a$-filterNot-SoulGoldTrackingView$effectiveUnclaimedMapItems$1":I
    :goto_1
    if-nez v10, :cond_2

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 792
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterNotTo":I
    check-cast v3, Ljava/util/List;

    .line 790
    nop

    .line 535
    .end local v1    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filterNot":I
    return-object v3
.end method

.method private final effectiveness(II)F
    .locals 23
    .param p1, "attack"    # I
    .param p2, "defense"    # I

    .line 624
    const/4 v0, 0x6

    .line 627
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 624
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

    .line 627
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 624
    aput-object v21, v2, v22

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 625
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

    .line 627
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

    .line 628
    invoke-static {v11, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v16, 0x9

    aput-object v14, v7, v16

    .line 627
    nop

    .line 628
    invoke-static {v11, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v16, 0xa

    aput-object v14, v7, v16

    .line 627
    nop

    .line 628
    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v18, 0xb

    aput-object v14, v7, v18

    .line 627
    nop

    .line 628
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v11, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v4

    .line 627
    nop

    .line 628
    invoke-static {v11, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v17

    .line 627
    nop

    .line 628
    invoke-static {v9, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v19

    .line 627
    nop

    .line 628
    invoke-static {v9, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v3

    .line 627
    nop

    .line 628
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v17, 0x10

    aput-object v14, v7, v17

    .line 627
    nop

    .line 628
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v7, v20

    .line 627
    nop

    .line 629
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v1, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x12

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x13

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static {v1, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x14

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x15

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static {v6, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x16

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static {v12, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x17

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v19, 0x18

    aput-object v14, v7, v19

    .line 627
    nop

    .line 629
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v14, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v14, 0x19

    aput-object v1, v7, v14

    .line 627
    nop

    .line 629
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1a

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1b

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1c

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1d

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1e

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x1f

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v12, 0x20

    aput-object v1, v7, v12

    .line 627
    nop

    .line 630
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v9, 0x21

    aput-object v1, v7, v9

    .line 627
    nop

    .line 630
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v1, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v9, 0x22

    aput-object v1, v7, v9

    .line 627
    nop

    .line 631
    invoke-static {v5, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v9, 0x23

    aput-object v1, v7, v9

    .line 627
    nop

    .line 631
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x24

    aput-object v1, v7, v5

    .line 627
    nop

    .line 631
    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x25

    aput-object v1, v7, v5

    .line 627
    nop

    .line 631
    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x26

    aput-object v1, v7, v5

    .line 627
    nop

    .line 631
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x27

    aput-object v1, v7, v5

    .line 627
    nop

    .line 631
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v5, 0x28

    aput-object v1, v7, v5

    .line 627
    nop

    .line 631
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x29

    aput-object v1, v7, v4

    .line 627
    nop

    .line 631
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2a

    aput-object v1, v7, v3

    .line 627
    nop

    .line 632
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2b

    aput-object v1, v7, v3

    .line 627
    nop

    .line 632
    invoke-static {v13, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v3, 0x2c

    aput-object v1, v7, v3

    .line 627
    nop

    .line 632
    invoke-static {v13, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x2d

    aput-object v0, v7, v1

    .line 627
    nop

    .line 626
    invoke-static {v7}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 634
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

.method private final loadMap(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Z)Z
    .locals 8
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .param p3, "clearScene"    # Z

    .line 251
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 252
    :cond_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 253
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v3, 0x0

    .line 254
    .local v3, "$i$a$-synchronized-SoulGoldTrackingView$loadMap$1":I
    if-eqz p3, :cond_1

    .line 255
    :try_start_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveMapSprites:Ljava/util/List;

    .line 256
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v4

    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectIds:Ljava/util/Set;

    .line 257
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectSnapshotReady:Z

    .line 259
    :cond_1
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 260
    nop

    .end local v3    # "$i$a$-synchronized-SoulGoldTrackingView$loadMap$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    monitor-exit v1

    .line 261
    return v2

    .line 253
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 263
    :cond_2
    nop

    .line 265
    nop

    .line 264
    const/4 v1, 0x0

    :try_start_1
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "getContext(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v6, "games/pokemon_soulgold/"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {p1, v6}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v5, v6, p1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 265
    if-eqz v3, :cond_3

    .line 264
    check-cast v3, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 265
    :try_start_2
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 757
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$f$loadMap$stub_for_inlining$10":I
    const/4 v6, 0x0

    .line 265
    .local v6, "$i$a$-use-SoulGoldTrackingView$loadMap$next$1":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$f$loadMap$stub_for_inlining$10":I
    .end local v6    # "$i$a$-use-SoulGoldTrackingView$loadMap$next$1":I
    :try_start_3
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catchall_1
    move-exception v4

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .end local p3    # "clearScene":Z
    :try_start_4
    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .restart local p3    # "clearScene":Z
    :catchall_2
    move-exception v5

    :try_start_5
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .end local p3    # "clearScene":Z
    throw v5
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_0

    .restart local p1    # "path":Ljava/lang/String;
    .restart local p2    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .restart local p3    # "clearScene":Z
    :cond_3
    move-object v7, v1

    goto :goto_0

    .line 266
    :catch_0
    move-exception v3

    .line 267
    .local v3, "<unused var>":Ljava/io/FileNotFoundException;
    move-object v7, v1

    .line 263
    .end local v3    # "<unused var>":Ljava/io/FileNotFoundException;
    :goto_0
    if-nez v7, :cond_4

    .line 268
    return v0

    .line 263
    :cond_4
    move-object v3, v7

    .line 269
    .local v3, "next":Landroid/graphics/Bitmap;
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    .line 270
    const/4 v4, 0x0

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    .line 271
    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    .line 272
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 273
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v4, 0x0

    .line 274
    .local v4, "$i$a$-synchronized-SoulGoldTrackingView$loadMap$2":I
    :try_start_6
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 275
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->loadedMapPath:Ljava/lang/String;

    .line 276
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveMapSprites:Ljava/util/List;

    .line 277
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v5

    iput-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectIds:Ljava/util/Set;

    .line 278
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectSnapshotReady:Z

    .line 279
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 280
    nop

    .end local v4    # "$i$a$-synchronized-SoulGoldTrackingView$loadMap$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 273
    monitor-exit v1

    .line 281
    return v2

    .line 273
    :catchall_3
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private final mapViewMode()Ljava/lang/String;
    .locals 5

    .line 694
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pokemon_soulgold"

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 695
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 696
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 697
    nop

    .line 698
    nop

    .line 695
    const-string v2, "full"

    invoke-virtual {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 699
    :cond_0
    return-object v0
.end method

.method private final poll()V
    .locals 32

    .line 120
    move-object/from16 v1, p0

    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    .line 121
    iget-wide v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    const-wide/16 v4, 0x2

    rem-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    .line 122
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;

    .line 123
    sget-object v6, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 124
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "getContext(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    const-string v8, "pokemon_soulgold"

    .line 126
    const-string v9, "force_shiny_starter"

    .line 127
    nop

    .line 123
    invoke-virtual {v6, v7, v8, v9, v3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    .line 122
    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer;->poll(Z)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;

    move-result-object v0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldShinyStarterEnforcer$Result;->ordinal()I

    move-result v0

    aget v0, v6, v0

    :goto_0
    packed-switch v0, :pswitch_data_0

    :pswitch_0
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 132
    :pswitch_1
    const-string v0, "Could not update starter"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    goto :goto_1

    .line 131
    :pswitch_2
    const-string v0, "Shiny starter + max EVs verified"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    goto :goto_1

    .line 130
    :pswitch_3
    const-string v0, "Applying shiny starter + max EVs\u2026"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    goto :goto_1

    .line 133
    :pswitch_4
    nop

    .line 136
    :cond_1
    :goto_1
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldStateReader;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    move-result-object v6

    .line 137
    .local v6, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    const/16 v0, 0x40

    const/4 v7, 0x1

    if-nez v6, :cond_7

    .line 138
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;->read()Ljava/util/List;

    move-result-object v2

    .line 139
    .local v2, "opponents":Ljava/util/List;
    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v7, v3

    :goto_2
    move v0, v7

    .line 140
    .local v0, "hasBattleVisual":Z
    if-nez v0, :cond_6

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_4

    .line 147
    :cond_3
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 148
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->gameplayStarted:Z

    if-nez v3, :cond_4

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    if-nez v3, :cond_4

    .line 149
    const-string v3, "Start SoulGold in RetroArch and enable Network Commands"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    goto :goto_3

    .line 150
    :cond_4
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->gameplayStarted:Z

    if-eqz v3, :cond_5

    .line 151
    const-string v3, "Transition"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 153
    :cond_5
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidate()V

    .line 154
    return-void

    .line 141
    :cond_6
    :goto_4
    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 142
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v5

    invoke-static {v4, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    .line 143
    const-string v3, "Battle Dex"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 144
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidate()V

    .line 145
    return-void

    .line 156
    .end local v0    # "hasBattleVisual":Z
    .end local v2    # "opponents":Ljava/util/List;
    :cond_7
    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 157
    .local v8, "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    if-eqz v8, :cond_9

    .line 158
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v10

    if-ne v9, v10, :cond_9

    .line 159
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v10

    if-ne v9, v10, :cond_9

    .line 160
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutId()I

    move-result v9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutId()I

    move-result v10

    if-ne v9, v10, :cond_9

    .line 161
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutRomOffset()I

    move-result v9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutRomOffset()I

    move-result v10

    if-eq v9, v10, :cond_8

    goto :goto_5

    :cond_8
    move v9, v3

    goto :goto_6

    :cond_9
    :goto_5
    move v9, v7

    .line 157
    :goto_6
    nop

    .line 162
    .local v9, "mapIdentityChanged":Z
    iget-boolean v10, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->gameplayStarted:Z

    if-eqz v10, :cond_b

    if-eqz v9, :cond_a

    goto :goto_7

    :cond_a
    move v10, v3

    goto :goto_8

    :cond_b
    :goto_7
    move v10, v7

    .line 163
    .local v10, "requiresIdentityConfirmation":Z
    :goto_8
    const-wide/16 v11, 0x4

    const/4 v13, 0x0

    if-nez v10, :cond_c

    iget-wide v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    rem-long/2addr v14, v11

    cmp-long v14, v14, v4

    if-eqz v14, :cond_c

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    if-nez v14, :cond_14

    .line 164
    :cond_c
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->read()Landroid/graphics/Bitmap;

    move-result-object v14

    .line 165
    .local v14, "decoded":Landroid/graphics/Bitmap;
    if-eqz v14, :cond_e

    .line 166
    if-eqz v10, :cond_d

    .line 167
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getLayoutRomOffset()I

    move-result v15

    if-eq v15, v2, :cond_d

    .line 168
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;

    invoke-virtual {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Z

    move-result v2

    if-eqz v2, :cond_e

    :cond_d
    move v2, v7

    goto :goto_9

    :cond_e
    move v2, v3

    .line 165
    :goto_9
    nop

    .line 169
    .local v2, "playerConfirmed":Z
    if-nez v2, :cond_13

    .line 170
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;->read()Ljava/util/List;

    move-result-object v4

    .line 171
    .local v4, "opponents":Ljava/util/List;
    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_f

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_a

    :cond_f
    move v7, v3

    :goto_a
    move v0, v7

    .line 172
    .restart local v0    # "hasBattleVisual":Z
    if-nez v0, :cond_12

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_10

    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_10

    goto :goto_c

    .line 179
    :cond_10
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 180
    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->gameplayStarted:Z

    if-nez v3, :cond_11

    .line 181
    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 182
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 183
    const-string v3, "Waiting for SoulGold gameplay\u2026"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    goto :goto_b

    .line 185
    :cond_11
    const-string v3, "Transition"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 187
    :goto_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidate()V

    .line 188
    return-void

    .line 173
    :cond_12
    :goto_c
    iput-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 174
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v7

    invoke-static {v5, v3, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    .line 175
    const-string v3, "Battle Dex"

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 176
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidate()V

    .line 177
    return-void

    .line 190
    .end local v0    # "hasBattleVisual":Z
    .end local v4    # "opponents":Ljava/util/List;
    :cond_13
    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->playerBitmap:Landroid/graphics/Bitmap;

    .line 191
    iput-boolean v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->gameplayStarted:Z

    .line 192
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    .line 195
    .end local v2    # "playerConfirmed":Z
    .end local v14    # "decoded":Landroid/graphics/Bitmap;
    :cond_14
    iget-boolean v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->gameplayStarted:Z

    if-nez v0, :cond_15

    return-void

    .line 196
    :cond_15
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapCatalog;->path(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v6, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->loadMap(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Z)Z

    move-result v0

    if-nez v0, :cond_16

    .line 197
    const-string v0, "Transition"

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 198
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidate()V

    .line 199
    return-void

    .line 201
    :cond_16
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->loadedDataKey:Ljava/lang/String;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v7

    move v2, v0

    .line 202
    .local v2, "mapChanged":Z
    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v15

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v16

    const/16 v18, 0x4

    const/16 v19, 0x0

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v14

    .line 203
    .local v14, "currentSurface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    if-eqz v2, :cond_19

    .line 204
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemCatalog;->items(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItems:Ljava/util/List;

    .line 205
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    invoke-virtual {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->objects(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjects:Ljava/util/List;

    .line 206
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    .line 207
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;->read()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    .line 208
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    if-eqz v0, :cond_17

    .line 757
    nop

    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    const/4 v15, 0x0

    .line 208
    .local v15, "$i$a$-let-SoulGoldTrackingView$poll$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v3, v13, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .end local v15    # "$i$a$-let-SoulGoldTrackingView$poll$1":I
    if-nez v0, :cond_18

    :cond_17
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItems:Ljava/util/List;

    :cond_18
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 209
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->loadedDataKey:Ljava/lang/String;

    move-object v3, v8

    goto :goto_d

    .line 210
    :cond_19
    move-object v3, v8

    .end local v8    # "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .local v3, "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    rem-long/2addr v7, v11

    cmp-long v7, v7, v4

    if-nez v7, :cond_1a

    .line 211
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldDynamicGraphicsReader;->read()Ljava/util/Map;

    move-result-object v7

    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    .line 212
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->snapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    move-result-object v7

    if-eqz v7, :cond_1a

    .local v7, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    const/4 v8, 0x0

    .line 213
    .local v8, "$i$a$-let-SoulGoldTrackingView$poll$2":I
    iput-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    .line 214
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v13, v15, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagReader;->unclaimed(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;)Ljava/util/List;

    move-result-object v13

    iput-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 215
    nop

    .line 212
    .end local v7    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .end local v8    # "$i$a$-let-SoulGoldTrackingView$poll$2":I
    nop

    .line 217
    :cond_1a
    :goto_d
    if-nez v2, :cond_1b

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-eq v14, v7, :cond_1f

    .line 218
    :cond_1b
    iput-object v14, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 219
    if-eqz v14, :cond_1d

    move-object v7, v14

    .local v7, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v8, 0x0

    .line 220
    .local v8, "$i$a$-let-SoulGoldTrackingView$poll$3":I
    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;

    invoke-virtual {v13, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounterCatalog;->forSurface(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 758
    .local v15, "$i$f$map":I
    new-instance v0, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v13, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v13

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 759
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_e
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_1c

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .line 760
    .local v21, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v30, v21

    check-cast v30, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    .local v30, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
    const/16 v31, 0x0

    .line 220
    .local v31, "$i$a$-map-SoulGoldTrackingView$poll$3$1":I
    iget-object v11, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;

    invoke-virtual/range {v30 .. v30}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->getSpecies()I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexReader;->isCaught(I)Z

    move-result v27

    const/16 v28, 0xf

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v22, v30

    invoke-static/range {v22 .. v29}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;IIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;

    move-result-object v11

    .line 760
    .end local v30    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldEncounter;
    .end local v31    # "$i$a$-map-SoulGoldTrackingView$poll$3$1":I
    invoke-interface {v0, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const-wide/16 v11, 0x4

    goto :goto_e

    .line 761
    .end local v21    # "item$iv$iv":Ljava/lang/Object;
    :cond_1c
    nop

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v0, Ljava/util/List;

    .line 758
    nop

    .line 220
    .end local v13    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$map":I
    nop

    .line 219
    .end local v7    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v8    # "$i$a$-let-SoulGoldTrackingView$poll$3":I
    goto :goto_f

    :cond_1d
    const/4 v0, 0x0

    .line 221
    :goto_f
    if-nez v0, :cond_1e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 219
    :cond_1e
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->encounters:Ljava/util/List;

    .line 223
    :cond_1f
    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    const-wide/16 v7, 0x4

    rem-long/2addr v4, v7

    const-wide/16 v7, 0x0

    cmp-long v0, v4, v7

    if-nez v0, :cond_20

    .line 224
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjects:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda5;-><init>()V

    .line 228
    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda6;-><init>()V

    .line 229
    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 230
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;)V

    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 234
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$poll$characterIds$4;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$poll$characterIds$4;

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v4}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 235
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v0

    .line 224
    move-object v4, v0

    .line 236
    .local v4, "characterIds":Ljava/util/Set;
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;

    invoke-virtual {v0, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Ljava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;

    move-result-object v5

    .line 237
    .local v5, "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v7

    const/4 v0, 0x0

    .line 238
    .local v0, "$i$a$-synchronized-SoulGoldTrackingView$poll$4":I
    :try_start_0
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->getSprites()Ljava/util/List;

    move-result-object v8

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveMapSprites:Ljava/util/List;

    .line 239
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;->getActiveLocalIds()Ljava/util/Set;

    move-result-object v8

    iput-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectIds:Ljava/util/Set;

    .line 240
    const/4 v8, 0x1

    iput-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->activeMapObjectSnapshotReady:Z

    .line 241
    nop

    .end local v0    # "$i$a$-synchronized-SoulGoldTrackingView$poll$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 237
    monitor-exit v7

    goto :goto_10

    :catchall_0
    move-exception v0

    monitor-exit v7

    throw v0

    .line 243
    .end local v4    # "characterIds":Ljava/util/Set;
    .end local v5    # "scene":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectScene;
    :cond_20
    :goto_10
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    const-string v4, "Applying "

    const/4 v5, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v0, v4, v8, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    const-string v4, "Shiny "

    invoke-static {v0, v4, v8, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    const-string v4, "Could not"

    invoke-static {v0, v4, v8, v5, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 244
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_21

    const-string v0, "Map asset not extracted yet"

    goto :goto_11

    :cond_21
    const-string v0, "Live"

    :goto_11
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 246
    :cond_22
    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->pollNumber:J

    const-wide/16 v7, 0x19

    rem-long/2addr v4, v7

    const-wide/16 v7, 0x0

    cmp-long v0, v4, v7

    if-nez v0, :cond_23

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 757
    .local v0, "it":Ljava/util/List;
    const/4 v4, 0x0

    .line 246
    .local v4, "$i$a$-let-SoulGoldTrackingView$poll$5":I
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->party:Ljava/util/List;

    .line 247
    .end local v0    # "it":Ljava/util/List;
    .end local v4    # "$i$a$-let-SoulGoldTrackingView$poll$5":I
    :cond_23
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->postInvalidate()V

    .line 248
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

.method private static final poll$lambda$4(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getMovementType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MOVEMENT_TYPE_NONE"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private static final poll$lambda$5(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z
    .locals 4
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x3b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x145

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x146

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getGraphicsId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v2

    return v0
.end method

.method private static final poll$lambda$6(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;)Z
    .locals 5
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 231
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dynamicGraphicsIds:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getGraphicsId()I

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
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getGraphicsId()I

    move-result v0

    .line 232
    .local v0, "resolved":I
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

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

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectDefinition;->getGraphicsId()I

    move-result v1

    const/16 v4, 0xf0

    if-ge v1, v4, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapObjectCatalog;->sprite(I)Landroid/graphics/Bitmap;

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

    .line 738
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getResources()Landroid/content/res/Resources;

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

    .line 638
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

    .line 639
    const-string v2, "???"

    const/16 v5, 0x9

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "FIRE"

    const/16 v5, 0xa

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "WATER"

    const/16 v5, 0xb

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "GRASS"

    const/16 v5, 0xc

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "ELECTRIC"

    const/16 v5, 0xd

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "PSYCHIC"

    const/16 v5, 0xe

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "ICE"

    const/16 v5, 0xf

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "DRAGON"

    const/16 v5, 0x10

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "DARK"

    const/16 v5, 0x11

    aput-object v2, v1, v5

    .line 638
    nop

    .line 639
    const-string v2, "FAIRY"

    const/16 v5, 0x12

    aput-object v2, v1, v5

    .line 638
    nop

    .line 640
    if-ltz p1, :cond_0

    if-ge p1, v0, :cond_0

    move v3, v4

    :cond_0
    if-eqz v3, :cond_1

    aget-object v0, v1, p1

    goto :goto_0

    :cond_1
    move v0, p1

    .line 757
    .local v0, "it":I
    const/4 v1, 0x0

    .line 640
    .local v1, "$i$a$-getOrElse-SoulGoldTrackingView$typeName$1":I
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
    .end local v1    # "$i$a$-getOrElse-SoulGoldTrackingView$typeName$1":I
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

    .line 618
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

    .line 801
    .local v4, "$i$f$mapNotNull":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 809
    .local v7, "$i$f$mapNotNullTo":I
    move-object v8, v6

    .local v8, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 810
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

    .line 809
    .local v13, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v14, v12

    .local v14, "attack":I
    const/4 v15, 0x0

    .line 619
    .local v15, "$i$a$-mapNotNull-SoulGoldTrackingView$weaknesses$1":I
    invoke-direct {v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->effectiveness(II)F

    move-result v16

    const/high16 v17, 0x3f800000    # 1.0f

    if-ne v2, v1, :cond_0

    move/from16 v18, v17

    goto :goto_1

    :cond_0
    invoke-direct {v0, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->effectiveness(II)F

    move-result v18

    :goto_1
    mul-float v16, v16, v18

    .line 620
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

    .line 809
    .end local v14    # "attack":I
    .end local v15    # "$i$a$-mapNotNull-SoulGoldTrackingView$weaknesses$1":I
    .end local v16    # "multiplier":F
    :goto_2
    if-eqz v0, :cond_2

    .line 811
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 809
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v5, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 810
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v12    # "element$iv$iv":I
    .end local v13    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2
    move-object/from16 v0, p0

    move/from16 v1, p1

    .end local v11    # "element$iv$iv$iv":I
    goto :goto_0

    .line 812
    :cond_3
    nop

    .line 813
    .end local v8    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNullTo":I
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 801
    nop

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 621
    nop

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 814
    .local v1, "$i$f$sortedByDescending":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$weaknesses$$inlined$sortedByDescending$1;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$weaknesses$$inlined$sortedByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 621
    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedByDescending":I
    return-object v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 675
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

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
    .locals 24

    .line 702
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    .line 703
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->effectiveUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    .line 704
    .local v2, "effectiveItems":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 815
    .local v4, "$i$f$count":I
    instance-of v5, v3, Ljava/util/Collection;

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v6

    goto :goto_1

    .line 816
    :cond_0
    const/4 v5, 0x0

    .line 817
    .local v5, "count$iv":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v10, 0x0

    .line 704
    .local v10, "$i$a$-count-SoulGoldTrackingView$hudTelemetry$field$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "pickup"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 817
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v10    # "$i$a$-count-SoulGoldTrackingView$hudTelemetry$field$1":I
    if-eqz v9, :cond_1

    add-int/lit8 v5, v5, 0x1

    if-gez v5, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 818
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_2
    nop

    .line 704
    .end local v3    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$count":I
    .end local v5    # "count$iv":I
    :goto_1
    move v3, v5

    .line 705
    .local v3, "field":I
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 819
    .local v5, "$i$f$count":I
    instance-of v7, v4, Ljava/util/Collection;

    if-eqz v7, :cond_3

    move-object v7, v4

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    move v7, v6

    goto :goto_3

    .line 820
    :cond_3
    const/4 v7, 0x0

    .line 821
    .local v7, "count$iv":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    const/4 v11, 0x0

    .line 705
    .local v11, "$i$a$-count-SoulGoldTrackingView$hudTelemetry$hidden$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 821
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldMapItemDefinition;
    .end local v11    # "$i$a$-count-SoulGoldTrackingView$hudTelemetry$hidden$1":I
    if-eqz v10, :cond_4

    add-int/lit8 v7, v7, 0x1

    if-gez v7, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_2

    .line 822
    .end local v9    # "element$iv":Ljava/lang/Object;
    :cond_5
    nop

    .line 705
    .end local v4    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$count":I
    .end local v7    # "count$iv":I
    :goto_3
    move v4, v7

    .line 706
    .local v4, "hidden":I
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->flagSnapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;

    .line 707
    .local v5, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    nop

    .line 708
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->status:Ljava/lang/String;

    .line 709
    if-eqz v1, :cond_6

    .line 757
    move-object v9, v1

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    const/4 v10, 0x0

    .line 709
    .local v10, "$i$a$-let-SoulGoldTrackingView$hudTelemetry$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v11

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v12

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Map "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, ":"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "   X "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "   Y "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .end local v10    # "$i$a$-let-SoulGoldTrackingView$hudTelemetry$1":I
    goto :goto_4

    :cond_6
    const/4 v7, 0x0

    :goto_4
    if-nez v7, :cond_7

    const-string v7, ""

    :cond_7
    move-object v9, v7

    .line 711
    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 757
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 711
    .local v12, "$i$a$-takeIf-SoulGoldTrackingView$hudTelemetry$2":I
    const/4 v13, 0x1

    if-lez v11, :cond_8

    move v11, v13

    goto :goto_5

    :cond_8
    move v11, v6

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-SoulGoldTrackingView$hudTelemetry$2":I
    :goto_5
    if-eqz v11, :cond_9

    goto :goto_6

    :cond_9
    const/4 v10, 0x0

    :goto_6
    if-eqz v10, :cond_a

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 757
    nop

    .local v10, "it":I
    const/4 v11, 0x0

    .line 711
    .local v11, "$i$a$-let-SoulGoldTrackingView$hudTelemetry$3":I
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
    .end local v11    # "$i$a$-let-SoulGoldTrackingView$hudTelemetry$3":I
    goto :goto_7

    :cond_a
    const/4 v10, 0x0

    :goto_7
    aput-object v10, v7, v6

    .line 712
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 757
    nop

    .local v11, "it":I
    const/4 v12, 0x0

    .line 712
    .local v12, "$i$a$-takeIf-SoulGoldTrackingView$hudTelemetry$4":I
    if-lez v11, :cond_b

    move v11, v13

    goto :goto_8

    :cond_b
    move v11, v6

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-SoulGoldTrackingView$hudTelemetry$4":I
    :goto_8
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_c

    goto :goto_9

    :cond_c
    const/4 v10, 0x0

    :goto_9
    if-eqz v10, :cond_d

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 757
    nop

    .restart local v10    # "it":I
    const/4 v11, 0x0

    .line 712
    .local v11, "$i$a$-let-SoulGoldTrackingView$hudTelemetry$5":I
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " Hidden"

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v16, v10

    .end local v10    # "it":I
    .end local v11    # "$i$a$-let-SoulGoldTrackingView$hudTelemetry$5":I
    goto :goto_a

    :cond_d
    const/16 v16, 0x0

    :goto_a
    aput-object v16, v7, v13

    .line 711
    nop

    .line 710
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    move-object v14, v7

    check-cast v14, Ljava/lang/Iterable;

    .line 713
    const-string v7, "  \u00b7  "

    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    const/16 v21, 0x3e

    const/16 v22, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v14 .. v22}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 714
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->SOULGOLD_BADGE_FLAGS:[Lkotlin/Pair;

    .local v7, "$this$map$iv":[Ljava/lang/Object;
    const/4 v11, 0x0

    .line 823
    .local v11, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    array-length v14, v7

    invoke-direct {v12, v14}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v14, v7

    .local v14, "$this$mapTo$iv$iv":[Ljava/lang/Object;
    const/4 v15, 0x0

    .line 824
    .local v15, "$i$f$mapTo":I
    array-length v6, v14

    const/4 v13, 0x0

    :goto_b
    if-ge v13, v6, :cond_11

    aget-object v18, v14, v13

    .line 825
    .local v18, "item$iv$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 714
    .local v19, "$i$a$-map-SoulGoldTrackingView$hudTelemetry$6":I
    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/lang/Number;

    move-object/from16 v21, v1

    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .local v21, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v1

    .local v1, "badgeFlag":I
    invoke-virtual/range {v18 .. v18}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/lang/Number;

    move-object/from16 v22, v2

    .end local v2    # "effectiveItems":Ljava/util/List;
    .local v22, "effectiveItems":Ljava/util/List;
    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 715
    .local v2, "gymDefeatedFlag":I
    if-eqz v5, :cond_e

    move/from16 v20, v3

    .end local v3    # "field":I
    .local v20, "field":I
    invoke-virtual {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->isSet(I)Z

    move-result v3

    move/from16 v23, v1

    const/4 v1, 0x1

    .end local v1    # "badgeFlag":I
    .local v23, "badgeFlag":I
    if-ne v3, v1, :cond_f

    move v3, v1

    goto :goto_c

    .end local v20    # "field":I
    .end local v23    # "badgeFlag":I
    .restart local v1    # "badgeFlag":I
    .restart local v3    # "field":I
    :cond_e
    move/from16 v23, v1

    move/from16 v20, v3

    const/4 v1, 0x1

    .end local v1    # "badgeFlag":I
    .end local v3    # "field":I
    .restart local v20    # "field":I
    .restart local v23    # "badgeFlag":I
    :cond_f
    const/4 v3, 0x0

    :goto_c
    if-eqz v3, :cond_10

    invoke-virtual {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;->isSet(I)Z

    move-result v3

    if-eqz v3, :cond_10

    move v2, v1

    goto :goto_d

    :cond_10
    const/4 v2, 0x0

    .end local v2    # "gymDefeatedFlag":I
    .end local v19    # "$i$a$-map-SoulGoldTrackingView$hudTelemetry$6":I
    .end local v23    # "badgeFlag":I
    :goto_d
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 825
    invoke-interface {v12, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 824
    .end local v18    # "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v13, v13, 0x1

    move/from16 v3, v20

    move-object/from16 v1, v21

    move-object/from16 v2, v22

    goto :goto_b

    .line 826
    .end local v20    # "field":I
    .end local v21    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .end local v22    # "effectiveItems":Ljava/util/List;
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .local v2, "effectiveItems":Ljava/util/List;
    .restart local v3    # "field":I
    :cond_11
    move-object/from16 v21, v1

    move-object/from16 v22, v2

    move/from16 v20, v3

    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .end local v2    # "effectiveItems":Ljava/util/List;
    .end local v3    # "field":I
    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "$this$mapTo$iv$iv":[Ljava/lang/Object;
    .end local v15    # "$i$f$mapTo":I
    .restart local v20    # "field":I
    .restart local v21    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .restart local v22    # "effectiveItems":Ljava/util/List;
    move-object v1, v12

    check-cast v1, Ljava/util/List;

    .line 823
    nop

    .end local v7    # "$this$map$iv":[Ljava/lang/Object;
    .end local v11    # "$i$f$map":I
    check-cast v1, Ljava/util/Collection;

    .line 716
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toBooleanArray(Ljava/util/Collection;)[Z

    move-result-object v11

    .line 717
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->party:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 827
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v1

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 828
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_14

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 829
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v14, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/4 v15, 0x0

    .line 718
    .local v15, "$i$a$-map-SoulGoldTrackingView$hudTelemetry$7":I
    move-object/from16 v16, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v16, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    .line 719
    .local v1, "id":I
    move/from16 v17, v2

    .end local v2    # "$i$f$map":I
    .local v17, "$i$f$map":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    .line 720
    nop

    .line 721
    move/from16 v18, v4

    .end local v4    # "hidden":I
    .local v18, "hidden":I
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-virtual {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;

    move-result-object v4

    if-eqz v4, :cond_13

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldSpecies;->getName()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_12

    goto :goto_f

    :cond_12
    move-object/from16 v19, v5

    goto :goto_10

    :cond_13
    :goto_f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v5

    .end local v5    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .local v19, "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 722
    :goto_10
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v0

    invoke-virtual {v5, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 723
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v5

    .line 719
    invoke-direct {v2, v1, v4, v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;Z)V

    iget-boolean v0, v14, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eqz v0, :party_member_ready
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->forEgg()Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    move-result-object v2
    :party_member_ready

    .line 724
    nop

    .line 829
    .end local v1    # "id":I
    .end local v14    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v15    # "$i$a$-map-SoulGoldTrackingView$hudTelemetry$7":I
    invoke-interface {v3, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move/from16 v2, v17

    move/from16 v4, v18

    move-object/from16 v5, v19

    goto :goto_e

    .line 830
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    .end local v18    # "hidden":I
    .end local v19    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$map":I
    .restart local v4    # "hidden":I
    .restart local v5    # "flags":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldFlagSnapshot;
    :cond_14
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    move-object v12, v3

    check-cast v12, Ljava/util/List;

    .line 827
    nop

    .line 707
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 686
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    .line 687
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    .line 688
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    .line 689
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 690
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->invalidate()V

    .line 691
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 730
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 731
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 732
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveObjectReader:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLiveObjectReader;->close()V

    .line 733
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldBattleDexCatalog;->close()V

    .line 734
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 735
    return-void
.end method

.method private final updateItemPreview(Landroid/graphics/Canvas;FFF)V
    .locals 6

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->effectiveUnclaimedMapItems()Ljava/util/List;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 30
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const-string v0, "canvas"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 285
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 286
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 287
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 288
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawBattleDex(Landroid/graphics/Canvas;)V

    .line 289
    return-void

    .line 291
    :cond_0
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    .line 757
    const/4 v0, 0x0

    .line 291
    .local v0, "$i$a$-synchronized-SoulGoldTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->liveMapSprites:Ljava/util/List;

    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;Landroid/graphics/Bitmap;Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "$i$a$-synchronized-SoulGoldTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v2

    .line 292
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

    move-result-object v9

    .line 293
    .local v9, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;

    move-result-object v10

    .line 294
    .local v10, "map":Landroid/graphics/Bitmap;
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->embeddedHud:Z

    if-nez v1, :cond_1

    invoke-direct {v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;)V

    .line 295
    :cond_1
    if-nez v9, :cond_2

    .line 296
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 297
    const-string v1, "Waiting for game"

    const-string v2, "The live map opens when SoulGold gameplay is detected."

    invoke-direct {v7, v8, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    return-void

    .line 300
    :cond_2
    if-nez v10, :cond_3

    .line 301
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 302
    const-string v1, "Map not available"

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing SoulGold map "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v8, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawCenteredMessage(Landroid/graphics/Canvas;Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    return-void

    .line 306
    :cond_3
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->embeddedHud:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    move v1, v2

    goto :goto_0

    :cond_4
    const/high16 v1, 0x42900000    # 72.0f

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v1

    :goto_0
    move v11, v1

    .line 307
    .local v11, "contentTop":F
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->embeddedHud:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_5

    move v1, v3

    goto :goto_1

    :cond_5
    const/high16 v1, 0x41400000    # 12.0f

    :goto_1
    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v12

    .line 308
    .local v12, "margin":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v4, v12, v3

    const/high16 v13, 0x3f800000    # 1.0f

    add-float/2addr v4, v13

    cmpg-float v1, v1, v4

    if-lez v1, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float v4, v11, v12

    add-float/2addr v4, v13

    cmpg-float v1, v1, v4

    if-lez v1, :cond_10

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-lez v1, :cond_10

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-gtz v1, :cond_6

    move-object/from16 v28, v0

    goto/16 :goto_8

    .line 309
    :cond_6
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Integer;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapGroup()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getMapNumber()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v1, v6

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v14, 0x2

    aput-object v4, v1, v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v15, 0x3

    aput-object v4, v1, v15

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    .line 310
    .local v15, "playerPosition":Ljava/util/List;
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastCenteredPlayer:Ljava/util/List;

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 311
    iput v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    .line 312
    iput v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    .line 313
    iput-object v15, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 315
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float v4, v14

    mul-float/2addr v4, v12

    sub-float/2addr v1, v4

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v14, v1, v4

    .line 316
    .local v14, "horizontalScale":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v11

    sub-float/2addr v1, v12

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v1, v4

    .line 317
    .local v4, "verticalScale":F
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->embeddedHud:Z

    if-eqz v1, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapViewMode()Ljava/lang/String;

    move-result-object v1

    const-string v6, "fit"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 318
    invoke-static {v14, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_2

    .line 320
    :cond_8
    invoke-static {v14, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 317
    :goto_2
    move/from16 v17, v1

    .line 322
    .local v17, "baseScale":F
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    mul-float v1, v1, v17

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 757
    .local v6, "it":F
    const/16 v18, 0x0

    .line 322
    .local v18, "$i$a$-takeIf-SoulGoldTrackingView$onDraw$scale$1":I
    invoke-static {v6}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v19

    if-nez v19, :cond_9

    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v19

    if-nez v19, :cond_9

    const/16 v19, 0x1

    goto :goto_3

    :cond_9
    move/from16 v19, v5

    :goto_3
    if-eqz v19, :cond_a

    cmpl-float v2, v6, v2

    if-lez v2, :cond_a

    const/4 v6, 0x1

    goto :goto_4

    :cond_a
    move v6, v5

    .end local v6    # "it":F
    .end local v18    # "$i$a$-takeIf-SoulGoldTrackingView$onDraw$scale$1":I
    :goto_4
    if-eqz v6, :cond_b

    goto :goto_5

    :cond_b
    const/4 v1, 0x0

    :goto_5
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move v6, v1

    .line 323
    .local v6, "scale":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v16, v1, v6

    .line 324
    .local v16, "mapWidth":F
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v18, v1, v6

    .line 325
    .local v18, "mapHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v19, v12, v3

    sub-float v19, v1, v19

    .line 326
    .local v19, "viewportWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v11

    sub-float v20, v1, v12

    .line 327
    .local v20, "viewportHeight":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    const/high16 v21, 0x3f000000    # 0.5f

    add-float v1, v1, v21

    const/high16 v22, 0x41800000    # 16.0f

    mul-float v1, v1, v22

    mul-float v23, v1, v6

    .line 328
    .local v23, "playerCenterX":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;->getY()I

    move-result v1

    int-to-float v1, v1

    add-float v1, v1, v21

    mul-float v1, v1, v22

    mul-float v21, v1, v6

    .line 329
    .local v21, "playerCenterY":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    sub-float v1, v1, v23

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    add-float/2addr v13, v1

    .line 330
    .local v13, "desiredLeft":F
    div-float v1, v20, v3

    add-float/2addr v1, v11

    sub-float v1, v1, v21

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    add-float/2addr v2, v1

    .line 331
    .local v2, "desiredTop":F
    cmpg-float v1, v16, v19

    if-gtz v1, :cond_c

    .line 332
    sub-float v1, v19, v16

    div-float/2addr v1, v3

    add-float/2addr v1, v12

    goto :goto_6

    .line 333
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v12

    sub-float v1, v1, v16

    invoke-static {v13, v1, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 331
    :goto_6
    nop

    .line 334
    .local v1, "left":F
    cmpg-float v25, v18, v20

    if-gtz v25, :cond_d

    .line 335
    sub-float v25, v20, v18

    div-float v25, v25, v3

    add-float v25, v11, v25

    goto :goto_7

    .line 336
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v12

    sub-float v3, v3, v18

    invoke-static {v2, v3, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v25

    .line 334
    :goto_7
    move/from16 v3, v25

    .line 337
    .local v3, "top":F
    new-instance v5, Landroid/graphics/RectF;

    move/from16 v26, v2

    .end local v2    # "desiredTop":F
    .local v26, "desiredTop":F
    add-float v2, v1, v16

    move/from16 v27, v4

    .end local v4    # "verticalScale":F
    .local v27, "verticalScale":F
    add-float v4, v3, v18

    invoke-direct {v5, v1, v3, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 339
    .local v5, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 340
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v12

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v12

    invoke-virtual {v8, v12, v11, v2, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 341
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 342
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v10, v4, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 343
    invoke-virtual {v8, v5}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 344
    invoke-direct {v7, v8, v1, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawAuthoredObjects(Landroid/graphics/Canvas;FFF)V

    .line 345
    invoke-direct {v7, v8, v1, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawHiddenItems(Landroid/graphics/Canvas;FFF)V

    .line 346
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v4

    move v2, v1

    .end local v1    # "left":F
    .local v2, "left":F
    move-object/from16 v1, p0

    move/from16 v25, v2

    move/from16 v24, v26

    .end local v2    # "left":F
    .end local v26    # "desiredTop":F
    .local v24, "desiredTop":F
    .local v25, "left":F
    move-object/from16 v2, p1

    move/from16 v26, v3

    .end local v3    # "top":F
    .local v26, "top":F
    move-object v3, v4

    move/from16 v4, v25

    move-object/from16 v28, v0

    move-object v0, v5

    .end local v5    # "destination":Landroid/graphics/RectF;
    .local v0, "destination":Landroid/graphics/RectF;
    .local v28, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
    move/from16 v5, v26

    move/from16 v29, v6

    .end local v6    # "scale":F
    .local v29, "scale":F
    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawLiveObjects(Landroid/graphics/Canvas;Ljava/util/List;FFF)V

    .line 347
    move-object v3, v9

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawPlayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;FFF)V

    .line 348
    move/from16 v2, v25

    move/from16 v3, v26

    move/from16 v1, v29

    .end local v25    # "left":F
    .end local v26    # "top":F
    .end local v29    # "scale":F
    .local v1, "scale":F
    .restart local v2    # "left":F
    .restart local v3    # "top":F
    invoke-direct {v7, v8, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawItemPulses(Landroid/graphics/Canvas;FFF)V

    invoke-direct {v7, v8, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->updateItemPreview(Landroid/graphics/Canvas;FFF)V

    .line 349
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 350
    iget-boolean v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->embeddedHud:Z

    if-nez v4, :cond_e

    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawMapItemCount(Landroid/graphics/Canvas;)V

    .line 351
    :cond_e
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->drawEncounterPanel(Landroid/graphics/Canvas;)V

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->draw(Landroid/view/View;Landroid/graphics/Canvas;)V

    .line 353
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 354
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->dp(F)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 355
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v5, 0x55

    const/16 v6, 0x60

    move/from16 v29, v1

    .end local v1    # "scale":F
    .restart local v29    # "scale":F
    const/16 v1, 0x41

    invoke-static {v1, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 356
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 357
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 358
    return-void

    .line 322
    .end local v2    # "left":F
    .end local v3    # "top":F
    .end local v13    # "desiredLeft":F
    .end local v16    # "mapWidth":F
    .end local v18    # "mapHeight":F
    .end local v19    # "viewportWidth":F
    .end local v20    # "viewportHeight":F
    .end local v21    # "playerCenterY":F
    .end local v23    # "playerCenterX":F
    .end local v24    # "desiredTop":F
    .end local v27    # "verticalScale":F
    .end local v28    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
    .end local v29    # "scale":F
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
    .restart local v4    # "verticalScale":F
    :cond_f
    return-void

    .line 308
    .end local v4    # "verticalScale":F
    .end local v14    # "horizontalScale":F
    .end local v15    # "playerPosition":Ljava/util/List;
    .end local v17    # "baseScale":F
    :cond_10
    move-object/from16 v28, v0

    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
    .restart local v28    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
    :goto_8
    return-void

    .line 291
    .end local v9    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;
    .end local v10    # "map":Landroid/graphics/Bitmap;
    .end local v11    # "contentTop":F
    .end local v12    # "margin":F
    .end local v28    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView$RenderState;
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

    .line 643
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 644
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->invalidate()V

    .line 645
    return v1

    .line 647
    :cond_0
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :soulgold_item_not_handled

    return v1

    :soulgold_item_not_handled
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 648
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 649
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->selectedOpponent:I

    .line 650
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->invalidate()V

    .line 651
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->performClick()Z

    .line 652
    return v1

    .line 654
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 660
    :pswitch_1
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->panning:Z

    goto :goto_1

    .line 661
    :pswitch_2
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->panning:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v0

    if-nez v0, :cond_3

    .line 662
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastPanX:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    .line 663
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastPanY:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    .line 664
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastPanX:F

    .line 665
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastPanY:F

    .line 666
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->invalidate()V

    goto :goto_1

    .line 668
    :pswitch_3
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->panning:Z

    goto :goto_1

    .line 656
    :pswitch_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastPanX:F

    .line 657
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->lastPanY:F

    .line 658
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    const v3, 0x3f8147ae    # 1.01f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->panning:Z

    .line 670
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldLocation;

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

    .line 673
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 678
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->embeddedHud:Z

    .line 679
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapZoom:F

    .line 680
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanX:F

    .line 681
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->mapPanY:F

    .line 682
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonsoulgold/SoulGoldTrackingView;->invalidate()V

    .line 683
    return-void
.end method
