.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
.super Landroid/view/View;
.source "CloverTrackingView.kt"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCloverTrackingView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CloverTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,853:1\n1755#2,3:854\n1557#2:857\n1628#2,3:858\n774#2:862\n865#2,2:863\n2632#2,3:865\n1863#2,2:868\n774#2:876\n865#2,2:877\n1863#2,2:879\n774#2:881\n865#2,2:882\n1863#2,2:884\n774#2:886\n865#2,2:887\n774#2:889\n865#2,2:890\n1557#2:892\n1628#2,3:893\n1557#2:896\n1628#2,3:897\n1557#2:900\n1628#2,3:901\n1557#2:904\n1628#2,3:905\n1782#2,4:908\n1782#2,4:912\n1557#2:916\n1628#2,3:917\n1611#2,9:920\n1863#2:929\n1864#2:931\n1620#2:932\n1062#2:933\n1#3:861\n1#3:930\n1317#4,2:870\n1317#4,2:872\n1317#4,2:874\n*S KotlinDebug\n*F\n+ 1 CloverTrackingView.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView\n*L\n160#1:854,3\n225#1:857\n225#1:858,3\n407#1:862\n407#1:863,2\n414#1:865,3\n424#1:868,2\n542#1:876\n542#1:877,2\n542#1:879,2\n559#1:881\n559#1:882,2\n569#1:884,2\n584#1:886\n584#1:887,2\n585#1:889\n585#1:890,2\n587#1:892\n587#1:893,3\n588#1:896\n588#1:897,3\n616#1:900\n616#1:901,3\n648#1:904\n648#1:905,3\n760#1:908,4\n761#1:912,4\n770#1:916\n770#1:917,3\n778#1:920,9\n778#1:929\n778#1:931\n778#1:932\n781#1:933\n778#1:930\n471#1:870,2\n477#1:872,2\n495#1:874,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00cc\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0018\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0017\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u0018\u0000 \u00ad\u00012\u00020\u00012\u00020\u0002:\u0004\u00ac\u0001\u00ad\u0001B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010g\u001a\u00020hH\u0002J4\u0010i\u001a\u00020A2\u0008\u0010j\u001a\u0004\u0018\u00010k2\u0008\u0010l\u001a\u0004\u0018\u00010m2\u0006\u0010n\u001a\u00020E2\u000e\u0010o\u001a\n\u0012\u0004\u0012\u00020J\u0018\u00010IH\u0002J\u0010\u0010p\u001a\u00020h2\u0006\u0010q\u001a\u00020rH\u0014J\u001a\u0010s\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0008\u0010n\u001a\u0004\u0018\u00010EH\u0002JH\u0010t\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010n\u001a\u00020E2\u0008\u0010l\u001a\u0004\u0018\u00010.2\u000c\u0010u\u001a\u0008\u0012\u0004\u0012\u00020J0I2\u0006\u0010v\u001a\u00020^2\u0006\u0010w\u001a\u00020^2\u0006\u0010x\u001a\u00020^H\u0002J`\u0010y\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010n\u001a\u00020E2\u0006\u0010z\u001a\u00020.2\u0008\u0010{\u001a\u0004\u0018\u00010.2\u0006\u0010|\u001a\u00020<2\u0006\u0010}\u001a\u00020<2\u000c\u0010u\u001a\u0008\u0012\u0004\u0012\u00020J0I2\u0006\u0010v\u001a\u00020^2\u0006\u0010w\u001a\u00020^2\u0006\u0010x\u001a\u00020^H\u0002J9\u0010~\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010z\u001a\u00020.2\u0007\u0010\u007f\u001a\u00030\u0080\u00012\u0006\u0010v\u001a\u00020^2\u0006\u0010w\u001a\u00020^2\u0006\u0010x\u001a\u00020^H\u0002J\u0018\u0010\u0081\u0001\u001a\u00020A*\u0004\u0018\u00010Z2\u0007\u0010\u0082\u0001\u001a\u00020<H\u0002J\t\u0010\u0083\u0001\u001a\u00020^H\u0002J\t\u0010\u0084\u0001\u001a\u00020^H\u0002J\t\u0010\u0085\u0001\u001a\u000209H\u0002J)\u0010\u0086\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010v\u001a\u00020^2\u0006\u0010w\u001a\u00020^2\u0006\u0010x\u001a\u00020^H\u0002J)\u0010\u0087\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010v\u001a\u00020^2\u0006\u0010w\u001a\u00020^2\u0006\u0010x\u001a\u00020^H\u0002J\u0019\u0010\u0088\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010n\u001a\u00020EH\u0002J\u0011\u0010\u0089\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020rH\u0002J\u0019\u0010\u008a\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0006\u0010n\u001a\u00020EH\u0002J\u0011\u0010\u008b\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020rH\u0002J\u0011\u0010\u008c\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020rH\u0002JG\u0010\u008d\u0001\u001a\u00020h2\u0006\u0010q\u001a\u00020r2\u0007\u0010\u008e\u0001\u001a\u0002092\u0007\u0010\u008f\u0001\u001a\u00020^2\u0007\u0010\u0090\u0001\u001a\u00020^2\u0007\u0010\u0091\u0001\u001a\u00020^2\u0007\u0010\u0092\u0001\u001a\u00020^2\u0007\u0010\u0093\u0001\u001a\u00020<H\u0002J,\u0010\u0094\u0001\u001a\u00020^2\u0006\u0010q\u001a\u00020r2\u0007\u0010\u0095\u0001\u001a\u00020<2\u0007\u0010\u008f\u0001\u001a\u00020^2\u0007\u0010\u0090\u0001\u001a\u00020^H\u0002J\u0013\u0010\u0096\u0001\u001a\u00020A2\u0008\u0010\u0097\u0001\u001a\u00030\u0098\u0001H\u0016J\t\u0010\u0099\u0001\u001a\u00020AH\u0016J\u0007\u0010\u009a\u0001\u001a\u00020AJ\u0012\u0010\u009b\u0001\u001a\u00020h2\u0007\u0010\u009c\u0001\u001a\u00020AH\u0016J\t\u0010\u009d\u0001\u001a\u00020hH\u0016J\n\u0010\u009e\u0001\u001a\u00030\u009f\u0001H\u0016J-\u0010\u00a0\u0001\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020<\u0012\u0004\u0012\u00020^0?0I2\u0007\u0010\u00a1\u0001\u001a\u00020<2\u0007\u0010\u00a2\u0001\u001a\u00020<H\u0002J\u001b\u0010\u00a3\u0001\u001a\u00020^2\u0007\u0010\u00a4\u0001\u001a\u00020<2\u0007\u0010\u00a5\u0001\u001a\u00020<H\u0002J\u0012\u0010\u00a6\u0001\u001a\u0002092\u0007\u0010\u0095\u0001\u001a\u00020<H\u0002J\u0012\u0010\u00a7\u0001\u001a\u00020<2\u0007\u0010\u0095\u0001\u001a\u00020<H\u0002J\t\u0010\u00a8\u0001\u001a\u00020hH\u0014J\u0012\u0010\u00a9\u0001\u001a\u00020^2\u0007\u0010\u00aa\u0001\u001a\u00020^H\u0002J\u0012\u0010\u00ab\u0001\u001a\u00020^2\u0007\u0010\u00aa\u0001\u001a\u00020^H\u0002R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020*X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020,X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0018\u0010-\u001a\n /*\u0004\u0018\u00010.0.X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00100R\u0018\u00101\u001a\n /*\u0004\u0018\u00010202X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u00103R\u000e\u00104\u001a\u000205X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u000207X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u00108\u001a\u0004\u0018\u000109X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010:\u001a\u0004\u0018\u000109X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010>\u001a\u0010\u0012\u0004\u0012\u00020<\u0012\u0004\u0012\u00020<\u0018\u00010?X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010@\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010B\u001a\u00020CX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010D\u001a\u0004\u0018\u00010EX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010F\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010G\u001a\u0004\u0018\u00010.X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010H\u001a\u0008\u0012\u0004\u0012\u00020J0IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010K\u001a\u0008\u0012\u0004\u0012\u00020L0IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010M\u001a\u0008\u0012\u0004\u0012\u00020L0IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010N\u001a\u0008\u0012\u0004\u0012\u00020O0IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010P\u001a\u0004\u0018\u00010QX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010R\u001a\u000209X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010S\u001a\u0008\u0012\u0004\u0012\u00020T0IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010U\u001a\u0008\u0012\u0004\u0012\u00020V0IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010W\u001a\u00020XX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010Y\u001a\u0004\u0018\u00010ZX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010[\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\\\u001a\u00020<X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010]\u001a\u00020^X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010_\u001a\u00020^X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010`\u001a\u00020^X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010a\u001a\u00020^X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010b\u001a\u00020^X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010c\u001a\u00020AX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010d\u001a\n\u0012\u0004\u0012\u00020<\u0018\u00010IX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010e\u001a\u00020fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u00ae\u0001"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;",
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
        "stateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;",
        "sceneReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;",
        "playerSpriteReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;",
        "mapItemStateReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;",
        "shinyStarterEnforcer",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;",
        "battleDexReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;",
        "battleDexCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;",
        "partyReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "badgeReader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;",
        "encounterCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;",
        "encounterSurfaceReader",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;",
        "possibleCatchesPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;",
        "battleDexPanel",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
        "mapItemCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;",
        "mapObjectCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;",
        "flagReader",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;",
        "objectLayerCatalog",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;",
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
        "loadedMapPath",
        "",
        "loadedObjectLayerPath",
        "objectLayerLeft",
        "",
        "objectLayerTop",
        "loadedDataMap",
        "Lkotlin/Pair;",
        "gameplayStarted",
        "",
        "pollNumber",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "mapBitmap",
        "objectLayerBitmap",
        "mapSprites",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
        "mapItems",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
        "unclaimedMapItems",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;",
        "encounterSurface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "message",
        "battleOpponents",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;",
        "party",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
        "badges",
        "",
        "flags",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;",
        "embeddedHud",
        "selectedOpponent",
        "mapZoom",
        "",
        "mapPanX",
        "mapPanY",
        "lastPanTouchX",
        "lastPanTouchY",
        "isPanningMap",
        "lastCenteredPlayer",
        "scaleDetector",
        "Landroid/view/ScaleGestureDetector;",
        "poll",
        "",
        "loadMap",
        "asset",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;",
        "objectLayer",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;",
        "current",
        "confirmedSprites",
        "onDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "drawHeader",
        "drawOverworldSprites",
        "currentSprites",
        "mapLeft",
        "mapTop",
        "scale",
        "drawRomObjectLayer",
        "baseMap",
        "layer",
        "layerLeft",
        "layerTop",
        "restoreObjectFromBase",
        "objectEvent",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;",
        "orFalse",
        "flag",
        "minimumMapZoom",
        "defaultMapZoom",
        "mapViewMode",
        "drawHiddenItems",
        "drawItemPulses",
        "drawMapItemCount",
        "drawEncounterPanel",
        "drawMissingMap",
        "drawWaiting",
        "drawBattleDex",
        "drawWrappedText",
        "text",
        "left",
        "top",
        "maxWidth",
        "lineHeight",
        "maxLines",
        "drawTypeChip",
        "type",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "performClick",
        "hasDetectedGame",
        "setHudEmbedded",
        "enabled",
        "onCompanionSettingsChanged",
        "hudTelemetry",
        "Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;",
        "weaknesses",
        "type1",
        "type2",
        "effectiveness",
        "attack",
        "defense",
        "typeName",
        "typeColor",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$Companion;

.field private static final MAX_MAP_ZOOM:F = 5.0f

.field private static final TYPE_COLORS:[I

.field private static final TYPE_NAMES:[Ljava/lang/String;


# instance fields
.field private final assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

.field private volatile badges:[Z

.field private final battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

.field private final battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

.field private final battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;

.field private volatile battleOpponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private embeddedHud:Z

.field private final encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;

.field private volatile encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

.field private final encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

.field private volatile encounters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;",
            ">;"
        }
    .end annotation
.end field

.field private final flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;

.field private volatile flags:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

.field private gameplayStarted:Z

.field private volatile independentPartyReady:Z

.field private final hiddenItemIcon:Landroid/graphics/Bitmap;

.field private isPanningMap:Z

.field private lastCenteredPlayer:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private lastPanTouchX:F

.field private lastPanTouchY:F

.field private loadedDataMap:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private loadedMapPath:Ljava/lang/String;

.field private loadedObjectLayerPath:Ljava/lang/String;

.field private volatile location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

.field private volatile mapBitmap:Landroid/graphics/Bitmap;

.field private final mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;

.field private final mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;

.field private volatile mapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

.field private mapPanX:F

.field private mapPanY:F

.field private volatile mapSprites:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private mapZoom:F

.field private volatile message:Ljava/lang/String;

.field private volatile objectLayerBitmap:Landroid/graphics/Bitmap;

.field private final objectLayerCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;

.field private objectLayerLeft:I

.field private objectLayerTop:I

.field private final paint:Landroid/graphics/Paint;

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

.field private final playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

.field private pollNumber:J

.field private final possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

.field private final renderLock:Ljava/lang/Object;

.field private final scaleDetector:Landroid/view/ScaleGestureDetector;

.field private final sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

.field private selectedOpponent:I

.field private final shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;

.field private final stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

.field private volatile unclaimedMapItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
            ">;"
        }
    .end annotation
.end field

.field private final worker:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method public static synthetic $r8$lambda$1T_MhzJvd405i0D2RduR1I9WSvY(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawRomObjectLayer$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$2tblzHR4YrEhzhVM2ZEgXJBomp8(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawRomObjectLayer$lambda$19(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$DQfNOkoX84wQ1Lft-az-0nI_cfI(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawRomObjectLayer$lambda$20(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$N8JPI2pmmYC1Jj3VLD4vQ_RWUJc(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->poll()V

    return-void
.end method

.method public static synthetic $r8$lambda$zK2SjAm6apOIhQVhPBiq_aIFYoA(ZLjava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawRomObjectLayer$lambda$17(ZLjava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$Companion;

    .line 843
    const/16 v0, 0x12

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "NORMAL"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "FIGHTING"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "FLYING"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "POISON"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "GROUND"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "ROCK"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "BUG"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "GHOST"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "STEEL"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "???"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "FIRE"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "WATER"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "GRASS"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "ELECTRIC"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "PSYCHIC"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "ICE"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "DRAGON"

    aput-object v3, v1, v2

    const/16 v2, 0x11

    const-string v3, "DARK"

    aput-object v3, v1, v2

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->TYPE_NAMES:[Ljava/lang/String;

    .line 844
    nop

    .line 845
    nop

    .line 846
    nop

    .line 845
    nop

    .line 846
    nop

    .line 845
    nop

    .line 846
    nop

    .line 845
    nop

    .line 846
    nop

    .line 845
    nop

    .line 847
    nop

    .line 845
    nop

    .line 847
    nop

    .line 845
    nop

    .line 847
    nop

    .line 845
    nop

    .line 847
    nop

    .line 845
    nop

    .line 848
    nop

    .line 845
    nop

    .line 848
    nop

    .line 845
    nop

    .line 848
    nop

    .line 845
    nop

    .line 848
    nop

    .line 845
    nop

    .line 849
    nop

    .line 845
    nop

    .line 849
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 845
    nop

    .line 844
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->TYPE_COLORS:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x575788
        -0x3fcfd8
        -0x576f10
        -0x5fbf60
        -0x1f3f98
        -0x475fc8
        -0x5747e0
        -0x8fa768
        -0x474730
        -0x977f70
        -0xf7fd0
        -0x976f10
        -0x8737b0
        -0x72fd0
        -0x7a778
        -0x672728
        -0x8fc708
        -0x8fa7b8
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 28
    .param p1, "context"    # Landroid/content/Context;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 46
    sget-object v2, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;

    const-string v3, "pokemon_clover"

    invoke-virtual {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackRegistry;->find(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 47
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-direct {v2, v3, v4, v5, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 48
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v15, 0x7e

    const/16 v16, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v6, v2

    invoke-direct/range {v6 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIIIILjava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    .line 49
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v23, 0x1e

    const/16 v24, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, v2

    move-object/from16 v18, v6

    invoke-direct/range {v17 .. v24}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    .line 50
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v7, 0x2

    invoke-direct {v2, v6, v3, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    .line 51
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;

    .line 52
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;

    .line 53
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;

    .line 54
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    .line 55
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 56
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 57
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->CLOVER_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 55
    const/16 v15, 0x20

    const-wide/32 v8, 0x2024029

    const-wide/32 v10, 0x2024284

    const/16 v12, 0x64

    const/4 v14, 0x0

    move-object v6, v2

    invoke-direct/range {v6 .. v16}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 59
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v26, 0x38

    const/16 v27, 0x0

    const-wide/32 v19, 0x3005008

    const-wide/16 v21, 0xee0

    const/16 v23, 0x0

    const/16 v25, 0x0

    move-object/from16 v17, v2

    move-object/from16 v18, v3

    invoke-direct/range {v17 .. v27}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    .line 60
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;

    .line 61
    new-instance v2, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 62
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    sget-object v12, Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;->FIRE_RED:Lcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;

    .line 61
    const/16 v16, 0xe0

    const/16 v17, 0x0

    const-wide/32 v8, 0x2036dfc

    const/16 v10, 0x280

    const/16 v11, 0x3ff

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object v6, v2

    invoke-direct/range {v6 .. v17}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JIILcom/chimeragaming/pixelnavigator/emulation/GbaTilesetFormat;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    .line 64
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->scaledDensity:F

    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;-><init>(FF)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->attach(Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;Landroid/view/View;)V

    .line 65
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->Companion:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;->shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 66
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;

    .line 67
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

    .line 68
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;

    .line 69
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;

    .line 70
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/chimeragaming/pixelnavigator/R$drawable;->hidden_item_icon:I

    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 71
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 72
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->renderLock:Ljava/lang/Object;

    .line 73
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    .line 85
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapSprites:Ljava/util/List;

    .line 86
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItems:Ljava/util/List;

    .line 87
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 88
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounters:Ljava/util/List;

    .line 90
    const-string v2, "Waiting for RetroArch Network Commands on port 55355"

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 91
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 92
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->party:Ljava/util/List;

    .line 93
    const/16 v2, 0x8

    new-array v2, v2, [Z

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->badges:[Z

    .line 97
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    .line 104
    new-instance v2, Landroid/view/ScaleGestureDetector;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$scaleDetector$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)V

    check-cast v3, Landroid/view/ScaleGestureDetector$OnScaleGestureListener;

    invoke-direct {v2, v1, v3}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 118
    nop

    .line 119
    const/16 v2, 0xe

    const/16 v3, 0x16

    invoke-static {v5, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->setBackgroundColor(I)V

    .line 122
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)V

    const-wide/16 v7, 0x14

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 123
    nop

    .line 36
    return-void
.end method

.method public static final synthetic access$getBattleOpponents$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getLocation$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    return-object v0
.end method

.method public static final synthetic access$getMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    .line 36
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    return v0
.end method

.method public static final synthetic access$minimumMapZoom(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)F
    .locals 1
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    .line 36
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->minimumMapZoom()F

    move-result v0

    return v0
.end method

.method public static final synthetic access$setMapPanX$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    .param p1, "<set-?>"    # F

    .line 36
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    return-void
.end method

.method public static final synthetic access$setMapPanY$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    .param p1, "<set-?>"    # F

    .line 36
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    return-void
.end method

.method public static final synthetic access$setMapZoom$p(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;F)V
    .locals 0
    .param p0, "$this"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    .param p1, "<set-?>"    # F

    .line 36
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    return-void
.end method

.method private final defaultMapZoom()F
    .locals 1

    .line 529
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private final dp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 838
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final drawBattleDex(Landroid/graphics/Canvas;)V
    .locals 21
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 646
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 647
    .local v1, "opponents":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 648
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 904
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

    .line 905
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 906
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;

    .local v9, "opponent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;
    const/4 v10, 0x0

    .line 649
    .local v10, "$i$a$-map-CloverTrackingView$drawBattleDex$entries$1":I
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    .line 650
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getSpecies()I

    move-result v12

    .line 651
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getSpecies()I

    move-result v13

    invoke-virtual {v11, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;->getName()Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_2

    :cond_1
    const-string v11, "Unknown"

    :cond_2
    move-object v13, v11

    .line 652
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getType1()I

    move-result v14

    .line 653
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getType2()I

    move-result v16

    .line 654
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getLevel()I

    move-result v17

    .line 655
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getCaught()Z

    move-result v18

    .line 656
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    move-object/from16 v19, v1

    .end local v1    # "opponents":Ljava/util/List;
    .local v19, "opponents":Ljava/util/List;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;->getSpecies()I

    move-result v1

    invoke-virtual {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 649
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

    .line 657
    nop

    .line 906
    .end local v9    # "opponent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexOpponent;
    .end local v10    # "$i$a$-map-CloverTrackingView$drawBattleDex$entries$1":I
    invoke-interface {v4, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    goto :goto_0

    .line 907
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

    .line 904
    nop

    .line 648
    .end local v3    # "$i$f$map":I
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 659
    .local v1, "entries":Ljava/util/List;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->selectedOpponent:I

    move-object/from16 v5, p1

    invoke-virtual {v2, v5, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/util/List;I)V

    .line 660
    return-void
.end method

.method private final drawEncounterPanel(Landroid/graphics/Canvas;)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 607
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_wild_encounters"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 608
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 609
    return-void

    .line 611
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-nez v1, :cond_1

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;

    .local v1, "$this$drawEncounterPanel_u24lambda_u2434":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    const/4 v2, 0x0

    .line 612
    .local v2, "$i$a$-run-CloverTrackingView$drawEncounterPanel$surface$1":I
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 613
    return-void

    .end local v1    # "$this$drawEncounterPanel_u24lambda_u2434":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    .end local v2    # "$i$a$-run-CloverTrackingView$drawEncounterPanel$surface$1":I
    :cond_1
    nop

    .line 615
    .local v1, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounters:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    .line 616
    .local v2, "list":Ljava/util/List;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getLabel()Ljava/lang/String;

    move-result-object v5

    move-object v6, v2

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 900
    .local v7, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v6, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 901
    .local v10, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 902
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;

    .local v13, "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;
    const/4 v14, 0x0

    .line 617
    .local v14, "$i$a$-map-CloverTrackingView$drawEncounterPanel$1":I
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;

    .line 618
    move-object/from16 v16, v1

    .end local v1    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .local v16, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    move-object/from16 v17, v2

    .end local v2    # "list":Ljava/util/List;
    .local v17, "list":Ljava/util/List;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getSpecies()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move-object/from16 v18, v6

    goto :goto_2

    :cond_3
    :goto_1
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getSpecies()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v6

    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .local v18, "$this$map$iv":Ljava/lang/Iterable;
    const-string v6, "Species "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 619
    :goto_2
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getMinLevel()I

    move-result v2

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getMaxLevel()I

    move-result v6

    move/from16 v19, v7

    .end local v7    # "$i$f$map":I
    .local v19, "$i$f$map":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getChance()I

    move-result v7

    move-object/from16 v20, v9

    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v20, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v10

    .end local v10    # "$i$f$mapTo":I
    .local v21, "$i$f$mapTo":I
    const-string v10, "Lv "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, "-"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " \u00b7 "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "%"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 620
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getSpecies()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprite(I)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 621
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getCaught()Z

    move-result v7

    .line 617
    invoke-direct {v15, v1, v2, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchRow;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getSpecies()I

    move-result v7

    invoke-static {v15, v7}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->pokemon(Ljava/lang/Object;I)V

    .line 622
    nop

    .line 902
    .end local v13    # "encounter":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;
    .end local v14    # "$i$a$-map-CloverTrackingView$drawEncounterPanel$1":I
    invoke-interface {v8, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v6, v18

    move/from16 v7, v19

    move-object/from16 v9, v20

    move/from16 v10, v21

    goto/16 :goto_0

    .line 903
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    .end local v16    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v17    # "list":Ljava/util/List;
    .end local v18    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$map":I
    .end local v20    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$mapTo":I
    .restart local v1    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v2    # "list":Ljava/util/List;
    .restart local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v7    # "$i$f$map":I
    .restart local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v10    # "$i$f$mapTo":I
    :cond_4
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    .end local v1    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v2    # "list":Ljava/util/List;
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo":I
    .restart local v16    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .restart local v17    # "list":Ljava/util/List;
    move-object v1, v8

    check-cast v1, Ljava/util/List;

    .line 900
    nop

    .line 616
    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map":I
    move-object/from16 v2, p1

    invoke-virtual {v3, v2, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/String;Ljava/util/List;)V

    .line 624
    return-void
.end method

.method private final drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 8
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 375
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 376
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 377
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    const/high16 v0, 0x41900000    # 18.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const-string v4, "Pok\u00e9mon Clover"

    invoke-virtual {p1, v4, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 380
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 381
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 382
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    if-eqz p2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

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

    .line 383
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 384
    if-eqz p2, :cond_2

    .line 385
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x333334

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 386
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v4

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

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

    const/high16 v2, 0x42900000    # 72.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v2

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 387
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 388
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 389
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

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

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v0

    sub-float/2addr v2, v0

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 390
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 393
    :cond_2
    return-void
.end method

.method private final drawHiddenItems(Landroid/graphics/Canvas;FFF)V
    .locals 18
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "mapLeft"    # F
    .param p3, "mapTop"    # F
    .param p4, "scale"    # F

    .line 540
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 541
    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v1, v1, p4

    .line 542
    .local v1, "tileSize":F
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 876
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 877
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v11, 0x0

    .line 542
    .local v11, "$i$a$-filter-CloverTrackingView$drawHiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 877
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v11    # "$i$a$-filter-CloverTrackingView$drawHiddenItems$1":I
    if-eqz v10, :cond_1

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 878
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 876
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 542
    move-object v2, v5

    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 879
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

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v7, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v8, 0x0

    .line 543
    .local v8, "$i$a$-forEach-CloverTrackingView$drawHiddenItems$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getX()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f000000    # 0.5f

    add-float/2addr v9, v10

    mul-float/2addr v9, v1

    add-float v9, p2, v9

    .line 544
    .local v9, "centerX":F
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getY()I

    move-result v11

    int-to-float v11, v11

    add-float/2addr v11, v10

    mul-float/2addr v11, v1

    add-float v10, p3, v11

    .line 545
    .local v10, "centerY":F
    const/high16 v11, 0x3fc00000    # 1.5f

    mul-float/2addr v11, v1

    .line 546
    .local v11, "markerSize":F
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v12, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 547
    nop

    .line 548
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->hiddenItemIcon:Landroid/graphics/Bitmap;

    .line 549
    nop

    .line 550
    new-instance v13, Landroid/graphics/RectF;

    const/high16 v14, 0x40000000    # 2.0f

    div-float v15, v11, v14

    sub-float v15, v9, v15

    div-float v16, v11, v14

    sub-float v4, v10, v16

    div-float v16, v11, v14

    move/from16 v17, v1

    .end local v1    # "tileSize":F
    .local v17, "tileSize":F
    add-float v1, v9, v16

    div-float v14, v11, v14

    add-float/2addr v14, v10

    invoke-direct {v13, v15, v4, v1, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 551
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    .line 547
    const/4 v4, 0x0

    move-object/from16 v14, p1

    invoke-virtual {v14, v12, v4, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 553
    nop

    .line 879
    .end local v7    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v8    # "$i$a$-forEach-CloverTrackingView$drawHiddenItems$2":I
    .end local v9    # "centerX":F
    .end local v10    # "centerY":F
    .end local v11    # "markerSize":F
    move/from16 v1, v17

    const/4 v4, 0x1

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 880
    .end local v17    # "tileSize":F
    .restart local v1    # "tileSize":F
    :cond_3
    nop

    .line 554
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

    .line 557
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "show_pickup_items"

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 558
    .local v1, "showPickups":Z
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "show_hidden_items"

    invoke-virtual {v2, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 559
    .local v2, "showHidden":Z
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 881
    .local v4, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 882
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

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v12, 0x0

    .line 560
    .local v12, "$i$a$-filter-CloverTrackingView$drawItemPulses$items$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v13

    const-string v14, "pickup"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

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

    .line 882
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v12    # "$i$a$-filter-CloverTrackingView$drawItemPulses$items$1":I
    :goto_1
    if-eqz v13, :cond_0

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 883
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v5, v6

    check-cast v5, Ljava/util/List;

    .line 881
    nop

    .line 559
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 562
    .local v3, "items":Ljava/util/List;
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    return-void

    .line 563
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x4b0

    rem-long/2addr v4, v6

    long-to-float v4, v4

    const/high16 v5, 0x44960000    # 1200.0f

    div-float/2addr v4, v5

    .line 564
    .local v4, "phase":F
    const/high16 v5, 0x41800000    # 16.0f

    mul-float v5, v5, p4

    .line 565
    .local v5, "tileSize":F
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 566
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float v8, v8, p4

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 567
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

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

    .line 568
    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v4

    const v7, 0x3f147ae1    # 0.58f

    add-float/2addr v6, v7

    mul-float/2addr v6, v5

    .line 569
    .local v6, "radius":F
    move-object v7, v3

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 884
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

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v12, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v13, 0x0

    .line 570
    .local v13, "$i$a$-forEach-CloverTrackingView$drawItemPulses$1":I
    nop

    .line 571
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getX()I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, 0x3f000000    # 0.5f

    add-float/2addr v14, v15

    mul-float/2addr v14, v5

    add-float v14, p2, v14

    .line 572
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getY()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v10, v15

    mul-float/2addr v10, v5

    add-float v10, p3, v10

    .line 573
    nop

    .line 574
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    .line 570
    move/from16 v16, v1

    move-object/from16 v1, p1

    .end local v1    # "showPickups":Z
    .local v16, "showPickups":Z
    invoke-virtual {v1, v14, v10, v6, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 576
    nop

    .line 884
    .end local v12    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v13    # "$i$a$-forEach-CloverTrackingView$drawItemPulses$1":I
    move/from16 v1, v16

    const/16 v10, 0xff

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 885
    .end local v16    # "showPickups":Z
    .restart local v1    # "showPickups":Z
    :cond_6
    nop

    .line 577
    .end local v7    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$forEach":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 578
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v8, 0xff

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 579
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 580
    const-wide/16 v7, 0x21

    invoke-virtual {v0, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidateDelayed(J)V

    .line 581
    return-void
.end method

.method private final drawMapItemCount(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 29
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 584
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 886
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 887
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

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v10, 0x0

    .line 584
    .local v10, "$i$a$-filter-CloverTrackingView$drawMapItemCount$fieldItems$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "pickup"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 887
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v10    # "$i$a$-filter-CloverTrackingView$drawMapItemCount$fieldItems$1":I
    if-eqz v9, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 888
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    check-cast v4, Ljava/util/List;

    .line 886
    nop

    .line 584
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    move-object v2, v4

    .line 585
    .local v2, "fieldItems":Ljava/util/List;
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 889
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 890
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

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v11, 0x0

    .line 585
    .local v11, "$i$a$-filter-CloverTrackingView$drawMapItemCount$hiddenItems$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v12

    const-string v13, "hidden"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    .line 890
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v11    # "$i$a$-filter-CloverTrackingView$drawMapItemCount$hiddenItems$1":I
    if-eqz v10, :cond_2

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 891
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 889
    nop

    .line 585
    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    move-object v3, v5

    .line 586
    .local v3, "hiddenItems":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    return-void

    .line 587
    :cond_4
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 892
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v4

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 893
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 894
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v13, 0x0

    .line 587
    .local v13, "$i$a$-map-CloverTrackingView$drawMapItemCount$visibleNames$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v12

    .line 894
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v13    # "$i$a$-map-CloverTrackingView$drawMapItemCount$visibleNames$1":I
    invoke-interface {v6, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 895
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v6, Ljava/util/List;

    .line 892
    nop

    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    check-cast v6, Ljava/lang/Iterable;

    .line 587
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    .line 588
    .local v4, "visibleNames":Ljava/util/List;
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 896
    .local v6, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v5, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(I)V

    move-object v7, v8

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .restart local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 897
    .restart local v9    # "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 898
    .restart local v11    # "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .restart local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v13, 0x0

    .line 588
    .local v13, "$i$a$-map-CloverTrackingView$drawMapItemCount$hiddenNames$1":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getName()Ljava/lang/String;

    move-result-object v12

    .line 898
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v13    # "$i$a$-map-CloverTrackingView$drawMapItemCount$hiddenNames$1":I
    invoke-interface {v7, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 899
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v7, Ljava/util/List;

    .line 896
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v7, Ljava/lang/Iterable;

    .line 588
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    .line 589
    .local v5, "hiddenNames":Ljava/util/List;
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 590
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 591
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 592
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v7, 0x40400000    # 3.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v8

    const/high16 v9, -0x1000000

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v10, v8, v9}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 593
    const/high16 v6, 0x42b00000    # 88.0f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v6

    .line 594
    .local v6, "lineY":F
    move-object v7, v2

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    const-string v9, " Unclaimed"

    const-string v10, "Item"

    const-string v11, "Items"

    const-string v12, ""

    const/4 v13, 0x1

    const-string v14, "  \u00b7  "

    const-string v15, ", "

    const/4 v8, 0x3

    const/16 v16, 0x0

    if-nez v7, :cond_b

    .line 595
    move-object v7, v4

    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v7, v8}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v7

    move-object/from16 v17, v7

    check-cast v17, Ljava/lang/Iterable;

    move-object/from16 v18, v15

    check-cast v18, Ljava/lang/CharSequence;

    const/16 v24, 0x3e

    const/16 v25, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v17 .. v25}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v17, v7

    .line 861
    .local v17, "p0":Ljava/lang/String;
    const/16 v18, 0x0

    .local v18, "$i$f$drawMapItemCount$stub_for_inlining$30":I
    const/16 v19, 0x0

    .line 595
    .local v19, "$i$a$-takeIf-CloverTrackingView$drawMapItemCount$names$1":I
    move-object/from16 v20, v17

    check-cast v20, Ljava/lang/CharSequence;

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v20

    .end local v17    # "p0":Ljava/lang/String;
    .end local v18    # "$i$f$drawMapItemCount$stub_for_inlining$30":I
    .end local v19    # "$i$a$-takeIf-CloverTrackingView$drawMapItemCount$names$1":I
    if-nez v20, :cond_7

    goto :goto_4

    :cond_7
    move-object/from16 v7, v16

    :goto_4
    if-eqz v7, :cond_8

    .line 861
    .local v7, "it":Ljava/lang/String;
    const/16 v17, 0x0

    .line 595
    .local v17, "$i$a$-let-CloverTrackingView$drawMapItemCount$names$2":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .end local v7    # "it":Ljava/lang/String;
    .end local v17    # "$i$a$-let-CloverTrackingView$drawMapItemCount$names$2":I
    goto :goto_5

    :cond_8
    move-object/from16 v7, v16

    :goto_5
    if-nez v7, :cond_9

    move-object v7, v12

    .line 596
    .local v7, "names":Ljava/lang/String;
    :cond_9
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    move-object/from16 v17, v4

    .end local v4    # "visibleNames":Ljava/util/List;
    .local v17, "visibleNames":Ljava/util/List;
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ne v4, v13, :cond_a

    move-object v4, v10

    goto :goto_6

    :cond_a
    move-object v4, v11

    :goto_6
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, " Field "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v13

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v13, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 597
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v6, v4

    goto :goto_7

    .line 594
    .end local v7    # "names":Ljava/lang/String;
    .end local v17    # "visibleNames":Ljava/util/List;
    .restart local v4    # "visibleNames":Ljava/util/List;
    :cond_b
    move-object/from16 v17, v4

    .line 599
    .end local v4    # "visibleNames":Ljava/util/List;
    .restart local v17    # "visibleNames":Ljava/util/List;
    :goto_7
    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    .line 600
    move-object v4, v5

    check-cast v4, Ljava/lang/Iterable;

    const/4 v7, 0x3

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    move-object/from16 v20, v4

    check-cast v20, Ljava/lang/Iterable;

    move-object/from16 v21, v15

    check-cast v21, Ljava/lang/CharSequence;

    const/16 v27, 0x3e

    const/16 v28, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v20 .. v28}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    move-object v7, v4

    .line 861
    .local v7, "p0":Ljava/lang/String;
    const/4 v8, 0x0

    .local v8, "$i$f$drawMapItemCount$stub_for_inlining$32":I
    const/4 v13, 0x0

    .line 600
    .local v13, "$i$a$-takeIf-CloverTrackingView$drawMapItemCount$names$3":I
    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v15}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v15

    .end local v7    # "p0":Ljava/lang/String;
    .end local v8    # "$i$f$drawMapItemCount$stub_for_inlining$32":I
    .end local v13    # "$i$a$-takeIf-CloverTrackingView$drawMapItemCount$names$3":I
    if-nez v15, :cond_c

    goto :goto_8

    :cond_c
    move-object/from16 v4, v16

    :goto_8
    if-eqz v4, :cond_d

    .line 861
    .local v4, "it":Ljava/lang/String;
    const/4 v7, 0x0

    .line 600
    .local v7, "$i$a$-let-CloverTrackingView$drawMapItemCount$names$4":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    .end local v4    # "it":Ljava/lang/String;
    .end local v7    # "$i$a$-let-CloverTrackingView$drawMapItemCount$names$4":I
    :cond_d
    if-nez v16, :cond_e

    goto :goto_9

    :cond_e
    move-object/from16 v12, v16

    :goto_9
    move-object v4, v12

    .line 601
    .local v4, "names":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    const/4 v12, 0x1

    if-ne v8, v12, :cond_f

    goto :goto_a

    :cond_f
    move-object v10, v11

    :goto_a
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " Hidden "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v8

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v6, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 603
    .end local v4    # "names":Ljava/lang/String;
    :cond_10
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 604
    return-void
.end method

.method private final drawMissingMap(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V
    .locals 4
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 627
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xa0

    const/16 v2, 0xaa

    const/16 v3, 0x9b

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 628
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 629
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No asset for map_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x430e0000    # 142.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 630
    return-void
.end method

.method private final drawOverworldSprites(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;Ljava/util/List;FFF)V
    .locals 23
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p3, "objectLayer"    # Landroid/graphics/Bitmap;
    .param p4, "currentSprites"    # Ljava/util/List;
    .param p5, "mapLeft"    # F
    .param p6, "mapTop"    # F
    .param p7, "scale"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 406
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz p3, :cond_7

    .line 407
    move-object/from16 v4, p4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 862
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 863
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_0
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v11, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v12, 0x0

    .line 408
    .local v12, "$i$a$-filter-CloverTrackingView$drawOverworldSprites$sprites$1":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v13

    if-nez v13, :cond_5

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v13

    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v13, v14, :cond_3

    .line 409
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v14

    move-object/from16 v15, p2

    invoke-virtual {v13, v15, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;->find(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    move-result-object v13

    if-eqz v13, :cond_2

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    const/4 v14, 0x0

    .line 410
    .local v14, "$i$a$-let-CloverTrackingView$drawOverworldSprites$sprites$1$1":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->isScriptPlaceholder()Z

    move-result v16

    if-nez v16, :cond_1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getFlag()I

    move-result v3

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->orFalse(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;I)Z

    move-result v2

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 409
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .end local v14    # "$i$a$-let-CloverTrackingView$drawOverworldSprites$sprites$1$1":I
    :goto_1
    nop

    .line 411
    nop

    .line 409
    if-nez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_4

    goto :goto_3

    .line 408
    :cond_3
    move-object/from16 v15, p2

    .line 409
    :cond_4
    const/4 v2, 0x0

    goto :goto_4

    .line 408
    :cond_5
    move-object/from16 v15, p2

    .line 409
    :goto_3
    const/4 v2, 0x1

    .line 411
    :goto_4
    nop

    .line 863
    .end local v11    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v12    # "$i$a$-filter-CloverTrackingView$drawOverworldSprites$sprites$1":I
    if-eqz v2, :cond_0

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 864
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_6
    move-object/from16 v15, p2

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v2, v6

    check-cast v2, Ljava/util/List;

    .line 862
    nop

    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    goto :goto_5

    .line 413
    :cond_7
    move-object/from16 v15, p2

    move-object/from16 v2, p4

    .line 406
    :goto_5
    nop

    .line 414
    .local v2, "sprites":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 865
    .local v4, "$i$f$none":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_8

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    const/16 v16, 0x1

    goto :goto_6

    .line 866
    :cond_8
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v8, 0x0

    .local v8, "$i$f$drawOverworldSprites$stub_for_inlining$13":I
    const/4 v9, 0x0

    .line 414
    .local v9, "$i$a$-none-CloverTrackingView$drawOverworldSprites$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v7

    .line 866
    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v8    # "$i$f$drawOverworldSprites$stub_for_inlining$13":I
    .end local v9    # "$i$a$-none-CloverTrackingView$drawOverworldSprites$1":I
    if-eqz v7, :cond_9

    const/16 v16, 0x0

    goto :goto_6

    .line 867
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_a
    const/16 v16, 0x1

    .line 414
    .end local v3    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$none":I
    :goto_6
    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x3f000000    # 0.5f

    if-eqz v16, :cond_b

    .line 415
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xa6

    const/16 v7, 0xff

    const/16 v8, 0x58

    invoke-static {v8, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 416
    nop

    .line 417
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v4

    mul-float/2addr v5, v3

    mul-float v5, v5, p7

    add-float v5, p5, v5

    .line 418
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v4

    mul-float/2addr v6, v3

    mul-float v6, v6, p7

    add-float v3, p6, v6

    .line 419
    const/high16 v4, 0x40a00000    # 5.0f

    mul-float v4, v4, p7

    .line 420
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    .line 416
    invoke-virtual {v1, v5, v3, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 422
    return-void

    .line 424
    :cond_b
    move-object v5, v2

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 868
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v9, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v10, 0x0

    .line 425
    .local v10, "$i$a$-forEach-CloverTrackingView$drawOverworldSprites$2":I
    mul-float v11, p7, v3

    .line 426
    .local v11, "tileSize":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v12

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float v12, v12, p7

    .line 427
    .local v12, "spriteWidth":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float v13, v13, p7

    .line 428
    .local v13, "spriteHeight":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v14

    if-eqz v14, :cond_c

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v14

    goto :goto_8

    :cond_c
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v14

    .line 429
    .local v14, "spriteX":I
    :goto_8
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v16

    if-eqz v16, :cond_d

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v16

    goto :goto_9

    :cond_d
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v16

    :goto_9
    move/from16 v17, v16

    .line 430
    .local v17, "spriteY":I
    int-to-float v3, v14

    add-float/2addr v3, v4

    mul-float/2addr v3, v11

    add-float v3, p5, v3

    .line 431
    .local v3, "centerX":F
    move/from16 v4, v17

    move-object/from16 v17, v2

    .end local v2    # "sprites":Ljava/util/List;
    .local v4, "spriteY":I
    .local v17, "sprites":Ljava/util/List;
    int-to-float v2, v4

    const/high16 v18, 0x3f800000    # 1.0f

    add-float v2, v2, v18

    mul-float/2addr v2, v11

    add-float v2, p6, v2

    .line 432
    .local v2, "feetY":F
    move/from16 v18, v4

    .end local v4    # "spriteY":I
    .local v18, "spriteY":I
    new-instance v4, Landroid/graphics/RectF;

    .line 433
    const/high16 v19, 0x40000000    # 2.0f

    div-float v20, v12, v19

    move-object/from16 v21, v5

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v21, "$this$forEach$iv":Ljava/lang/Iterable;
    sub-float v5, v3, v20

    .line 434
    move/from16 v20, v6

    .end local v6    # "$i$f$forEach":I
    .local v20, "$i$f$forEach":I
    sub-float v6, v2, v13

    .line 435
    div-float v19, v12, v19

    move-object/from16 v22, v7

    add-float v7, v3, v19

    .line 436
    nop

    .line 432
    invoke-direct {v4, v5, v6, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 438
    .local v4, "destination":Landroid/graphics/RectF;
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 439
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v5

    const/4 v7, 0x0

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v7, v4, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 440
    nop

    .line 868
    .end local v2    # "feetY":F
    .end local v3    # "centerX":F
    .end local v4    # "destination":Landroid/graphics/RectF;
    .end local v9    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v10    # "$i$a$-forEach-CloverTrackingView$drawOverworldSprites$2":I
    .end local v11    # "tileSize":F
    .end local v12    # "spriteWidth":F
    .end local v13    # "spriteHeight":F
    .end local v14    # "spriteX":I
    .end local v18    # "spriteY":I
    move-object/from16 v2, v17

    move/from16 v6, v20

    move-object/from16 v5, v21

    move-object/from16 v7, v22

    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x3f000000    # 0.5f

    .end local v8    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_7

    .line 869
    .end local v17    # "sprites":Ljava/util/List;
    .end local v20    # "$i$f$forEach":I
    .end local v21    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v2, "sprites":Ljava/util/List;
    .restart local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$forEach":I
    :cond_e
    nop

    .line 441
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    return-void
.end method

.method private final drawRomObjectLayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILjava/util/List;FFF)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p3, "baseMap"    # Landroid/graphics/Bitmap;
    .param p4, "layer"    # Landroid/graphics/Bitmap;
    .param p5, "layerLeft"    # I
    .param p6, "layerTop"    # I
    .param p7, "currentSprites"    # Ljava/util/List;
    .param p8, "mapLeft"    # F
    .param p9, "mapTop"    # F
    .param p10, "scale"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "II",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;FFF)V"
        }
    .end annotation

    .line 455
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    move/from16 v11, p5

    move/from16 v12, p6

    if-nez v10, :cond_0

    return-void

    .line 456
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    .line 457
    int-to-float v1, v11

    mul-float v1, v1, p10

    add-float v1, p8, v1

    .line 458
    int-to-float v2, v12

    mul-float v2, v2, p10

    add-float v2, p9, v2

    .line 459
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    add-int/2addr v3, v11

    int-to-float v3, v3

    mul-float v3, v3, p10

    add-float v3, p8, v3

    .line 460
    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    add-int/2addr v4, v12

    int-to-float v4, v4

    mul-float v4, v4, p10

    add-float v4, p9, v4

    .line 456
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v13, v0

    .line 462
    .local v13, "destination":Landroid/graphics/RectF;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 463
    const/4 v0, 0x0

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v10, v0, v13, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 468
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

    invoke-virtual {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;->objects(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 469
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 470
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 471
    move-object v14, v0

    .local v14, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v15, 0x0

    .line 870
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    .local v18, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    const/16 v19, 0x0

    .line 471
    .local v19, "$i$a$-forEach-CloverTrackingView$drawRomObjectLayer$2":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, v18

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->restoreObjectFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;FFF)V

    .line 870
    .end local v18    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .end local v19    # "$i$a$-forEach-CloverTrackingView$drawRomObjectLayer$2":I
    nop

    .end local v17    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 871
    :cond_1
    nop

    .line 473
    .end local v14    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v15    # "$i$f$forEach":I
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "show_pickup_items"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->boolean(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v14

    .line 474
    .local v14, "showPickups":Z
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v15

    .line 475
    .local v15, "unclaimed":Ljava/util/Set;
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItems:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 476
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda1;-><init>(ZLjava/util/Set;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 477
    nop

    .local v0, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v1, 0x0

    .line 872
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v4, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v5, 0x0

    .line 478
    .local v5, "$i$a$-forEach-CloverTrackingView$drawRomObjectLayer$4":I
    new-instance v6, Landroid/graphics/Rect;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getX()I

    move-result v16

    move-object/from16 v17, v0

    .end local v0    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v17, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    mul-int/lit8 v0, v16, 0x10

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getY()I

    move-result v16

    move/from16 v18, v1

    .end local v1    # "$i$f$forEach":I
    .local v18, "$i$f$forEach":I
    mul-int/lit8 v1, v16, 0x10

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getX()I

    move-result v16

    mul-int/lit8 v16, v16, 0x10

    move-object/from16 v19, v2

    add-int/lit8 v2, v16, 0x10

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getY()I

    move-result v16

    mul-int/lit8 v16, v16, 0x10

    move-object/from16 v20, v3

    .end local v3    # "element$iv":Ljava/lang/Object;
    .local v20, "element$iv":Ljava/lang/Object;
    add-int/lit8 v3, v16, 0x10

    invoke-direct {v6, v0, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v0, v6

    .line 479
    .local v0, "source":Landroid/graphics/Rect;
    new-instance v1, Landroid/graphics/RectF;

    .line 480
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float v2, v2, p10

    add-float v2, p8, v2

    .line 481
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float v3, v3, p10

    add-float v3, p9, v3

    .line 482
    iget v6, v0, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    mul-float v6, v6, p10

    add-float v6, p8, v6

    .line 483
    move-object/from16 v16, v4

    .end local v4    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .local v16, "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    mul-float v4, v4, p10

    add-float v4, p9, v4

    .line 479
    invoke-direct {v1, v2, v3, v6, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 485
    .local v1, "tile":Landroid/graphics/RectF;
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v6, p3

    invoke-virtual {v8, v6, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 486
    nop

    .line 872
    .end local v0    # "source":Landroid/graphics/Rect;
    .end local v1    # "tile":Landroid/graphics/RectF;
    .end local v5    # "$i$a$-forEach-CloverTrackingView$drawRomObjectLayer$4":I
    .end local v16    # "item":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    move-object/from16 v0, v17

    move/from16 v1, v18

    move-object/from16 v2, v19

    .end local v20    # "element$iv":Ljava/lang/Object;
    goto :goto_1

    .line 873
    .end local v17    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v18    # "$i$f$forEach":I
    .local v0, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v1, "$i$f$forEach":I
    :cond_2
    move-object/from16 v6, p3

    move-object/from16 v17, v0

    move/from16 v18, v1

    .line 491
    .end local v0    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v1    # "$i$f$forEach":I
    move-object/from16 v0, p7

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda2;-><init>()V

    .line 492
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 493
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v1, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 494
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$drawRomObjectLayer$7;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$drawRomObjectLayer$7;

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->distinctBy(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 495
    move-object/from16 v16, v0

    .local v16, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/16 v17, 0x0

    .line 874
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_2
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element$iv":Ljava/lang/Object;
    move-object/from16 v20, v19

    check-cast v20, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    .local v20, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    const/16 v21, 0x0

    .line 496
    .local v21, "$i$a$-forEach-CloverTrackingView$drawRomObjectLayer$8":I
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, v20

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->restoreObjectFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;FFF)V

    .line 497
    nop

    .line 874
    .end local v20    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .end local v21    # "$i$a$-forEach-CloverTrackingView$drawRomObjectLayer$8":I
    move-object/from16 v6, p3

    .end local v19    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 875
    :cond_3
    nop

    .line 498
    .end local v16    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v17    # "$i$f$forEach":I
    return-void
.end method

.method private static final drawRomObjectLayer$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;)Z
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 470
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->isScriptPlaceholder()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getFlag()I

    move-result v0

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getFlag()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->orFalse(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;I)Z

    move-result v0

    if-eqz v0, :cond_0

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

.method private static final drawRomObjectLayer$lambda$17(ZLjava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;)Z
    .locals 2
    .param p0, "$showPickups"    # Z
    .param p1, "$unclaimed"    # Ljava/util/Set;
    .param p2, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 476
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pickup"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$19(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 492
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final drawRomObjectLayer$lambda$20(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;
    .param p1, "$current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 493
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapObjectCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectCatalog;->find(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;

    move-result-object v0

    return-object v0
.end method

.method private final drawTypeChip(Landroid/graphics/Canvas;IFF)F
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "type"    # I
    .param p3, "left"    # F
    .param p4, "top"    # F

    .line 681
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->typeName(I)Ljava/lang/String;

    move-result-object v0

    .line 682
    .local v0, "text":Ljava/lang/String;
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 683
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 684
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v2, 0x41c00000    # 24.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v1, v2

    .line 685
    .local v1, "width":F
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->typeColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 686
    new-instance v2, Landroid/graphics/RectF;

    add-float v3, p3, v1

    const/high16 v4, 0x42080000    # 34.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v4, p4

    invoke-direct {v2, p3, p4, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x41880000    # 17.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v4

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 687
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 688
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 689
    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    add-float/2addr v2, p3

    const/high16 v3, 0x41b80000    # 23.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v3

    add-float/2addr v3, p4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 690
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 691
    return v1
.end method

.method private final drawWaiting(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .line 633
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 634
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 635
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 636
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 637
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const-string v5, "Waiting for game"

    invoke-virtual {p1, v5, v0, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 638
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 639
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sp(F)F

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 640
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v3, 0xa0

    const/16 v4, 0xaa

    const/16 v5, 0x9b

    invoke-static {v5, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 641
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v1

    add-float/2addr v3, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const-string v2, "The live map will open when you can move."

    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 642
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 643
    return-void
.end method

.method private final drawWrappedText(Landroid/graphics/Canvas;Ljava/lang/String;FFFFI)V
    .locals 15
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "text"    # Ljava/lang/String;
    .param p3, "left"    # F
    .param p4, "top"    # F
    .param p5, "maxWidth"    # F
    .param p6, "lineHeight"    # F
    .param p7, "maxLines"    # I

    .line 663
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p7

    move-object/from16 v4, p2

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Lkotlin/text/Regex;

    const-string v6, "\\s+"

    invoke-direct {v5, v6}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v6, " "

    invoke-virtual {v5, v4, v6}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v4, 0x1

    new-array v8, v4, [C

    const/4 v5, 0x0

    const/16 v9, 0x20

    aput-char v9, v8, v5

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 664
    .local v7, "words":Ljava/util/List;
    const-string v8, ""

    .line 665
    .local v8, "line":Ljava/lang/String;
    move/from16 v9, p4

    .line 666
    .local v9, "y":F
    const/4 v10, 0x0

    .line 667
    .local v10, "lines":I
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 668
    .local v12, "word":Ljava/lang/String;
    move-object v13, v8

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-nez v13, :cond_0

    move v13, v4

    goto :goto_1

    :cond_0
    move v13, v5

    :goto_1
    if-eqz v13, :cond_1

    move-object v13, v12

    goto :goto_2

    :cond_1
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 669
    .local v13, "candidate":Ljava/lang/String;
    :goto_2
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    cmpl-float v14, v14, p5

    if-lez v14, :cond_4

    move-object v14, v8

    check-cast v14, Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    move-result v14

    if-lez v14, :cond_2

    move v14, v4

    goto :goto_3

    :cond_2
    move v14, v5

    :goto_3
    if-eqz v14, :cond_4

    .line 670
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v2, v9, v14}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 671
    add-int/lit8 v10, v10, 0x1

    .line 672
    if-lt v10, v3, :cond_3

    return-void

    .line 673
    :cond_3
    add-float v9, v9, p6

    .line 674
    move-object v8, v12

    goto :goto_0

    .line 675
    :cond_4
    move-object v8, v13

    .end local v12    # "word":Ljava/lang/String;
    .end local v13    # "candidate":Ljava/lang/String;
    goto :goto_0

    .line 677
    :cond_5
    move-object v6, v8

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-lez v6, :cond_6

    goto :goto_4

    :cond_6
    move v4, v5

    :goto_4
    if-eqz v4, :cond_7

    if-ge v10, v3, :cond_7

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v2, v9, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 678
    :cond_7
    return-void
.end method

.method private final effectiveness(II)F
    .locals 37
    .param p1, "attack"    # I
    .param p2, "defense"    # I

    .line 784
    const/4 v0, 0x6

    .line 788
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 784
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

    const/16 v21, 0x11

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v0, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v23

    const/16 v24, 0x5

    .line 787
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 784
    aput-object v23, v2, v24

    invoke-static {v2}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 785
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

    .line 787
    :cond_0
    const/16 v7, 0x2e

    new-array v14, v7, [Lkotlin/Pair;

    invoke-static {v8, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v27

    aput-object v27, v14, v3

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v27

    const/16 v26, 0x1

    aput-object v27, v14, v26

    invoke-static {v8, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v27

    const/16 v23, 0x2

    aput-object v27, v14, v23

    const/16 v27, 0xf

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v8, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v25, 0x3

    aput-object v7, v14, v25

    invoke-static {v8, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v22, 0x4

    aput-object v7, v14, v22

    .line 788
    invoke-static {v15, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    aput-object v7, v14, v24

    .line 787
    nop

    .line 788
    invoke-static {v15, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/16 v20, 0x6

    aput-object v7, v14, v20

    .line 787
    nop

    .line 788
    const/16 v7, 0xc

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v15, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v18, 0x7

    aput-object v3, v14, v18

    .line 787
    nop

    .line 789
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v10, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v16, 0x8

    aput-object v3, v14, v16

    .line 787
    nop

    .line 790
    invoke-static {v11, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v29, 0x9

    aput-object v3, v14, v29

    .line 787
    nop

    .line 790
    invoke-static {v11, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v30, 0xa

    aput-object v3, v14, v30

    .line 787
    nop

    .line 790
    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v31, 0xb

    aput-object v3, v14, v31

    .line 787
    nop

    .line 790
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v11, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v14, v7

    .line 787
    nop

    .line 790
    invoke-static {v11, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v14, v17

    .line 787
    nop

    .line 791
    invoke-static {v9, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v14, v19

    .line 787
    nop

    .line 791
    invoke-static {v9, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v14, v27

    .line 787
    nop

    .line 791
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v32, 0x10

    aput-object v3, v14, v32

    .line 787
    nop

    .line 791
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v9, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v14, v21

    .line 787
    nop

    .line 792
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v33, 0x12

    aput-object v3, v14, v33

    .line 787
    nop

    .line 792
    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v34, 0x13

    aput-object v3, v14, v34

    .line 787
    nop

    .line 792
    invoke-static {v1, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v35, 0x14

    aput-object v3, v14, v35

    .line 787
    nop

    .line 793
    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v36, 0x15

    aput-object v3, v14, v36

    .line 787
    nop

    .line 793
    invoke-static {v6, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v36, 0x16

    aput-object v3, v14, v36

    .line 787
    nop

    .line 794
    invoke-static {v12, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v36, 0x17

    aput-object v3, v14, v36

    .line 787
    nop

    .line 794
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v12, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v36, 0x18

    aput-object v3, v14, v36

    .line 787
    nop

    .line 795
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v36, 0x19

    aput-object v3, v14, v36

    .line 787
    nop

    .line 795
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v36, 0x1a

    aput-object v3, v14, v36

    .line 787
    nop

    .line 795
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v36, v2

    .end local v2    # "immune":Ljava/util/Set;
    .local v36, "immune":Ljava/util/Set;
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x1b

    aput-object v2, v14, v3

    .line 787
    nop

    .line 795
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x1c

    aput-object v2, v14, v3

    .line 787
    nop

    .line 796
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x1d

    aput-object v2, v14, v3

    .line 787
    nop

    .line 796
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x1e

    aput-object v2, v14, v3

    .line 787
    nop

    .line 796
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x1f

    aput-object v2, v14, v3

    .line 787
    nop

    .line 797
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x20

    aput-object v2, v14, v3

    .line 787
    nop

    .line 797
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x21

    aput-object v2, v14, v3

    .line 787
    nop

    .line 797
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x22

    aput-object v2, v14, v3

    .line 787
    nop

    .line 798
    invoke-static {v5, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x23

    aput-object v2, v14, v3

    .line 787
    nop

    .line 798
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v5, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x24

    aput-object v2, v14, v3

    .line 787
    nop

    .line 799
    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x25

    aput-object v2, v14, v3

    .line 787
    nop

    .line 799
    invoke-static {v0, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x26

    aput-object v2, v14, v3

    .line 787
    nop

    .line 800
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x27

    aput-object v2, v14, v3

    .line 787
    nop

    .line 800
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x28

    aput-object v2, v14, v3

    .line 787
    nop

    .line 800
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x29

    aput-object v2, v14, v3

    .line 787
    nop

    .line 800
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x2a

    aput-object v2, v14, v3

    .line 787
    nop

    .line 801
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x2b

    aput-object v2, v14, v3

    .line 787
    nop

    .line 802
    invoke-static {v13, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x2c

    aput-object v2, v14, v3

    .line 787
    nop

    .line 802
    invoke-static {v13, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/16 v3, 0x2d

    aput-object v2, v14, v3

    .line 787
    nop

    .line 786
    invoke-static {v14}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    .line 804
    .local v2, "strong":Ljava/util/Set;
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v3, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/high16 v0, 0x40000000    # 2.0f

    return v0

    .line 806
    :cond_1
    const/16 v3, 0x39

    new-array v3, v3, [Lkotlin/Pair;

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/16 v28, 0x0

    aput-object v14, v3, v28

    invoke-static {v4, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x1

    aput-object v4, v3, v14

    .line 807
    invoke-static {v8, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x2

    aput-object v4, v3, v14

    .line 806
    nop

    .line 807
    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x3

    aput-object v4, v3, v14

    .line 806
    nop

    .line 807
    invoke-static {v8, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x4

    aput-object v4, v3, v14

    .line 806
    nop

    .line 807
    invoke-static {v8, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v24

    .line 806
    nop

    .line 808
    invoke-static {v15, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x6

    aput-object v4, v3, v14

    .line 806
    nop

    .line 808
    invoke-static {v15, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v14, 0x7

    aput-object v4, v3, v14

    .line 806
    nop

    .line 808
    invoke-static {v15, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v14, 0x8

    aput-object v4, v3, v14

    .line 806
    nop

    .line 809
    invoke-static {v10, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v29

    .line 806
    nop

    .line 809
    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v30

    .line 806
    nop

    .line 809
    invoke-static {v10, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v31

    .line 806
    nop

    .line 809
    invoke-static {v10, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v7

    .line 806
    nop

    .line 810
    invoke-static {v11, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v17

    .line 806
    nop

    .line 810
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v11, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v19

    .line 806
    nop

    .line 811
    invoke-static {v9, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v27

    .line 806
    nop

    .line 811
    invoke-static {v9, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v32

    .line 806
    nop

    .line 811
    invoke-static {v9, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v21

    .line 806
    nop

    .line 812
    invoke-static {v1, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v33

    .line 806
    nop

    .line 812
    invoke-static {v1, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v34

    .line 806
    nop

    .line 812
    invoke-static {v1, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v3, v35

    .line 806
    nop

    .line 812
    invoke-static {v1, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v11, 0x15

    aput-object v4, v3, v11

    .line 806
    nop

    .line 812
    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v11, 0x16

    aput-object v4, v3, v11

    .line 806
    nop

    .line 812
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v11, 0x17

    aput-object v4, v3, v11

    .line 806
    nop

    .line 813
    invoke-static {v6, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v11, 0x18

    aput-object v4, v3, v11

    .line 806
    nop

    .line 813
    invoke-static {v6, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x19

    aput-object v4, v3, v6

    .line 806
    nop

    .line 814
    invoke-static {v12, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x1a

    aput-object v4, v3, v6

    .line 806
    nop

    .line 814
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v12, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x1b

    aput-object v4, v3, v6

    .line 806
    nop

    .line 814
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v12, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x1c

    aput-object v4, v3, v6

    .line 806
    nop

    .line 814
    invoke-static {v12, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x1d

    aput-object v4, v3, v6

    .line 806
    nop

    .line 815
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x1e

    aput-object v4, v3, v6

    .line 806
    nop

    .line 815
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x1f

    aput-object v4, v3, v6

    .line 806
    nop

    .line 815
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x20

    aput-object v4, v3, v6

    .line 806
    nop

    .line 815
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x21

    aput-object v4, v3, v6

    .line 806
    nop

    .line 816
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x22

    aput-object v4, v3, v6

    .line 806
    nop

    .line 816
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x23

    aput-object v4, v3, v6

    .line 806
    nop

    .line 816
    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x24

    aput-object v4, v3, v6

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x25

    aput-object v4, v3, v6

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/16 v6, 0x26

    aput-object v4, v3, v6

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x27

    aput-object v1, v3, v4

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x28

    aput-object v1, v3, v4

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x29

    aput-object v1, v3, v4

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2a

    aput-object v1, v3, v4

    .line 806
    nop

    .line 817
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2b

    aput-object v1, v3, v4

    .line 806
    nop

    .line 818
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2c

    aput-object v1, v3, v4

    .line 806
    nop

    .line 818
    invoke-static {v5, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2d

    aput-object v1, v3, v4

    .line 806
    nop

    .line 818
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v5, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2e

    aput-object v1, v3, v4

    .line 806
    nop

    .line 819
    invoke-static {v0, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/16 v4, 0x2f

    aput-object v1, v3, v4

    .line 806
    nop

    .line 819
    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x30

    aput-object v0, v3, v1

    .line 806
    nop

    .line 820
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x31

    aput-object v0, v3, v1

    .line 806
    nop

    .line 820
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x32

    aput-object v0, v3, v1

    .line 806
    nop

    .line 820
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x33

    aput-object v0, v3, v1

    .line 806
    nop

    .line 820
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x34

    aput-object v0, v3, v1

    .line 806
    nop

    .line 821
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x35

    aput-object v0, v3, v1

    .line 806
    nop

    .line 822
    invoke-static {v13, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x36

    aput-object v0, v3, v1

    .line 806
    nop

    .line 822
    invoke-static {v13, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x37

    aput-object v0, v3, v1

    .line 806
    nop

    .line 822
    invoke-static {v13, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v1, 0x38

    aput-object v0, v3, v1

    .line 806
    nop

    .line 805
    invoke-static {v3}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 824
    .local v0, "resisted":Ljava/util/Set;
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/high16 v1, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_2
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_0
    return v1
.end method

.method private final loadMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/List;)Z
    .locals 11
    .param p1, "asset"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .param p2, "objectLayer"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .param p3, "current"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p4, "confirmedSprites"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)Z"
        }
    .end annotation

    .line 244
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;->getAssetPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    .line 245
    .local v1, "path":Ljava/lang/String;
    :goto_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;->getAssetPath()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v0

    .line 246
    .local v2, "objectPath":Ljava/lang/String;
    :goto_1
    const/4 v3, 0x0

    if-nez v1, :cond_2

    return v3

    .line 247
    :cond_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadedMapPath:Ljava/lang/String;

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadedObjectLayerPath:Ljava/lang/String;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_4

    .line 248
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v3, 0x0

    .line 249
    .local v3, "$i$a$-synchronized-CloverTrackingView$loadMap$1":I
    if-eqz p4, :cond_3

    move-object v4, p4

    .line 861
    .local v4, "it":Ljava/util/List;
    const/4 v6, 0x0

    .line 249
    .local v6, "$i$a$-let-CloverTrackingView$loadMap$1$1":I
    :try_start_0
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapSprites:Ljava/util/List;

    .end local v4    # "it":Ljava/util/List;
    .end local v6    # "$i$a$-let-CloverTrackingView$loadMap$1$1":I
    goto :goto_2

    .line 248
    .end local v3    # "$i$a$-synchronized-CloverTrackingView$loadMap$1":I
    :catchall_0
    move-exception v3

    goto :goto_3

    .line 250
    .restart local v3    # "$i$a$-synchronized-CloverTrackingView$loadMap$1":I
    :cond_3
    :goto_2
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 251
    nop

    .end local v3    # "$i$a$-synchronized-CloverTrackingView$loadMap$1":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    monitor-exit v0

    .line 252
    return v5

    .line 248
    :goto_3
    monitor-exit v0

    throw v3

    .line 254
    :cond_4
    nop

    .line 256
    nop

    .line 255
    :try_start_1
    sget-object v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "getContext(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v8, "games/pokemon_clover/"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v1, v8}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v6, v7, v8, v1}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 256
    if-eqz v4, :cond_5

    .line 255
    check-cast v4, Ljava/io/Closeable;
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    .line 256
    :try_start_2
    move-object v6, v4

    check-cast v6, Ljava/io/InputStream;

    .line 861
    .local v6, "p0":Ljava/io/InputStream;
    const/4 v7, 0x0

    .local v7, "$i$f$loadMap$stub_for_inlining$6":I
    const/4 v8, 0x0

    .line 256
    .local v8, "$i$a$-use-CloverTrackingView$loadMap$nextMap$1":I
    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .end local v6    # "p0":Ljava/io/InputStream;
    .end local v7    # "$i$f$loadMap$stub_for_inlining$6":I
    .end local v8    # "$i$a$-use-CloverTrackingView$loadMap$nextMap$1":I
    :try_start_3
    invoke-static {v4, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :catchall_1
    move-exception v6

    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "objectPath":Ljava/lang/String;
    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .end local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .end local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local p4    # "confirmedSprites":Ljava/util/List;
    :try_start_4
    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .restart local v1    # "path":Ljava/lang/String;
    .restart local v2    # "objectPath":Ljava/lang/String;
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .restart local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .restart local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local p4    # "confirmedSprites":Ljava/util/List;
    :catchall_2
    move-exception v7

    :try_start_5
    invoke-static {v4, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "objectPath":Ljava/lang/String;
    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .end local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .end local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local p4    # "confirmedSprites":Ljava/util/List;
    throw v7
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_0

    .restart local v1    # "path":Ljava/lang/String;
    .restart local v2    # "objectPath":Ljava/lang/String;
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .restart local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .restart local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local p4    # "confirmedSprites":Ljava/util/List;
    :cond_5
    move-object v9, v0

    goto :goto_4

    .line 257
    :catch_0
    move-exception v4

    .line 258
    .local v4, "<unused var>":Ljava/io/FileNotFoundException;
    move-object v9, v0

    .line 254
    .end local v4    # "<unused var>":Ljava/io/FileNotFoundException;
    :goto_4
    if-nez v9, :cond_6

    .line 259
    return v3

    .line 254
    :cond_6
    move-object v4, v9

    .line 260
    .local v4, "nextMap":Landroid/graphics/Bitmap;
    if-nez v2, :cond_7

    move-object v10, v0

    goto :goto_6

    .line 262
    :cond_7
    nop

    .line 261
    :try_start_6
    sget-object v6, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "getContext(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->assetPack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v9, "games/pokemon_clover/"

    check-cast v9, Ljava/lang/CharSequence;

    invoke-static {v2, v9}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v7, v8, v9, v2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v6

    .line 262
    if-eqz v6, :cond_8

    .line 261
    check-cast v6, Ljava/io/Closeable;
    :try_end_6
    .catch Ljava/io/FileNotFoundException; {:try_start_6 .. :try_end_6} :catch_1

    .line 262
    :try_start_7
    move-object v7, v6

    check-cast v7, Ljava/io/InputStream;

    .line 861
    .local v7, "p0":Ljava/io/InputStream;
    const/4 v8, 0x0

    .local v8, "$i$f$loadMap$stub_for_inlining$7":I
    const/4 v9, 0x0

    .line 262
    .local v9, "$i$a$-use-CloverTrackingView$loadMap$nextObjectLayer$1":I
    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .end local v7    # "p0":Ljava/io/InputStream;
    .end local v8    # "$i$f$loadMap$stub_for_inlining$7":I
    .end local v9    # "$i$a$-use-CloverTrackingView$loadMap$nextObjectLayer$1":I
    :try_start_8
    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_8
    .catch Ljava/io/FileNotFoundException; {:try_start_8 .. :try_end_8} :catch_1

    goto :goto_5

    :catchall_3
    move-exception v7

    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "objectPath":Ljava/lang/String;
    .end local v4    # "nextMap":Landroid/graphics/Bitmap;
    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .end local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .end local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local p4    # "confirmedSprites":Ljava/util/List;
    :try_start_9
    throw v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .restart local v1    # "path":Ljava/lang/String;
    .restart local v2    # "objectPath":Ljava/lang/String;
    .restart local v4    # "nextMap":Landroid/graphics/Bitmap;
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .restart local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .restart local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local p4    # "confirmedSprites":Ljava/util/List;
    :catchall_4
    move-exception v8

    :try_start_a
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "objectPath":Ljava/lang/String;
    .end local v4    # "nextMap":Landroid/graphics/Bitmap;
    .end local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .end local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .end local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local p4    # "confirmedSprites":Ljava/util/List;
    throw v8
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_a .. :try_end_a} :catch_1

    .restart local v1    # "path":Ljava/lang/String;
    .restart local v2    # "objectPath":Ljava/lang/String;
    .restart local v4    # "nextMap":Landroid/graphics/Bitmap;
    .restart local p1    # "asset":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;
    .restart local p2    # "objectLayer":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;
    .restart local p3    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local p4    # "confirmedSprites":Ljava/util/List;
    :cond_8
    move-object v10, v0

    goto :goto_5

    .line 263
    :catch_1
    move-exception v6

    .line 264
    .local v6, "<unused var>":Ljava/io/FileNotFoundException;
    move-object v10, v0

    .end local v6    # "<unused var>":Ljava/io/FileNotFoundException;
    :goto_5
    nop

    .line 260
    :goto_6
    move-object v6, v10

    .line 266
    .local v6, "nextObjectLayer":Landroid/graphics/Bitmap;
    const/4 v7, 0x0

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    .line 267
    iput v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    .line 268
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 273
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v7, 0x0

    .line 274
    .local v7, "$i$a$-synchronized-CloverTrackingView$loadMap$2":I
    :try_start_b
    iput-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 275
    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerBitmap:Landroid/graphics/Bitmap;

    .line 276
    if-eqz p2, :cond_9

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;->getLeft()I

    move-result v8

    goto :goto_7

    :cond_9
    move v8, v3

    :goto_7
    iput v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerLeft:I

    .line 277
    if-eqz p2, :cond_a

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;->getTop()I

    move-result v3

    :cond_a
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerTop:I

    .line 278
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadedMapPath:Ljava/lang/String;

    .line 279
    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadedObjectLayerPath:Ljava/lang/String;

    .line 280
    if-nez p4, :cond_b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    goto :goto_8

    :cond_b
    move-object v3, p4

    :goto_8
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapSprites:Ljava/util/List;

    .line 281
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 282
    nop

    .end local v7    # "$i$a$-synchronized-CloverTrackingView$loadMap$2":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 273
    monitor-exit v0

    .line 283
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->defaultMapZoom()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    .line 284
    return v5

    .line 273
    :catchall_5
    move-exception v3

    monitor-exit v0

    throw v3
.end method

.method private final mapViewMode()Ljava/lang/String;
    .locals 5

    .line 532
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pokemon_clover"

    const-string v4, "map_view_mode"

    invoke-virtual {v0, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 533
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 534
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 535
    nop

    .line 536
    nop

    .line 533
    const-string v2, "full"

    invoke-virtual {v0, v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 537
    :cond_0
    return-object v0
.end method

.method private final minimumMapZoom()F
    .locals 1

    .line 527
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private final orFalse(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;I)Z
    .locals 3
    .param p1, "$this$orFalse"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;
    .param p2, "flag"    # I

    .line 524
    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;->isSet(I)Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    move v0, v2

    :cond_0
    return v0
.end method

.method private final poll()V
    .locals 30

    .line 126
    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->pollNumber:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->pollNumber:J

    .line 127
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->stateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverStateReader;->readLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v1

    .line 128
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    const/16 v8, 0x40

    const-string v9, "Battle Dex"

    const-string v10, "Transition"

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-nez v1, :cond_5

    iput-boolean v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->independentPartyReady:Z

    .line 129
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;->read()Ljava/util/List;

    move-result-object v2

    .line 130
    .local v2, "opponents":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 131
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move v11, v12

    .line 130
    :cond_1
    :goto_0
    move v3, v11

    .line 132
    .local v3, "hasBattleVisual":Z
    if-eqz v3, :cond_2

    .line 133
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 134
    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 135
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidate()V

    .line 136
    return-void

    .line 138
    :cond_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 141
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->gameplayStarted:Z

    if-nez v4, :cond_3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v4, :cond_3

    .line 142
    const-string v4, "Start Clover in RetroArch and enable Network Commands"

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    goto :goto_1

    .line 143
    :cond_3
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->gameplayStarted:Z

    if-eqz v4, :cond_4

    .line 144
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 146
    :cond_4
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidate()V

    .line 147
    return-void

    .line 152
    .end local v2    # "opponents":Ljava/util/List;
    .end local v3    # "hasBattleVisual":Z
    :cond_5
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 153
    .local v13, "confirmed":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    if-eqz v13, :cond_7

    .line 154
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v2

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v3

    if-ne v2, v3, :cond_7

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v2

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v3

    if-eq v2, v3, :cond_6

    goto :goto_2

    :cond_6
    move v2, v12

    goto :goto_3

    :cond_7
    :goto_2
    move v2, v11

    .line 153
    :goto_3
    move v14, v2

    .line 155
    .local v14, "mapIdentityChanged":Z
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->gameplayStarted:Z

    const-wide/16 v15, 0x0

    if-eqz v2, :cond_9

    if-nez v14, :cond_9

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->pollNumber:J

    const-wide/16 v4, 0x4

    rem-long/2addr v2, v4

    cmp-long v2, v2, v15

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    move v2, v12

    goto :goto_5

    :cond_9
    :goto_4
    move v2, v11

    :goto_5
    move/from16 v17, v2

    .line 156
    .local v17, "refreshScene":Z
    const/16 v18, 0x0

    .line 157
    .local v18, "confirmedSprites":Ljava/util/List;
    const/4 v7, 0x0

    if-eqz v17, :cond_16

    .line 158
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    const/4 v6, 0x6

    const/16 v19, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v1

    move-object v15, v7

    move-object/from16 v7, v19

    invoke-static/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;ZILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 159
    .local v2, "currentSprites":Ljava/util/List;
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->gameplayStarted:Z

    if-eqz v3, :cond_b

    if-eqz v14, :cond_a

    goto :goto_6

    :cond_a
    move v3, v12

    goto :goto_7

    :cond_b
    :goto_6
    move v3, v11

    .line 160
    .local v3, "requiresIdentityConfirmation":Z
    :goto_7
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 854
    .local v5, "$i$f$any":I
    instance-of v6, v4, Ljava/util/Collection;

    if-eqz v6, :cond_c

    move-object v6, v4

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    move v4, v12

    goto :goto_8

    .line 855
    :cond_c
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v7

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v16, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/16 v19, 0x0

    .local v19, "$i$f$poll$stub_for_inlining":I
    const/16 v20, 0x0

    .line 160
    .local v20, "$i$a$-any-CloverTrackingView$poll$hasPlayer$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v16

    .line 855
    .end local v16    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v19    # "$i$f$poll$stub_for_inlining":I
    .end local v20    # "$i$a$-any-CloverTrackingView$poll$hasPlayer$1":I
    if-eqz v16, :cond_d

    move v4, v11

    goto :goto_8

    .line 856
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_e
    move v4, v12

    .line 160
    .end local v4    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$any":I
    :goto_8
    if-eqz v4, :cond_10

    .line 161
    if-eqz v3, :cond_f

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->sceneReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;

    invoke-virtual {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z

    move-result v4

    if-eqz v4, :cond_10

    :cond_f
    move v4, v11

    goto :goto_9

    :cond_10
    move v4, v12

    .line 160
    :goto_9
    nop

    .line 162
    .local v4, "hasPlayer":Z
    if-nez v4, :cond_15

    .line 163
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;->read()Ljava/util/List;

    move-result-object v5

    .line 164
    .local v5, "opponents":Ljava/util/List;
    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_11

    .line 165
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_12

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->playerSpriteReader:Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/gba/GbaPlayerSpriteReader;->hasBattleOpponentSprite(I)Z

    move-result v6

    if-eqz v6, :cond_11

    goto :goto_a

    :cond_11
    move v11, v12

    .line 164
    :cond_12
    :goto_a
    move v6, v11

    .line 166
    .local v6, "hasBattleVisual":Z
    if-eqz v6, :cond_13

    .line 167
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 168
    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->selectedOpponent:I

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v8

    invoke-static {v7, v12, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->selectedOpponent:I

    .line 169
    iput-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 170
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidate()V

    .line 171
    return-void

    .line 173
    :cond_13
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 174
    iget-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->gameplayStarted:Z

    if-nez v7, :cond_14

    .line 175
    iput-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 176
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapSprites:Ljava/util/List;

    .line 177
    const-string v7, "Waiting for Clover gameplay\u2026"

    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    goto :goto_b

    .line 179
    :cond_14
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 181
    :goto_b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidate()V

    .line 182
    return-void

    .line 184
    .end local v5    # "opponents":Ljava/util/List;
    .end local v6    # "hasBattleVisual":Z
    :cond_15
    iput-boolean v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->gameplayStarted:Z

    .line 185
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    .line 186
    move-object/from16 v18, v2

    goto :goto_c

    .line 157
    .end local v2    # "currentSprites":Ljava/util/List;
    .end local v3    # "requiresIdentityConfirmation":Z
    .end local v4    # "hasPlayer":Z
    :cond_16
    move-object v15, v7

    move-object/from16 v2, v18

    .line 189
    .end local v18    # "confirmedSprites":Ljava/util/List;
    .local v2, "confirmedSprites":Ljava/util/List;
    :goto_c
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapCatalog;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapCatalog;->find(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;

    move-result-object v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;

    invoke-virtual {v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerCatalog;->find(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;

    move-result-object v4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadMap(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapAsset;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverObjectLayerAsset;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_17

    .line 190
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 191
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidate()V

    .line 192
    return-void

    .line 194
    :cond_17
    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->pollNumber:J

    const-wide/16 v5, 0xc

    rem-long/2addr v3, v5

    const-wide/16 v7, 0x0

    cmp-long v3, v3, v7

    if-nez v3, :cond_19

    .line 195
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->shinyStarterEnforcer:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;

    .line 196
    sget-object v4, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 197
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "getContext(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    nop

    .line 199
    nop

    .line 200
    nop

    .line 196
    const-string v8, "pokemon_clover"

    const-string v9, "force_shiny_starter"

    invoke-virtual {v4, v7, v8, v9, v12}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->gameBoolean(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    .line 202
    nop

    .line 195
    invoke-virtual {v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer;->poll(ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;

    move-result-object v3

    if-nez v3, :cond_18

    const/4 v3, -0x1

    goto :goto_d

    :cond_18
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverShinyStarterEnforcer$Result;->ordinal()I

    move-result v3

    aget v3, v4, v3

    :goto_d
    packed-switch v3, :pswitch_data_0

    :pswitch_0
    new-instance v3, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v3}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v3

    .line 206
    :pswitch_1
    const-string v3, "Could not update starter"

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    goto :goto_e

    .line 205
    :pswitch_2
    const-string v3, "Shiny starter + max EVs verified"

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    goto :goto_e

    .line 204
    :pswitch_3
    const-string v3, "Applying shiny starter + max EVs\u2026"

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    goto :goto_e

    .line 207
    :pswitch_4
    nop

    .line 210
    :cond_19
    :goto_e
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    .line 211
    .local v3, "currentMap":Lkotlin/Pair;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadedDataMap:Lkotlin/Pair;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v11

    .line 212
    .local v4, "mapChanged":Z
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterSurfaceReader:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v21

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v22

    const/16 v24, 0x4

    const/16 v25, 0x0

    const/16 v23, 0x0

    move-object/from16 v20, v7

    invoke-static/range {v20 .. v25}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;->read$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;IILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    move-result-object v7

    .line 213
    .local v7, "currentSurface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    if-eqz v4, :cond_1a

    .line 214
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItemCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;

    invoke-virtual {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemCatalog;->items(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/util/List;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItems:Ljava/util/List;

    .line 215
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->unclaimed(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 216
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->read()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    .line 217
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->loadedDataMap:Lkotlin/Pair;

    goto :goto_f

    .line 218
    :cond_1a
    iget-wide v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->pollNumber:J

    rem-long/2addr v8, v5

    const-wide/16 v5, 0x0

    cmp-long v8, v8, v5

    if-nez v8, :cond_1c

    .line 219
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItemStateReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapItems:Ljava/util/List;

    invoke-virtual {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemStateReader;->unclaimed(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    .line 220
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flagReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader;->read()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    move-result-object v5

    if-nez v5, :cond_1b

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    :cond_1b
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->flags:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverFlagReader$Snapshot;

    .line 222
    :cond_1c
    :goto_f
    if-nez v4, :cond_1d

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-eq v7, v5, :cond_21

    .line 223
    :cond_1d
    iput-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterSurface:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    .line 224
    if-eqz v7, :cond_1f

    move-object v5, v7

    .local v5, "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    const/4 v6, 0x0

    .line 225
    .local v6, "$i$a$-let-CloverTrackingView$poll$1":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounterCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;

    invoke-virtual {v8, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounterCatalog;->forSurface(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 857
    .local v9, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v8, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v8

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 858
    .local v16, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_10
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_1e

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .line 859
    .local v19, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v28, v19

    check-cast v28, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;

    .local v28, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;
    const/16 v29, 0x0

    .line 225
    .local v29, "$i$a$-map-CloverTrackingView$poll$1$1":I
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexReader:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;

    invoke-virtual/range {v28 .. v28}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->getSpecies()I

    move-result v15

    invoke-virtual {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexReader;->isCaught(I)Z

    move-result v25

    const/16 v26, 0xf

    const/16 v27, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v20, v28

    invoke-static/range {v20 .. v27}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;IIIIZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;

    move-result-object v12

    .line 859
    .end local v28    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverEncounter;
    .end local v29    # "$i$a$-map-CloverTrackingView$poll$1$1":I
    invoke-interface {v10, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v12, 0x0

    const/4 v15, 0x0

    goto :goto_10

    .line 860
    .end local v19    # "item$iv$iv":Ljava/lang/Object;
    :cond_1e
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$mapTo":I
    check-cast v10, Ljava/util/List;

    .line 857
    nop

    .line 225
    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    nop

    .line 224
    .end local v5    # "surface":Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .end local v6    # "$i$a$-let-CloverTrackingView$poll$1":I
    goto :goto_11

    :cond_1f
    const/4 v10, 0x0

    .line 226
    :goto_11
    if-nez v10, :cond_20

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v10

    .line 224
    :cond_20
    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->encounters:Ljava/util/List;

    .line 228
    :cond_21
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    const-string v6, "Applying "

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v5, v6, v10, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    const-string v6, "Shiny "

    invoke-static {v5, v6, v10, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    const-string v6, "Could not"

    invoke-static {v5, v6, v10, v8, v9}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    .line 229
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-nez v5, :cond_22

    const-string v5, "Map artwork has not been extracted yet"

    goto :goto_12

    :cond_22
    const-string v5, "Live"

    :goto_12
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    .line 231
    :cond_23
    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->pollNumber:J

    const-wide/16 v8, 0x19

    rem-long/2addr v5, v8

    const-wide/16 v8, 0x0

    cmp-long v5, v5, v8

    if-nez v5, :cond_25

    .line 232
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->partyReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;->readPartyOrNull()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_24

    .line 861
    .local v5, "it":Ljava/util/List;
    const/4 v6, 0x0

    .line 232
    .local v6, "$i$a$-let-CloverTrackingView$poll$2":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->party:Ljava/util/List;

    .line 233
    .end local v5    # "it":Ljava/util/List;
    .end local v6    # "$i$a$-let-CloverTrackingView$poll$2":I
    :cond_24
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->badgeReader:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;->readOrNull()[Z

    move-result-object v5

    if-eqz v5, :cond_25

    .line 861
    .local v5, "it":[Z
    const/4 v6, 0x0

    .line 233
    .local v6, "$i$a$-let-CloverTrackingView$poll$3":I
    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->badges:[Z

    .line 235
    .end local v5    # "it":[Z
    .end local v6    # "$i$a$-let-CloverTrackingView$poll$3":I
    :cond_25
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->postInvalidate()V

    .line 236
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

.method private final restoreObjectFromBase(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;FFF)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "baseMap"    # Landroid/graphics/Bitmap;
    .param p3, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;
    .param p4, "mapLeft"    # F
    .param p5, "mapTop"    # F
    .param p6, "scale"    # F

    .line 508
    new-instance v0, Landroid/graphics/Rect;

    .line 509
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getX()I

    move-result v1

    mul-int/lit8 v1, v1, 0x10

    .line 510
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getY()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    .line 511
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getX()I

    move-result v3

    mul-int/lit8 v3, v3, 0x10

    add-int/lit8 v3, v3, 0x10

    .line 512
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapObjectDefinition;->getY()I

    move-result v4

    mul-int/lit8 v4, v4, 0x10

    add-int/lit8 v4, v4, 0x10

    .line 508
    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 514
    .local v0, "source":Landroid/graphics/Rect;
    iget v1, v0, Landroid/graphics/Rect;->left:I

    if-ltz v1, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->top:I

    if-ltz v1, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-le v1, v2, :cond_0

    goto :goto_0

    .line 515
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    .line 516
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    mul-float/2addr v2, p6

    add-float/2addr v2, p4

    .line 517
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    mul-float/2addr v3, p6

    add-float/2addr v3, p5

    .line 518
    iget v4, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    mul-float/2addr v4, p6

    add-float/2addr v4, p4

    .line 519
    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    mul-float/2addr v5, p6

    add-float/2addr v5, p5

    .line 515
    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 521
    .local v1, "tile":Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 522
    return-void

    .line 514
    .end local v1    # "tile":Landroid/graphics/RectF;
    :cond_1
    :goto_0
    return-void
.end method

.method private final sp(F)F
    .locals 1
    .param p1, "value"    # F

    .line 839
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final typeColor(I)I
    .locals 3
    .param p1, "type"    # I

    .line 828
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->TYPE_COLORS:[I

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    array-length v2, v0

    if-ge p1, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    aget v0, v0, p1

    goto :goto_0

    :cond_1
    move v0, p1

    .line 861
    .local v0, "it":I
    const/4 v1, 0x0

    .line 828
    .local v1, "$i$a$-getOrElse-CloverTrackingView$typeColor$1":I
    nop

    .end local v0    # "it":I
    .end local v1    # "$i$a$-getOrElse-CloverTrackingView$typeColor$1":I
    const v0, -0xbbbbbc

    :goto_0
    return v0
.end method

.method private final typeName(I)Ljava/lang/String;
    .locals 4
    .param p1, "type"    # I

    .line 827
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->TYPE_NAMES:[Ljava/lang/String;

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    array-length v2, v0

    if-ge p1, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    aget-object v0, v0, p1

    goto :goto_0

    :cond_1
    move v0, p1

    .line 861
    .local v0, "it":I
    const/4 v1, 0x0

    .line 827
    .local v1, "$i$a$-getOrElse-CloverTrackingView$typeName$1":I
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
    .end local v1    # "$i$a$-getOrElse-CloverTrackingView$typeName$1":I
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

    .line 778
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

    .line 920
    .local v4, "$i$f$mapNotNull":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 928
    .local v7, "$i$f$mapNotNullTo":I
    move-object v8, v6

    .local v8, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 929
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

    .line 928
    .local v13, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v14, v12

    .local v14, "attack":I
    const/4 v15, 0x0

    .line 779
    .local v15, "$i$a$-mapNotNull-CloverTrackingView$weaknesses$1":I
    invoke-direct {v0, v14, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->effectiveness(II)F

    move-result v16

    const/high16 v17, 0x3f800000    # 1.0f

    if-ne v2, v1, :cond_0

    move/from16 v18, v17

    goto :goto_1

    :cond_0
    invoke-direct {v0, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->effectiveness(II)F

    move-result v18

    :goto_1
    mul-float v16, v16, v18

    .line 780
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

    .line 928
    .end local v14    # "attack":I
    .end local v15    # "$i$a$-mapNotNull-CloverTrackingView$weaknesses$1":I
    .end local v16    # "multiplier":F
    :goto_2
    if-eqz v0, :cond_2

    .line 930
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 928
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v5, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 929
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v12    # "element$iv$iv":I
    .end local v13    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2
    move-object/from16 v0, p0

    move/from16 v1, p1

    .end local v11    # "element$iv$iv$iv":I
    goto :goto_0

    .line 931
    :cond_3
    nop

    .line 932
    .end local v8    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNullTo":I
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 920
    nop

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 781
    nop

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 933
    .local v1, "$i$f$sortedByDescending":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$weaknesses$$inlined$sortedByDescending$1;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$weaknesses$$inlined$sortedByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 781
    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedByDescending":I
    return-object v0
.end method


# virtual methods
.method public final hasDetectedGame()Z
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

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

.method public acceptPartySnapshot(Ljava/util/List;)V
    .locals 2

    const/4 v0, 0x0
    if-eqz p1, :independent_party_unavailable
    invoke-interface {p1}, Ljava/util/List;->size()I
    move-result v1
    const/4 v0, 0x6
    if-gt v1, v0, :independent_party_invalid
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->party:Ljava/util/List;
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z
    move-result v0
    xor-int/lit8 v0, v0, 0x1
    goto :independent_party_publish
    :independent_party_invalid
    const/4 v0, 0x0
    :independent_party_unavailable
    :independent_party_publish
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->independentPartyReady:Z
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V
    return-void
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 21

    .line 759
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    .line 760
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 908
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

    .line 909
    :cond_0
    const/4 v4, 0x0

    .line 910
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

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v9, 0x0

    .line 760
    .local v9, "$i$a$-count-CloverTrackingView$hudTelemetry$field$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v10

    const-string v11, "pickup"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 910
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v9    # "$i$a$-count-CloverTrackingView$hudTelemetry$field$1":I
    if-eqz v8, :cond_1

    add-int/lit8 v4, v4, 0x1

    if-gez v4, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_0

    .line 911
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_2
    nop

    .line 760
    .end local v2    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$count":I
    .end local v4    # "count$iv":I
    :goto_1
    move v2, v4

    .line 761
    .local v2, "field":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->unclaimedMapItems:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 912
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

    .line 913
    :cond_3
    const/4 v6, 0x0

    .line 914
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

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    const/4 v10, 0x0

    .line 761
    .local v10, "$i$a$-count-CloverTrackingView$hudTelemetry$hidden$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->getKind()Ljava/lang/String;

    move-result-object v11

    const-string v12, "hidden"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 914
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .end local v10    # "$i$a$-count-CloverTrackingView$hudTelemetry$hidden$1":I
    if-eqz v9, :cond_4

    add-int/lit8 v6, v6, 0x1

    if-gez v6, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    goto :goto_2

    .line 915
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_5
    nop

    .line 761
    .end local v3    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$count":I
    .end local v6    # "count$iv":I
    :goto_3
    move v3, v6

    .line 762
    .local v3, "hidden":I
    nop

    .line 763
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->message:Ljava/lang/String;

    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->independentPartyReady:Z
    if-eqz v4, :independent_party_status_ready
    const-string v4, "Waiting for Clover gameplay"
    invoke-virtual {v7, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :independent_party_status_ready
    const-string v7, "Connected"
    :independent_party_status_ready

    .line 764
    const/4 v4, 0x0

    if-eqz v1, :cond_6

    .line 861
    move-object v6, v1

    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    const/4 v8, 0x0

    .line 764
    .local v8, "$i$a$-let-CloverTrackingView$hudTelemetry$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v10

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v11

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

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

    move-result-object v6

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v8    # "$i$a$-let-CloverTrackingView$hudTelemetry$1":I
    goto :goto_4

    :cond_6
    move-object v6, v4

    :goto_4
    if-nez v6, :cond_7

    const-string v6, ""

    :cond_7
    move-object v8, v6

    .line 766
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 861
    nop

    .local v10, "it":I
    const/4 v11, 0x0

    .line 766
    .local v11, "$i$a$-takeIf-CloverTrackingView$hudTelemetry$2":I
    const/4 v12, 0x1

    if-lez v10, :cond_8

    move v10, v12

    goto :goto_5

    :cond_8
    move v10, v5

    .end local v10    # "it":I
    .end local v11    # "$i$a$-takeIf-CloverTrackingView$hudTelemetry$2":I
    :goto_5
    if-eqz v10, :cond_9

    goto :goto_6

    :cond_9
    move-object v9, v4

    :goto_6
    if-eqz v9, :cond_a

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 861
    nop

    .local v9, "it":I
    const/4 v10, 0x0

    .line 766
    .local v10, "$i$a$-let-CloverTrackingView$hudTelemetry$3":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " Field"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .end local v9    # "it":I
    .end local v10    # "$i$a$-let-CloverTrackingView$hudTelemetry$3":I
    goto :goto_7

    :cond_a
    move-object v9, v4

    :goto_7
    aput-object v9, v6, v5

    .line 767
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    .line 861
    nop

    .local v10, "it":I
    const/4 v11, 0x0

    .line 767
    .local v11, "$i$a$-takeIf-CloverTrackingView$hudTelemetry$4":I
    if-lez v10, :cond_b

    move v5, v12

    .end local v10    # "it":I
    .end local v11    # "$i$a$-takeIf-CloverTrackingView$hudTelemetry$4":I
    :cond_b
    if-eqz v5, :cond_c

    goto :goto_8

    :cond_c
    move-object v9, v4

    :goto_8
    if-eqz v9, :cond_d

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 861
    nop

    .local v4, "it":I
    const/4 v5, 0x0

    .line 767
    .local v5, "$i$a$-let-CloverTrackingView$hudTelemetry$5":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " Hidden"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .end local v4    # "it":I
    .end local v5    # "$i$a$-let-CloverTrackingView$hudTelemetry$5":I
    :cond_d
    aput-object v4, v6, v12

    .line 766
    nop

    .line 765
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Ljava/lang/Iterable;

    .line 768
    const-string v4, "  \u00b7  "

    move-object v10, v4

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

    .line 769
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->badges:[Z

    array-length v5, v4

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v10

    const-string v4, "copyOf(...)"

    invoke-static {v10, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 770
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->party:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    const/4 v5, 0x6

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 916
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v4, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v6, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v4

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 917
    .local v12, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_9
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 918
    .local v14, "item$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    .local v15, "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    const/16 v16, 0x0

    .line 771
    .local v16, "$i$a$-map-CloverTrackingView$hudTelemetry$6":I
    move-object/from16 v17, v1

    .end local v1    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .local v17, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->getSpeciesId()I

    move-result v1

    .line 772
    .local v1, "id":I
    move/from16 v18, v2

    .end local v2    # "field":I
    .local v18, "field":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;

    move/from16 v19, v3

    .end local v3    # "hidden":I
    .local v19, "hidden":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    invoke-virtual {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->species(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;

    move-result-object v3

    if-eqz v3, :cond_f

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexSpecies;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_e

    goto :goto_a

    :cond_e
    move-object/from16 v20, v4

    goto :goto_b

    :cond_f
    :goto_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v4

    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .local v20, "$this$map$iv":Ljava/lang/Iterable;
    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_b
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexCatalog:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v0

    invoke-virtual {v4, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/BattleDexCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->isShiny()Z

    move-result v4

    invoke-direct {v2, v1, v3, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;-><init>(ILjava/lang/String;Landroid/graphics/Bitmap;Z)V

    iget-boolean v0, v15, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->egg:Z
    if-eqz v0, :party_member_ready
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;->forEgg()Lcom/chimeragaming/pixelnavigator/ui/HudPartyMember;
    move-result-object v2
    :party_member_ready

    .line 918
    .end local v1    # "id":I
    .end local v15    # "pokemon":Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;
    .end local v16    # "$i$a$-map-CloverTrackingView$hudTelemetry$6":I
    invoke-interface {v6, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, v19

    move-object/from16 v4, v20

    goto :goto_9

    .line 919
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    .end local v17    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v18    # "field":I
    .end local v19    # "hidden":I
    .end local v20    # "$this$map$iv":Ljava/lang/Iterable;
    .local v1, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .restart local v2    # "field":I
    .restart local v3    # "hidden":I
    .restart local v4    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_10
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    move-object v11, v6

    check-cast v11, Ljava/util/List;

    .line 916
    nop

    .line 762
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    move-object v6, v0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0
.end method

.method public onCompanionSettingsChanged()V
    .locals 1

    .line 751
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->defaultMapZoom()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    .line 752
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    .line 753
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    .line 754
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 755
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->invalidate()V

    .line 756
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->independentPartyReady:Z

    .line 831
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    .line 832
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->close()V

    .line 833
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    .line 834
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerBitmap:Landroid/graphics/Bitmap;

    .line 835
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 836
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 35
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    const-string v0, "canvas"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 288
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;->draw(Landroid/view/View;Landroid/graphics/Canvas;)Z

    move-result v0

    if-eqz v0, :cond_clover_live_map

    return-void

    :cond_clover_live_map

    .line 289
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 290
    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 291
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawBattleDex(Landroid/graphics/Canvas;)V

    .line 292
    return-void

    .line 294
    :cond_0
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->renderLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x0

    .line 295
    .local v0, "$i$a$-synchronized-CloverTrackingView$onDraw$render$1":I
    :try_start_0
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;

    iget-object v3, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    iget-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    iget-object v5, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerBitmap:Landroid/graphics/Bitmap;

    iget v6, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerLeft:I

    iget v7, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->objectLayerTop:I

    iget-object v8, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapSprites:Ljava/util/List;

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 294
    .end local v0    # "$i$a$-synchronized-CloverTrackingView$onDraw$render$1":I
    monitor-exit v1

    move-object v0, v9

    .line 297
    .local v0, "render":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getLocation()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-result-object v14

    .line 298
    .local v14, "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    iget-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->embeddedHud:Z

    if-nez v1, :cond_1

    invoke-direct {v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawHeader(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V

    .line 299
    :cond_1
    if-nez v14, :cond_2

    .line 300
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 301
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawWaiting(Landroid/graphics/Canvas;)V

    .line 302
    return-void

    .line 305
    :cond_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getMap()Landroid/graphics/Bitmap;

    move-result-object v15

    .line 306
    .local v15, "map":Landroid/graphics/Bitmap;
    if-nez v15, :cond_3

    .line 307
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->hide()V

    .line 308
    invoke-direct {v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawMissingMap(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V

    .line 309
    return-void

    .line 312
    :cond_3
    iget-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->embeddedHud:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    move v1, v2

    goto :goto_0

    :cond_4
    const/high16 v1, 0x42900000    # 72.0f

    invoke-direct {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v1

    :goto_0
    move v11, v1

    .line 313
    .local v11, "contentTop":F
    iget-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->embeddedHud:Z

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_5

    move v1, v3

    goto :goto_1

    :cond_5
    const/high16 v1, 0x41400000    # 12.0f

    :goto_1
    invoke-direct {v12, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v10

    .line 314
    .local v10, "margin":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v4, v10, v3

    const/high16 v9, 0x3f800000    # 1.0f

    add-float/2addr v4, v9

    cmpg-float v1, v1, v4

    if-lez v1, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    add-float v4, v11, v10

    add-float/2addr v4, v9

    cmpg-float v1, v1, v4

    if-lez v1, :cond_10

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-lez v1, :cond_10

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-gtz v1, :cond_6

    move/from16 v33, v10

    move/from16 v34, v11

    move-object/from16 v32, v15

    goto/16 :goto_8

    .line 315
    :cond_6
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Integer;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v1, v5

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    aput-object v4, v1, v6

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x2

    aput-object v4, v1, v7

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v8, 0x3

    aput-object v4, v1, v8

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 316
    .local v8, "playerPosition":Ljava/util/List;
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastCenteredPlayer:Ljava/util/List;

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 317
    iput v2, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    .line 318
    iput v2, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    .line 319
    iput-object v8, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 323
    :cond_7
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float v4, v7

    mul-float/2addr v4, v10

    sub-float/2addr v1, v4

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float v7, v1, v4

    .line 324
    .local v7, "horizontalScale":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v11

    sub-float/2addr v1, v10

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v1, v4

    .line 325
    .local v4, "verticalScale":F
    iget-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->embeddedHud:Z

    if-eqz v1, :cond_8

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapViewMode()Ljava/lang/String;

    move-result-object v1

    const-string v6, "fit"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 326
    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_2

    .line 328
    :cond_8
    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 325
    :goto_2
    move/from16 v17, v1

    .line 330
    .local v17, "baseScale":F
    iget v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    mul-float v1, v1, v17

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    .line 861
    .local v6, "it":F
    const/16 v18, 0x0

    .line 330
    .local v18, "$i$a$-takeIf-CloverTrackingView$onDraw$scale$1":I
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
    .end local v18    # "$i$a$-takeIf-CloverTrackingView$onDraw$scale$1":I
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

    .line 331
    .local v6, "scale":F
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v16, v1, v6

    .line 332
    .local v16, "mapWidth":F
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v18, v1, v6

    .line 333
    .local v18, "mapHeight":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v19, v10, v3

    sub-float v19, v1, v19

    .line 334
    .local v19, "viewportWidth":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v11

    sub-float v20, v1, v10

    .line 335
    .local v20, "viewportHeight":F
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v1

    int-to-float v1, v1

    const/high16 v21, 0x3f000000    # 0.5f

    add-float v1, v1, v21

    const/high16 v22, 0x41800000    # 16.0f

    mul-float v1, v1, v22

    mul-float v23, v1, v6

    .line 336
    .local v23, "playerCenterX":F
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v1

    int-to-float v1, v1

    add-float v1, v1, v21

    mul-float v1, v1, v22

    mul-float v21, v1, v6

    .line 337
    .local v21, "playerCenterY":F
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    sub-float v1, v1, v23

    iget v9, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    add-float/2addr v9, v1

    .line 338
    .local v9, "desiredLeft":F
    div-float v1, v20, v3

    add-float/2addr v1, v11

    sub-float v1, v1, v21

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    add-float/2addr v2, v1

    .line 339
    .local v2, "desiredTop":F
    cmpg-float v1, v16, v19

    if-gtz v1, :cond_c

    .line 340
    sub-float v1, v19, v16

    div-float/2addr v1, v3

    add-float/2addr v1, v10

    goto :goto_6

    .line 342
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v10

    sub-float v1, v1, v16

    invoke-static {v9, v1, v10}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 339
    :goto_6
    nop

    .line 344
    .local v1, "left":F
    cmpg-float v25, v18, v20

    if-gtz v25, :cond_d

    .line 345
    sub-float v25, v20, v18

    div-float v25, v25, v3

    add-float v25, v11, v25

    goto :goto_7

    .line 347
    :cond_d
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v10

    sub-float v3, v3, v18

    invoke-static {v2, v3, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v25

    .line 344
    :goto_7
    move/from16 v3, v25

    .line 349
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

    .line 351
    .local v5, "destination":Landroid/graphics/RectF;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 352
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v10

    invoke-virtual {v13, v10, v11, v2, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 353
    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 354
    iget-object v2, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v13, v15, v4, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 355
    invoke-virtual {v13, v5}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 356
    nop

    .line 357
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getObjectLayer()Landroid/graphics/Bitmap;

    move-result-object v24

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getObjectLayerLeft()I

    move-result v25

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getObjectLayerTop()I

    move-result v28

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v29

    .line 358
    nop

    .line 356
    move v4, v1

    .end local v1    # "left":F
    .local v4, "left":F
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v30, v3

    .end local v3    # "top":F
    .local v30, "top":F
    move-object v3, v14

    move/from16 v31, v4

    .end local v4    # "left":F
    .local v31, "left":F
    move-object v4, v15

    move-object/from16 v32, v15

    move-object v15, v5

    .end local v5    # "destination":Landroid/graphics/RectF;
    .local v15, "destination":Landroid/graphics/RectF;
    .local v32, "map":Landroid/graphics/Bitmap;
    move-object/from16 v5, v24

    move/from16 v24, v6

    .end local v6    # "scale":F
    .local v24, "scale":F
    move/from16 v6, v25

    move/from16 v25, v7

    .end local v7    # "horizontalScale":F
    .local v25, "horizontalScale":F
    move/from16 v7, v28

    move-object/from16 v28, v8

    .end local v8    # "playerPosition":Ljava/util/List;
    .local v28, "playerPosition":Ljava/util/List;
    move-object/from16 v8, v29

    move/from16 v22, v9

    move-object/from16 v29, v15

    const/high16 v15, 0x3f800000    # 1.0f

    .end local v9    # "desiredLeft":F
    .end local v15    # "destination":Landroid/graphics/RectF;
    .local v22, "desiredLeft":F
    .local v29, "destination":Landroid/graphics/RectF;
    move/from16 v9, v31

    move/from16 v33, v10

    .end local v10    # "margin":F
    .local v33, "margin":F
    move/from16 v10, v30

    move/from16 v34, v11

    .end local v11    # "contentTop":F
    .local v34, "contentTop":F
    move/from16 v11, v24

    invoke-direct/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawRomObjectLayer(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILjava/util/List;FFF)V

    .line 360
    move/from16 v9, v24

    move/from16 v11, v30

    move/from16 v10, v31

    .end local v24    # "scale":F
    .end local v30    # "top":F
    .end local v31    # "left":F
    .local v9, "scale":F
    .local v10, "left":F
    .local v11, "top":F
    invoke-direct {v12, v13, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawHiddenItems(Landroid/graphics/Canvas;FFF)V

    .line 361
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getObjectLayer()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;->getSprites()Ljava/util/List;

    move-result-object v5

    move v6, v10

    move v7, v11

    move v8, v9

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawOverworldSprites(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Landroid/graphics/Bitmap;Ljava/util/List;FFF)V

    .line 362
    invoke-direct {v12, v13, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawItemPulses(Landroid/graphics/Canvas;FFF)V

    invoke-static {v12, v13, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;->update(Landroid/view/View;Landroid/graphics/Canvas;FFF)V

    .line 363
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 364
    iget-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->embeddedHud:Z

    if-nez v1, :cond_e

    invoke-direct {v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawMapItemCount(Landroid/graphics/Canvas;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V

    .line 365
    :cond_e
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->drawEncounterPanel(Landroid/graphics/Canvas;)V

    .line 367
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 368
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v12, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 369
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x55

    const/16 v3, 0x60

    const/16 v4, 0x41

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 370
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v2, v29

    .end local v29    # "destination":Landroid/graphics/RectF;
    .local v2, "destination":Landroid/graphics/RectF;
    invoke-virtual {v13, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 371
    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 372
    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;->drawLabel(Landroid/view/View;Landroid/graphics/Canvas;)V

    return-void

    .line 330
    .end local v2    # "destination":Landroid/graphics/RectF;
    .end local v9    # "scale":F
    .end local v16    # "mapWidth":F
    .end local v18    # "mapHeight":F
    .end local v19    # "viewportWidth":F
    .end local v20    # "viewportHeight":F
    .end local v21    # "playerCenterY":F
    .end local v22    # "desiredLeft":F
    .end local v23    # "playerCenterX":F
    .end local v25    # "horizontalScale":F
    .end local v26    # "desiredTop":F
    .end local v27    # "verticalScale":F
    .end local v28    # "playerPosition":Ljava/util/List;
    .end local v32    # "map":Landroid/graphics/Bitmap;
    .end local v33    # "margin":F
    .end local v34    # "contentTop":F
    .local v4, "verticalScale":F
    .restart local v7    # "horizontalScale":F
    .restart local v8    # "playerPosition":Ljava/util/List;
    .local v10, "margin":F
    .local v11, "contentTop":F
    .local v15, "map":Landroid/graphics/Bitmap;
    :cond_f
    return-void

    .line 314
    .end local v4    # "verticalScale":F
    .end local v7    # "horizontalScale":F
    .end local v8    # "playerPosition":Ljava/util/List;
    .end local v17    # "baseScale":F
    :cond_10
    move/from16 v33, v10

    move/from16 v34, v11

    move-object/from16 v32, v15

    .end local v10    # "margin":F
    .end local v11    # "contentTop":F
    .end local v15    # "map":Landroid/graphics/Bitmap;
    .restart local v32    # "map":Landroid/graphics/Bitmap;
    .restart local v33    # "margin":F
    .restart local v34    # "contentTop":F
    :goto_8
    return-void

    .line 294
    .end local v0    # "render":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView$RenderState;
    .end local v14    # "current":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .end local v32    # "map":Landroid/graphics/Bitmap;
    .end local v33    # "margin":F
    .end local v34    # "contentTop":F
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverMapBrowser;->touch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_clover_regular_touch

    const/4 v0, 0x1

    return v0

    :cond_clover_regular_touch

    .line 695
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->possibleCatchesPanel:Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 696
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->invalidate()V

    .line 697
    return v1

    .line 699
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 700
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-eqz v0, :cond_4

    .line 701
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_3

    .line 723
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchX:F

    .line 724
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchY:F

    goto/16 :goto_3

    .line 707
    :pswitch_2
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->isPanningMap:Z

    goto/16 :goto_3

    .line 708
    :pswitch_3
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->isPanningMap:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v0

    if-nez v0, :cond_4

    .line 709
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchX:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    .line 710
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchY:F

    sub-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    .line 713
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getWidth()I

    move-result v3

    :goto_0
    int-to-float v3, v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    mul-float/2addr v0, v3

    .line 714
    .local v0, "maxPanX":F
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->getHeight()I

    move-result v4

    :goto_1
    int-to-float v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    mul-float/2addr v3, v4

    .line 715
    .local v3, "maxPanY":F
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    neg-float v5, v0

    invoke-static {v4, v5, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    .line 716
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    neg-float v5, v3

    invoke-static {v4, v5, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    .line 717
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchX:F

    .line 718
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchY:F

    .line 719
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->invalidate()V

    .end local v0    # "maxPanX":F
    .end local v3    # "maxPanY":F
    goto :goto_3

    .line 721
    :pswitch_4
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->isPanningMap:Z

    goto :goto_3

    .line 703
    :pswitch_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchX:F

    .line 704
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastPanTouchY:F

    .line 705
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->minimumMapZoom()F

    move-result v3

    const v4, 0x3c23d70a    # 0.01f

    add-float/2addr v3, v4

    cmpl-float v0, v0, v3

    if-lez v0, :cond_3

    move v0, v1

    goto :goto_2

    :cond_3
    move v0, v2

    :goto_2
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->isPanningMap:Z

    .line 728
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleDexPanel:Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, p1, v3}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;->handles(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 729
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->selectedOpponent:I

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->selectedOpponent:I

    .line 730
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->invalidate()V

    .line 731
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->performClick()Z

    .line 732
    return v1

    .line 734
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->battleOpponents:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->location:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    if-nez v0, :cond_7

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_4

    :cond_6
    move v1, v2

    :cond_7
    :goto_4
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public performClick()Z
    .locals 1

    .line 737
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    move-result v0

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 1
    .param p1, "enabled"    # Z

    .line 742
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->embeddedHud:Z

    .line 743
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->defaultMapZoom()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapZoom:F

    .line 744
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanX:F

    .line 745
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->mapPanY:F

    .line 746
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->lastCenteredPlayer:Ljava/util/List;

    .line 747
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverTrackingView;->invalidate()V

    .line 748
    return-void
.end method
