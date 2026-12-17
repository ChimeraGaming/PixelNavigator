.class public final Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
.super Ljava/lang/Object;
.source "FireRedAssetCatalog.kt"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFireRedAssetCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FireRedAssetCatalog.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 6 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,327:1\n1#2:328\n1557#3:329\n1628#3,3:330\n1863#3,2:344\n1557#3:346\n1628#3,3:347\n1557#3:350\n1628#3,3:351\n1062#3:354\n1187#3,2:355\n1261#3,4:357\n1485#3:361\n1510#3,3:362\n1513#3,3:372\n1246#3,4:377\n1187#3,2:381\n1261#3,4:383\n434#4:333\n507#4,5:334\n12604#5,2:339\n12761#5,3:341\n381#6,7:365\n462#6:375\n412#6:376\n*S KotlinDebug\n*F\n+ 1 FireRedAssetCatalog.kt\ncom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog\n*L\n115#1:329\n115#1:330,3\n195#1:344,2\n203#1:346\n203#1:347,3\n225#1:350\n225#1:351,3\n233#1:354\n63#1:355,2\n63#1:357,4\n86#1:361\n86#1:362,3\n86#1:372,3\n87#1:377,4\n88#1:381,2\n88#1:383,4\n178#1:333\n178#1:334,5\n189#1:339,2\n192#1:341,3\n86#1:365,7\n87#1:375\n87#1:376\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008a\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u0000 Q2\u00060\u0001j\u0002`\u0002:\u0001QB!\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0010\u0010\u000b\u001a\u0004\u0018\u00010\u000e2\u0006\u0010.\u001a\u00020\rJ\u000e\u0010/\u001a\u00020\r2\u0006\u0010.\u001a\u00020\rJ\u000e\u00100\u001a\u00020\r2\u0006\u0010.\u001a\u00020\rJ\u0018\u00101\u001a\u0004\u0018\u0001022\u0006\u00103\u001a\u00020\r2\u0006\u00104\u001a\u00020\rJ\u001c\u00105\u001a\u0008\u0012\u0004\u0012\u000207062\u0006\u00103\u001a\u00020\r2\u0006\u00104\u001a\u00020\rJ\u001a\u00108\u001a\u0004\u0018\u00010&2\u0006\u0010.\u001a\u00020\r2\u0008\u0008\u0002\u00109\u001a\u00020:J\u0010\u0010;\u001a\u0004\u0018\u00010&2\u0006\u0010<\u001a\u00020\rJ\u0018\u0010;\u001a\u0004\u0018\u00010&2\u0006\u0010<\u001a\u00020\r2\u0006\u0010=\u001a\u00020\rJ\u0006\u0010>\u001a\u00020:J\u0010\u0010?\u001a\u00020\u00082\u0006\u0010@\u001a\u00020\u0008H\u0002J\u0010\u0010A\u001a\u00020&2\u0006\u0010B\u001a\u00020&H\u0002J\u001c\u0010C\u001a\u0008\u0012\u0004\u0012\u00020D062\u0006\u00103\u001a\u00020\r2\u0006\u00104\u001a\u00020\rJ$\u0010E\u001a\u0008\u0012\u0004\u0012\u00020F062\u0006\u00103\u001a\u00020\r2\u0006\u00104\u001a\u00020\r2\u0006\u0010G\u001a\u00020HJ\u0012\u0010I\u001a\u0004\u0018\u00010J2\u0006\u0010K\u001a\u00020\u0008H\u0002J\u0012\u0010L\u001a\u0004\u0018\u00010\u00142\u0006\u0010K\u001a\u00020\u0008H\u0002J\u0012\u0010M\u001a\u0004\u0018\u00010N2\u0006\u0010K\u001a\u00020\u0008H\u0002J\u0008\u0010O\u001a\u00020PH\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\'\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0011\u0010\u0012\u001a\u0004\u0008\u000f\u0010\u0010R\u001d\u0010\u0013\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\u0012\u001a\u0004\u0008\u0015\u0010\u0016R\u001d\u0010\u0018\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001a\u0010\u0012\u001a\u0004\u0008\u0019\u0010\u0016R\u001d\u0010\u001b\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u001d\u0010\u0012\u001a\u0004\u0008\u001c\u0010\u0016R\u001d\u0010\u001e\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008 \u0010\u0012\u001a\u0004\u0008\u001f\u0010\u0016R\u001d\u0010!\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008#\u0010\u0012\u001a\u0004\u0008\"\u0010\u0016R\u001a\u0010$\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020&0%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001d\u0010\'\u001a\u0004\u0018\u00010\u00148BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008)\u0010\u0012\u001a\u0004\u0008(\u0010\u0016R\u001a\u0010*\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020&0%X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\'\u0010+\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\r0\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008-\u0010\u0012\u001a\u0004\u0008,\u0010\u0010\u00a8\u0006R"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;",
        "Ljava/lang/AutoCloseable;",
        "Lkotlin/AutoCloseable;",
        "context",
        "Landroid/content/Context;",
        "pack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "gameId",
        "",
        "<init>",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;)V",
        "species",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;",
        "getSpecies",
        "()Ljava/util/Map;",
        "species$delegate",
        "Lkotlin/Lazy;",
        "itemMaps",
        "Lorg/json/JSONObject;",
        "getItemMaps",
        "()Lorg/json/JSONObject;",
        "itemMaps$delegate",
        "encounterMaps",
        "getEncounterMaps",
        "encounterMaps$delegate",
        "objectLayers",
        "getObjectLayers",
        "objectLayers$delegate",
        "objectMaps",
        "getObjectMaps",
        "objectMaps$delegate",
        "caughtRedirects",
        "getCaughtRedirects",
        "caughtRedirects$delegate",
        "sprites",
        "",
        "Landroid/graphics/Bitmap;",
        "overworldIndex",
        "getOverworldIndex",
        "overworldIndex$delegate",
        "overworldSprites",
        "dexRepresentativeIds",
        "getDexRepresentativeIds",
        "dexRepresentativeIds$delegate",
        "id",
        "dexRepresentativeId",
        "caughtSpeciesId",
        "objectLayer",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;",
        "group",
        "map",
        "objects",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;",
        "sprite",
        "shiny",
        "",
        "overworldSprite",
        "graphicsId",
        "facingDirection",
        "hasOverworldSprites",
        "normalizedName",
        "value",
        "removeOpaqueSpriteKey",
        "source",
        "items",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
        "encounters",
        "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;",
        "surface",
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
        "jsonArray",
        "Lorg/json/JSONArray;",
        "path",
        "jsonObject",
        "open",
        "Ljava/io/InputStream;",
        "close",
        "",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$Companion;

.field public static final SHINY_CACHE_FLAG:I = 0x40000000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final caughtRedirects$delegate:Lkotlin/Lazy;

.field private final context:Landroid/content/Context;

.field private final dexRepresentativeIds$delegate:Lkotlin/Lazy;

.field private final encounterMaps$delegate:Lkotlin/Lazy;

.field private final gameId:Ljava/lang/String;

.field private final itemMaps$delegate:Lkotlin/Lazy;

.field private final objectLayers$delegate:Lkotlin/Lazy;

.field private final objectMaps$delegate:Lkotlin/Lazy;

.field private final overworldIndex$delegate:Lkotlin/Lazy;

.field private final overworldSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

.field private final species$delegate:Lkotlin/Lazy;

.field private final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0FgzpkwkHz_BcxzqVg51pFauJiU(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->encounterMaps_delegate$lambda$6(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9JJPGRlP9Atd-bB0IZ_sCIGsTyI(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->caughtRedirects_delegate$lambda$9(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LAsAgAOEhEVBhoDEuP_wwQifE3c(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldIndex_delegate$lambda$10(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Mv7yj5nPZjGPbPtkN2fpJcaYhlU(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectLayers_delegate$lambda$7(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iBH4UV5bTF7o8Wr16NiL8FGk4_A(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Ljava/util/Map;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->dexRepresentativeIds_delegate$lambda$14(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kIa2oqYWq0NI-fO-mFDLabJbLRQ(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->itemMaps_delegate$lambda$5(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$krc-9VHdIp7pgxDM8YXnrQcqG8U(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Ljava/util/Map;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species_delegate$lambda$4(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qcv-rGAPL3m3add8sdyZFTQDl4I(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectMaps_delegate$lambda$8(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->Companion:Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p3, "gameId"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gameId"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->context:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 59
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->gameId:Ljava/lang/String;

    .line 61
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species$delegate:Lkotlin/Lazy;

    .line 74
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->itemMaps$delegate:Lkotlin/Lazy;

    .line 75
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->encounterMaps$delegate:Lkotlin/Lazy;

    .line 76
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectLayers$delegate:Lkotlin/Lazy;

    .line 77
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectMaps$delegate:Lkotlin/Lazy;

    .line 78
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->caughtRedirects$delegate:Lkotlin/Lazy;

    .line 81
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprites:Ljava/util/Map;

    .line 82
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldIndex$delegate:Lkotlin/Lazy;

    .line 83
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprites:Ljava/util/Map;

    .line 84
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->dexRepresentativeIds$delegate:Lkotlin/Lazy;

    .line 56
    return-void
.end method

.method private static final caughtRedirects_delegate$lambda$9(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 2
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 79
    const-string v0, "battle_dex/caught_redirects.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "redirects"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static final dexRepresentativeIds_delegate$lambda$14(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Ljava/util/Map;
    .locals 18
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 85
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getSpecies()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 86
    nop

    .local v1, "$this$groupBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 361
    .local v2, "$i$f$groupBy":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination$iv$iv":Ljava/util/Map;
    move-object v4, v1

    .local v4, "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 362
    .local v5, "$i$f$groupByTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 363
    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    const/4 v9, 0x0

    .line 86
    .local v9, "$i$a$-groupBy-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getNationalDex()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->normalizedName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    .line 363
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    .end local v9    # "$i$a$-groupBy-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$1":I
    nop

    .line 364
    .local v8, "key$iv$iv":Ljava/lang/Object;
    move-object v9, v3

    .local v9, "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 365
    .local v10, "$i$f$getOrPut":I
    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 366
    .local v11, "value$iv$iv$iv":Ljava/lang/Object;
    if-nez v11, :cond_0

    .line 367
    const/4 v12, 0x0

    .line 364
    .local v12, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/List;

    .line 367
    .end local v12    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    move-object v12, v13

    .line 368
    .local v12, "answer$iv$iv$iv":Ljava/lang/Object;
    invoke-interface {v9, v8, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    nop

    .end local v12    # "answer$iv$iv$iv":Ljava/lang/Object;
    goto :goto_1

    .line 371
    :cond_0
    move-object v12, v11

    .line 366
    :goto_1
    nop

    .line 364
    .end local v9    # "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    .end local v10    # "$i$f$getOrPut":I
    .end local v11    # "value$iv$iv$iv":Ljava/lang/Object;
    move-object v9, v12

    check-cast v9, Ljava/util/List;

    .line 372
    .local v9, "list$iv$iv":Ljava/util/List;
    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 374
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    .end local v8    # "key$iv$iv":Ljava/lang/Object;
    .end local v9    # "list$iv$iv":Ljava/util/List;
    :cond_1
    nop

    .line 361
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$groupByTo":I
    nop

    .line 87
    .end local v1    # "$this$groupBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$groupBy":I
    move-object v1, v3

    .local v1, "$this$mapValues$iv":Ljava/util/Map;
    const/4 v2, 0x0

    .line 375
    .local v2, "$i$f$mapValues":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v4

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .restart local v3    # "destination$iv$iv":Ljava/util/Map;
    move-object v4, v1

    .local v4, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    const/4 v5, 0x0

    .line 376
    .local v5, "$i$f$mapValuesTo":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 377
    .local v7, "$i$f$associateByTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 378
    .local v9, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "it$iv$iv":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 376
    .local v11, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    .line 378
    .end local v10    # "it$iv$iv":Ljava/util/Map$Entry;
    .end local v11    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object v11, v9

    check-cast v11, Ljava/util/Map$Entry;

    const/4 v12, 0x0

    .line 87
    .local v12, "$i$a$-mapValues-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2":I
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/List;

    .local v11, "forms":Ljava/util/List;
    move-object v13, v11

    check-cast v13, Ljava/lang/Iterable;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    .line 328
    .local v14, "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    const/4 v15, 0x0

    .local v15, "$i$a$-minOf-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2$1":I
    const/16 v16, 0x0

    .line 87
    .local v16, "$i$f$dexRepresentativeIds_delegate$lambda$14$lambda$12$stub_for_inlining":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getId()I

    move-result v14

    .end local v14    # "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    .end local v15    # "$i$a$-minOf-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2$1":I
    .end local v16    # "$i$f$dexRepresentativeIds_delegate$lambda$14$lambda$12$stub_for_inlining":I
    :cond_2
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    .line 328
    .local v15, "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    const/16 v16, 0x0

    .local v16, "$i$a$-minOf-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2$1":I
    const/16 v17, 0x0

    .line 87
    .local v17, "$i$f$dexRepresentativeIds_delegate$lambda$14$lambda$12$stub_for_inlining":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getId()I

    move-result v15

    .end local v15    # "p0":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    .end local v16    # "$i$a$-minOf-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2$1":I
    .end local v17    # "$i$f$dexRepresentativeIds_delegate$lambda$14$lambda$12$stub_for_inlining":I
    if-le v14, v15, :cond_2

    move v14, v15

    goto :goto_3

    .end local v11    # "forms":Ljava/util/List;
    .end local v12    # "$i$a$-mapValues-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2":I
    :cond_3
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 378
    invoke-interface {v3, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 87
    .restart local v11    # "forms":Ljava/util/List;
    .restart local v12    # "$i$a$-mapValues-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2":I
    :cond_4
    new-instance v8, Ljava/util/NoSuchElementException;

    invoke-direct {v8}, Ljava/util/NoSuchElementException;-><init>()V

    throw v8

    .line 380
    .end local v9    # "element$iv$iv$iv":Ljava/lang/Object;
    .end local v11    # "forms":Ljava/util/List;
    .end local v12    # "$i$a$-mapValues-FireRedAssetCatalog$dexRepresentativeIds$2$representatives$2":I
    :cond_5
    nop

    .line 376
    .end local v6    # "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateByTo":I
    nop

    .line 375
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v5    # "$i$f$mapValuesTo":I
    nop

    .line 87
    .end local v1    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v2    # "$i$f$mapValues":I
    nop

    .line 85
    move-object v1, v3

    .line 88
    .local v1, "representatives":Ljava/util/Map;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getSpecies()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 381
    .local v3, "$i$f$associate":I
    const/16 v4, 0xa

    invoke-static {v2, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 382
    .local v4, "capacity$iv":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v5, Ljava/util/Map;

    .local v5, "destination$iv$iv":Ljava/util/Map;
    move-object v6, v2

    .local v6, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 383
    .local v7, "$i$f$associateTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 384
    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    .local v10, "value":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    const/4 v11, 0x0

    .line 89
    .local v11, "$i$a$-associate-FireRedAssetCatalog$dexRepresentativeIds$2$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getNationalDex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->normalizedName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    if-eqz v13, :cond_6

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_5

    :cond_6
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;->getId()I

    move-result v13

    :goto_5
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    .line 384
    .end local v10    # "value":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    .end local v11    # "$i$a$-associate-FireRedAssetCatalog$dexRepresentativeIds$2$1":I
    invoke-virtual {v10}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v10}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v5, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    .line 386
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .line 382
    .end local v5    # "destination$iv$iv":Ljava/util/Map;
    .end local v6    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateTo":I
    nop

    .line 90
    .end local v2    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$associate":I
    .end local v4    # "capacity$iv":I
    return-object v5
.end method

.method private static final encounterMaps_delegate$lambda$6(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 75
    const-string v0, "battle_dex/wild_encounters.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :encounter_maps_loaded

    const-string v0, "encounters/wild_encounters.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :encounter_maps_loaded

    return-object v0
.end method

.method private final getCaughtRedirects()Lorg/json/JSONObject;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->caughtRedirects$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final getDexRepresentativeIds()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->dexRepresentativeIds$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private final getEncounterMaps()Lorg/json/JSONObject;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->encounterMaps$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final getItemMaps()Lorg/json/JSONObject;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->itemMaps$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final getObjectLayers()Lorg/json/JSONObject;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectLayers$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final getObjectMaps()Lorg/json/JSONObject;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->objectMaps$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final getOverworldIndex()Lorg/json/JSONObject;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldIndex$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    return-object v0
.end method

.method private final getSpecies()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;",
            ">;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->species$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private static final itemMaps_delegate$lambda$5(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 74
    const-string v0, "battle_dex/map_items.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private final jsonArray(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;

    .line 236
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_0
    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    .line 328
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 236
    .local v2, "$i$a$-use-FireRedAssetCatalog$jsonArray$1":I
    new-instance v4, Lorg/json/JSONArray;

    move-object v5, v0

    check-cast v5, Ljava/io/Reader;

    invoke-static {v5}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-FireRedAssetCatalog$jsonArray$1":I
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v1, v4

    goto :goto_1

    :catchall_0
    move-exception v0

    .end local p1    # "path":Ljava/lang/String;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "path":Ljava/lang/String;
    :catchall_1
    move-exception v1

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :cond_1
    :goto_1
    return-object v1
.end method

.method private final jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;

    .line 237
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_0
    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    .line 328
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 237
    .local v2, "$i$a$-use-FireRedAssetCatalog$jsonObject$1":I
    new-instance v4, Lorg/json/JSONObject;

    move-object v5, v0

    check-cast v5, Ljava/io/Reader;

    invoke-static {v5}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-FireRedAssetCatalog$jsonObject$1":I
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    move-object v1, v4

    goto :goto_1

    :catchall_0
    move-exception v0

    .end local p1    # "path":Ljava/lang/String;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "path":Ljava/lang/String;
    :catchall_1
    move-exception v1

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :cond_1
    :goto_1
    return-object v1
.end method

.method private final normalizedName(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "value"    # Ljava/lang/String;

    .line 178
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .local v0, "$this$filter$iv":Ljava/lang/String;
    const/4 v1, 0x0

    .line 333
    .local v1, "$i$f$filter":I
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    .local v2, "$this$filterTo$iv$iv":Ljava/lang/CharSequence;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v3, Ljava/lang/Appendable;

    .local v3, "destination$iv$iv":Ljava/lang/Appendable;
    const/4 v4, 0x0

    .line 334
    .local v4, "$i$f$filterTo":I
    const/4 v5, 0x0

    .local v5, "index$iv$iv":I
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v6

    :goto_0
    if-ge v5, v6, :cond_1

    .line 335
    invoke-interface {v2, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v7

    .line 336
    .local v7, "element$iv$iv":C
    move v8, v7

    .local v8, "p0":C
    const/4 v9, 0x0

    .local v9, "$i$f$normalizedName$stub_for_inlining$30":I
    const/4 v10, 0x0

    .line 178
    .local v10, "$i$a$-filter-FireRedAssetCatalog$normalizedName$1":I
    invoke-static {v8}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v11

    .line 336
    .end local v8    # "p0":C
    .end local v9    # "$i$f$normalizedName$stub_for_inlining$30":I
    .end local v10    # "$i$a$-filter-FireRedAssetCatalog$normalizedName$1":I
    if-eqz v11, :cond_0

    invoke-interface {v3, v7}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 334
    .end local v7    # "element$iv$iv":C
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 338
    .end local v5    # "index$iv$iv":I
    :cond_1
    nop

    .end local v2    # "$this$filterTo$iv$iv":Ljava/lang/CharSequence;
    .end local v3    # "destination$iv$iv":Ljava/lang/Appendable;
    .end local v4    # "$i$f$filterTo":I
    move-object v2, v3

    check-cast v2, Ljava/lang/StringBuilder;

    .line 333
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
    .end local v0    # "$this$filter$iv":Ljava/lang/String;
    .end local v1    # "$i$f$filter":I
    return-object v2
.end method

.method private static final objectLayers_delegate$lambda$7(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 76
    const-string v0, "objects/object_layers.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private static final objectMaps_delegate$lambda$8(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 77
    const-string v0, "battle_dex/map_objects.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private final open(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 6
    .param p1, "path"    # Ljava/lang/String;

    .line 239
    sget-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 240
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->context:Landroid/content/Context;

    .line 241
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->pack:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    .line 242
    nop

    .line 243
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->gameId:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 239
    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 244
    return-object v0
.end method

.method private static final overworldIndex_delegate$lambda$10(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Lorg/json/JSONObject;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 82
    const-string v0, "overworld_sprites/index.json"

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method private final removeOpaqueSpriteKey(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 14
    .param p1, "source"    # Landroid/graphics/Bitmap;

    .line 187
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    .line 188
    .local v0, "pixels":[I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 189
    move-object v1, v0

    .local v1, "$this$any$iv":[I
    const/4 v2, 0x0

    .line 339
    .local v2, "$i$f$any":I
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v3, :cond_2

    aget v7, v1, v5

    .local v7, "element$iv":I
    move v8, v7

    .local v8, "it":I
    const/4 v9, 0x0

    .line 189
    .local v9, "$i$a$-any-FireRedAssetCatalog$removeOpaqueSpriteKey$1":I
    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v10

    if-nez v10, :cond_0

    move v8, v6

    goto :goto_1

    :cond_0
    move v8, v4

    .line 339
    .end local v8    # "it":I
    .end local v9    # "$i$a$-any-FireRedAssetCatalog$removeOpaqueSpriteKey$1":I
    :goto_1
    if-eqz v8, :cond_1

    move v1, v6

    goto :goto_2

    .end local v7    # "element$iv":I
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 340
    :cond_2
    move v1, v4

    .line 189
    .end local v1    # "$this$any$iv":[I
    .end local v2    # "$i$f$any":I
    :goto_2
    if-eqz v1, :cond_3

    return-object p1

    .line 191
    :cond_3
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->first([I)I

    move-result v1

    const v2, 0xffffff

    and-int/2addr v1, v2

    .line 192
    .local v1, "key":I
    move-object v3, v0

    .local v3, "$this$count$iv":[I
    const/4 v5, 0x0

    .line 341
    .local v5, "$i$f$count":I
    const/4 v7, 0x0

    .line 342
    .local v7, "count$iv":I
    array-length v8, v3

    move v9, v4

    :goto_3
    if-ge v9, v8, :cond_6

    aget v10, v3, v9

    .local v10, "element$iv":I
    move v11, v10

    .local v11, "it":I
    const/4 v12, 0x0

    .line 192
    .local v12, "$i$a$-count-FireRedAssetCatalog$removeOpaqueSpriteKey$keyCount$1":I
    and-int v13, v11, v2

    if-ne v13, v1, :cond_4

    move v11, v6

    goto :goto_4

    :cond_4
    move v11, v4

    .line 342
    .end local v11    # "it":I
    .end local v12    # "$i$a$-count-FireRedAssetCatalog$removeOpaqueSpriteKey$keyCount$1":I
    :goto_4
    if-eqz v11, :cond_5

    add-int/lit8 v7, v7, 0x1

    .end local v10    # "element$iv":I
    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 343
    :cond_6
    nop

    .line 192
    .end local v3    # "$this$count$iv":[I
    .end local v5    # "$i$f$count":I
    .end local v7    # "count$iv":I
    move v3, v7

    .line 193
    .local v3, "keyCount":I
    array-length v5, v0

    div-int/lit8 v5, v5, 0x5

    if-ge v3, v5, :cond_7

    return-object p1

    .line 195
    :cond_7
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->getIndices([I)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 344
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    move-object v8, v7

    check-cast v8, Lkotlin/collections/IntIterator;

    invoke-virtual {v8}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v8

    .local v8, "element$iv":I
    move v9, v8

    .local v9, "index":I
    const/4 v10, 0x0

    .line 196
    .local v10, "$i$a$-forEach-FireRedAssetCatalog$removeOpaqueSpriteKey$2":I
    aget v11, v0, v9

    and-int/2addr v11, v2

    if-ne v11, v1, :cond_8

    aput v4, v0, v9

    .line 197
    :cond_8
    nop

    .line 344
    .end local v9    # "index":I
    .end local v10    # "$i$a$-forEach-FireRedAssetCatalog$removeOpaqueSpriteKey$2":I
    nop

    .end local v8    # "element$iv":I
    goto :goto_5

    .line 345
    :cond_9
    nop

    .line 198
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v4, "createBitmap(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2
.end method

.method private static final species_delegate$lambda$4(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;)Ljava/util/Map;
    .locals 20
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .line 62
    const-string v0, "battle_dex/species.json"

    move-object/from16 v1, p0

    invoke-direct {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->jsonArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_5

    .local v0, "array":Lorg/json/JSONArray;
    const/4 v3, 0x0

    .line 63
    .local v3, "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 355
    .local v6, "$i$f$associate":I
    const/16 v7, 0xa

    invoke-static {v4, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-static {v7}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v7

    .line 356
    .local v7, "capacity$iv":I
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8, v7}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v8, Ljava/util/Map;

    .local v8, "destination$iv$iv":Ljava/util/Map;
    move-object v9, v4

    .local v9, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 357
    .local v10, "$i$f$associateTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .line 358
    .local v12, "element$iv$iv":I
    move v13, v12

    .local v13, "index":I
    const/4 v14, 0x0

    .line 64
    .local v14, "$i$a$-associate-FireRedAssetCatalog$species$2$1$1":I
    invoke-virtual {v0, v13}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v15

    .line 65
    .local v15, "node":Lorg/json/JSONObject;
    const-string v2, "id"

    invoke-virtual {v15, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 66
    .local v2, "id":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 67
    nop

    .line 68
    move-object/from16 v16, v0

    .end local v0    # "array":Lorg/json/JSONArray;
    .local v16, "array":Lorg/json/JSONArray;
    const-string v0, "nationalDex"

    invoke-virtual {v15, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v17

    .line 328
    nop

    .local v17, "it":I
    const/16 v18, 0x0

    .line 68
    .local v18, "$i$a$-takeIf-FireRedAssetCatalog$species$2$1$1$1":I
    if-lez v17, :cond_0

    const/16 v19, 0x1

    goto :goto_1

    :cond_0
    const/16 v19, 0x0

    .end local v17    # "it":I
    .end local v18    # "$i$a$-takeIf-FireRedAssetCatalog$species$2$1$1$1":I
    :goto_1
    if-eqz v19, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_3

    :cond_2
    move v0, v2

    .line 69
    :goto_3
    const-string v1, "name"

    invoke-virtual {v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v17

    if-eqz v17, :cond_3

    .line 328
    const/4 v1, 0x0

    .line 69
    .local v1, "$i$a$-ifBlank-FireRedAssetCatalog$species$2$1$1$2":I
    move/from16 v17, v1

    .end local v1    # "$i$a$-ifBlank-FireRedAssetCatalog$species$2$1$1$2":I
    .local v17, "$i$a$-ifBlank-FireRedAssetCatalog$species$2$1$1$2":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v3

    .end local v3    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    .local v18, "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    const-string v3, "Species "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .end local v17    # "$i$a$-ifBlank-FireRedAssetCatalog$species$2$1$1$2":I
    goto :goto_4

    .end local v18    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    .restart local v3    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    :cond_3
    move/from16 v18, v3

    .end local v3    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    .restart local v18    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    :goto_4
    const-string v3, "ifBlank(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    .line 66
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    invoke-direct {v3, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;-><init>(IILjava/lang/String;)V

    invoke-static {v5, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 70
    nop

    .line 358
    .end local v2    # "id":I
    .end local v13    # "index":I
    .end local v14    # "$i$a$-associate-FireRedAssetCatalog$species$2$1$1":I
    .end local v15    # "node":Lorg/json/JSONObject;
    invoke-virtual {v0}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v8, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p0

    move-object/from16 v0, v16

    move/from16 v3, v18

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 360
    .end local v12    # "element$iv$iv":I
    .end local v16    # "array":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    .restart local v0    # "array":Lorg/json/JSONArray;
    .restart local v3    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    :cond_4
    move-object/from16 v16, v0

    move/from16 v18, v3

    .line 356
    .end local v0    # "array":Lorg/json/JSONArray;
    .end local v3    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    .end local v8    # "destination$iv$iv":Ljava/util/Map;
    .end local v9    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$associateTo":I
    .restart local v16    # "array":Lorg/json/JSONArray;
    .restart local v18    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    nop

    .line 71
    .end local v4    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associate":I
    .end local v7    # "capacity$iv":I
    nop

    .line 62
    .end local v16    # "array":Lorg/json/JSONArray;
    .end local v18    # "$i$a$-let-FireRedAssetCatalog$species$2$1":I
    move-object v2, v8

    goto :goto_5

    :cond_5
    const/4 v2, 0x0

    .line 72
    :goto_5
    if-nez v2, :cond_6

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v2

    :cond_6
    return-object v2
.end method

.method public static synthetic sprite$default(Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;IZILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    .line 129
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprite(IZ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final caughtSpeciesId(I)I
    .locals 4
    .param p1, "id"    # I

    .line 98
    nop

    .line 100
    nop

    .line 98
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getCaughtRedirects()Lorg/json/JSONObject;

    move-result-object v0

    .line 99
    if-eqz v0, :cond_2

    .line 98
    nop

    .line 99
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 100
    nop

    .line 98
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 100
    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 328
    .local v1, "it":I
    const/4 v3, 0x0

    .line 100
    .local v3, "$i$a$-takeIf-FireRedAssetCatalog$caughtSpeciesId$1":I
    if-lez v1, :cond_0

    const/4 v2, 0x1

    .end local v1    # "it":I
    .end local v3    # "$i$a$-takeIf-FireRedAssetCatalog$caughtSpeciesId$1":I
    :cond_0
    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 98
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    .line 101
    :cond_2
    move v0, p1

    :goto_1
    return v0
.end method

.method public close()V
    .locals 1

    .line 247
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 248
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 249
    return-void
.end method

.method public final dexRepresentativeId(I)I
    .locals 2
    .param p1, "id"    # I

    .line 95
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getDexRepresentativeIds()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p1

    :goto_0
    return v0
.end method

.method public final encounters(IILcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;)Ljava/util/List;
    .locals 18
    .param p1, "group"    # I
    .param p2, "map"    # I
    .param p3, "surface"    # Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p3

    const-string v1, "surface"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getEncounterMaps()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ":"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v4, p2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 220
    .local v1, "node":Ljava/lang/Object;
    :cond_0
    nop

    .line 221
    instance-of v2, v1, Lorg/json/JSONArray;

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->LAND:Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;

    if-ne v0, v2, :cond_3

    move-object v5, v1

    check-cast v5, Lorg/json/JSONArray;

    goto :goto_0

    .line 222
    :cond_1
    instance-of v2, v1, Lorg/json/JSONObject;

    if-eqz v2, :cond_2

    move-object v2, v1

    check-cast v2, Lorg/json/JSONObject;

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurface;->getJsonKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    goto :goto_0

    .line 223
    :cond_2
    nop

    .line 220
    :cond_3
    :goto_0
    if-nez v5, :cond_4

    .line 224
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 220
    :cond_4
    move-object v2, v5

    .line 225
    .local v2, "values":Lorg/json/JSONArray;
    const/4 v5, 0x0

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-static {v5, v6}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 350
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v5

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 351
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    move-object v11, v10

    check-cast v11, Lkotlin/collections/IntIterator;

    invoke-virtual {v11}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v11

    .line 352
    .local v11, "item$iv$iv":I
    move v12, v11

    .local v12, "index":I
    const/4 v13, 0x0

    .line 226
    .local v13, "$i$a$-map-FireRedAssetCatalog$encounters$1":I
    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 227
    .local v14, "item":Lorg/json/JSONObject;
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;

    .line 228
    const-string v0, "species"

    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 229
    move-object/from16 v16, v1

    .end local v1    # "node":Ljava/lang/Object;
    .local v16, "node":Ljava/lang/Object;
    const-string v1, "minLevel"

    invoke-virtual {v14, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 230
    move-object/from16 v17, v2

    .end local v2    # "values":Lorg/json/JSONArray;
    .local v17, "values":Lorg/json/JSONArray;
    const-string v2, "maxLevel"

    invoke-virtual {v14, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 231
    const-string v3, "chance"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 227
    invoke-direct {v15, v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;-><init>(IIII)V

    const-string v0, "minChance"

    const/4 v1, -0x1

    invoke-virtual {v14, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedEncounter;->setMinChance(I)V

    .line 232
    nop

    .line 352
    .end local v12    # "index":I
    .end local v13    # "$i$a$-map-FireRedAssetCatalog$encounters$1":I
    .end local v14    # "item":Lorg/json/JSONObject;
    invoke-interface {v7, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v3, p1

    move-object/from16 v0, p3

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    goto :goto_1

    .line 353
    .end local v11    # "item$iv$iv":I
    .end local v16    # "node":Ljava/lang/Object;
    .end local v17    # "values":Lorg/json/JSONArray;
    .restart local v1    # "node":Ljava/lang/Object;
    .restart local v2    # "values":Lorg/json/JSONArray;
    :cond_5
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    .end local v1    # "node":Ljava/lang/Object;
    .end local v2    # "values":Lorg/json/JSONArray;
    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    .restart local v16    # "node":Ljava/lang/Object;
    .restart local v17    # "values":Lorg/json/JSONArray;
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 350
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v0, Ljava/lang/Iterable;

    .line 233
    nop

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 354
    .local v1, "$i$f$sortedByDescending":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$encounters$$inlined$sortedByDescending$1;

    invoke-direct {v2}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog$encounters$$inlined$sortedByDescending$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 225
    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedByDescending":I
    return-object v0

    .line 219
    .end local v16    # "node":Ljava/lang/Object;
    .end local v17    # "values":Lorg/json/JSONArray;
    :cond_6
    move/from16 v4, p2

    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final hasOverworldSprites()Z
    .locals 4

    .line 176
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getOverworldIndex()Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v0

    .line 328
    .local v0, "it":I
    const/4 v2, 0x0

    .line 176
    .local v2, "$i$a$-let-FireRedAssetCatalog$hasOverworldSprites$1":I
    const/4 v3, 0x1

    if-lez v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v1

    .end local v0    # "it":I
    .end local v2    # "$i$a$-let-FireRedAssetCatalog$hasOverworldSprites$1":I
    :goto_0
    if-ne v0, v3, :cond_1

    move v1, v3

    :cond_1
    return v1
.end method

.method public final items(II)Ljava/util/List;
    .locals 24
    .param p1, "group"    # I
    .param p2, "map"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;",
            ">;"
        }
    .end annotation

    .line 202
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getItemMaps()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 203
    .local v0, "values":Lorg/json/JSONArray;
    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-static {v1, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 346
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v1

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 347
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v9, v8

    check-cast v9, Lkotlin/collections/IntIterator;

    invoke-virtual {v9}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v9

    .line 348
    .local v9, "item$iv$iv":I
    move v10, v9

    .local v10, "index":I
    const/4 v11, 0x0

    .line 204
    .local v11, "$i$a$-map-FireRedAssetCatalog$items$1":I
    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 205
    .local v12, "item":Lorg/json/JSONObject;
    const-string v13, "itemId"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    .line 206
    .local v13, "itemId":I
    nop

    .line 207
    const-string v14, "kind"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v14, "optString(...)"

    invoke-static {v15, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 208
    const-string v14, "x"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    .line 209
    const-string v14, "y"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v17

    .line 210
    nop

    .line 211
    const-string v14, "name"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_1

    .line 328
    const/4 v14, 0x0

    .line 211
    .local v14, "$i$a$-ifBlank-FireRedAssetCatalog$items$1$1":I
    move-object/from16 v22, v0

    .end local v0    # "values":Lorg/json/JSONArray;
    .local v22, "values":Lorg/json/JSONArray;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v1

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    const-string v1, "Item "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .end local v14    # "$i$a$-ifBlank-FireRedAssetCatalog$items$1$1":I
    goto :goto_1

    .end local v22    # "values":Lorg/json/JSONArray;
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v0    # "values":Lorg/json/JSONArray;
    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_1
    move-object/from16 v22, v0

    move-object/from16 v23, v1

    .end local v0    # "values":Lorg/json/JSONArray;
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v22    # "values":Lorg/json/JSONArray;
    .restart local v23    # "$this$map$iv":Ljava/lang/Iterable;
    :goto_1
    const-string v0, "ifBlank(...)"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v14

    check-cast v19, Ljava/lang/String;

    .line 212
    const-string v0, "flag"

    const/4 v1, -0x1

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v20

    .line 213
    const-string v0, "hiddenId"

    invoke-virtual {v12, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v21

    .line 206
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;

    move-object v14, v0

    move/from16 v18, v13

    invoke-direct/range {v14 .. v21}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapItem;-><init>(Ljava/lang/String;IIILjava/lang/String;II)V

    .line 214
    nop

    .line 348
    .end local v10    # "index":I
    .end local v11    # "$i$a$-map-FireRedAssetCatalog$items$1":I
    .end local v12    # "item":Lorg/json/JSONObject;
    .end local v13    # "itemId":I
    invoke-interface {v5, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v22

    move-object/from16 v1, v23

    goto/16 :goto_0

    .line 349
    .end local v9    # "item$iv$iv":I
    .end local v22    # "values":Lorg/json/JSONArray;
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v0    # "values":Lorg/json/JSONArray;
    .restart local v1    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_2
    move-object/from16 v22, v0

    .end local v0    # "values":Lorg/json/JSONArray;
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    .restart local v22    # "values":Lorg/json/JSONArray;
    move-object v0, v5

    check-cast v0, Ljava/util/List;

    .line 346
    nop

    .line 203
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    return-object v0

    .line 202
    .end local v22    # "values":Lorg/json/JSONArray;
    :cond_3
    move/from16 v2, p1

    move/from16 v3, p2

    :goto_2
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final objectLayer(II)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;
    .locals 6
    .param p1, "group"    # I
    .param p2, "map"    # I

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 105
    .local v0, "key":Ljava/lang/String;
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getObjectLayers()Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 106
    .local v1, "node":Lorg/json/JSONObject;
    :cond_0
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;

    .line 107
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "objects/map_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 108
    const-string v4, "left"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    .line 109
    const-string v5, "top"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    .line 106
    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedObjectLayerAsset;-><init>(Ljava/lang/String;II)V

    return-object v2

    .line 105
    .end local v1    # "node":Lorg/json/JSONObject;
    :cond_1
    :goto_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public final objects(II)Ljava/util/List;
    .locals 23
    .param p1, "group"    # I
    .param p2, "map"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;",
            ">;"
        }
    .end annotation

    .line 114
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getObjectMaps()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v3, p2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 115
    .local v0, "values":Lorg/json/JSONArray;
    :cond_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v4, 0x0

    invoke-static {v4, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 329
    .local v5, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v1, v7}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v1

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 330
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    move-object v10, v9

    check-cast v10, Lkotlin/collections/IntIterator;

    invoke-virtual {v10}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v10

    .line 331
    .local v10, "item$iv$iv":I
    move v11, v10

    .local v11, "index":I
    const/4 v12, 0x0

    .line 116
    .local v12, "$i$a$-map-FireRedAssetCatalog$objects$1":I
    invoke-virtual {v0, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 117
    .local v13, "item":Lorg/json/JSONObject;
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;

    .line 118
    const-string v14, "localId"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    .line 119
    const-string v14, "graphicsId"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 120
    const-string v14, "x"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 121
    const-string v14, "y"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 122
    const-string v14, "flag"

    invoke-virtual {v13, v14, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v20

    .line 123
    const-string v14, "movementType"

    invoke-virtual {v13, v14, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v21

    .line 124
    const-string v14, "trainerType"

    invoke-virtual {v13, v14, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v22

    .line 117
    move-object v14, v15

    move-object v4, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move/from16 v19, v20

    move/from16 v20, v21

    move/from16 v21, v22

    invoke-direct/range {v14 .. v21}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedMapObject;-><init>(IIIIIII)V

    .line 125
    nop

    .line 331
    .end local v11    # "index":I
    .end local v12    # "$i$a$-map-FireRedAssetCatalog$objects$1":I
    .end local v13    # "item":Lorg/json/JSONObject;
    invoke-interface {v6, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    goto :goto_0

    .line 332
    .end local v10    # "item$iv$iv":I
    :cond_1
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    move-object v4, v6

    check-cast v4, Ljava/util/List;

    .line 329
    nop

    .line 115
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    return-object v4

    .line 114
    .end local v0    # "values":Lorg/json/JSONArray;
    :cond_2
    move/from16 v2, p1

    move/from16 v3, p2

    :goto_1
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final overworldSprite(I)Landroid/graphics/Bitmap;
    .locals 9
    .param p1, "graphicsId"    # I

    .line 148
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprites:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_5

    .line 158
    nop

    .line 148
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .local v1, "$this$overworldSprite_u24lambda_u2423":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/4 v2, 0x0

    .line 149
    .local v2, "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$1":I
    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getOverworldIndex()Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 150
    .local v3, "node":Lorg/json/JSONObject;
    :cond_0
    const-string v4, "file"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "getString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    if-eqz v4, :cond_2

    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v5, v4

    check-cast v5, Ljava/io/InputStream;

    .line 328
    .local v5, "p0":Ljava/io/InputStream;
    const/4 v6, 0x0

    .local v6, "$i$a$-use-FireRedAssetCatalog$overworldSprite$1$sheet$1":I
    const/4 v7, 0x0

    .line 150
    .local v7, "$i$f$overworldSprite$lambda$23$stub_for_inlining$22":I
    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v8
    invoke-static/range {v8 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v5    # "p0":Ljava/io/InputStream;
    .end local v6    # "$i$a$-use-FireRedAssetCatalog$overworldSprite$1$sheet$1":I
    .end local v7    # "$i$f$overworldSprite$lambda$23$stub_for_inlining$22":I
    :try_start_2
    invoke-static {v4, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v8, :cond_1

    goto :goto_0

    :cond_1
    move-object v4, v8

    .line 151
    .local v4, "sheet":Landroid/graphics/Bitmap;
    nop

    .line 152
    nop

    .line 153
    nop

    .line 154
    nop

    .line 155
    const-string v5, "width"

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    const/4 v7, 0x1

    invoke-static {v5, v7, v6}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    .line 156
    const-string v6, "height"

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-virtual {v3, v6, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-static {v6, v7, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .line 151
    const/4 v7, 0x0

    invoke-static {v4, v7, v7, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v5

    const-string v6, "createBitmap(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->removeOpaqueSpriteKey(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 157
    goto :goto_2

    .line 150
    .end local v4    # "sheet":Landroid/graphics/Bitmap;
    :catchall_0
    move-exception v5

    .end local v1    # "$this$overworldSprite_u24lambda_u2423":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v2    # "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$1":I
    .end local v3    # "node":Lorg/json/JSONObject;
    .end local p1    # "graphicsId":I
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$overworldSprite_u24lambda_u2423":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .restart local v2    # "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$1":I
    .restart local v3    # "node":Lorg/json/JSONObject;
    .restart local p1    # "graphicsId":I
    :catchall_1
    move-exception v6

    :try_start_4
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "graphicsId":I
    throw v6

    .restart local p1    # "graphicsId":I
    :cond_2
    :goto_0
    move-object v5, v0

    goto :goto_2

    .line 149
    .end local v3    # "node":Lorg/json/JSONObject;
    :cond_3
    :goto_1
    move-object v5, v0

    .line 148
    .end local v1    # "$this$overworldSprite_u24lambda_u2423":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v2    # "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$1":I
    :goto_2
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 158
    :goto_3
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    move-object v1, v0

    :cond_4
    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5

    .line 148
    nop

    .line 158
    move-object v0, v1

    .line 328
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v2, 0x0

    .local v2, "$i$a$-also-FireRedAssetCatalog$overworldSprite$2":I
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 158
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprites:Ljava/util/Map;

    invoke-interface {v4, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v2    # "$i$a$-also-FireRedAssetCatalog$overworldSprite$2":I
    :cond_5
    return-object v0
.end method

.method public final overworldSprite(II)Landroid/graphics/Bitmap;
    .locals 10
    .param p1, "graphicsId"    # I
    .param p2, "facingDirection"    # I

    .line 161
    packed-switch p2, :pswitch_data_0

    .line 165
    const-string v0, "down"

    goto :goto_0

    .line 164
    :pswitch_0
    const-string v0, "right"

    goto :goto_0

    .line 163
    :pswitch_1
    const-string v0, "left"

    goto :goto_0

    .line 162
    :pswitch_2
    const-string v0, "up"

    .line 161
    :goto_0
    nop

    .line 167
    .local v0, "direction":Ljava/lang/String;
    and-int/lit8 v1, p2, 0xf

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v1, p1

    .line 168
    .local v1, "key":I
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprites:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-nez v2, :cond_2

    .line 173
    nop

    .line 168
    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v3, p0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;

    .local v3, "$this$overworldSprite_u24lambda_u2427":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/4 v4, 0x0

    .line 169
    .local v4, "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$3":I
    nop

    .line 171
    nop

    .line 169
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "overworld_sprites/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".png"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 170
    if-eqz v5, :cond_0

    .line 169
    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 170
    :try_start_1
    move-object v6, v5

    check-cast v6, Ljava/io/InputStream;

    .line 328
    .local v6, "p0":Ljava/io/InputStream;
    const/4 v7, 0x0

    .local v7, "$i$a$-use-FireRedAssetCatalog$overworldSprite$3$1":I
    const/4 v8, 0x0

    .line 170
    .local v8, "$i$f$overworldSprite$lambda$27$stub_for_inlining$25":I
    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v9
    invoke-static/range {v9 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v6    # "p0":Ljava/io/InputStream;
    .end local v7    # "$i$a$-use-FireRedAssetCatalog$overworldSprite$3$1":I
    .end local v8    # "$i$f$overworldSprite$lambda$27$stub_for_inlining$25":I
    :try_start_2
    invoke-static {v5, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 171
    if-eqz v9, :cond_0

    .line 169
    nop

    .line 171
    move-object v5, v9

    .line 328
    .local v5, "p0":Landroid/graphics/Bitmap;
    const/4 v6, 0x0

    .local v6, "$i$a$-let-FireRedAssetCatalog$overworldSprite$3$2":I
    const/4 v7, 0x0

    .line 171
    .local v7, "$i$f$overworldSprite$lambda$27$stub_for_inlining$26":I
    invoke-direct {v3, v5}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->removeOpaqueSpriteKey(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 169
    .end local v5    # "p0":Landroid/graphics/Bitmap;
    .end local v6    # "$i$a$-let-FireRedAssetCatalog$overworldSprite$3$2":I
    .end local v7    # "$i$f$overworldSprite$lambda$27$stub_for_inlining$26":I
    if-eqz v8, :cond_0

    goto :goto_1

    .line 170
    :catchall_0
    move-exception v6

    .end local v0    # "direction":Ljava/lang/String;
    .end local v1    # "key":I
    .end local v3    # "$this$overworldSprite_u24lambda_u2427":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v4    # "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$3":I
    .end local p1    # "graphicsId":I
    .end local p2    # "facingDirection":I
    :try_start_3
    throw v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "direction":Ljava/lang/String;
    .restart local v1    # "key":I
    .restart local v3    # "$this$overworldSprite_u24lambda_u2427":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .restart local v4    # "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$3":I
    .restart local p1    # "graphicsId":I
    .restart local p2    # "facingDirection":I
    :catchall_1
    move-exception v7

    :try_start_4
    invoke-static {v5, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "direction":Ljava/lang/String;
    .end local v1    # "key":I
    .end local p1    # "graphicsId":I
    .end local p2    # "facingDirection":I
    throw v7

    .line 172
    .restart local v0    # "direction":Ljava/lang/String;
    .restart local v1    # "key":I
    .restart local p1    # "graphicsId":I
    .restart local p2    # "facingDirection":I
    :cond_0
    invoke-virtual {v3, p1}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprite(I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 168
    .end local v3    # "$this$overworldSprite_u24lambda_u2427":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v4    # "$i$a$-runCatching-FireRedAssetCatalog$overworldSprite$3":I
    :goto_1
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 173
    :goto_2
    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v3, v2

    :cond_1
    check-cast v3, Landroid/graphics/Bitmap;

    if-eqz v3, :cond_2

    .line 168
    nop

    .line 173
    move-object v2, v3

    .line 328
    .local v2, "it":Landroid/graphics/Bitmap;
    const/4 v4, 0x0

    .local v4, "$i$a$-also-FireRedAssetCatalog$overworldSprite$4":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 173
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->overworldSprites:Ljava/util/Map;

    invoke-interface {v6, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .end local v2    # "it":Landroid/graphics/Bitmap;
    .end local v4    # "$i$a$-also-FireRedAssetCatalog$overworldSprite$4":I
    :cond_2
    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final species(I)Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;
    .locals 2
    .param p1, "id"    # I

    .line 93
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->getSpecies()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedSpecies;

    return-object v0
.end method

.method public final sprite(IZ)Landroid/graphics/Bitmap;
    .locals 12
    .param p1, "id"    # I
    .param p2, "shiny"    # Z

    .line 130
    if-eqz p2, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    or-int/2addr v0, p1

    goto :goto_0

    :cond_0
    move v0, p1

    .line 131
    .local v0, "key":I
    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprites:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_a

    .line 145
    nop

    .line 131
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .local v2, "$this$sprite_u24lambda_u2420":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/4 v3, 0x0

    .line 132
    .local v3, "$i$a$-runCatching-FireRedAssetCatalog$sprite$1":I
    const-string v4, "battle_dex/"

    const-string v5, ".png"

    if-eqz p2, :cond_1

    :try_start_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "battle_dex/shiny/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    goto :goto_1

    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    :goto_1
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 133
    .local v6, "path":Ljava/lang/String;
    invoke-direct {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 134
    .local v7, "primary":Ljava/io/InputStream;
    nop

    .line 135
    if-eqz v7, :cond_2

    move-object v4, v1

    goto/16 :goto_4

    .line 136
    :cond_2
    const-string v8, "games/pokemon_heart_and_soul/battle_dex/"

    if-eqz p2, :cond_4

    :try_start_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    if-nez v4, :cond_6

    .line 137
    :try_start_3
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, v2

    .local v4, "$this$sprite_u24lambda_u2420_u24lambda_u2417":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/4 v9, 0x0

    .line 138
    .local v9, "$i$a$-runCatching-FireRedAssetCatalog$sprite$1$fallback$1":I
    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 137
    .end local v4    # "$this$sprite_u24lambda_u2420_u24lambda_u2417":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v9    # "$i$a$-runCatching-FireRedAssetCatalog$sprite$1$fallback$1":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    :try_start_4
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 139
    :goto_2
    invoke-static {v4}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move-object v4, v1

    :cond_3
    check-cast v4, Ljava/io/InputStream;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    .line 140
    :cond_4
    :try_start_5
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, v2

    .local v4, "$this$sprite_u24lambda_u2420_u24lambda_u2418":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    const/4 v9, 0x0

    .line 141
    .local v9, "$i$a$-runCatching-FireRedAssetCatalog$sprite$1$fallback$2":I
    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->context:Landroid/content/Context;

    invoke-virtual {v10}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .line 140
    .end local v4    # "$this$sprite_u24lambda_u2420_u24lambda_u2418":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v9    # "$i$a$-runCatching-FireRedAssetCatalog$sprite$1$fallback$2":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v4

    :try_start_6
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 142
    :goto_3
    invoke-static {v4}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    move-object v4, v1

    :cond_5
    check-cast v4, Ljava/io/InputStream;

    .line 134
    :cond_6
    :goto_4
    nop

    .line 144
    .local v4, "fallback":Ljava/io/InputStream;
    if-nez v7, :cond_7

    move-object v5, v4

    goto :goto_5

    :cond_7
    move-object v5, v7

    :goto_5
    if-eqz v5, :cond_8

    check-cast v5, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :try_start_7
    move-object v8, v5

    check-cast v8, Ljava/io/InputStream;

    .line 328
    .local v8, "p0":Ljava/io/InputStream;
    const/4 v9, 0x0

    .local v9, "$i$a$-use-FireRedAssetCatalog$sprite$1$1":I
    const/4 v10, 0x0

    .line 144
    .local v10, "$i$f$sprite$lambda$20$stub_for_inlining$19":I
    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v11
    invoke-static/range {v11 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/SpriteBackground;->clear(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v11
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .end local v8    # "p0":Ljava/io/InputStream;
    .end local v9    # "$i$a$-use-FireRedAssetCatalog$sprite$1$1":I
    .end local v10    # "$i$f$sprite$lambda$20$stub_for_inlining$19":I
    :try_start_8
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_2
    move-exception v8

    .end local v0    # "key":I
    .end local v2    # "$this$sprite_u24lambda_u2420":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v3    # "$i$a$-runCatching-FireRedAssetCatalog$sprite$1":I
    .end local v4    # "fallback":Ljava/io/InputStream;
    .end local v6    # "path":Ljava/lang/String;
    .end local v7    # "primary":Ljava/io/InputStream;
    .end local p1    # "id":I
    .end local p2    # "shiny":Z
    :try_start_9
    throw v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .restart local v0    # "key":I
    .restart local v2    # "$this$sprite_u24lambda_u2420":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .restart local v3    # "$i$a$-runCatching-FireRedAssetCatalog$sprite$1":I
    .restart local v4    # "fallback":Ljava/io/InputStream;
    .restart local v6    # "path":Ljava/lang/String;
    .restart local v7    # "primary":Ljava/io/InputStream;
    .restart local p1    # "id":I
    .restart local p2    # "shiny":Z
    :catchall_3
    move-exception v9

    :try_start_a
    invoke-static {v5, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "key":I
    .end local p1    # "id":I
    .end local p2    # "shiny":Z
    throw v9

    .restart local v0    # "key":I
    .restart local p1    # "id":I
    .restart local p2    # "shiny":Z
    :cond_8
    move-object v11, v1

    .line 131
    .end local v2    # "$this$sprite_u24lambda_u2420":Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;
    .end local v3    # "$i$a$-runCatching-FireRedAssetCatalog$sprite$1":I
    .end local v4    # "fallback":Ljava/io/InputStream;
    .end local v6    # "path":Ljava/lang/String;
    .end local v7    # "primary":Ljava/io/InputStream;
    :goto_6
    invoke-static {v11}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 145
    :goto_7
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    move-object v2, v1

    :cond_9
    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_a

    .line 131
    nop

    .line 145
    move-object v1, v2

    .line 328
    .local v1, "it":Landroid/graphics/Bitmap;
    const/4 v3, 0x0

    .local v3, "$i$a$-also-FireRedAssetCatalog$sprite$2":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 145
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/generic/FireRedAssetCatalog;->sprites:Ljava/util/Map;

    invoke-interface {v5, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    .end local v1    # "it":Landroid/graphics/Bitmap;
    .end local v3    # "$i$a$-also-FireRedAssetCatalog$sprite$2":I
    :cond_a
    return-object v1
.end method
