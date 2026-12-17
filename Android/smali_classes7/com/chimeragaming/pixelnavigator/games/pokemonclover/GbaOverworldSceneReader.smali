.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
.super Ljava/lang/Object;
.source "GbaOverworldSceneReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGbaOverworldSceneReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GbaOverworldSceneReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 5 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,1034:1\n1611#2,9:1035\n1863#2:1044\n1864#2:1046\n1620#2:1047\n295#2,2:1048\n1611#2,9:1050\n1863#2:1059\n1864#2:1061\n1620#2:1062\n774#2:1063\n865#2,2:1064\n774#2:1066\n865#2,2:1067\n1611#2,9:1069\n1863#2:1078\n1864#2:1080\n1620#2:1081\n295#2,2:1082\n774#2:1084\n865#2,2:1085\n2341#2,14:1089\n295#2,2:1103\n827#2:1105\n855#2,2:1106\n1611#2,9:1108\n1863#2:1117\n774#2:1118\n865#2,2:1119\n2341#2,14:1121\n1864#2:1137\n1620#2:1138\n827#2:1139\n855#2,2:1140\n827#2:1142\n855#2:1143\n1755#2,3:1144\n856#2:1147\n1863#2:1148\n2632#2,3:1149\n1864#2:1152\n1863#2:1153\n774#2:1154\n865#2,2:1155\n2341#2,14:1157\n1864#2:1172\n1628#2,3:1173\n1557#2:1176\n1628#2,3:1177\n1611#2,9:1180\n1863#2:1189\n1864#2:1191\n1620#2:1192\n295#2,2:1193\n295#2,2:1195\n1628#2,3:1198\n295#2,2:1201\n1863#2,2:1206\n1187#2,2:1208\n1261#2,4:1210\n1755#2,3:1214\n1#3:1045\n1#3:1060\n1#3:1079\n1#3:1135\n1#3:1136\n1#3:1171\n1#3:1190\n1#3:1197\n1317#4,2:1087\n3856#5:1203\n4374#5,2:1204\n13430#5,2:1217\n*S KotlinDebug\n*F\n+ 1 GbaOverworldSceneReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader\n*L\n112#1:1035,9\n112#1:1044\n112#1:1046\n112#1:1047\n113#1:1048,2\n132#1:1050,9\n132#1:1059\n132#1:1061\n132#1:1062\n133#1:1063\n133#1:1064,2\n138#1:1066\n138#1:1067,2\n145#1:1069,9\n145#1:1078\n145#1:1080\n145#1:1081\n146#1:1082,2\n152#1:1084\n152#1:1085,2\n186#1:1089,14\n192#1:1103,2\n198#1:1105\n198#1:1106,2\n201#1:1108,9\n201#1:1117\n238#1:1118\n238#1:1119,2\n256#1:1121,14\n201#1:1137\n201#1:1138\n390#1:1139\n390#1:1140,2\n391#1:1142\n391#1:1143\n391#1:1144,3\n391#1:1147\n393#1:1148\n394#1:1149,3\n393#1:1152\n399#1:1153\n417#1:1154\n417#1:1155,2\n418#1:1157,14\n399#1:1172\n453#1:1173,3\n470#1:1176\n470#1:1177,3\n512#1:1180,9\n512#1:1189\n512#1:1191\n512#1:1192\n513#1:1193,2\n515#1:1195,2\n581#1:1198,3\n601#1:1201,2\n868#1:1206,2\n890#1:1208,2\n890#1:1210,4\n363#1:1214,3\n112#1:1045\n132#1:1060\n145#1:1079\n201#1:1136\n512#1:1190\n165#1:1087,2\n685#1:1203\n685#1:1204,2\n855#1:1217,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00b8\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u000c\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0010\u0015\n\u0002\u0008\n\n\u0002\u0010\u0014\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u000f\u0018\u0000 |2\u00020\u0001:\u0008uvwxyz{|B\u00af\u0001\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0018\u0008\u0002\u0010\u0006\u001a\u0012\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t\u0018\u00010\u0007\u0012<\u0008\u0002\u0010\n\u001a6\u0012\u0013\u0012\u00110\u0008\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u000e\u0012\u0013\u0012\u00110\u0008\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u000f\u0012\u0006\u0012\u0004\u0018\u00010\t\u0018\u00010\u000b\u0012<\u0008\u0002\u0010\u0010\u001a6\u0012\u0013\u0012\u00110\u0008\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u0011\u0012\u0013\u0012\u00110\u0012\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u0013\u0012\u0006\u0012\u0004\u0018\u00010\t\u0018\u00010\u000b\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J\u000e\u0010+\u001a\u00020\u00122\u0006\u0010,\u001a\u00020-J/\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u00180/2\u0006\u0010,\u001a\u00020-2\n\u0008\u0002\u00100\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u00101\u001a\u00020\u0012\u00a2\u0006\u0002\u00102J\u0010\u00103\u001a\u0004\u0018\u00010\t2\u0006\u0010\u000e\u001a\u00020\u0008J\u000e\u00104\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u0008J\u0015\u00105\u001a\u0004\u0018\u00010\u00082\u0006\u00106\u001a\u00020\u0008\u00a2\u0006\u0002\u00107J\r\u00108\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0002\u00109J \u0010:\u001a\u0004\u0018\u00010\u00182\u0006\u0010,\u001a\u00020-2\u0006\u0010\u0011\u001a\u00020\u00082\u0006\u0010\u0013\u001a\u00020\u0012J*\u0010;\u001a\u00020<2\u000c\u0010=\u001a\u0008\u0012\u0004\u0012\u00020>0/2\u0012\u0010?\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u001bH\u0002J\u0010\u0010@\u001a\u00020A2\u0006\u0010\u000e\u001a\u00020\u0008H\u0002J\u000c\u0010B\u001a\u00020\u0008*\u00020>H\u0002J\u0010\u0010C\u001a\u00020\u00122\u0006\u0010D\u001a\u00020\tH\u0002J\"\u0010E\u001a\u0004\u0018\u00010>2\u0006\u0010F\u001a\u00020G2\u0006\u0010H\u001a\u00020\u00082\u0006\u0010I\u001a\u00020\u0008H\u0002J\u001a\u0010J\u001a\u0004\u0018\u00010K2\u0006\u0010F\u001a\u00020G2\u0006\u0010I\u001a\u00020\u0008H\u0002J-\u0010L\u001a\u0004\u0018\u00010\t2\u0006\u0010M\u001a\u00020K2\n\u0008\u0002\u0010N\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010O\u001a\u00020\u0012H\u0002\u00a2\u0006\u0002\u0010PJ\u000f\u0010Q\u001a\u0004\u0018\u00010(H\u0002\u00a2\u0006\u0002\u0010RJ\u0014\u0010S\u001a\u00020\u0008*\u00020G2\u0006\u0010T\u001a\u00020GH\u0002J9\u0010U\u001a\u00020\t2\u0006\u0010V\u001a\u00020G2\u0006\u0010W\u001a\u00020G2\u0006\u0010M\u001a\u00020K2\u0008\u0010N\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010O\u001a\u00020\u0012H\u0002\u00a2\u0006\u0002\u0010XJ\u0018\u0010Y\u001a\u00020\t2\u0006\u0010Z\u001a\u00020\t2\u0006\u0010[\u001a\u00020\tH\u0002J\u0014\u0010\\\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u001bH\u0002J0\u0010]\u001a\u00020<2\u0006\u0010^\u001a\u00020_2\u0006\u0010M\u001a\u00020K2\u0006\u0010`\u001a\u00020\u00082\u0006\u0010a\u001a\u00020\u00082\u0006\u0010b\u001a\u00020\u0008H\u0002J&\u0010c\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010#2\u0006\u0010d\u001a\u00020\u00082\u0006\u0010e\u001a\u00020\u0008H\u0002J\u0010\u0010f\u001a\u00020\u00082\u0006\u0010g\u001a\u00020\u0008H\u0002J\u0010\u0010h\u001a\u00020\u00082\u0006\u0010g\u001a\u00020\u0008H\u0002J \u0010i\u001a\u00020j2\u0006\u0010k\u001a\u00020j2\u0006\u0010l\u001a\u00020j2\u0006\u0010m\u001a\u00020nH\u0002J\u0018\u0010o\u001a\u00020\u00082\u0006\u0010F\u001a\u00020G2\u0006\u0010I\u001a\u00020\u0008H\u0002J\u0018\u0010p\u001a\u00020\u00082\u0006\u0010F\u001a\u00020G2\u0006\u0010I\u001a\u00020\u0008H\u0002J\u0010\u0010q\u001a\u00020(2\u0006\u0010F\u001a\u00020GH\u0002J\u0014\u0010r\u001a\u00020\u0012*\u00020G2\u0006\u0010s\u001a\u00020\u0008H\u0002J\u0008\u0010t\u001a\u00020\tH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0006\u001a\u0012\u0012\u0004\u0012\u00020\u0008\u0012\u0006\u0012\u0004\u0018\u00010\t\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000RB\u0010\n\u001a6\u0012\u0013\u0012\u00110\u0008\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u000e\u0012\u0013\u0012\u00110\u0008\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u000f\u0012\u0006\u0012\u0004\u0018\u00010\t\u0018\u00010\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000RB\u0010\u0010\u001a6\u0012\u0013\u0012\u00110\u0008\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u0011\u0012\u0013\u0012\u00110\u0012\u00a2\u0006\u000c\u0008\u000c\u0012\u0008\u0008\r\u0012\u0004\u0008\u0008(\u0013\u0012\u0006\u0012\u0004\u0018\u00010\t\u0018\u00010\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00180\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u001bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001c\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001d\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u001e0\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020!0\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\"\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u00010#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010%\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010&R\u0012\u0010\'\u001a\u0004\u0018\u00010(X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010)R\u000e\u0010*\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006}"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "layout",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;",
        "staticSpriteProvider",
        "Lkotlin/Function1;",
        "",
        "Landroid/graphics/Bitmap;",
        "directionalStaticSpriteProvider",
        "Lkotlin/Function2;",
        "Lkotlin/ParameterName;",
        "name",
        "graphicsId",
        "facingDirection",
        "followerSpriteProvider",
        "speciesId",
        "",
        "shiny",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;)V",
        "cachedSprites",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
        "cachedFacingDirections",
        "cachedDynamicGraphics",
        "",
        "cachedGraphics",
        "cachedPalettes",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;",
        "cachedFieldProps",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;",
        "cachedMap",
        "Lkotlin/Pair;",
        "diagnosticFrame",
        "latestPlayerFacingDirection",
        "Ljava/lang/Integer;",
        "unfadedObjectPaletteAddress",
        "",
        "Ljava/lang/Long;",
        "paletteSearchAttempted",
        "hasActivePlayerEvent",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
        "read",
        "",
        "followerSpeciesId",
        "followerShiny",
        "(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;Z)Ljava/util/List;",
        "learnedSprite",
        "resolvedGraphicsId",
        "lastFacingDirection",
        "localId",
        "(I)Ljava/lang/Integer;",
        "lastPlayerFacingDirection",
        "()Ljava/lang/Integer;",
        "readTrustedFollower",
        "addFullMapTemplates",
        "",
        "activeEvents",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;",
        "dynamicGraphics",
        "categoryFor",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;",
        "cacheKey",
        "isPlausibleCharacterBitmap",
        "bitmap",
        "readEvent",
        "bytes",
        "",
        "slot",
        "offset",
        "readObject",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;",
        "decodeObject",
        "objectEvent",
        "paletteKey",
        "useRawDisplayedPalette",
        "(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;",
        "findUnfadedObjectPaletteAddress",
        "()Ljava/lang/Long;",
        "indexOf",
        "needle",
        "decode4BitSprite",
        "graphics",
        "paletteBytes",
        "([B[BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;",
        "normalizeBrightness",
        "source",
        "reference",
        "readDynamicGraphics",
        "setPixel",
        "pixels",
        "",
        "x",
        "y",
        "color",
        "dimensions",
        "attribute0",
        "attribute1",
        "gbaColor",
        "value",
        "correctPaletteColor",
        "mix",
        "",
        "end",
        "start",
        "startWeight",
        "",
        "littleEndianShort",
        "signedShort",
        "littleEndianUInt",
        "isFlagSet",
        "flag",
        "distantEntityMarker",
        "ObjectAttributes",
        "CachedFieldProp",
        "PropSignature",
        "PropIdentity",
        "CachedPalette",
        "ActiveObjectEvent",
        "RuntimeTemplates",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;

.field public static final MAX_FOLLOWER_EVENT_DELTA:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static distantMarker:Landroid/graphics/Bitmap;


# instance fields
.field private eclatLatestEvents:[B
.field private eclatLatestSlots:Landroid/util/SparseIntArray;
.field private eclatLatestOam:[B

.field private volatile cachedDynamicGraphics:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final cachedFacingDirections:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final cachedFieldProps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;",
            ">;"
        }
    .end annotation
.end field

.field private final cachedGraphics:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private cachedMap:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final cachedPalettes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;",
            ">;"
        }
    .end annotation
.end field

.field private final cachedSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private diagnosticFrame:I

.field private final directionalStaticSpriteProvider:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final followerSpriteProvider:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private volatile latestPlayerFacingDirection:Ljava/lang/Integer;

.field private final layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

.field private swapMapIds:Z

.field private paletteSearchAttempted:Z

.field private final staticSpriteProvider:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private unfadedObjectPaletteAddress:Ljava/lang/Long;


# direct methods
.method public static synthetic $r8$lambda$A7KjDA9qABQ4svz48Z3xNZOgOiw(Ljava/util/Set;Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/Map$Entry;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$42(Ljava/util/Set;Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$CMMsO37PdmLK3wxFwbX1INLs8V8(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$23(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$OCQbYF7wnD5S_uflkGnECWtNeDk(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$39(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$SnXx_gx0VjvNZ2zbr1LPnzDEm_c(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$40(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VHPuRnQhhYlRznTi4dvZzsRKe8Y(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$25(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$evUpqLDWuOeOgtx68zJIs8nO_P0(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$8(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$l0qUlnSkmcAsk6aWOa8Id8jsAvE(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read$lambda$27(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rLS6Ea0EwVZA5pxwnq_yXHEkJ-g(I)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->addFullMapTemplates$lambda$63(I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t0lOgxd8a2rTZDMMIajtXCKxYzE(I)I
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->isPlausibleCharacterBitmap$lambda$67(I)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    .param p2, "layout"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;
    .param p3, "staticSpriteProvider"    # Lkotlin/jvm/functions/Function1;
    .param p4, "directionalStaticSpriteProvider"    # Lkotlin/jvm/functions/Function2;
    .param p5, "followerSpriteProvider"    # Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Boolean;",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "layout"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 80
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    .line 81
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    .line 82
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->directionalStaticSpriteProvider:Lkotlin/jvm/functions/Function2;

    .line 83
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->followerSpriteProvider:Lkotlin/jvm/functions/Function2;

    .line 85
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    .line 86
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFacingDirections:Ljava/util/Map;

    .line 87
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedDynamicGraphics:Ljava/util/Map;

    .line 88
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    .line 89
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedPalettes:Ljava/util/Map;

    .line 90
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    .line 78
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 55

    .line 78
    and-int/lit8 v0, p6, 0x2

    if-eqz v0, :cond_0

    .line 80
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    move-object v1, v0

    const/16 v53, 0x3fff

    const/16 v54, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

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

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const-wide/16 v37, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const-wide/16 v44, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const-wide/16 v49, 0x0

    const/16 v51, 0x0

    const/16 v52, -0x1

    invoke-direct/range {v1 .. v54}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;-><init>(JIIIZIIIIILjava/lang/Integer;ZZLjava/util/Set;Ljava/util/Set;ZZZZZZZFZZZZLjava/lang/Integer;ZIZLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;ZLjava/lang/Long;JILjava/lang/Long;IIZJLjava/lang/Long;ZLjava/lang/Integer;JIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_0

    .line 78
    :cond_0
    move-object/from16 v0, p2

    :goto_0
    and-int/lit8 v1, p6, 0x4

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 81
    move-object v1, v2

    goto :goto_1

    .line 78
    :cond_1
    move-object/from16 v1, p3

    :goto_1
    and-int/lit8 v3, p6, 0x8

    if-eqz v3, :cond_2

    .line 82
    move-object v3, v2

    goto :goto_2

    .line 78
    :cond_2
    move-object/from16 v3, p4

    :goto_2
    and-int/lit8 v4, p6, 0x10

    if-eqz v4, :cond_3

    .line 83
    goto :goto_3

    .line 78
    :cond_3
    move-object/from16 v2, p5

    :goto_3
    move-object/from16 p2, p0

    move-object/from16 p3, p1

    move-object/from16 p4, v0

    move-object/from16 p5, v1

    move-object/from16 p6, v3

    move-object/from16 p7, v2

    invoke-direct/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;)V

    .line 84
    return-void
.end method

.method public static final synthetic access$getDistantMarker$cp()Landroid/graphics/Bitmap;
    .locals 1

    .line 78
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->distantMarker:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static final synthetic access$setDistantMarker$cp(Landroid/graphics/Bitmap;)V
    .locals 0
    .param p0, "<set-?>"    # Landroid/graphics/Bitmap;

    .line 78
    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->distantMarker:Landroid/graphics/Bitmap;

    return-void
.end method

.method private final addFullMapTemplates(Ljava/util/List;Ljava/util/Map;)V
    .locals 38
    .param p1, "activeEvents"    # Ljava/util/List;
    .param p2, "dynamicGraphics"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 556
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getSaveBlockPointerAddress()Ljava/lang/Long;

    move-result-object v2

    if-eqz v2, :cond_43

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 557
    .local v2, "pointerAddress":J
    nop

    .line 558
    nop

    .line 557
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-eqz v4, :cond_42

    move-object v6, v4

    .line 1197
    .local v6, "it":[B
    const/4 v7, 0x0

    .line 557
    .local v7, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$saveBlock$1":I
    array-length v8, v6

    const/4 v10, 0x0

    if-ne v8, v5, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    move v6, v10

    .end local v6    # "it":[B
    .end local v7    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$saveBlock$1":I
    :goto_0
    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_42

    .line 1197
    .local v4, "p0":[B
    const/4 v6, 0x0

    .local v6, "$i$f$addFullMapTemplates$stub_for_inlining$51":I
    const/4 v8, 0x0

    .line 557
    .local v8, "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$saveBlock$2":I
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianUInt([B)J

    move-result-wide v11

    .line 558
    .end local v4    # "p0":[B
    .end local v6    # "$i$f$addFullMapTemplates$stub_for_inlining$51":I
    .end local v8    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$saveBlock$2":I
    nop

    .line 557
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 558
    move-object v6, v4

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .line 1197
    .local v11, "it":J
    const/4 v6, 0x0

    .line 558
    .local v6, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$saveBlock$3":I
    const-wide/32 v13, 0x2000000

    cmp-long v8, v13, v11

    if-gtz v8, :cond_2

    const-wide/32 v13, 0x2040000

    cmp-long v8, v11, v13

    if-gez v8, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    move v6, v10

    .end local v6    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$saveBlock$3":I
    .end local v11    # "it":J
    :goto_2
    if-eqz v6, :cond_3

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    .line 557
    :goto_3
    if-eqz v4, :cond_42

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 559
    .local v11, "saveBlock":J
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRuntimeMapHeaderAddress()Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_13

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    .local v13, "headerAddress":J
    const/4 v4, 0x0

    .line 560
    .local v4, "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1":I
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/16 v8, 0x8

    invoke-virtual {v6, v13, v14, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-eqz v6, :cond_12

    move-object v15, v6

    .line 1197
    .local v15, "it":[B
    const/16 v16, 0x0

    .line 560
    .local v16, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$header$1":I
    array-length v7, v15

    if-lt v7, v8, :cond_4

    const/4 v7, 0x1

    goto :goto_4

    :cond_4
    move v7, v10

    .end local v15    # "it":[B
    .end local v16    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$header$1":I
    :goto_4
    if-eqz v7, :cond_5

    goto :goto_5

    :cond_5
    const/4 v6, 0x0

    :goto_5
    if-nez v6, :cond_6

    move-wide/from16 v18, v11

    goto/16 :goto_d

    .line 561
    .local v6, "header":[B
    :cond_6
    invoke-static {v6, v5, v8}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianUInt([B)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 562
    move-object v15, v7

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v15

    .line 1197
    .local v15, "it":J
    const/16 v17, 0x0

    .line 562
    .local v17, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$eventsPointer$1":I
    const-wide/32 v18, 0x8000000

    cmp-long v20, v18, v15

    const-wide/32 v21, 0xa000000

    if-gtz v20, :cond_7

    cmp-long v20, v15, v21

    if-gez v20, :cond_7

    const/4 v15, 0x1

    goto :goto_6

    :cond_7
    move v15, v10

    .end local v15    # "it":J
    .end local v17    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$eventsPointer$1":I
    :goto_6
    if-eqz v15, :cond_8

    goto :goto_7

    :cond_8
    const/4 v7, 0x0

    .line 561
    :goto_7
    if-eqz v7, :cond_11

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    move-wide/from16 v23, v15

    .line 563
    .local v23, "eventsPointer":J
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object/from16 v16, v6

    move-wide/from16 v5, v23

    .end local v6    # "header":[B
    .end local v23    # "eventsPointer":J
    .local v5, "eventsPointer":J
    .local v16, "header":[B
    invoke-virtual {v7, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v7

    if-eqz v7, :cond_10

    move-object/from16 v17, v7

    .line 1197
    .local v17, "it":[B
    const/16 v20, 0x0

    .line 563
    .local v20, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$events$1":I
    move-object/from16 v15, v17

    .end local v17    # "it":[B
    .local v15, "it":[B
    array-length v9, v15

    if-lt v9, v8, :cond_9

    const/4 v9, 0x1

    goto :goto_8

    :cond_9
    move v9, v10

    .end local v15    # "it":[B
    .end local v20    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$events$1":I
    :goto_8
    if-eqz v9, :cond_a

    goto :goto_9

    :cond_a
    const/4 v7, 0x0

    :goto_9
    if-nez v7, :cond_b

    move-wide/from16 v18, v11

    goto :goto_c

    .line 564
    .local v7, "events":[B
    :cond_b
    aget-byte v9, v7, v10

    and-int/lit16 v9, v9, 0xff

    .line 565
    .local v9, "count":I
    const/4 v15, 0x4

    invoke-static {v7, v15, v8}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianUInt([B)J

    move-result-wide v23

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    .line 566
    move-object v15, v8

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->longValue()J

    move-result-wide v23

    .line 1197
    .local v23, "it":J
    const/4 v15, 0x0

    .line 566
    .local v15, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$templatesPointer$1":I
    cmp-long v18, v18, v23

    if-gtz v18, :cond_c

    cmp-long v18, v23, v21

    if-gez v18, :cond_c

    const/4 v15, 0x1

    goto :goto_a

    :cond_c
    move v15, v10

    .end local v15    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1$templatesPointer$1":I
    .end local v23    # "it":J
    :goto_a
    if-eqz v15, :cond_d

    goto :goto_b

    :cond_d
    const/4 v8, 0x0

    .line 565
    :goto_b
    if-eqz v8, :cond_f

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v18

    move-wide/from16 v20, v18

    .line 567
    .local v20, "templatesPointer":J
    const/16 v8, 0x80

    if-le v9, v8, :cond_e

    move-wide/from16 v18, v11

    const/4 v8, 0x0

    goto :goto_e

    :cond_e
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;

    move-wide/from16 v18, v11

    move-wide/from16 v10, v20

    .end local v11    # "saveBlock":J
    .end local v20    # "templatesPointer":J
    .local v10, "templatesPointer":J
    .local v18, "saveBlock":J
    invoke-direct {v8, v10, v11, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;-><init>(JI)V

    goto :goto_e

    .line 566
    .end local v10    # "templatesPointer":J
    .end local v18    # "saveBlock":J
    .restart local v11    # "saveBlock":J
    :cond_f
    move-wide/from16 v18, v11

    .end local v11    # "saveBlock":J
    .restart local v18    # "saveBlock":J
    const/4 v8, 0x0

    goto :goto_e

    .line 563
    .end local v7    # "events":[B
    .end local v9    # "count":I
    .end local v18    # "saveBlock":J
    .restart local v11    # "saveBlock":J
    :cond_10
    move-wide/from16 v18, v11

    .end local v11    # "saveBlock":J
    .restart local v18    # "saveBlock":J
    :goto_c
    const/4 v8, 0x0

    goto :goto_e

    .line 562
    .end local v5    # "eventsPointer":J
    .end local v16    # "header":[B
    .end local v18    # "saveBlock":J
    .restart local v6    # "header":[B
    .restart local v11    # "saveBlock":J
    :cond_11
    move-object/from16 v16, v6

    move-wide/from16 v18, v11

    .end local v6    # "header":[B
    .end local v11    # "saveBlock":J
    .restart local v16    # "header":[B
    .restart local v18    # "saveBlock":J
    const/4 v8, 0x0

    goto :goto_e

    .line 560
    .end local v16    # "header":[B
    .end local v18    # "saveBlock":J
    .restart local v11    # "saveBlock":J
    :cond_12
    move-wide/from16 v18, v11

    .end local v11    # "saveBlock":J
    .restart local v18    # "saveBlock":J
    :goto_d
    const/4 v8, 0x0

    .line 559
    .end local v4    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$runtimeTemplates$1":I
    .end local v13    # "headerAddress":J
    :goto_e
    goto :goto_f

    .end local v18    # "saveBlock":J
    .restart local v11    # "saveBlock":J
    :cond_13
    move-wide/from16 v18, v11

    .end local v11    # "saveBlock":J
    .restart local v18    # "saveBlock":J
    const/4 v8, 0x0

    :goto_f
    move-object v4, v8

    .line 569
    .local v4, "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    const-wide/16 v5, 0x0

    if-nez v4, :cond_15

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateCount()I

    move-result v7

    if-lez v7, :cond_14

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplatesOffset()J

    move-result-wide v7

    cmp-long v7, v7, v5

    if-gtz v7, :cond_15

    :cond_14
    return-void

    .line 570
    :cond_15
    if-eqz v4, :cond_16

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;->getCount()I

    move-result v7

    goto :goto_12

    :cond_16
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateCountOffset()Ljava/lang/Long;

    move-result-object v7

    if-eqz v7, :cond_1a

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .local v7, "countOffset":J
    const/4 v9, 0x0

    .line 571
    .local v9, "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$templateCount$1":I
    nop

    .line 572
    nop

    .line 571
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    add-long v11, v18, v7

    const/4 v13, 0x1

    invoke-virtual {v10, v11, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    if-eqz v10, :cond_19

    invoke-static {v10}, Lkotlin/collections/ArraysKt;->firstOrNull([B)Ljava/lang/Byte;

    move-result-object v10

    if-eqz v10, :cond_19

    invoke-virtual {v10}, Ljava/lang/Byte;->byteValue()B

    move-result v10

    and-int/lit16 v10, v10, 0xff

    .line 572
    nop

    .line 571
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 572
    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 1197
    .local v11, "it":I
    const/4 v12, 0x0

    .line 572
    .local v12, "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$templateCount$1$1":I
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateCount()I

    move-result v13

    if-gt v11, v13, :cond_17

    const/4 v13, 0x1

    goto :goto_10

    :cond_17
    const/4 v13, 0x0

    .end local v11    # "it":I
    .end local v12    # "$i$a$-takeIf-GbaOverworldSceneReader$addFullMapTemplates$templateCount$1$1":I
    :goto_10
    if-eqz v13, :cond_18

    goto :goto_11

    :cond_18
    const/4 v10, 0x0

    .line 571
    :goto_11
    if-eqz v10, :cond_19

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 570
    .end local v7    # "countOffset":J
    .end local v9    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$templateCount$1":I
    move v7, v10

    goto :goto_12

    .line 572
    .restart local v7    # "countOffset":J
    .restart local v9    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$templateCount$1":I
    :cond_19
    return-void

    .line 573
    .end local v7    # "countOffset":J
    .end local v9    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$templateCount$1":I
    :cond_1a
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateCount()I

    move-result v7

    .line 570
    :goto_12
    nop

    .line 574
    .local v7, "templateCount":I
    if-nez v7, :cond_1b

    return-void

    .line 575
    :cond_1b
    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;->getPointer()J

    move-result-wide v8

    goto :goto_13

    :cond_1c
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplatesOffset()J

    move-result-wide v8

    add-long v8, v18, v8

    .line 576
    .local v8, "templateBase":J
    :goto_13
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 577
    nop

    .line 578
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateSize()I

    move-result v11

    mul-int/2addr v11, v7

    .line 576
    invoke-virtual {v10, v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    if-nez v10, :cond_1d

    .line 579
    return-void

    .line 580
    .local v10, "templateBytes":[B
    :cond_1d
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFlagsOffset()J

    move-result-wide v11

    cmp-long v5, v11, v5

    if-lez v5, :cond_1e

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFlagsOffset()J

    move-result-wide v11

    add-long v11, v18, v11

    const/16 v6, 0x200

    invoke-virtual {v5, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    goto :goto_14

    :cond_1e
    const/4 v5, 0x0

    .line 581
    .local v5, "flagBytes":[B
    :goto_14
    move-object/from16 v6, p1

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$mapTo$iv":Ljava/lang/Iterable;
    new-instance v11, Ljava/util/LinkedHashSet;

    invoke-direct {v11}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v11, Ljava/util/Set;

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv":Ljava/util/Collection;
    const/4 v12, 0x0

    .line 1198
    .local v12, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_15
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 1199
    .local v14, "item$iv":Ljava/lang/Object;
    move-object/from16 v16, v14

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v16, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/16 v20, 0x0

    .line 581
    .local v20, "$i$a$-mapTo-GbaOverworldSceneReader$addFullMapTemplates$activeIds$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v16

    .end local v16    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v20    # "$i$a$-mapTo-GbaOverworldSceneReader$addFullMapTemplates$activeIds$1":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    .line 1199
    invoke-interface {v11, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_15

    .line 1200
    .end local v14    # "item$iv":Ljava/lang/Object;
    :cond_1f
    nop

    .line 581
    .end local v6    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v11    # "destination$iv":Ljava/util/Collection;
    .end local v12    # "$i$f$mapTo":I
    move-object v6, v11

    check-cast v6, Ljava/util/Set;

    .line 587
    .local v6, "activeIds":Ljava/util/Set;
    const/4 v11, 0x0

    .local v11, "index":I
    :goto_16
    if-ge v11, v7, :cond_32

    .line 588
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateSize()I

    move-result v12

    mul-int/2addr v12, v11

    .line 589
    .local v12, "offset":I
    add-int/lit8 v13, v12, 0x17

    array-length v14, v10

    if-ge v13, v14, :cond_31

    .line 590
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRuntimeMapHeaderAddress()Ljava/lang/Long;

    move-result-object v13

    if-eqz v13, :cond_20

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRuntimeTemplateLocalIdIs16Bit()Z

    move-result v13

    if-eqz v13, :cond_20

    .line 591
    invoke-direct {v0, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v13

    goto :goto_17

    .line 592
    :cond_20
    aget-byte v13, v10, v12

    and-int/lit16 v13, v13, 0xff

    .line 590
    :goto_17
    nop

    .line 593
    .local v13, "localId":I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v6, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_30

    .line 594
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateGraphicsIdOffset()I

    move-result v14

    add-int/2addr v14, v12

    .line 595
    .local v14, "graphicsOffset":I
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateGraphicsIdIs16Bit()Z

    move-result v15

    if-eqz v15, :cond_21

    .line 596
    invoke-direct {v0, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v15

    goto :goto_18

    .line 598
    :cond_21
    aget-byte v15, v10, v14

    and-int/lit16 v15, v15, 0xff

    .line 595
    :goto_18
    nop

    .line 600
    .local v15, "templateGraphicsId":I
    move-wide/from16 v29, v2

    .end local v2    # "pointerAddress":J
    .local v29, "pointerAddress":J
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_22

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_19

    :cond_22
    move v2, v15

    .line 601
    .local v2, "graphicsId":I
    :goto_19
    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 1201
    .local v16, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_1a
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_25

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "element$iv":Ljava/lang/Object;
    move-object/from16 v23, v22

    check-cast v23, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v23, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/16 v24, 0x0

    .line 601
    .local v24, "$i$a$-firstOrNull-GbaOverworldSceneReader$addFullMapTemplates$activeEvent$1":I
    move-object/from16 v25, v3

    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .local v25, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v3

    if-ne v3, v13, :cond_23

    const/4 v3, 0x1

    goto :goto_1b

    :cond_23
    const/4 v3, 0x0

    .line 1201
    .end local v23    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v24    # "$i$a$-firstOrNull-GbaOverworldSceneReader$addFullMapTemplates$activeEvent$1":I
    :goto_1b
    if-eqz v3, :cond_24

    goto :goto_1c

    :cond_24
    move-object/from16 v3, v25

    goto :goto_1a

    .line 1202
    .end local v22    # "element$iv":Ljava/lang/Object;
    .end local v25    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_25
    move-object/from16 v25, v3

    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .restart local v25    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v22, 0x0

    .line 601
    .end local v16    # "$i$f$firstOrNull":I
    .end local v25    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_1c
    move-object/from16 v3, v22

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .line 602
    .local v3, "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    if-eqz v3, :cond_27

    move-object/from16 v16, v3

    .local v16, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/16 v21, 0x0

    .line 603
    .local v21, "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$runtimeGraphicsId$1":I
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v22

    move-object/from16 v31, v4

    .end local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .local v31, "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_26

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_1d

    :cond_26
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v4

    .end local v16    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v21    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$runtimeGraphicsId$1":I
    :goto_1d
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 602
    goto :goto_1e

    .end local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    :cond_27
    move-object/from16 v31, v4

    .end local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    const/4 v4, 0x0

    .line 605
    .local v4, "runtimeGraphicsId":Ljava/lang/Integer;
    :goto_1e
    move-wide/from16 v32, v8

    .end local v8    # "templateBase":J
    .local v32, "templateBase":J
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    if-eqz v8, :cond_28

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v8

    if-nez v8, :cond_2b

    .line 606
    :cond_28
    if-eqz v4, :cond_2a

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-nez v8, :cond_29

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda8;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda8;-><init>()V

    :cond_29
    invoke-interface {v8, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Bitmap;

    goto :goto_1f

    :cond_2a
    const/4 v8, 0x0

    .line 605
    :cond_2b
    :goto_1f
    nop

    .line 607
    .local v8, "replacementFrame":Landroid/graphics/Bitmap;
    if-eqz v8, :cond_2f

    move-object v9, v8

    .local v9, "frame":Landroid/graphics/Bitmap;
    const/16 v16, 0x0

    move-object/from16 v34, v8

    .end local v8    # "replacementFrame":Landroid/graphics/Bitmap;
    .local v16, "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$1":I
    .local v34, "replacementFrame":Landroid/graphics/Bitmap;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 608
    move/from16 v35, v2

    .end local v2    # "graphicsId":I
    .local v35, "graphicsId":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-interface {v2, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e

    if-eqz v3, :cond_2e

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 610
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    move/from16 v36, v12

    .end local v12    # "offset":I
    .local v36, "offset":I
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 611
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v22

    .line 612
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v23

    .line 613
    nop

    .line 614
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v25

    .line 615
    if-eqz v4, :cond_2c

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v21

    move-object/from16 v37, v3

    move/from16 v3, v21

    goto :goto_20

    :cond_2c
    move-object/from16 v37, v3

    move/from16 v3, v35

    .end local v3    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .local v37, "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    :goto_20
    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->categoryFor(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v26

    .line 616
    nop

    .line 617
    if-eqz v4, :cond_2d

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move/from16 v28, v3

    goto :goto_21

    :cond_2d
    move/from16 v28, v35

    .line 610
    :goto_21
    move-object/from16 v21, v12

    move-object/from16 v24, v9

    move/from16 v27, v13

    invoke-direct/range {v21 .. v28}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;II)V

    invoke-interface {v8, v2, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    .line 609
    .end local v36    # "offset":I
    .end local v37    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v3    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v12    # "offset":I
    :cond_2e
    move-object/from16 v37, v3

    move/from16 v36, v12

    .line 620
    .end local v3    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v12    # "offset":I
    .restart local v36    # "offset":I
    .restart local v37    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    :goto_22
    nop

    .end local v9    # "frame":Landroid/graphics/Bitmap;
    .end local v16    # "$i$a$-let-GbaOverworldSceneReader$addFullMapTemplates$1":I
    goto :goto_23

    .line 607
    .end local v34    # "replacementFrame":Landroid/graphics/Bitmap;
    .end local v35    # "graphicsId":I
    .end local v36    # "offset":I
    .end local v37    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v2    # "graphicsId":I
    .restart local v3    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v8    # "replacementFrame":Landroid/graphics/Bitmap;
    .restart local v12    # "offset":I
    :cond_2f
    move/from16 v35, v2

    move-object/from16 v37, v3

    move-object/from16 v34, v8

    move/from16 v36, v12

    .end local v2    # "graphicsId":I
    .end local v3    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v8    # "replacementFrame":Landroid/graphics/Bitmap;
    .end local v12    # "offset":I
    .restart local v34    # "replacementFrame":Landroid/graphics/Bitmap;
    .restart local v35    # "graphicsId":I
    .restart local v36    # "offset":I
    .restart local v37    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    :goto_23
    goto :goto_24

    .line 593
    .end local v14    # "graphicsOffset":I
    .end local v15    # "templateGraphicsId":I
    .end local v29    # "pointerAddress":J
    .end local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v32    # "templateBase":J
    .end local v34    # "replacementFrame":Landroid/graphics/Bitmap;
    .end local v35    # "graphicsId":I
    .end local v36    # "offset":I
    .end local v37    # "activeEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .local v2, "pointerAddress":J
    .local v4, "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .local v8, "templateBase":J
    .restart local v12    # "offset":I
    :cond_30
    move-wide/from16 v29, v2

    move-object/from16 v31, v4

    move-wide/from16 v32, v8

    move/from16 v36, v12

    .line 587
    .end local v2    # "pointerAddress":J
    .end local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v8    # "templateBase":J
    .end local v12    # "offset":I
    .end local v13    # "localId":I
    .restart local v29    # "pointerAddress":J
    .restart local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v32    # "templateBase":J
    :goto_24
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v2, v29

    move-object/from16 v4, v31

    move-wide/from16 v8, v32

    goto/16 :goto_16

    .line 589
    .end local v29    # "pointerAddress":J
    .end local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v32    # "templateBase":J
    .restart local v2    # "pointerAddress":J
    .restart local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v8    # "templateBase":J
    .restart local v12    # "offset":I
    :cond_31
    move-wide/from16 v29, v2

    move-object/from16 v31, v4

    move-wide/from16 v32, v8

    move/from16 v36, v12

    .end local v2    # "pointerAddress":J
    .end local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v8    # "templateBase":J
    .end local v12    # "offset":I
    .restart local v29    # "pointerAddress":J
    .restart local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v32    # "templateBase":J
    .restart local v36    # "offset":I
    goto :goto_25

    .line 587
    .end local v29    # "pointerAddress":J
    .end local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v32    # "templateBase":J
    .end local v36    # "offset":I
    .restart local v2    # "pointerAddress":J
    .restart local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v8    # "templateBase":J
    :cond_32
    move-wide/from16 v29, v2

    move-object/from16 v31, v4

    move-wide/from16 v32, v8

    .line 622
    .end local v2    # "pointerAddress":J
    .end local v4    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v8    # "templateBase":J
    .end local v11    # "index":I
    .restart local v29    # "pointerAddress":J
    .restart local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .restart local v32    # "templateBase":J
    :goto_25
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_26
    if-ge v2, v7, :cond_41

    .line 623
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateSize()I

    move-result v3

    mul-int/2addr v3, v2

    .line 624
    .local v3, "offset":I
    add-int/lit8 v4, v3, 0x17

    array-length v8, v10

    if-ge v4, v8, :cond_41

    .line 625
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRuntimeMapHeaderAddress()Ljava/lang/Long;

    move-result-object v4

    if-eqz v4, :cond_33

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRuntimeTemplateLocalIdIs16Bit()Z

    move-result v4

    if-eqz v4, :cond_33

    .line 626
    invoke-direct {v0, v10, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v4

    goto :goto_27

    .line 627
    :cond_33
    aget-byte v4, v10, v3

    and-int/lit16 v4, v4, 0xff

    .line 625
    :goto_27
    nop

    .line 631
    .local v4, "localId":I
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateCountOffset()Ljava/lang/Long;

    move-result-object v8

    if-nez v8, :cond_34

    if-eqz v4, :cond_40

    .line 632
    :cond_34
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateGraphicsIdOffset()I

    move-result v8

    add-int/2addr v8, v3

    .line 633
    .local v8, "graphicsOffset":I
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectTemplateGraphicsIdIs16Bit()Z

    move-result v9

    if-eqz v9, :cond_35

    .line 634
    invoke-direct {v0, v10, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v9

    goto :goto_28

    .line 636
    :cond_35
    aget-byte v9, v10, v8

    and-int/lit16 v9, v9, 0xff

    .line 633
    :goto_28
    nop

    .line 638
    .local v9, "templateGraphicsId":I
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    if-eqz v11, :cond_36

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_29

    :cond_36
    move v11, v9

    .line 639
    .local v11, "graphicsId":I
    :goto_29
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_37

    .line 640
    goto/16 :goto_2d

    .line 642
    :cond_37
    add-int/lit8 v12, v3, 0x14

    invoke-direct {v0, v10, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v12

    .line 643
    .local v12, "flagId":I
    if-lez v12, :cond_3a

    if-eqz v5, :cond_38

    invoke-direct {v0, v5, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->isFlagSet([BI)Z

    move-result v13

    const/4 v14, 0x1

    if-ne v13, v14, :cond_39

    move v13, v14

    goto :goto_2a

    :cond_38
    const/4 v14, 0x1

    :cond_39
    const/4 v13, 0x0

    :goto_2a
    if-eqz v13, :cond_3b

    .line 644
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v13, v15}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    goto/16 :goto_2d

    .line 643
    :cond_3a
    const/4 v14, 0x1

    .line 647
    :cond_3b
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v13, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_40

    .line 648
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v13, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    if-nez v13, :cond_3f

    .line 649
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getAllowStaticTemplateSprites()Z

    move-result v13

    if-eqz v13, :cond_3d

    .line 650
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-eqz v13, :cond_3c

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v13, v15}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Bitmap;

    if-eqz v13, :cond_3c

    move-object v15, v13

    .line 1197
    .local v15, "it":Landroid/graphics/Bitmap;
    const/16 v16, 0x0

    .local v16, "$i$a$-also-GbaOverworldSceneReader$addFullMapTemplates$bitmap$1":I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    .line 650
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-interface {v1, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v15    # "it":Landroid/graphics/Bitmap;
    .end local v16    # "$i$a$-also-GbaOverworldSceneReader$addFullMapTemplates$bitmap$1":I
    goto :goto_2b

    :cond_3c
    const/4 v13, 0x0

    goto :goto_2b

    .line 651
    :cond_3d
    const/4 v13, 0x0

    .line 649
    :goto_2b
    nop

    .line 648
    if-nez v13, :cond_3f

    .line 652
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getShowUnknownTemplateMarkers()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->distantEntityMarker()Landroid/graphics/Bitmap;

    move-result-object v1

    move-object/from16 v24, v1

    goto :goto_2c

    .line 653
    :cond_3e
    goto :goto_2d

    .line 648
    :cond_3f
    move-object/from16 v24, v13

    :goto_2c
    nop

    .local v24, "bitmap":Landroid/graphics/Bitmap;
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 654
    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 655
    add-int/lit8 v15, v3, 0x4

    invoke-direct {v0, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->signedShort([BI)I

    move-result v22

    .line 656
    add-int/lit8 v15, v3, 0x6

    invoke-direct {v0, v10, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->signedShort([BI)I

    move-result v23

    .line 657
    nop

    .line 658
    nop

    .line 659
    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->categoryFor(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v26

    .line 660
    nop

    .line 661
    nop

    .line 654
    const/16 v25, 0x0

    move-object/from16 v21, v14

    move/from16 v27, v4

    move/from16 v28, v11

    invoke-direct/range {v21 .. v28}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;II)V

    invoke-interface {v13, v1, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 622
    .end local v3    # "offset":I
    .end local v4    # "localId":I
    .end local v8    # "graphicsOffset":I
    .end local v9    # "templateGraphicsId":I
    .end local v11    # "graphicsId":I
    .end local v12    # "flagId":I
    .end local v24    # "bitmap":Landroid/graphics/Bitmap;
    :cond_40
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, p2

    goto/16 :goto_26

    .line 664
    .end local v2    # "index":I
    :cond_41
    return-void

    .line 557
    .end local v5    # "flagBytes":[B
    .end local v6    # "activeIds":Ljava/util/Set;
    .end local v7    # "templateCount":I
    .end local v10    # "templateBytes":[B
    .end local v18    # "saveBlock":J
    .end local v29    # "pointerAddress":J
    .end local v31    # "runtimeTemplates":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$RuntimeTemplates;
    .end local v32    # "templateBase":J
    .local v2, "pointerAddress":J
    :cond_42
    move-wide/from16 v29, v2

    .line 558
    .end local v2    # "pointerAddress":J
    .restart local v29    # "pointerAddress":J
    return-void

    .line 556
    .end local v29    # "pointerAddress":J
    :cond_43
    return-void
.end method

.method private static final addFullMapTemplates$lambda$63(I)Landroid/graphics/Bitmap;
    .locals 0

    .line 606
    const/4 p0, 0x0

    return-object p0
.end method

.method private final cacheKey(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)I
    .locals 4
    .param p1, "$this$cacheKey"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .line 673
    nop

    .line 677
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1ff

    goto :goto_0

    .line 678
    :cond_0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v2, v0, :cond_1

    const/16 v3, 0xfe

    if-ge v0, v3, :cond_1

    move v1, v2

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    goto :goto_0

    .line 679
    :cond_2
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getSlot()I

    move-result v0

    add-int/lit16 v0, v0, 0x100

    .line 680
    :goto_0
    return v0
.end method

.method private final categoryFor(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .locals 3
    .param p1, "graphicsId"    # I

    .line 666
    nop

    .line 667
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getPickupGraphicsIds()Ljava/util/Set;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->PICKUP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    goto :goto_0

    .line 668
    :cond_0
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x5d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x5e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x62

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/16 v1, 0x63

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/16 v1, 0x64

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const/16 v1, 0x65

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const/16 v1, 0x69

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const/16 v1, 0x6a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->QUEST:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    goto :goto_0

    .line 669
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFieldPropGraphicsIds()Ljava/util/Set;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    goto :goto_0

    .line 670
    :cond_2
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    .line 671
    :goto_0
    return-object v0
.end method

.method private final correctPaletteColor(I)I
    .locals 12
    .param p1, "value"    # I

    .line 925
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getPaletteCorrection()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;->HEART_AND_SOUL_TIME_OF_DAY:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;

    if-eq v0, v1, :cond_0

    return p1

    .line 926
    :cond_0
    invoke-static {}, Ljava/time/LocalTime;->now()Ljava/time/LocalTime;

    move-result-object v0

    .line 927
    .local v0, "now":Ljava/time/LocalTime;
    invoke-virtual {v0}, Ljava/time/LocalTime;->getHour()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3c

    invoke-virtual {v0}, Ljava/time/LocalTime;->getMinute()I

    move-result v2

    add-int/2addr v1, v2

    .line 928
    .local v1, "minutes":I
    const/4 v2, 0x3

    new-array v3, v2, [F

    fill-array-data v3, :array_0

    .line 929
    .local v3, "night":[F
    new-array v4, v2, [F

    fill-array-data v4, :array_1

    .line 930
    .local v4, "morning":[F
    new-array v2, v2, [F

    fill-array-data v2, :array_2

    .line 931
    .local v2, "day":[F
    nop

    .line 932
    const/16 v5, 0x168

    const/16 v6, 0x1e0

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-gt v5, v1, :cond_1

    if-ge v1, v6, :cond_1

    move v9, v7

    goto :goto_0

    :cond_1
    move v9, v8

    :goto_0
    const/high16 v10, 0x42f00000    # 120.0f

    if-eqz v9, :cond_2

    rsub-int v5, v1, 0x1e0

    int-to-float v5, v5

    div-float/2addr v5, v10

    invoke-direct {p0, v4, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->mix([F[FF)[F

    move-result-object v5

    goto/16 :goto_7

    .line 933
    :cond_2
    if-gt v6, v1, :cond_3

    const/16 v6, 0x258

    if-ge v1, v6, :cond_3

    move v6, v7

    goto :goto_1

    :cond_3
    move v6, v8

    :goto_1
    if-eqz v6, :cond_4

    rsub-int v5, v1, 0x258

    int-to-float v5, v5

    div-float/2addr v5, v10

    invoke-direct {p0, v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->mix([F[FF)[F

    move-result-object v5

    goto :goto_7

    .line 934
    :cond_4
    const/16 v6, 0x438

    const/16 v9, 0x474

    if-gt v6, v1, :cond_5

    if-ge v1, v9, :cond_5

    move v6, v7

    goto :goto_2

    :cond_5
    move v6, v8

    :goto_2
    const/high16 v10, 0x42700000    # 60.0f

    if-eqz v6, :cond_6

    rsub-int v5, v1, 0x474

    int-to-float v5, v5

    div-float/2addr v5, v10

    invoke-direct {p0, v4, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->mix([F[FF)[F

    move-result-object v5

    goto :goto_7

    .line 935
    :cond_6
    const/16 v6, 0x4b0

    if-gt v9, v1, :cond_7

    if-ge v1, v6, :cond_7

    move v9, v7

    goto :goto_3

    :cond_7
    move v9, v8

    :goto_3
    if-eqz v9, :cond_8

    rsub-int v5, v1, 0x4b0

    int-to-float v5, v5

    div-float/2addr v5, v10

    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->mix([F[FF)[F

    move-result-object v5

    goto :goto_7

    .line 936
    :cond_8
    if-gt v6, v1, :cond_9

    const/16 v6, 0x5a0

    if-ge v1, v6, :cond_9

    move v6, v7

    goto :goto_4

    :cond_9
    move v6, v8

    :goto_4
    if-nez v6, :cond_c

    if-ltz v1, :cond_a

    if-ge v1, v5, :cond_a

    move v5, v7

    goto :goto_5

    :cond_a
    move v5, v8

    :goto_5
    if-eqz v5, :cond_b

    goto :goto_6

    .line 937
    :cond_b
    move-object v5, v2

    goto :goto_7

    .line 936
    :cond_c
    :goto_6
    move-object v5, v3

    .line 931
    :goto_7
    nop

    .line 939
    .local v5, "factors":[F
    and-int/lit8 v6, p1, 0x1f

    int-to-float v6, v6

    aget v9, v5, v8

    div-float/2addr v6, v9

    invoke-static {v6}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v6

    const/16 v9, 0x1f

    invoke-static {v6, v8, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    .line 940
    .local v6, "red":I
    ushr-int/lit8 v10, p1, 0x5

    and-int/2addr v10, v9

    int-to-float v10, v10

    aget v7, v5, v7

    div-float/2addr v10, v7

    invoke-static {v10}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v7

    invoke-static {v7, v8, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    .line 941
    .local v7, "green":I
    ushr-int/lit8 v10, p1, 0xa

    and-int/2addr v10, v9

    int-to-float v10, v10

    const/4 v11, 0x2

    aget v11, v5, v11

    div-float/2addr v10, v11

    invoke-static {v10}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v10

    invoke-static {v10, v8, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v8

    .line 942
    .local v8, "blue":I
    shl-int/lit8 v9, v7, 0x5

    or-int/2addr v9, v6

    shl-int/lit8 v10, v8, 0xa

    or-int/2addr v9, v10

    return v9

    nop

    :array_0
    .array-data 4
        0x3eea0000    # 0.45703125f
        0x3eea0000    # 0.45703125f
        0x3f1d0000    # 0.61328125f
    .end array-data

    :array_1
    .array-data 4
        0x3f600000    # 0.875f
        0x3f300000    # 0.6875f
        0x3f280000    # 0.65625f
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final decode4BitSprite([B[BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;
    .locals 25
    .param p1, "graphics"    # [B
    .param p2, "paletteBytes"    # [B
    .param p3, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .param p4, "paletteKey"    # Ljava/lang/Integer;
    .param p5, "useRawDisplayedPalette"    # Z

    .line 803
    move-object/from16 v6, p0

    move-object/from16 v7, p4

    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_3

    .line 804
    if-nez v3, :cond_0

    .line 805
    move-object/from16 v8, p2

    move v5, v2

    goto :goto_3

    .line 807
    :cond_0
    mul-int/lit8 v4, v3, 0x2

    move-object/from16 v8, p2

    invoke-direct {v6, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v4

    .line 810
    .local v4, "raw":I
    nop

    .line 811
    if-nez p5, :cond_2

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->unfadedObjectPaletteAddress:Ljava/lang/Long;

    if-eqz v5, :cond_1

    goto :goto_1

    .line 812
    :cond_1
    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->correctPaletteColor(I)I

    move-result v5

    goto :goto_2

    .line 811
    :cond_2
    :goto_1
    move v5, v4

    .line 810
    :goto_2
    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->gbaColor(I)I

    move-result v5

    .end local v4    # "raw":I
    :goto_3
    aput v5, v1, v3

    .line 803
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move-object/from16 v8, p2

    move-object v9, v1

    .line 816
    .local v9, "currentPalette":[I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getStabilizeAnimatedPalettes()Z

    move-result v0

    const/4 v10, 0x4

    if-eqz v0, :cond_7

    if-eqz v7, :cond_7

    .line 817
    const/4 v0, 0x1

    invoke-static {v9, v0}, Lkotlin/collections/ArraysKt;->drop([II)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .local v1, "color":I
    const/4 v3, 0x0

    .line 818
    .local v3, "$i$a$-sumOfInt-GbaOverworldSceneReader$decode4BitSprite$palette$brightness$1":I
    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v4

    mul-int/lit8 v4, v4, 0x3

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v5

    mul-int/2addr v5, v10

    add-int/2addr v4, v5

    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    .line 817
    .end local v1    # "color":I
    .end local v3    # "$i$a$-sumOfInt-GbaOverworldSceneReader$decode4BitSprite$palette$brightness$1":I
    add-int/2addr v2, v4

    goto :goto_4

    :cond_4
    move v0, v2

    .line 820
    .local v0, "brightness":I
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedPalettes:Ljava/util/Map;

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;

    .line 821
    .local v1, "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;->getBrightness()I

    move-result v2

    if-le v0, v2, :cond_5

    goto :goto_5

    .line 824
    :cond_5
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;->getColors()[I

    move-result-object v0

    .end local v0    # "brightness":I
    .end local v1    # "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;
    goto :goto_7

    .line 822
    .restart local v0    # "brightness":I
    .restart local v1    # "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;
    :cond_6
    :goto_5
    move-object v2, v9

    .line 1197
    .local v2, "it":[I
    const/4 v3, 0x0

    .line 822
    .local v3, "$i$a$-also-GbaOverworldSceneReader$decode4BitSprite$palette$1":I
    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedPalettes:Ljava/util/Map;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;

    array-length v11, v2

    invoke-static {v2, v11}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v11

    const-string v12, "copyOf(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v5, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;-><init>([II)V

    invoke-interface {v4, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v2    # "it":[I
    .end local v3    # "$i$a$-also-GbaOverworldSceneReader$decode4BitSprite$palette$1":I
    goto :goto_6

    .line 826
    .end local v0    # "brightness":I
    .end local v1    # "cached":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedPalette;
    :cond_7
    nop

    .line 816
    :goto_6
    move-object v0, v9

    :goto_7
    move-object v11, v0

    .line 827
    .local v11, "palette":[I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v12, v0, [I

    .line 828
    .local v12, "pixels":[I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v13, 0x8

    div-int/lit8 v14, v0, 0x8

    .line 829
    .local v14, "tileColumns":I
    const/4 v0, 0x0

    .local v0, "tileY":I
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v1

    div-int/lit8 v15, v1, 0x8

    move v5, v0

    .end local v0    # "tileY":I
    .local v5, "tileY":I
    :goto_8
    if-ge v5, v15, :cond_b

    .line 830
    const/4 v0, 0x0

    move v4, v0

    .local v4, "tileX":I
    :goto_9
    if-ge v4, v14, :cond_a

    .line 831
    mul-int v0, v5, v14

    add-int/2addr v0, v4

    mul-int/lit8 v16, v0, 0x20

    .line 832
    .local v16, "tileOffset":I
    const/4 v0, 0x0

    move v3, v0

    .local v3, "row":I
    :goto_a
    if-ge v3, v13, :cond_9

    .line 833
    const/4 v0, 0x0

    move v2, v0

    .local v2, "columnPair":I
    :goto_b
    if-ge v2, v10, :cond_8

    .line 834
    mul-int/lit8 v0, v3, 0x4

    add-int v0, v16, v0

    add-int/2addr v0, v2

    aget-byte v0, p1, v0

    and-int/lit16 v1, v0, 0xff

    .line 835
    .local v1, "packed":I
    mul-int/lit8 v0, v4, 0x8

    mul-int/lit8 v17, v2, 0x2

    add-int v17, v0, v17

    .line 836
    .local v17, "x":I
    mul-int/lit8 v0, v5, 0x8

    add-int v18, v0, v3

    .line 837
    .local v18, "y":I
    and-int/lit8 v0, v1, 0xf

    aget v19, v11, v0

    move-object/from16 v0, p0

    move/from16 v20, v1

    .end local v1    # "packed":I
    .local v20, "packed":I
    move-object v1, v12

    move/from16 v21, v2

    .end local v2    # "columnPair":I
    .local v21, "columnPair":I
    move-object/from16 v2, p3

    move/from16 v22, v3

    .end local v3    # "row":I
    .local v22, "row":I
    move/from16 v3, v17

    move/from16 v23, v4

    .end local v4    # "tileX":I
    .local v23, "tileX":I
    move/from16 v4, v18

    move/from16 v24, v5

    .end local v5    # "tileY":I
    .local v24, "tileY":I
    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;III)V

    .line 838
    add-int/lit8 v3, v17, 0x1

    ushr-int/lit8 v0, v20, 0x4

    and-int/lit8 v0, v0, 0xf

    aget v5, v11, v0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;III)V

    .line 833
    .end local v17    # "x":I
    .end local v18    # "y":I
    .end local v20    # "packed":I
    add-int/lit8 v2, v21, 0x1

    move/from16 v3, v22

    move/from16 v4, v23

    move/from16 v5, v24

    .end local v21    # "columnPair":I
    .restart local v2    # "columnPair":I
    goto :goto_b

    .end local v22    # "row":I
    .end local v23    # "tileX":I
    .end local v24    # "tileY":I
    .restart local v3    # "row":I
    .restart local v4    # "tileX":I
    .restart local v5    # "tileY":I
    :cond_8
    move/from16 v21, v2

    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v24, v5

    .line 832
    .end local v2    # "columnPair":I
    .end local v3    # "row":I
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v22    # "row":I
    .restart local v23    # "tileX":I
    .restart local v24    # "tileY":I
    add-int/lit8 v3, v22, 0x1

    .end local v22    # "row":I
    .restart local v3    # "row":I
    goto :goto_a

    .end local v23    # "tileX":I
    .end local v24    # "tileY":I
    .restart local v4    # "tileX":I
    .restart local v5    # "tileY":I
    :cond_9
    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v24, v5

    .line 830
    .end local v3    # "row":I
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .end local v16    # "tileOffset":I
    .restart local v23    # "tileX":I
    .restart local v24    # "tileY":I
    add-int/lit8 v4, v23, 0x1

    .end local v23    # "tileX":I
    .restart local v4    # "tileX":I
    goto :goto_9

    .end local v24    # "tileY":I
    .restart local v5    # "tileY":I
    :cond_a
    move/from16 v23, v4

    move/from16 v24, v5

    .line 829
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v24    # "tileY":I
    add-int/lit8 v5, v24, 0x1

    .end local v24    # "tileY":I
    .restart local v5    # "tileY":I
    goto :goto_8

    .line 843
    .end local v5    # "tileY":I
    :cond_b
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v12, v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const-string v1, "createBitmap(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic decode4BitSprite$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;[B[BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;ZILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 6

    .line 796
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_0

    .line 801
    const/4 p5, 0x0

    move v5, p5

    goto :goto_0

    .line 796
    :cond_0
    move v5, p5

    :goto_0
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decode4BitSprite([B[BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;
    .locals 15
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .param p2, "paletteKey"    # Ljava/lang/Integer;
    .param p3, "useRawDisplayedPalette"    # Z

    .line 743
    move-object v6, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    div-int/lit8 v7, v0, 0x8

    .line 744
    .local v7, "tileColumns":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v0

    div-int/lit8 v8, v0, 0x8

    .line 745
    .local v8, "tileRows":I
    mul-int v0, v7, v8

    const/16 v1, 0x20

    mul-int/lit8 v9, v0, 0x20

    .line 746
    .local v9, "tileBytes":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 747
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getTileIndex()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x20

    mul-long/2addr v2, v4

    const-wide/32 v10, 0x6010000

    add-long/2addr v2, v10

    .line 748
    nop

    .line 746
    invoke-virtual {v0, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 749
    return-object v2

    .line 746
    :cond_0
    move-object v10, v0

    .line 750
    .local v10, "graphics":[B
    const-wide/32 v11, 0x5000200

    if-eqz p3, :cond_1

    .line 751
    goto :goto_0

    .line 753
    :cond_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->findUnfadedObjectPaletteAddress()Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 750
    :cond_2
    :goto_0
    nop

    .line 755
    .local v11, "paletteBase":J
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 756
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getPaletteIndex()I

    move-result v3

    int-to-long v13, v3

    mul-long/2addr v13, v4

    add-long/2addr v13, v11

    .line 757
    nop

    .line 755
    invoke-virtual {v0, v13, v14, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_3

    .line 758
    return-object v2

    .line 755
    :cond_3
    move-object v13, v0

    .line 759
    .local v13, "palette":[B
    array-length v0, v10

    if-lt v0, v9, :cond_5

    array-length v0, v13

    if-ge v0, v1, :cond_4

    goto :goto_1

    .line 760
    :cond_4
    move-object v0, p0

    move-object v1, v10

    move-object v2, v13

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decode4BitSprite([B[BLcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 759
    :cond_5
    :goto_1
    return-object v2
.end method

.method static synthetic decodeObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;ZILjava/lang/Object;)Landroid/graphics/Bitmap;
    .locals 0

    .line 738
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 740
    const/4 p2, 0x0

    .line 738
    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    .line 741
    const/4 p3, 0x0

    .line 738
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final dimensions(II)Lkotlin/Pair;
    .locals 14
    .param p1, "attribute0"    # I
    .param p2, "attribute1"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 902
    ushr-int/lit8 v0, p1, 0xe

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 903
    .local v0, "shape":I
    ushr-int/lit8 v2, p2, 0xe

    and-int/2addr v2, v1

    .line 905
    .local v2, "size":I
    new-array v3, v1, [[Lkotlin/Pair;

    const/4 v4, 0x4

    new-array v5, v4, [Lkotlin/Pair;

    const/16 v6, 0x8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v5, v8

    const/16 v7, 0x10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v5, v10

    const/16 v9, 0x20

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    const/4 v12, 0x2

    aput-object v11, v5, v12

    const/16 v11, 0x40

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v11, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v1

    aput-object v5, v3, v8

    .line 906
    new-array v5, v4, [Lkotlin/Pair;

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v8

    invoke-static {v9, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v10

    invoke-static {v9, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v12

    invoke-static {v11, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v5, v1

    aput-object v5, v3, v10

    .line 905
    nop

    .line 907
    new-array v4, v4, [Lkotlin/Pair;

    invoke-static {v6, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v8

    invoke-static {v6, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v10

    invoke-static {v7, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v12

    invoke-static {v9, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v4, v1

    aput-object v4, v3, v12

    .line 905
    nop

    .line 904
    move-object v1, v3

    .line 909
    .local v1, "dimensions":[[Lkotlin/Pair;
    move-object v3, v1

    check-cast v3, [Ljava/lang/Object;

    invoke-static {v3, v0}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lkotlin/Pair;

    if-eqz v3, :cond_0

    invoke-static {v3, v2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    return-object v3
.end method

.method private final distantEntityMarker()Landroid/graphics/Bitmap;
    .locals 10

    .line 965
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->distantMarker:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 1197
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    .line 965
    .local v1, "$i$a$-let-GbaOverworldSceneReader$distantEntityMarker$1":I
    return-object v0

    .line 966
    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v1    # "$i$a$-let-GbaOverworldSceneReader$distantEntityMarker$1":I
    :cond_0
    const/16 v0, 0x200

    new-array v0, v0, [I

    .line 967
    .local v0, "pixels":[I
    const/16 v1, 0x14

    const/16 v2, 0x1c

    const/16 v3, 0x18

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    .line 968
    .local v1, "outline":I
    const/16 v2, 0xc4

    const/16 v3, 0x3a

    const/16 v4, 0xf6

    invoke-static {v4, v2, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    .line 969
    .local v2, "fill":I
    const/4 v3, 0x6

    .local v3, "y":I
    :goto_0
    const/16 v4, 0x1a

    if-ge v3, v4, :cond_9

    const/4 v4, 0x3

    .local v4, "x":I
    :goto_1
    const/16 v5, 0xd

    if-ge v4, v5, :cond_8

    .line 970
    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eq v4, v5, :cond_2

    const/16 v8, 0xc

    if-eq v4, v8, :cond_2

    const/4 v8, 0x6

    if-eq v3, v8, :cond_2

    const/16 v8, 0x19

    if-ne v3, v8, :cond_1

    goto :goto_2

    :cond_1
    move v8, v6

    goto :goto_3

    :cond_2
    :goto_2
    move v8, v7

    .line 971
    .local v8, "edge":Z
    :goto_3
    if-nez v8, :cond_5

    const/16 v9, 0xb

    if-gt v5, v3, :cond_3

    if-ge v3, v9, :cond_3

    move v5, v7

    goto :goto_4

    :cond_3
    move v5, v6

    :goto_4
    if-eqz v5, :cond_7

    const/4 v5, 0x5

    if-gt v5, v4, :cond_4

    if-ge v4, v9, :cond_4

    move v6, v7

    :cond_4
    if-eqz v6, :cond_7

    :cond_5
    mul-int/lit8 v5, v3, 0x10

    add-int/2addr v5, v4

    if-eqz v8, :cond_6

    move v6, v1

    goto :goto_5

    :cond_6
    move v6, v2

    :goto_5
    aput v6, v0, v5

    .line 969
    .end local v8    # "edge":Z
    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .end local v4    # "x":I
    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 973
    .end local v3    # "y":I
    :cond_9
    const/16 v3, 0x20

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v5, 0x10

    invoke-static {v0, v5, v3, v4}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    const-string v4, "createBitmap(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v3

    .line 1197
    .local v4, "it":Landroid/graphics/Bitmap;
    const/4 v5, 0x0

    .line 973
    .local v5, "$i$a$-also-GbaOverworldSceneReader$distantEntityMarker$2":I
    sput-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->distantMarker:Landroid/graphics/Bitmap;

    .end local v4    # "it":Landroid/graphics/Bitmap;
    .end local v5    # "$i$a$-also-GbaOverworldSceneReader$distantEntityMarker$2":I
    return-object v3
.end method

.method private final findUnfadedObjectPaletteAddress()Ljava/lang/Long;
    .locals 11

    .line 764
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->unfadedObjectPaletteAddress:Ljava/lang/Long;

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 1197
    .local v0, "it":J
    const/4 v2, 0x0

    .line 764
    .local v2, "$i$a$-let-GbaOverworldSceneReader$findUnfadedObjectPaletteAddress$1":I
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    return-object v3

    .line 765
    .end local v0    # "it":J
    .end local v2    # "$i$a$-let-GbaOverworldSceneReader$findUnfadedObjectPaletteAddress$1":I
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getPaletteCorrection()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;->HEART_AND_SOUL_TIME_OF_DAY:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaPaletteCorrection;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_6

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->paletteSearchAttempted:Z

    if-eqz v0, :cond_1

    goto :goto_1

    .line 766
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->paletteSearchAttempted:Z

    .line 767
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v3, 0x5000200

    const/16 v1, 0x100

    invoke-virtual {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_2

    return-object v2

    .line 768
    .local v0, "displayed":[B
    :cond_2
    const/16 v1, 0x4000

    .line 769
    .local v1, "chunkSize":I
    const-wide/32 v3, 0x2000000

    .line 770
    .local v3, "address":J
    :goto_0
    const-wide/32 v5, 0x2040000

    cmp-long v5, v3, v5

    if-gez v5, :cond_5

    .line 771
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual {v5, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v5

    .line 772
    .local v5, "bytes":[B
    if-nez v5, :cond_3

    .line 773
    int-to-long v6, v1

    add-long/2addr v3, v6

    .line 774
    goto :goto_0

    .line 776
    :cond_3
    invoke-direct {p0, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->indexOf([B[B)I

    move-result v6

    .line 777
    .local v6, "match":I
    if-ltz v6, :cond_4

    .line 780
    int-to-long v7, v6

    add-long/2addr v7, v3

    const-wide/16 v9, 0x200

    sub-long/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 1197
    .local v7, "it":J
    const/4 v9, 0x0

    .line 780
    .local v9, "$i$a$-also-GbaOverworldSceneReader$findUnfadedObjectPaletteAddress$2":I
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iput-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->unfadedObjectPaletteAddress:Ljava/lang/Long;

    .end local v7    # "it":J
    .end local v9    # "$i$a$-also-GbaOverworldSceneReader$findUnfadedObjectPaletteAddress$2":I
    return-object v2

    .line 782
    :cond_4
    int-to-long v7, v1

    add-long/2addr v3, v7

    .end local v5    # "bytes":[B
    .end local v6    # "match":I
    goto :goto_0

    .line 784
    :cond_5
    return-object v2

    .line 765
    .end local v0    # "displayed":[B
    .end local v1    # "chunkSize":I
    .end local v3    # "address":J
    :cond_6
    :goto_1
    return-object v2
.end method

.method private final gbaColor(I)I
    .locals 4
    .param p1, "value"    # I

    .line 913
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 914
    .local v0, "red":I
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 915
    .local v1, "green":I
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 916
    .local v2, "blue":I
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    return v3
.end method

.method private final indexOf([B[B)I
    .locals 7
    .param p1, "$this$indexOf"    # [B
    .param p2, "needle"    # [B

    .line 788
    array-length v0, p2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, -0x1

    if-nez v0, :cond_5

    array-length v0, p2

    array-length v2, p1

    if-le v0, v2, :cond_1

    goto :goto_3

    .line 789
    :cond_1
    const/4 v0, 0x0

    .local v0, "start":I
    array-length v2, p1

    array-length v3, p2

    sub-int/2addr v2, v3

    if-gt v0, v2, :cond_4

    .line 790
    :goto_1
    const/4 v3, 0x0

    .local v3, "index":I
    array-length v4, p2

    :goto_2
    if-ge v3, v4, :cond_3

    add-int v5, v0, v3

    aget-byte v5, p1, v5

    aget-byte v6, p2, v3

    if-ne v5, v6, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 789
    .end local v3    # "index":I
    :cond_2
    if-eq v0, v2, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 791
    :cond_3
    return v0

    .line 793
    .end local v0    # "start":I
    :cond_4
    return v1

    .line 788
    :cond_5
    :goto_3
    return v1
.end method

.method private final isFlagSet([BI)Z
    .locals 5
    .param p1, "$this$isFlagSet"    # [B
    .param p2, "flag"    # I

    .line 960
    div-int/lit8 v0, p2, 0x8

    .line 961
    .local v0, "byte":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_0

    array-length v3, p1

    if-ge v0, v3, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v3, :cond_1

    aget-byte v3, p1, v0

    rem-int/lit8 v4, p2, 0x8

    shl-int v4, v1, v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    return v1
.end method

.method private final isPlausibleCharacterBitmap(Landroid/graphics/Bitmap;)Z
    .locals 16
    .param p1, "bitmap"    # Landroid/graphics/Bitmap;

    .line 683
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    .line 684
    .local v0, "pixels":[I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, p1

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 685
    move-object v1, v0

    .local v1, "$this$filter$iv":[I
    const/4 v2, 0x0

    .line 1203
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo$iv$iv":[I
    const/4 v5, 0x0

    .line 1204
    .local v5, "$i$f$filterTo":I
    array-length v6, v4

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    const/4 v9, 0x1

    if-ge v8, v6, :cond_2

    aget v10, v4, v8

    .local v10, "element$iv$iv":I
    move v11, v10

    .local v11, "it":I
    const/4 v12, 0x0

    .line 685
    .local v12, "$i$a$-filter-GbaOverworldSceneReader$isPlausibleCharacterBitmap$opaque$1":I
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v13

    if-eqz v13, :cond_0

    goto :goto_1

    :cond_0
    move v9, v7

    .line 1204
    .end local v11    # "it":I
    .end local v12    # "$i$a$-filter-GbaOverworldSceneReader$isPlausibleCharacterBitmap$opaque$1":I
    :goto_1
    if-eqz v9, :cond_1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v10    # "element$iv$iv":I
    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 1205
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":[I
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 1203
    nop

    .line 685
    .end local v1    # "$this$filter$iv":[I
    .end local v2    # "$i$f$filter":I
    move-object v1, v3

    .line 686
    .local v1, "opaque":Ljava/util/List;
    array-length v2, v0

    const/4 v3, 0x3

    mul-int/2addr v2, v3

    const/4 v4, 0x4

    div-int/2addr v2, v4

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    const/16 v6, 0x18

    if-gt v6, v5, :cond_3

    if-gt v5, v2, :cond_3

    move v2, v9

    goto :goto_2

    :cond_3
    move v2, v7

    :goto_2
    if-nez v2, :cond_4

    return v7

    .line 687
    :cond_4
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v2

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v5}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->distinct(Lkotlin/sequences/Sequence;)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/sequences/SequencesKt;->take(Lkotlin/sequences/Sequence;I)Lkotlin/sequences/Sequence;

    move-result-object v2

    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->count(Lkotlin/sequences/Sequence;)I

    move-result v2

    .line 688
    .local v2, "colors":I
    if-ge v2, v3, :cond_5

    return v7

    .line 689
    :cond_5
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v4, 0x0

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 1197
    nop

    .local v6, "it":I
    const/4 v8, 0x0

    .line 689
    .local v8, "$i$a$-sumOfLong-GbaOverworldSceneReader$isPlausibleCharacterBitmap$averageLuma$1":I
    invoke-static {v6}, Landroid/graphics/Color;->red(I)I

    move-result v10

    int-to-long v10, v10

    const-wide/16 v12, 0x3

    mul-long/2addr v10, v12

    invoke-static {v6}, Landroid/graphics/Color;->green(I)I

    move-result v12

    int-to-long v12, v12

    const-wide/16 v14, 0x4

    mul-long/2addr v12, v14

    add-long/2addr v10, v12

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    int-to-long v12, v12

    const-wide/16 v14, 0x2

    mul-long/2addr v12, v14

    add-long/2addr v10, v12

    .end local v6    # "it":I
    .end local v8    # "$i$a$-sumOfLong-GbaOverworldSceneReader$isPlausibleCharacterBitmap$averageLuma$1":I
    add-long/2addr v4, v10

    goto :goto_3

    .line 690
    :cond_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    int-to-long v10, v3

    const-wide/16 v12, 0x9

    mul-long/2addr v10, v12

    .line 689
    div-long/2addr v4, v10

    .line 691
    .local v4, "averageLuma":J
    const-wide/16 v10, 0x18

    cmp-long v3, v4, v10

    if-ltz v3, :cond_7

    move v7, v9

    :cond_7
    return v7
.end method

.method private static final isPlausibleCharacterBitmap$lambda$67(I)I
    .locals 1
    .param p0, "it"    # I

    .line 687
    const v0, 0xffffff

    and-int/2addr v0, p0

    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 949
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final littleEndianUInt([B)J
    .locals 7
    .param p1, "bytes"    # [B

    .line 954
    const/4 v0, 0x0

    aget-byte v0, p1, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    .line 955
    const/4 v4, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    .line 954
    or-long/2addr v0, v4

    .line 956
    const/4 v4, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    .line 954
    or-long/2addr v0, v4

    .line 957
    const/4 v4, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v2, v4

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    .line 954
    or-long/2addr v0, v2

    .line 957
    return-wide v0
.end method

.method private final mix([F[FF)[F
    .locals 6
    .param p1, "end"    # [F
    .param p2, "start"    # [F
    .param p3, "startWeight"    # F

    .line 946
    const/4 v0, 0x3

    new-array v1, v0, [F

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p1, v2

    aget v4, p2, v2

    aget v5, p1, v2

    sub-float/2addr v4, v5

    mul-float/2addr v4, p3

    add-float/2addr v3, v4

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private final normalizeBrightness(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 17
    .param p1, "source"    # Landroid/graphics/Bitmap;
    .param p2, "reference"    # Landroid/graphics/Bitmap;

    .line 847
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v0, v0, [I

    .line 848
    .local v0, "sourcePixels":[I
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    new-array v10, v1, [I

    .line 849
    .local v10, "referencePixels":[I
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v1, p1

    move-object v2, v0

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 850
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object/from16 v2, p2

    move-object v3, v10

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 864
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->normalizeBrightness$averageLuma([I)F

    move-result v1

    .line 865
    .local v1, "current":F
    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->normalizeBrightness$averageLuma([I)F

    move-result v2

    .line 866
    .local v2, "target":F
    const/4 v3, 0x0

    cmpg-float v3, v1, v3

    if-lez v3, :cond_3

    cmpg-float v3, v2, v1

    if-gtz v3, :cond_0

    move/from16 v16, v1

    goto/16 :goto_2

    .line 867
    :cond_0
    div-float v3, v2, v1

    const/high16 v4, 0x40300000    # 2.75f

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v3

    .line 868
    .local v3, "scale":F
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->getIndices([I)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1206
    .local v5, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v7, v6

    check-cast v7, Lkotlin/collections/IntIterator;

    invoke-virtual {v7}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v7

    .local v7, "element$iv":I
    move v8, v7

    .local v8, "index":I
    const/4 v9, 0x0

    .line 869
    .local v9, "$i$a$-forEach-GbaOverworldSceneReader$normalizeBrightness$1":I
    aget v11, v0, v8

    .line 870
    .local v11, "color":I
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    if-eqz v12, :cond_1

    .line 871
    nop

    .line 872
    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    .line 873
    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v3

    invoke-static {v13}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v13

    const/16 v14, 0xff

    invoke-static {v13, v14}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v13

    .line 874
    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v3

    invoke-static {v15}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v15

    invoke-static {v15, v14}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v15

    .line 875
    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v3

    invoke-static {v14}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v14

    move/from16 v16, v1

    const/16 v1, 0xff

    .end local v1    # "current":F
    .local v16, "current":F
    invoke-static {v14, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v1

    .line 871
    invoke-static {v12, v13, v15, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    aput v1, v0, v8

    goto :goto_1

    .line 870
    .end local v16    # "current":F
    .restart local v1    # "current":F
    :cond_1
    move/from16 v16, v1

    .line 878
    .end local v1    # "current":F
    .restart local v16    # "current":F
    :goto_1
    nop

    .line 1206
    .end local v8    # "index":I
    .end local v9    # "$i$a$-forEach-GbaOverworldSceneReader$normalizeBrightness$1":I
    .end local v11    # "color":I
    move/from16 v1, v16

    .end local v7    # "element$iv":I
    goto :goto_0

    .line 1207
    .end local v16    # "current":F
    .restart local v1    # "current":F
    :cond_2
    move/from16 v16, v1

    .line 879
    .end local v1    # "current":F
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach":I
    .restart local v16    # "current":F
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v4, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v4, "createBitmap(...)"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    .line 866
    .end local v3    # "scale":F
    .end local v16    # "current":F
    .restart local v1    # "current":F
    :cond_3
    move/from16 v16, v1

    .end local v1    # "current":F
    .restart local v16    # "current":F
    :goto_2
    return-object p1
.end method

.method private static final normalizeBrightness$averageLuma([I)F
    .locals 16
    .param p0, "pixels"    # [I

    .line 853
    const-wide/16 v0, 0x0

    .line 854
    .local v0, "total":J
    const/4 v2, 0x0

    .line 855
    .local v2, "count":I
    move-object/from16 v3, p0

    .local v3, "$this$forEach$iv":[I
    const/4 v4, 0x0

    .line 1217
    .local v4, "$i$f$forEach":I
    array-length v5, v3

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v5, :cond_1

    aget v7, v3, v6

    .local v7, "element$iv":I
    move v8, v7

    .local v8, "color":I
    const/4 v9, 0x0

    .line 856
    .local v9, "$i$a$-forEach-GbaOverworldSceneReader$normalizeBrightness$averageLuma$1":I
    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v10

    if-eqz v10, :cond_0

    .line 857
    invoke-static {v8}, Landroid/graphics/Color;->red(I)I

    move-result v10

    int-to-long v10, v10

    const-wide/16 v12, 0x3

    mul-long/2addr v10, v12

    invoke-static {v8}, Landroid/graphics/Color;->green(I)I

    move-result v12

    int-to-long v12, v12

    const-wide/16 v14, 0x4

    mul-long/2addr v12, v14

    add-long/2addr v10, v12

    invoke-static {v8}, Landroid/graphics/Color;->blue(I)I

    move-result v12

    int-to-long v12, v12

    const-wide/16 v14, 0x2

    mul-long/2addr v12, v14

    add-long/2addr v10, v12

    add-long/2addr v0, v10

    .line 858
    add-int/lit8 v2, v2, 0x1

    .line 860
    :cond_0
    nop

    .line 1217
    .end local v8    # "color":I
    .end local v9    # "$i$a$-forEach-GbaOverworldSceneReader$normalizeBrightness$averageLuma$1":I
    nop

    .end local v7    # "element$iv":I
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 1218
    :cond_1
    nop

    .line 861
    .end local v3    # "$this$forEach$iv":[I
    .end local v4    # "$i$f$forEach":I
    if-nez v2, :cond_2

    const/4 v3, 0x0

    goto :goto_1

    :cond_2
    long-to-float v3, v0

    int-to-float v4, v2

    const/high16 v5, 0x41100000    # 9.0f

    mul-float/2addr v4, v5

    div-float/2addr v3, v4

    :goto_1
    return v3
.end method

.method public static synthetic read$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;ZILjava/lang/Object;)Ljava/util/List;
    .locals 0

    .line 118
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    .line 120
    const/4 p2, 0x0

    .line 118
    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    .line 121
    const/4 p3, 0x0

    .line 118
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static final read$lambda$23(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 362
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$25(Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z
    .locals 8
    .param p0, "$matchedEventObjects"    # Ljava/util/List;
    .param p1, "possible"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    const-string v0, "possible"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1214
    .local v1, "$i$f$any":I
    instance-of v2, v0, Ljava/util/Collection;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1215
    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v6, 0x0

    .line 363
    .local v6, "$i$a$-any-GbaOverworldSceneReader$read$transientCharacters$2$1":I
    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {p1, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->isNear(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;F)Z

    move-result v5

    .line 1215
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v6    # "$i$a$-any-GbaOverworldSceneReader$read$transientCharacters$2$1":I
    if-eqz v5, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    .line 1216
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_2
    nop

    .line 363
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$any":I
    :goto_0
    return v3
.end method

.method private static final read$lambda$27(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .locals 18
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;
    .param p1, "$location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "$playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .param p3, "character"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    const-string v0, "character"

    move-object/from16 v7, p3

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 365
    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;ZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    move-object v2, v0

    .line 1197
    .local v2, "p0":Landroid/graphics/Bitmap;
    const/4 v3, 0x0

    .local v3, "$i$a$-takeIf-GbaOverworldSceneReader$read$transientCharacters$3$bitmap$1":I
    const/4 v4, 0x0

    .line 365
    .local v4, "$i$f$read$lambda$27$stub_for_inlining$26":I
    move-object/from16 v5, p0

    invoke-direct {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->isPlausibleCharacterBitmap(Landroid/graphics/Bitmap;)Z

    move-result v2

    .end local v2    # "p0":Landroid/graphics/Bitmap;
    .end local v3    # "$i$a$-takeIf-GbaOverworldSceneReader$read$transientCharacters$3$bitmap$1":I
    .end local v4    # "$i$f$read$lambda$27$stub_for_inlining$26":I
    if-eqz v2, :cond_0

    move-object v11, v0

    goto :goto_0

    :cond_0
    move-object v11, v1

    :goto_0
    if-nez v11, :cond_1

    goto :goto_1

    .line 367
    .local v11, "bitmap":Landroid/graphics/Bitmap;
    :cond_1
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 368
    .local v0, "characterCenterX":F
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v3

    add-int/2addr v1, v3

    .line 369
    .local v1, "characterFeetY":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 370
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v2

    add-float/2addr v6, v8

    sub-float v2, v0, v6

    const/high16 v6, 0x41800000    # 16.0f

    div-float/2addr v2, v6

    invoke-static {v2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v2

    add-int v9, v4, v2

    .line 371
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v8

    add-int/2addr v4, v8

    sub-int v4, v1, v4

    int-to-float v4, v4

    div-float/2addr v4, v6

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    add-int v10, v2, v4

    .line 372
    nop

    .line 373
    nop

    .line 374
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->QUEST:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    .line 375
    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getOamSlot()I

    move-result v2

    rsub-int v14, v2, -0x100

    .line 369
    const/16 v16, 0x40

    const/16 v17, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    move-object v8, v3

    invoke-direct/range {v8 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 376
    return-object v3

    .line 365
    .end local v0    # "characterCenterX":F
    .end local v1    # "characterFeetY":I
    .end local v11    # "bitmap":Landroid/graphics/Bitmap;
    :cond_2
    move-object/from16 v5, p0

    .line 366
    :goto_1
    return-object v1
.end method

.method private static final read$lambda$39(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Ljava/lang/CharSequence;
    .locals 8
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 443
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v4

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getTileIndex()I

    move-result v5

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getPaletteIndex()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ":"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",p"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private static final read$lambda$40(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;)Ljava/lang/CharSequence;
    .locals 5
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 445
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v1

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getHeight()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private static final read$lambda$42(Ljava/util/Set;Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/util/Map$Entry;)Z
    .locals 5
    .param p0, "$activeKeys"    # Ljava/util/Set;
    .param p1, "$retainBeyond"    # Ljava/lang/Integer;
    .param p2, "$location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    const-string v0, "<destruct>"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 455
    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .local v0, "key":I
    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 456
    .local p3, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 457
    :cond_0
    const/4 v1, 0x1

    if-eqz p1, :cond_3

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v3

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-eq v3, v4, :cond_1

    goto :goto_1

    .line 463
    :cond_1
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-gt v3, v4, :cond_2

    .line 464
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-gt v3, v4, :cond_2

    move v2, v1

    goto :goto_0

    :cond_2
    nop

    :goto_0
    return v2

    .line 458
    :cond_3
    :goto_1
    return v1
.end method

.method private static final read$lambda$8(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)Z
    .locals 4
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    const/4 v2, 0x1

    if-gt v2, v0, :cond_0

    const/16 v3, 0xfe

    if-ge v0, v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    move v1, v2

    :cond_1
    return v1
.end method

.method private final readDynamicGraphics()Ljava/util/Map;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 883
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getDynamicGraphicsStart()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 884
    .local v1, "start":I
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getSaveBlockPointerAddress()Ljava/lang/Long;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 885
    .local v2, "pointerAddress":J
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getDynamicGraphicsVarsOffset()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_9

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getDynamicGraphicsCount()I

    move-result v4

    if-gtz v4, :cond_0

    move/from16 v18, v1

    move-wide/from16 v19, v2

    goto/16 :goto_5

    .line 886
    :cond_0
    nop

    .line 887
    nop

    .line 886
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const/4 v5, 0x4

    invoke-virtual {v4, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-eqz v4, :cond_8

    move-object v6, v4

    .line 1197
    .local v6, "it":[B
    const/4 v7, 0x0

    .line 886
    .local v7, "$i$a$-takeIf-GbaOverworldSceneReader$readDynamicGraphics$saveBlock$1":I
    array-length v8, v6

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-ne v8, v5, :cond_1

    move v5, v9

    goto :goto_0

    :cond_1
    move v5, v10

    .end local v6    # "it":[B
    .end local v7    # "$i$a$-takeIf-GbaOverworldSceneReader$readDynamicGraphics$saveBlock$1":I
    :goto_0
    const/4 v6, 0x0

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    move-object v4, v6

    .line 887
    :goto_1
    if-eqz v4, :cond_7

    .line 886
    nop

    .line 887
    nop

    .line 1197
    .local v4, "p0":[B
    const/4 v5, 0x0

    .local v5, "$i$f$readDynamicGraphics$stub_for_inlining$76":I
    const/4 v7, 0x0

    .line 887
    .local v7, "$i$a$-let-GbaOverworldSceneReader$readDynamicGraphics$saveBlock$2":I
    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianUInt([B)J

    move-result-wide v4

    .line 886
    .end local v4    # "p0":[B
    .end local v5    # "$i$f$readDynamicGraphics$stub_for_inlining$76":I
    .end local v7    # "$i$a$-let-GbaOverworldSceneReader$readDynamicGraphics$saveBlock$2":I
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 887
    move-object v5, v4

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 1197
    .local v7, "it":J
    const/4 v5, 0x0

    .line 887
    .local v5, "$i$a$-takeIf-GbaOverworldSceneReader$readDynamicGraphics$saveBlock$3":I
    const-wide/32 v11, 0x2000000

    cmp-long v11, v11, v7

    if-gtz v11, :cond_3

    const-wide/32 v11, 0x2040000

    cmp-long v11, v7, v11

    if-gez v11, :cond_3

    goto :goto_2

    :cond_3
    move v9, v10

    .end local v5    # "$i$a$-takeIf-GbaOverworldSceneReader$readDynamicGraphics$saveBlock$3":I
    .end local v7    # "it":J
    :goto_2
    if-eqz v9, :cond_4

    move-object v6, v4

    .line 886
    :cond_4
    if-eqz v6, :cond_8

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 888
    .local v4, "saveBlock":J
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getDynamicGraphicsVarsOffset()J

    move-result-wide v7

    add-long/2addr v7, v4

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getDynamicGraphicsCount()I

    move-result v9

    mul-int/lit8 v9, v9, 0x2

    invoke-virtual {v6, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-nez v6, :cond_5

    .line 889
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v6

    return-object v6

    .line 890
    .local v6, "bytes":[B
    :cond_5
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getDynamicGraphicsCount()I

    move-result v7

    invoke-static {v10, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$associate$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1208
    .local v8, "$i$f$associate":I
    const/16 v9, 0xa

    invoke-static {v7, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-static {v9, v10}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v9

    .line 1209
    .local v9, "capacity$iv":I
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v10, Ljava/util/Map;

    .local v10, "destination$iv$iv":Ljava/util/Map;
    move-object v11, v7

    .local v11, "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1210
    .local v12, "$i$f$associateTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_6

    move-object v14, v13

    check-cast v14, Lkotlin/collections/IntIterator;

    invoke-virtual {v14}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v14

    .line 1211
    .local v14, "element$iv$iv":I
    move v15, v14

    .local v15, "index":I
    const/16 v16, 0x0

    .line 891
    .local v16, "$i$a$-associate-GbaOverworldSceneReader$readDynamicGraphics$1":I
    add-int v17, v1, v15

    move/from16 v18, v1

    .end local v1    # "start":I
    .local v18, "start":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-wide/from16 v19, v2

    .end local v2    # "pointerAddress":J
    .local v19, "pointerAddress":J
    mul-int/lit8 v2, v15, 0x2

    invoke-direct {v0, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    .line 1211
    .end local v15    # "index":I
    .end local v16    # "$i$a$-associate-GbaOverworldSceneReader$readDynamicGraphics$1":I
    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v10, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v1, v18

    move-wide/from16 v2, v19

    goto :goto_3

    .line 1213
    .end local v14    # "element$iv$iv":I
    .end local v18    # "start":I
    .end local v19    # "pointerAddress":J
    .restart local v1    # "start":I
    .restart local v2    # "pointerAddress":J
    :cond_6
    nop

    .line 1209
    .end local v10    # "destination$iv$iv":Ljava/util/Map;
    .end local v11    # "$this$associateTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$associateTo":I
    nop

    .line 890
    .end local v7    # "$this$associate$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$associate":I
    .end local v9    # "capacity$iv":I
    return-object v10

    .line 887
    .end local v4    # "saveBlock":J
    .end local v6    # "bytes":[B
    :cond_7
    move/from16 v18, v1

    move-wide/from16 v19, v2

    .end local v1    # "start":I
    .end local v2    # "pointerAddress":J
    .restart local v18    # "start":I
    .restart local v19    # "pointerAddress":J
    goto :goto_4

    .line 886
    .end local v18    # "start":I
    .end local v19    # "pointerAddress":J
    .restart local v1    # "start":I
    .restart local v2    # "pointerAddress":J
    :cond_8
    move/from16 v18, v1

    move-wide/from16 v19, v2

    .line 887
    .end local v1    # "start":I
    .end local v2    # "pointerAddress":J
    .restart local v18    # "start":I
    .restart local v19    # "pointerAddress":J
    :goto_4
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 885
    .end local v18    # "start":I
    .end local v19    # "pointerAddress":J
    .restart local v1    # "start":I
    .restart local v2    # "pointerAddress":J
    :cond_9
    move/from16 v18, v1

    move-wide/from16 v19, v2

    .end local v1    # "start":I
    .end local v2    # "pointerAddress":J
    .restart local v18    # "start":I
    .restart local v19    # "pointerAddress":J
    :goto_5
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 884
    .end local v18    # "start":I
    .end local v19    # "pointerAddress":J
    .restart local v1    # "start":I
    :cond_a
    move/from16 v18, v1

    .end local v1    # "start":I
    .restart local v18    # "start":I
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 883
    .end local v18    # "start":I
    :cond_b
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method

.method public final setSwapMapIds(Z)V
    .locals 0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->swapMapIds:Z
    return-void
.end method

.method private final readEvent([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .locals 16
    .param p1, "bytes"    # [B
    .param p2, "slot"    # I
    .param p3, "offset"    # I

    .line 695
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v2

    add-int v2, p3, v2

    array-length v3, v1

    const/4 v4, 0x0

    if-le v2, v3, :cond_0

    return-object v4

    .line 696
    :cond_0
    aget-byte v2, v1, p3

    const/4 v3, 0x1

    and-int/2addr v2, v3

    const/4 v5, 0x0

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v5

    .line 697
    .local v2, "active":Z
    :goto_0
    if-nez v2, :cond_2

    return-object v4

    .line 698
    :cond_2
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getGraphicsIdIs16Bit()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 699
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getGraphicsIdOffset()I

    move-result v4

    add-int v4, p3, v4

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v4

    move v9, v4

    goto :goto_1

    .line 701
    :cond_3
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getGraphicsIdOffset()I

    move-result v4

    add-int v4, p3, v4

    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    move v9, v4

    .line 698
    :goto_1
    nop

    .line 703
    .local v9, "graphicsId":I
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->swapMapIds:Z
    if-eqz v4, :eclat_graphics_id_ready
    and-int/lit16 v9, v9, 0xff
    :eclat_graphics_id_ready
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .line 704
    nop

    .line 705
    add-int/lit8 v6, p3, 0x2

    aget-byte v6, v1, v6

    and-int/2addr v6, v3

    if-eqz v6, :cond_4

    move v8, v3

    goto :goto_2

    :cond_4
    move v8, v5

    .line 706
    :goto_2
    nop

    .line 707
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getLocalIdOffset()I

    move-result v3

    add-int v3, p3, v3

    aget-byte v3, v1, v3

    and-int/lit16 v10, v3, 0xff

    .line 708
    add-int/lit8 v3, p3, 0x9

    aget-byte v3, v1, v3

    and-int/lit16 v11, v3, 0xff

    .line 709
    add-int/lit8 v3, p3, 0xa

    aget-byte v3, v1, v3

    and-int/lit16 v12, v3, 0xff

    .line 710
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMapXOffset()I

    move-result v3

    add-int v3, p3, v3

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getCoordinateAdjustment()I

    move-result v5

    add-int v13, v3, v5

    .line 711
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMapYOffset()I

    move-result v3

    add-int v3, p3, v3

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v3

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getCoordinateAdjustment()I

    move-result v5

    add-int v14, v3, v5

    .line 712
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFacingDirectionOffset()I

    move-result v3

    add-int v3, p3, v3

    aget-byte v3, v1, v3

    and-int/lit8 v15, v3, 0xf

    .line 703
    move-object v6, v4

    move/from16 v7, p2

    invoke-direct/range {v6 .. v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;-><init>(IZIIIIIII)V

    return-object v4
.end method

.method public final readLiveFrame([BI)Landroid/graphics/Bitmap;
    .locals 3
    if-ltz p2, :live_frame_unavailable
    const/16 v0, 0x80
    if-ge p2, v0, :live_frame_unavailable
    if-eqz p1, :live_frame_unavailable
    array-length v0, p1
    const/16 v1, 0x400
    if-lt v0, v1, :live_frame_unavailable
    mul-int/lit8 v0, p2, 0x8
    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    move-result-object v0
    if-eqz v0, :live_frame_unavailable
    const/4 v1, 0x0
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
    :live_frame_unavailable
    const/4 v0, 0x0
    return-object v0
.end method

.method private final readObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .locals 21
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 717
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    add-int/lit8 v2, p2, 0x5

    array-length v3, v1

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    return-object v4

    .line 718
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v2

    .line 719
    .local v2, "attribute0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v3

    .line 720
    .local v3, "attribute1":I
    add-int/lit8 v5, p2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v5

    .line 721
    .local v5, "attribute2":I
    and-int/lit16 v6, v2, 0x100

    const/4 v8, 0x0

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    move v6, v8

    .line 722
    .local v6, "usesAffineMatrix":Z
    :goto_0
    if-nez v6, :cond_2

    and-int/lit16 v9, v2, 0x200

    if-eqz v9, :cond_2

    const/4 v9, 0x1

    goto :goto_1

    :cond_2
    move v9, v8

    .line 723
    .local v9, "disabled":Z
    :goto_1
    if-eqz v9, :cond_3

    return-object v4

    .line 724
    :cond_3
    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v10

    if-nez v10, :cond_4

    return-object v4

    :cond_4
    move-object v4, v10

    .line 725
    .local v4, "dimensions":Lkotlin/Pair;
    new-instance v20, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .line 726
    div-int/lit8 v11, p2, 0x8

    .line 727
    and-int/lit16 v12, v3, 0x1ff

    .line 728
    and-int/lit16 v13, v2, 0xff

    .line 729
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v14

    .line 730
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v15

    .line 731
    and-int/lit16 v10, v5, 0x3ff

    .line 732
    ushr-int/lit8 v16, v5, 0xc

    and-int/lit8 v17, v16, 0xf

    .line 733
    if-nez v6, :cond_5

    and-int/lit16 v7, v3, 0x1000

    if-eqz v7, :cond_5

    const/16 v18, 0x1

    goto :goto_2

    :cond_5
    move/from16 v18, v8

    .line 734
    :goto_2
    if-nez v6, :cond_6

    and-int/lit16 v7, v3, 0x2000

    if-eqz v7, :cond_6

    const/16 v19, 0x1

    goto :goto_3

    :cond_6
    move/from16 v19, v8

    .line 725
    :goto_3
    move v7, v10

    move-object/from16 v10, v20

    move/from16 v16, v7

    invoke-direct/range {v10 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;-><init>(IIIIIIIZZ)V

    return-object v20
.end method

.method private final setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;III)V
    .locals 3
    .param p1, "pixels"    # [I
    .param p2, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "color"    # I

    .line 896
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getFlipHorizontally()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 897
    .local v0, "destinationX":I
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getFlipVertically()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 898
    .local v1, "destinationY":I
    :goto_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v2

    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    aput p5, p1, v2

    .line 899
    return-void
.end method

.method private final signedShort([BI)I
    .locals 1
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 951
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->littleEndianShort([BI)I

    move-result v0

    int-to-short v0, v0

    return v0
.end method


# virtual methods
.method public final mergeActiveEventSprites([BLjava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 12

    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    if-eqz p1, :merge_done
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I
    move-result v2
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I
    move-result v3
    mul-int v4, v2, v3
    array-length v5, p1
    if-lt v5, v4, :merge_done
    const/4 v4, 0x0
    :merge_event_loop
    if-ge v4, v2, :merge_done
    mul-int v5, v4, v3
    invoke-direct {p0, p1, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readEvent([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    move-result-object v5
    if-eqz v5, :merge_next_event
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z
    move-result v6
    if-nez v6, :merge_next_event
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I
    move-result v6
    const/4 v7, 0x0
    const/4 v8, -0x1
    :merge_find_latest
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
    move-result v9
    if-ge v7, v9, :merge_find_old_start
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v10
    if-ne v10, v6, :merge_latest_next
    move v8, v7
    goto :merge_position
    :merge_latest_next
    add-int/lit8 v7, v7, 0x1
    goto :merge_find_latest
    :merge_find_old_start
    const/4 v7, 0x0
    :merge_find_old
    invoke-interface {p2}, Ljava/util/List;->size()I
    move-result v10
    if-ge v7, v10, :merge_next_event
    invoke-interface {p2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v10
    if-ne v10, v6, :merge_old_next
    goto :merge_position
    :merge_old_next
    add-int/lit8 v7, v7, 0x1
    goto :merge_find_old
    :merge_position
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I
    move-result v10
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I
    move-result v11
    invoke-virtual {v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->withPosition(II)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    move-result-object v10
    if-ltz v8, :merge_add_old
    invoke-virtual {v0, v8, v10}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    goto :merge_next_event
    :merge_add_old
    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :merge_next_event
    add-int/lit8 v4, v4, 0x1
    goto :merge_event_loop
    :merge_done
    return-object v0
.end method

.method public final hasNearbyPlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    .locals 13
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventsAddress()J
    move-result-wide v1
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I
    move-result v3
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I
    move-result v4
    mul-int v5, v3, v4
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-virtual {v6, v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v6
    const/4 v7, 0x0
    if-eqz v6, :nearby_done
    :nearby_loop
    if-ge v7, v3, :nearby_done
    mul-int v8, v7, v4
    invoke-direct {p0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readEvent([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    move-result-object v8
    if-eqz v8, :nearby_next
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z
    move-result v9
    if-eqz v9, :nearby_next
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I
    move-result v9
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I
    move-result v10
    sub-int/2addr v9, v10
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I
    move-result v9
    const/4 v11, 0x1
    if-gt v9, v11, :nearby_next
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I
    move-result v9
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I
    move-result v10
    sub-int/2addr v9, v10
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I
    move-result v9
    if-gt v9, v11, :nearby_next
    return v11
    :nearby_next
    add-int/lit8 v7, v7, 0x1
    goto :nearby_loop
    :nearby_done
    const/4 v0, 0x0
    return v0
.end method

.method public final hasActivePlayerEvent(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Z
    .locals 18
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;

    move-object/from16 v0, p0

    const-string v1, "location"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 108
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventsAddress()J

    move-result-wide v3

    .line 109
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v6

    mul-int/2addr v5, v6

    .line 107
    invoke-virtual {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 110
    return v3

    .line 111
    .local v1, "eventBytes":[B
    :cond_0
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I

    move-result v4

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 112
    nop

    .local v4, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1035
    .local v5, "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1043
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1044
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv$iv$iv":I
    move v13, v12

    .local v13, "element$iv$iv":I
    const/4 v14, 0x0

    .line 1043
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move v15, v13

    .local v15, "it":I
    const/16 v16, 0x0

    .line 112
    .local v16, "$i$a$-mapNotNull-GbaOverworldSceneReader$hasActivePlayerEvent$player$1":I
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v3

    mul-int/2addr v3, v15

    invoke-direct {v0, v1, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readEvent([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    move-result-object v3

    .line 1043
    .end local v15    # "it":I
    .end local v16    # "$i$a$-mapNotNull-GbaOverworldSceneReader$hasActivePlayerEvent$player$1":I
    if-eqz v3, :cond_1

    .line 1045
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 1043
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1044
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    .end local v12    # "element$iv$iv$iv":I
    goto :goto_0

    .line 1046
    :cond_2
    nop

    .line 1047
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 1035
    nop

    .end local v4    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapNotNull":I
    check-cast v3, Ljava/lang/Iterable;

    .line 113
    nop

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1048
    .local v4, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v8, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/4 v9, 0x0

    .line 113
    .local v9, "$i$a$-firstOrNull-GbaOverworldSceneReader$hasActivePlayerEvent$player$2":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v11

    if-ne v10, v11, :cond_4

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v11

    if-ne v10, v11, :cond_4

    move v8, v7

    goto :goto_1

    :cond_4
    const/4 v8, 0x0

    .line 1048
    .end local v8    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v9    # "$i$a$-firstOrNull-GbaOverworldSceneReader$hasActivePlayerEvent$player$2":I
    :goto_1
    if-eqz v8, :cond_3

    goto :goto_2

    .line 1049
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_5
    const/4 v6, 0x0

    .line 113
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .line 111
    move-object v3, v6

    .line 114
    .local v3, "player":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getFacingDirection()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->latestPlayerFacingDirection:Ljava/lang/Integer;

    .line 115
    :cond_6
    if-eqz v3, :cond_7

    move/from16 v17, v7

    goto :goto_3

    :cond_7
    const/16 v17, 0x0

    :goto_3
    return v17
.end method

.method public final lastFacingDirection(I)Ljava/lang/Integer;
    .locals 2
    .param p1, "localId"    # I

    .line 484
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFacingDirections:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final lastPlayerFacingDirection()Ljava/lang/Integer;
    .locals 1

    .line 487
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->latestPlayerFacingDirection:Ljava/lang/Integer;

    return-object v0
.end method

.method public final learnedSprite(I)Landroid/graphics/Bitmap;
    .locals 2
    .param p1, "graphicsId"    # I

    .line 478
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private final readEclatBirdSlots(I)Landroid/util/SparseIntArray;
    .locals 7

    const/4 v0, 0x0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestOam:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestEvents:[B
    if-eqz v4, :eclat_bird_slots_empty
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    const-wide/32 v1, 0x202063c
    const/16 v3, 0x440
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v5
    if-eqz v5, :eclat_bird_slots_empty

    const-wide/32 v1, 0x7000000
    const/16 v3, 0x400
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B
    move-result-object v6
    if-eqz v6, :eclat_bird_slots_empty

    iput-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestOam:[B

    invoke-static {v4, v5, v6, p1}, Lcom/chimeragaming/pixelnavigator/ui/EclatBirdSlots;->match([B[B[BI)Landroid/util/SparseIntArray;
    move-result-object v0
    return-object v0

    :eclat_bird_slots_empty
    new-instance v0, Landroid/util/SparseIntArray;
    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V
    return-object v0
.end method

.method private final authoritativeEclatObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .locals 4

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->swapMapIds:Z
    if-eqz v0, :eclat_authoritative_unavailable
    if-eqz p1, :eclat_authoritative_unavailable
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestOam:[B
    if-eqz v3, :eclat_authoritative_unavailable
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestSlots:Landroid/util/SparseIntArray;
    if-eqz v0, :eclat_authoritative_unavailable
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I
    move-result v1
    const/4 v2, -0x1
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->get(II)I
    move-result v1
    if-ltz v1, :eclat_authoritative_unavailable
    const/16 v0, 0x80
    if-ge v1, v0, :eclat_authoritative_unavailable
    mul-int/lit8 v1, v1, 0x8
    invoke-direct {p0, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    move-result-object v0
    return-object v0

    :eclat_authoritative_unavailable
    const/4 v0, 0x0
    return-object v0
.end method

.method private final filterEclatBirdDuplicates(Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/util/List;
    .locals 12

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->swapMapIds:Z
    if-nez v0, :eclat_bird_filter_start
    return-object p1

    :eclat_bird_filter_start
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v0
    const/4 v1, 0x3
    if-eq v0, v1, :eclat_bird_filter_start_map_number
    return-object p1
    :eclat_bird_filter_start_map_number
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v0
    if-eqz v0, :eclat_bird_filter_map_ready
    return-object p1
    :eclat_bird_filter_map_ready
    iget-object v12, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestSlots:Landroid/util/SparseIntArray;
    if-nez v12, :eclat_bird_slots_ready
    new-instance v12, Landroid/util/SparseIntArray;
    invoke-direct {v12}, Landroid/util/SparseIntArray;-><init>()V
    :eclat_bird_slots_ready
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :eclat_bird_bind_next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :eclat_bird_bind_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I
    move-result v3
    const/16 v4, 0x98
    if-ne v3, v4, :eclat_bird_bind_next
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v3
    if-ltz v3, :eclat_bird_bind_next
    const/4 v4, -0x1
    invoke-virtual {v12, v3, v4}, Landroid/util/SparseIntArray;->get(II)I
    move-result v4
    if-ltz v4, :eclat_bird_bind_next
    invoke-virtual {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    goto :eclat_bird_bind_next
    :eclat_bird_bind_done
    move-object v9, p1
    new-instance v0, Ljava/util/ArrayList;
    invoke-interface {p1}, Ljava/util/List;->size()I
    move-result v1
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V
    new-instance v8, Ljava/util/HashSet;
    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V
    new-instance v13, Ljava/util/HashSet;
    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
    :eclat_bird_live_next
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :eclat_bird_live_done
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I
    move-result v5
    const/16 v6, 0x98
    if-ne v5, v6, :eclat_bird_live_next
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v5
    if-ltz v5, :eclat_bird_live_next
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual {v13, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :eclat_bird_live_next
    :eclat_bird_live_done
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1

    :eclat_bird_sprite_next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :eclat_bird_filter_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getCategory()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    move-result-object v3
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    if-ne v3, v4, :eclat_bird_prop_check_done
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v3
    const/4 v4, -0x1
    if-ne v3, v4, :eclat_bird_prop_check_done
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v3
    if-eqz v3, :eclat_bird_prop_check_done
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    const/16 v5, 0x18
    if-lt v4, v5, :eclat_bird_prop_check_done
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    if-lt v4, v5, :eclat_bird_prop_check_done
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
    :eclat_bird_prop_event_next
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :eclat_bird_sprite_next
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I
    move-result v3
    const/16 v4, 0x98
    if-ne v3, v4, :eclat_bird_prop_event_next
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I
    move-result v3
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I
    move-result v4
    sub-int/2addr v3, v4
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I
    move-result v3
    const/4 v4, 0x4
    if-gt v3, v4, :eclat_bird_prop_event_next
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I
    move-result v3
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I
    move-result v7
    sub-int/2addr v3, v7
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I
    move-result v3
    if-gt v3, v4, :eclat_bird_prop_event_next
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I
    move-result v7
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual {v13, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :eclat_bird_sprite_next
    invoke-virtual {v8, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :eclat_bird_sprite_next
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I
    move-result v3
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I
    move-result v4
    move v11, v7
    move v5, v3
    move v6, v4
    move-object v3, v8
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v7
    const/4 v8, 0x0
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    const/16 v10, 0x98
    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;II)V
    move-object v8, v3
    const/4 v5, -0x1
    invoke-virtual {v12, v11, v5}, Landroid/util/SparseIntArray;->get(II)I
    move-result v5
    if-ltz v5, :eclat_bird_replacement_slot_done
    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    :eclat_bird_replacement_slot_done
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :eclat_bird_sprite_next
    :eclat_bird_prop_check_done
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I
    move-result v3
    const/16 v4, 0x98
    if-ne v3, v4, :eclat_bird_keep

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I
    move-result v3
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I
    move-result v4
    sub-int/2addr v3, v4
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I
    move-result v3
    const/16 v4, 0x9
    if-gt v3, v4, :eclat_bird_keep
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I
    move-result v3
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I
    move-result v5
    sub-int/2addr v3, v5
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I
    move-result v3
    if-gt v3, v4, :eclat_bird_keep

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v5
    :eclat_bird_event_next
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :eclat_bird_sprite_next
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I
    move-result v3
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getLocalId()I
    move-result v4
    if-ne v3, v4, :eclat_bird_event_next
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I
    move-result v4
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I
    move-result v7
    invoke-virtual {v2, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->withPosition(II)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    move-result-object v2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual {v8, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :eclat_bird_sprite_next
    :eclat_bird_keep
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :eclat_bird_sprite_next

    :eclat_bird_filter_done
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :eclat_missing_bird_next
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :eclat_missing_bird_done
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I
    move-result v3
    const/16 v4, 0x98
    if-ne v3, v4, :eclat_missing_bird_next
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I
    move-result v3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual {v13, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :eclat_missing_bird_next
    invoke-virtual {v8, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :eclat_missing_bird_next
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
    :eclat_missing_bird_find_image
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :eclat_missing_bird_next
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getGraphicsId()I
    move-result v6
    const/16 v7, 0x98
    if-ne v6, v7, :eclat_missing_bird_find_image
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v7
    if-eqz v7, :eclat_missing_bird_find_image
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I
    move-result v11
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I
    move-result v5
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I
    move-result v6
    move-object v3, v8
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v8, 0x0
    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    const/16 v10, 0x98
    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;II)V
    move-object v8, v3
    const/4 v5, -0x1
    invoke-virtual {v12, v11, v5}, Landroid/util/SparseIntArray;->get(II)I
    move-result v5
    if-ltz v5, :eclat_missing_bird_slot_done
    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    :eclat_missing_bird_slot_done
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual {v8, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    goto :eclat_missing_bird_next
    :eclat_missing_bird_done
    return-object v0
.end method

.method public final read(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;Z)Ljava/util/List;
    .locals 72
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "followerSpeciesId"    # Ljava/lang/Integer;
    .param p3, "followerShiny"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;",
            "Ljava/lang/Integer;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythActorScene;->read(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :native_monomyth_scene_not_used
    return-object v0
    :native_monomyth_scene_not_used

    const-string v0, "location"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 123
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v9

    .line 124
    .local v9, "mapId":Lkotlin/Pair;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedMap:Lkotlin/Pair;

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 125
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 126
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFacingDirections:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 127
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 128
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getClearLearnedGraphicsOnMapChange()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 129
    :cond_0
    iput-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedMap:Lkotlin/Pair;

    .line 131
    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x7000000

    const/16 v3, 0x400

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_2

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_2
    move-object v10, v0

    .line 132
    .local v10, "objectAttributes":[B
    const/16 v0, 0x80

    const/4 v11, 0x0

    invoke-static {v11, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1050
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1058
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1059
    .local v12, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    move-object v14, v13

    check-cast v14, Lkotlin/collections/IntIterator;

    invoke-virtual {v14}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v14

    .local v14, "element$iv$iv$iv":I
    move v15, v14

    .local v15, "element$iv$iv":I
    const/16 v16, 0x0

    .line 1058
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v17, v15

    .local v17, "it":I
    const/16 v18, 0x0

    .line 132
    .local v18, "$i$a$-mapNotNull-GbaOverworldSceneReader$read$objects$1":I
    mul-int/lit8 v11, v17, 0x8

    invoke-direct {v6, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readObject([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    move-result-object v11

    .line 1058
    .end local v17    # "it":I
    .end local v18    # "$i$a$-mapNotNull-GbaOverworldSceneReader$read$objects$1":I
    if-eqz v11, :cond_3

    .line 1060
    .local v11, "it$iv$iv":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 1058
    .local v17, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1059
    .end local v11    # "it$iv$iv":Ljava/lang/Object;
    .end local v15    # "element$iv$iv":I
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v17    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_3
    const/4 v11, 0x0

    .end local v14    # "element$iv$iv$iv":I
    goto :goto_0

    .line 1061
    :cond_4
    nop

    .line 1062
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    check-cast v2, Ljava/util/List;

    .line 1050
    nop

    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$mapNotNull":I
    check-cast v2, Ljava/lang/Iterable;

    .line 133
    move-object v0, v2

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1063
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1064
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v11

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v14, 0x0

    .line 134
    .local v14, "$i$a$-filter-GbaOverworldSceneReader$read$objects$2":I
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v15

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMaximumLiveObjectSize()I

    move-result v12

    if-gt v15, v12, :cond_8

    .line 135
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v12

    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMaximumLiveObjectSize()I

    move-result v15

    if-gt v12, v15, :cond_8

    .line 136
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v12

    if-ltz v12, :cond_6

    const/16 v15, 0xf0

    if-ge v12, v15, :cond_6

    const/4 v12, 0x1

    goto :goto_2

    :cond_6
    const/4 v12, 0x0

    :goto_2
    if-eqz v12, :cond_8

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v12

    if-ltz v12, :cond_7

    const/16 v15, 0xa0

    if-ge v12, v15, :cond_7

    const/4 v12, 0x1

    goto :goto_3

    :cond_7
    const/4 v12, 0x0

    :goto_3
    if-eqz v12, :cond_8

    const/16 v16, 0x1

    goto :goto_4

    :cond_8
    const/16 v16, 0x0

    .line 1064
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v14    # "$i$a$-filter-GbaOverworldSceneReader$read$objects$2":I
    :goto_4
    if-eqz v16, :cond_5

    invoke-interface {v2, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1065
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1063
    nop

    .line 133
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    nop

    .line 132
    move-object v11, v2

    .line 138
    .local v11, "objects":Ljava/util/List;
    move-object v0, v11

    check-cast v0, Ljava/lang/Iterable;

    .restart local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1066
    .restart local v1    # "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .restart local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1067
    .restart local v4    # "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_a
    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/16 v14, 0x10

    if-eqz v12, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v12

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v17, 0x0

    .line 138
    .local v17, "$i$a$-filter-GbaOverworldSceneReader$read$characterObjects$1":I
    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->isCharacterObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z

    move-result v13

    .line 1067
    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v17    # "$i$a$-filter-GbaOverworldSceneReader$read$characterObjects$1":I
    :goto_6
    if-eqz v13, :cond_a

    invoke-interface {v2, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1068
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_c
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1066
    nop

    .line 138
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    move-object v12, v2

    .line 140
    .local v12, "characterObjects":Ljava/util/List;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 141
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventsAddress()J

    move-result-wide v1

    .line 142
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I

    move-result v3

    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v4

    mul-int/2addr v3, v4

    .line 140
    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_d

    .line 143
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 140
    :cond_d
    move-object v13, v0
    iput-object v13, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestEvents:[B
    iget-boolean v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->swapMapIds:Z
    if-eqz v0, :eclat_slot_cache_ready
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I
    move-result v1
    shl-int/lit8 v1, v1, 0x8
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I
    move-result v2
    or-int/2addr v1, v2
    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readEclatBirdSlots(I)Landroid/util/SparseIntArray;
    move-result-object v0
    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->eclatLatestSlots:Landroid/util/SparseIntArray;
    :eclat_slot_cache_ready

    .line 144
    .local v13, "eventBytes":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 145
    nop

    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1069
    .local v1, "$i$f$mapNotNull":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1077
    .local v4, "$i$f$mapNotNullTo":I
    move-object v5, v3

    .restart local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 1078
    .local v15, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_7
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_f

    move-object/from16 v20, v17

    check-cast v20, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v20 .. v20}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v20

    .local v20, "element$iv$iv$iv":I
    move/from16 v21, v20

    .local v21, "element$iv$iv":I
    const/16 v22, 0x0

    .line 1077
    .local v22, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v23, v21

    .local v23, "it":I
    const/16 v24, 0x0

    .line 145
    .local v24, "$i$a$-mapNotNull-GbaOverworldSceneReader$read$allEvents$1":I
    iget-object v14, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v14

    move-object/from16 v26, v0

    move/from16 v0, v23

    .end local v23    # "it":I
    .local v0, "it":I
    .local v26, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    mul-int/2addr v14, v0

    invoke-direct {v6, v13, v0, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readEvent([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    move-result-object v0

    .line 1077
    .end local v0    # "it":I
    .end local v24    # "$i$a$-mapNotNull-GbaOverworldSceneReader$read$allEvents$1":I
    if-eqz v0, :cond_e

    .line 1079
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 1077
    .local v14, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1078
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v21    # "element$iv$iv":I
    .end local v22    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_e
    move-object/from16 v0, v26

    const/16 v14, 0x10

    .end local v20    # "element$iv$iv$iv":I
    goto :goto_7

    .line 1080
    .end local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v0, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :cond_f
    move-object/from16 v26, v0

    .line 1081
    .end local v0    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    .restart local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNullTo":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1069
    nop

    .line 145
    .end local v1    # "$i$f$mapNotNull":I
    .end local v26    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .line 144
    move-object v14, v0

    .line 146
    .local v14, "allEvents":Ljava/util/List;
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1082
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v4, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/4 v5, 0x0

    .local v5, "$i$f$read$stub_for_inlining":I
    const/16 v17, 0x0

    .line 146
    .local v17, "$i$a$-firstOrNull-GbaOverworldSceneReader$read$playerEvent$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v4

    .line 1082
    .end local v4    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v5    # "$i$f$read$stub_for_inlining":I
    .end local v17    # "$i$a$-firstOrNull-GbaOverworldSceneReader$read$playerEvent$1":I
    if-eqz v4, :cond_10

    goto :goto_8

    .line 1083
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_11
    const/4 v3, 0x0

    .line 146
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_8
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    if-nez v3, :cond_12

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_12
    move-object/from16 v17, v3

    .line 147
    .local v17, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getFacingDirection()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->latestPlayerFacingDirection:Ljava/lang/Integer;

    .line 152
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1084
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1085
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_19

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v22, v15

    check-cast v22, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v22, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/16 v23, 0x0

    .line 153
    .local v23, "$i$a$-filter-GbaOverworldSceneReader$read$events$1":I
    move-object/from16 v24, v0

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v24, "$this$filter$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    move/from16 v26, v1

    .end local v1    # "$i$f$filter":I
    .local v26, "$i$f$filter":I
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_13

    goto :goto_a

    :cond_13
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v0, v1, :cond_14

    .line 154
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v0

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_14

    .line 155
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v0

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v20

    sub-int v0, v0, v20

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-gt v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_b

    :cond_14
    :goto_a
    const/4 v0, 0x0

    .line 153
    :goto_b
    nop

    .line 156
    .local v0, "trustedFollower":Z
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v1

    if-nez v1, :cond_17

    if-nez v0, :cond_17

    .line 157
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v1

    move/from16 v20, v0

    .end local v0    # "trustedFollower":Z
    .local v20, "trustedFollower":Z
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_15

    goto :goto_c

    :cond_15
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v1, v0, :cond_16

    .line 158
    :goto_c
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapGroup()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v1

    if-ne v0, v1, :cond_16

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapNumber()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v1

    if-ne v0, v1, :cond_16

    goto :goto_d

    :cond_16
    const/4 v0, 0x0

    goto :goto_e

    .line 156
    .end local v20    # "trustedFollower":Z
    .restart local v0    # "trustedFollower":Z
    :cond_17
    move/from16 v20, v0

    .line 158
    .end local v0    # "trustedFollower":Z
    .restart local v20    # "trustedFollower":Z
    :goto_d
    const/4 v0, 0x1

    .line 1085
    .end local v20    # "trustedFollower":Z
    .end local v22    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v23    # "$i$a$-filter-GbaOverworldSceneReader$read$events$1":I
    :goto_e
    if-eqz v0, :cond_18

    invoke-interface {v2, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_18
    move-object/from16 v0, v24

    move/from16 v1, v26

    goto/16 :goto_9

    .line 1086
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v24    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$filter":I
    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$filter":I
    :cond_19
    move-object/from16 v24, v0

    move/from16 v26, v1

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    .restart local v24    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$filter":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1084
    nop

    .line 152
    .end local v24    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$filter":I
    move-object v15, v0

    .line 160
    .local v15, "events":Ljava/util/List;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readDynamicGraphics()Ljava/util/Map;

    move-result-object v0

    move-object v1, v0

    .local v1, "resolved":Ljava/util/Map;
    const/4 v2, 0x0

    .line 161
    .local v2, "$i$a$-also-GbaOverworldSceneReader$read$dynamicGraphics$1":I
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1a

    iput-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedDynamicGraphics:Ljava/util/Map;

    .line 162
    :cond_1a
    nop

    .line 160
    .end local v1    # "resolved":Ljava/util/Map;
    .end local v2    # "$i$a$-also-GbaOverworldSceneReader$read$dynamicGraphics$1":I
    move-object v5, v0

    .line 163
    .local v5, "dynamicGraphics":Ljava/util/Map;
    move-object v0, v15

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda1;-><init>()V

    .line 164
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 165
    nop

    .local v0, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v1, 0x0

    .line 1087
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/16 v22, 0x0

    .line 165
    .local v22, "$i$a$-forEach-GbaOverworldSceneReader$read$2":I
    move-object/from16 v23, v0

    .end local v0    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v23, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFacingDirections:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v24

    move/from16 v26, v1

    .end local v1    # "$i$f$forEach":I
    .local v26, "$i$f$forEach":I
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getFacingDirection()I

    move-result v24

    move-object/from16 v27, v2

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1087
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v22    # "$i$a$-forEach-GbaOverworldSceneReader$read$2":I
    move-object/from16 v0, v23

    move/from16 v1, v26

    move-object/from16 v2, v27

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_f

    .line 1088
    .end local v23    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v26    # "$i$f$forEach":I
    .restart local v0    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v1    # "$i$f$forEach":I
    :cond_1b
    move-object/from16 v23, v0

    move/from16 v26, v1

    .line 169
    .end local v0    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v1    # "$i$f$forEach":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getForceStaticPlayerAnchor()Z

    move-result v0

    const/high16 v22, 0x40000000    # 2.0f

    if-eqz v0, :cond_1c

    .line 170
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .line 171
    nop

    .line 172
    nop

    .line 173
    nop

    .line 174
    nop

    .line 175
    nop

    .line 176
    nop

    .line 177
    nop

    .line 178
    nop

    .line 179
    nop

    .line 170
    const/16 v27, -0x1

    const/16 v28, 0x70

    const/16 v29, 0x40

    const/16 v30, 0x10

    const/16 v31, 0x20

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-object/from16 v26, v0

    invoke-direct/range {v26 .. v35}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;-><init>(IIIIIIIZZ)V

    move-object/from16 v30, v9

    goto/16 :goto_16

    .line 181
    :cond_1c
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMatchPlayerAtScreenCenter()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 186
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1089
    .local v1, "$i$f$minByOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 1090
    .local v2, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_1d

    move-object/from16 v30, v9

    const/4 v3, 0x0

    goto/16 :goto_12

    .line 1091
    :cond_1d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1092
    .local v3, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_1e

    move-object/from16 v30, v9

    goto/16 :goto_12

    .line 1093
    :cond_1e
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v4, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v23, 0x0

    .line 187
    .local v23, "$i$a$-minByOrNull-GbaOverworldSceneReader$read$playerObject$1":I
    move-object/from16 v24, v0

    .end local v0    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .local v24, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    move/from16 v26, v1

    .end local v1    # "$i$f$minByOrNull":I
    .local v26, "$i$f$minByOrNull":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v1, v22

    add-float/2addr v0, v1

    const/high16 v1, 0x42f00000    # 120.0f

    sub-float/2addr v0, v1

    .line 188
    .local v0, "deltaX":F
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v27

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v28

    add-int v1, v27, v28

    int-to-float v1, v1

    const/high16 v27, 0x42c00000    # 96.0f

    sub-float v1, v1, v27

    .line 189
    .local v1, "deltaY":F
    mul-float v28, v0, v0

    mul-float v30, v1, v1

    add-float v28, v28, v30

    .line 1093
    .end local v0    # "deltaX":F
    .end local v1    # "deltaY":F
    .end local v4    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v23    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$playerObject$1":I
    move/from16 v0, v28

    .line 1095
    .local v0, "minValue$iv":F
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 1096
    .local v1, "e$iv":Ljava/lang/Object;
    move-object v4, v1

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .restart local v4    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v23, 0x0

    .line 187
    .restart local v23    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$playerObject$1":I
    move-object/from16 v28, v3

    .end local v3    # "minElem$iv":Ljava/lang/Object;
    .local v28, "minElem$iv":Ljava/lang/Object;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v3

    int-to-float v3, v3

    move-object/from16 v30, v9

    .end local v9    # "mapId":Lkotlin/Pair;
    .local v30, "mapId":Lkotlin/Pair;
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v9

    int-to-float v9, v9

    div-float v9, v9, v22

    add-float/2addr v3, v9

    const/high16 v9, 0x42f00000    # 120.0f

    sub-float/2addr v3, v9

    .line 188
    .local v3, "deltaX":F
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v29

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v31

    add-int v9, v29, v31

    int-to-float v9, v9

    sub-float v9, v9, v27

    .line 189
    .local v9, "deltaY":F
    mul-float v29, v3, v3

    mul-float v31, v9, v9

    add-float v29, v29, v31

    .line 1096
    .end local v3    # "deltaX":F
    .end local v4    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v9    # "deltaY":F
    .end local v23    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$playerObject$1":I
    move/from16 v3, v29

    .line 1097
    .local v3, "v$iv":F
    invoke-static {v0, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-lez v4, :cond_1f

    .line 1098
    move-object v4, v1

    .line 1099
    .end local v28    # "minElem$iv":Ljava/lang/Object;
    .local v4, "minElem$iv":Ljava/lang/Object;
    move v0, v3

    move-object v3, v4

    goto :goto_11

    .line 1097
    .end local v4    # "minElem$iv":Ljava/lang/Object;
    .restart local v28    # "minElem$iv":Ljava/lang/Object;
    :cond_1f
    move-object/from16 v3, v28

    .line 1101
    .end local v1    # "e$iv":Ljava/lang/Object;
    .end local v28    # "minElem$iv":Ljava/lang/Object;
    .local v3, "minElem$iv":Ljava/lang/Object;
    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_20

    .line 1102
    nop

    .line 186
    .end local v0    # "minValue$iv":F
    .end local v2    # "iterator$iv":Ljava/util/Iterator;
    .end local v3    # "minElem$iv":Ljava/lang/Object;
    .end local v24    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$minByOrNull":I
    :goto_12
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    move-object v0, v3

    goto :goto_15

    .line 1101
    .restart local v0    # "minValue$iv":F
    .restart local v2    # "iterator$iv":Ljava/util/Iterator;
    .restart local v3    # "minElem$iv":Ljava/lang/Object;
    .restart local v24    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$minByOrNull":I
    :cond_20
    move-object/from16 v9, v30

    goto :goto_10

    .line 192
    .end local v0    # "minValue$iv":F
    .end local v2    # "iterator$iv":Ljava/util/Iterator;
    .end local v3    # "minElem$iv":Ljava/lang/Object;
    .end local v24    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$minByOrNull":I
    .end local v30    # "mapId":Lkotlin/Pair;
    .local v9, "mapId":Lkotlin/Pair;
    :cond_21
    move-object/from16 v30, v9

    .end local v9    # "mapId":Lkotlin/Pair;
    .restart local v30    # "mapId":Lkotlin/Pair;
    move-object v0, v12

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1103
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v9, 0x0

    .line 192
    .local v9, "$i$a$-firstOrNull-GbaOverworldSceneReader$read$playerObject$2":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getTileIndex()I

    move-result v23

    if-nez v23, :cond_23

    const/4 v4, 0x1

    goto :goto_13

    :cond_23
    const/4 v4, 0x0

    .line 1103
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v9    # "$i$a$-firstOrNull-GbaOverworldSceneReader$read$playerObject$2":I
    :goto_13
    if-eqz v4, :cond_22

    goto :goto_14

    .line 1104
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_24
    const/4 v3, 0x0

    .line 192
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_14
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    move-object v0, v3

    .line 181
    :goto_15
    if-nez v0, :cond_25

    .line 193
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 169
    :cond_25
    :goto_16
    move-object v9, v0

    .line 197
    .local v9, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    move-object v0, v11

    check-cast v0, Ljava/lang/Iterable;

    .line 198
    nop

    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1105
    .local v1, "$i$f$filterNot":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1106
    .local v4, "$i$f$filterNotTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_17
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_29

    move-object/from16 v24, v0

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v24, "$this$filterNot$iv":Ljava/lang/Iterable;
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move/from16 v26, v1

    .end local v1    # "$i$f$filterNot":I
    .local v0, "element$iv$iv":Ljava/lang/Object;
    .local v26, "$i$f$filterNot":I
    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v27, 0x0

    .line 198
    .local v27, "$i$a$-filterNot-GbaOverworldSceneReader$read$availableObjects$1":I
    if-eq v1, v9, :cond_27

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getTileIndex()I

    move-result v28

    if-nez v28, :cond_26

    goto :goto_18

    :cond_26
    const/4 v1, 0x0

    goto :goto_19

    :cond_27
    :goto_18
    const/4 v1, 0x1

    .line 1106
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v27    # "$i$a$-filterNot-GbaOverworldSceneReader$read$availableObjects$1":I
    :goto_19
    if-nez v1, :cond_28

    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_28
    move-object/from16 v0, v24

    move/from16 v1, v26

    goto :goto_17

    .line 1107
    .end local v24    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$filterNot":I
    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$filterNot":I
    :cond_29
    move-object/from16 v24, v0

    move/from16 v26, v1

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo":I
    .restart local v24    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v26    # "$i$f$filterNot":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1105
    nop

    .end local v24    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$filterNot":I
    check-cast v0, Ljava/util/Collection;

    .line 199
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    .line 197
    move-object v4, v0

    .line 200
    .local v4, "availableObjects":Ljava/util/List;
    const/4 v0, 0x1

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    const/4 v0, 0x0

    aput-object v9, v1, v0

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 201
    .local v3, "matchedEventObjects":Ljava/util/List;
    move-object/from16 v23, v15

    check-cast v23, Ljava/lang/Iterable;

    .local v23, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/16 v24, 0x0

    .line 1108
    .local v24, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v26, v23

    .local v26, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/16 v27, 0x0

    .line 1116
    .local v27, "$i$f$mapNotNullTo":I
    move-object/from16 v28, v26

    .local v28, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v29, 0x0

    .line 1117
    .local v29, "$i$f$forEach":I
    invoke-interface/range {v28 .. v28}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v31

    :goto_1a
    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v32

    .local v32, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v33, v32

    .local v33, "element$iv$iv":Ljava/lang/Object;
    const/16 v34, 0x0

    .line 1116
    .local v34, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v1, v33

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v1, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/16 v35, 0x0

    .line 202
    .local v35, "$i$a$-mapNotNull-GbaOverworldSceneReader$read$3":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v44

    .line 203
    .local v44, "isPlayer":Z
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    move-object/from16 v36, v2

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .local v36, "destination$iv$iv":Ljava/util/Collection;
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_2a

    goto :goto_1b

    :cond_2a
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v0, v2, :cond_2b

    const/4 v0, 0x1

    goto :goto_1c

    :cond_2b
    :goto_1b
    const/4 v0, 0x0

    :goto_1c
    move/from16 v45, v0

    .line 204
    .local v45, "isFollower":Z
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1d

    :cond_2c
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v0

    :goto_1d
    move v2, v0

    .line 205
    .local v2, "resolvedGraphicsId":I
    nop

    .line 206
    if-eqz v45, :cond_2e

    if-eqz v8, :cond_2e

    .line 208
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->followerSpriteProvider:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_2d

    move-object/from16 v39, v5

    .end local v5    # "dynamicGraphics":Ljava/util/Map;
    .local v39, "dynamicGraphics":Ljava/util/Map;
    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v0, v8, v5}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_1e

    .end local v39    # "dynamicGraphics":Ljava/util/Map;
    .restart local v5    # "dynamicGraphics":Ljava/util/Map;
    :cond_2d
    move-object/from16 v39, v5

    .end local v5    # "dynamicGraphics":Ljava/util/Map;
    .restart local v39    # "dynamicGraphics":Ljava/util/Map;
    const/4 v0, 0x0

    goto :goto_1e

    .line 206
    .end local v39    # "dynamicGraphics":Ljava/util/Map;
    .restart local v5    # "dynamicGraphics":Ljava/util/Map;
    :cond_2e
    move-object/from16 v39, v5

    .line 209
    .end local v5    # "dynamicGraphics":Ljava/util/Map;
    .restart local v39    # "dynamicGraphics":Ljava/util/Map;
    const/4 v0, 0x0

    .line 205
    :goto_1e
    move-object/from16 v46, v0

    .line 213
    .local v46, "trustedFollowerBitmap":Landroid/graphics/Bitmap;
    if-nez v46, :cond_31

    .line 214
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->directionalStaticSpriteProvider:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_2f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getFacingDirection()I

    move-result v37

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v0, v5, v8}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_1f

    :cond_2f
    const/4 v0, 0x0

    .line 213
    :goto_1f
    if-nez v0, :cond_32

    .line 215
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_30

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_20

    :cond_30
    const/4 v0, 0x0

    goto :goto_20

    .line 213
    :cond_31
    move-object/from16 v0, v46

    :cond_32
    :goto_20
    move-object v8, v0

    .line 216
    .local v8, "directStatic":Landroid/graphics/Bitmap;
    if-eqz v44, :cond_33

    move-object v0, v9

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v55, v12

    move-object/from16 v52, v13

    move-object/from16 v53, v14

    move-object/from16 v57, v15

    goto/16 :goto_31

    .line 217
    :cond_33
    invoke-direct {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->categoryFor(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v0

    .line 218
    .local v0, "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapGroup()I

    move-result v5

    move-object/from16 v47, v10

    .end local v10    # "objectAttributes":[B
    .local v47, "objectAttributes":[B
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v10

    if-ne v5, v10, :cond_34

    .line 219
    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapNumber()I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v10

    if-ne v5, v10, :cond_34

    const/4 v5, 0x1

    goto :goto_21

    :cond_34
    const/4 v5, 0x0

    .line 218
    :goto_21
    nop

    .line 224
    .local v5, "playerCoordinatesMatchMap":Z
    nop

    .line 225
    if-eqz v45, :cond_35

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    goto :goto_22

    .line 226
    :cond_35
    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMatchObjectsAgainstConfirmedLocation()Z

    move-result v10

    if-eqz v10, :cond_36

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v10

    goto :goto_22

    .line 227
    :cond_36
    if-eqz v5, :cond_37

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v10

    goto :goto_22

    .line 228
    :cond_37
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v10

    .line 224
    :goto_22
    nop

    .line 230
    .local v10, "referencePlayerX":I
    nop

    .line 231
    if-eqz v45, :cond_38

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v37

    move-object/from16 v48, v11

    goto :goto_23

    .line 232
    :cond_38
    move-object/from16 v48, v11

    .end local v11    # "objects":Ljava/util/List;
    .local v48, "objects":Ljava/util/List;
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMatchObjectsAgainstConfirmedLocation()Z

    move-result v11

    if-eqz v11, :cond_39

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v37

    goto :goto_23

    .line 233
    :cond_39
    if-eqz v5, :cond_3a

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v37

    goto :goto_23

    .line 234
    :cond_3a
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v37

    .line 230
    :goto_23
    move/from16 v11, v37

    .line 236
    .local v11, "referencePlayerY":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v37

    sub-int v37, v37, v10

    move/from16 v38, v5

    const/16 v25, 0x10

    .end local v5    # "playerCoordinatesMatchMap":Z
    .local v38, "playerCoordinatesMatchMap":Z
    mul-int/lit8 v5, v37, 0x10

    .line 237
    .local v5, "expectedX":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v37

    sub-int v37, v37, v11

    mul-int/lit8 v37, v37, 0x10

    .line 238
    .local v37, "expectedY":I
    move-object/from16 v40, v4

    check-cast v40, Ljava/lang/Iterable;

    .local v40, "$this$filter$iv":Ljava/lang/Iterable;
    const/16 v41, 0x0

    .line 1118
    .local v41, "$i$f$filter":I
    new-instance v42, Ljava/util/ArrayList;

    invoke-direct/range {v42 .. v42}, Ljava/util/ArrayList;-><init>()V

    check-cast v42, Ljava/util/Collection;

    .local v42, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v43, v40

    .local v43, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    move-object/from16 v49, v42

    .end local v42    # "destination$iv$iv":Ljava/util/Collection;
    .local v49, "destination$iv$iv":Ljava/util/Collection;
    const/16 v42, 0x0

    .line 1119
    .local v42, "$i$f$filterTo":I
    invoke-interface/range {v43 .. v43}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v50

    :goto_24
    invoke-interface/range {v50 .. v50}, Ljava/util/Iterator;->hasNext()Z

    move-result v51

    if-eqz v51, :cond_4b

    move/from16 v51, v10

    .end local v10    # "referencePlayerX":I
    .local v51, "referencePlayerX":I
    invoke-interface/range {v50 .. v50}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v52, v10

    check-cast v52, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v52, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v53, 0x0

    .line 239
    .local v53, "$i$a$-filter-GbaOverworldSceneReader$read$3$objectEvent$eligibleObjects$1":I
    move/from16 v54, v11

    .end local v11    # "referencePlayerY":I
    .local v54, "referencePlayerY":I
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    if-ne v0, v11, :cond_3b

    .line 240
    move-object/from16 v56, v0

    move-object/from16 v55, v12

    const/4 v0, 0x0

    goto/16 :goto_2c

    .line 241
    :cond_3b
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMatchStaticSpriteDimensions()Z

    move-result v11

    if-eqz v11, :cond_3d

    if-eqz v8, :cond_3d

    .line 242
    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v11

    move-object/from16 v55, v12

    .end local v12    # "characterObjects":Ljava/util/List;
    .local v55, "characterObjects":Ljava/util/List;
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    if-ne v11, v12, :cond_3c

    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v11

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    if-ne v11, v12, :cond_3c

    move-object/from16 v56, v0

    const/4 v0, 0x1

    goto/16 :goto_2c

    :cond_3c
    move-object/from16 v56, v0

    const/4 v0, 0x0

    goto/16 :goto_2c

    .line 241
    .end local v55    # "characterObjects":Ljava/util/List;
    .restart local v12    # "characterObjects":Ljava/util/List;
    :cond_3d
    move-object/from16 v55, v12

    .line 244
    .end local v12    # "characterObjects":Ljava/util/List;
    .restart local v55    # "characterObjects":Ljava/util/List;
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->ordinal()I

    move-result v12

    aget v11, v11, v12

    packed-switch v11, :pswitch_data_0

    new-instance v11, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v11}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v11

    .line 252
    :pswitch_0
    move-object/from16 v56, v0

    const/4 v0, 0x0

    goto/16 :goto_2c

    .line 251
    :pswitch_1
    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v11

    const/16 v12, 0x10

    if-ne v11, v12, :cond_3f

    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v11

    const/16 v12, 0x20

    if-eq v11, v12, :cond_3e

    goto :goto_25

    :cond_3e
    move-object/from16 v56, v0

    const/4 v0, 0x0

    goto/16 :goto_2c

    :cond_3f
    :goto_25
    move-object/from16 v56, v0

    const/4 v0, 0x1

    goto/16 :goto_2c

    .line 245
    :pswitch_2
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v11

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v12

    if-nez v12, :cond_40

    goto :goto_27

    :cond_40
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v11, v12, :cond_43

    .line 246
    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v11

    const/16 v12, 0x10

    if-eq v11, v12, :cond_41

    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v11

    const/16 v12, 0x20

    if-ne v11, v12, :cond_42

    goto :goto_26

    :cond_41
    const/16 v12, 0x20

    :goto_26
    invoke-virtual/range {v52 .. v52}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v11

    if-ne v11, v12, :cond_42

    move-object/from16 v56, v0

    const/4 v0, 0x1

    goto :goto_2c

    :cond_42
    move-object/from16 v56, v0

    const/4 v0, 0x0

    goto :goto_2c

    .line 247
    :cond_43
    :goto_27
    move-object/from16 v56, v0

    move-object/from16 v11, v52

    invoke-direct {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->isCharacterObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z

    move-result v0

    .line 254
    :goto_2c
    nop

    .line 1119
    .end local v52    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v53    # "$i$a$-filter-GbaOverworldSceneReader$read$3$objectEvent$eligibleObjects$1":I
    if-eqz v0, :cond_4a

    move-object/from16 v0, v49

    .end local v49    # "destination$iv$iv":Ljava/util/Collection;
    .local v0, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v0, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v49    # "destination$iv$iv":Ljava/util/Collection;
    :cond_4a
    move-object/from16 v0, v49

    .end local v49    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v0    # "destination$iv$iv":Ljava/util/Collection;
    :goto_2d
    move/from16 v10, v51

    move/from16 v11, v54

    move-object/from16 v12, v55

    move-object/from16 v0, v56

    goto/16 :goto_24

    .line 1120
    .end local v51    # "referencePlayerX":I
    .end local v54    # "referencePlayerY":I
    .end local v55    # "characterObjects":Ljava/util/List;
    .end local v56    # "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .local v0, "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .local v10, "referencePlayerX":I
    .restart local v11    # "referencePlayerY":I
    .restart local v12    # "characterObjects":Ljava/util/List;
    .restart local v49    # "destination$iv$iv":Ljava/util/Collection;
    :cond_4b
    move-object/from16 v56, v0

    move/from16 v51, v10

    move/from16 v54, v11

    move-object/from16 v55, v12

    move-object/from16 v0, v49

    .end local v0    # "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .end local v10    # "referencePlayerX":I
    .end local v11    # "referencePlayerY":I
    .end local v12    # "characterObjects":Ljava/util/List;
    .end local v42    # "$i$f$filterTo":I
    .end local v43    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v49    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v51    # "referencePlayerX":I
    .restart local v54    # "referencePlayerY":I
    .restart local v55    # "characterObjects":Ljava/util/List;
    .restart local v56    # "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    check-cast v0, Ljava/util/List;

    .line 1118
    nop

    .line 238
    .end local v40    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v41    # "$i$f$filter":I
    nop

    .line 256
    .local v0, "eligibleObjects":Ljava/util/List;
    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1121
    .local v11, "$i$f$minByOrNull":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .line 1122
    .local v12, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v40

    if-nez v40, :cond_4c

    move-object/from16 v43, v0

    move-object/from16 v52, v13

    move-object/from16 v53, v14

    move-object/from16 v57, v15

    const/16 v40, 0x0

    goto/16 :goto_2f

    .line 1123
    :cond_4c
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v40

    .line 1124
    .local v40, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v41

    if-nez v41, :cond_4d

    move-object/from16 v43, v0

    move-object/from16 v52, v13

    move-object/from16 v53, v14

    move-object/from16 v57, v15

    goto/16 :goto_2f

    .line 1125
    :cond_4d
    move-object/from16 v41, v40

    check-cast v41, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v41, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v42, 0x0

    .line 257
    .local v42, "$i$a$-minByOrNull-GbaOverworldSceneReader$read$3$objectEvent$candidate$1":I
    move-object/from16 v43, v0

    .end local v0    # "eligibleObjects":Ljava/util/List;
    .local v43, "eligibleObjects":Ljava/util/List;
    invoke-virtual/range {v41 .. v41}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    move-object/from16 v49, v10

    .end local v10    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .local v49, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v41 .. v41}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v10

    int-to-float v10, v10

    div-float v10, v10, v22

    add-float/2addr v0, v10

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v10

    int-to-float v10, v10

    move/from16 v50, v11

    .end local v11    # "$i$f$minByOrNull":I
    .local v50, "$i$f$minByOrNull":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float v11, v11, v22

    add-float/2addr v10, v11

    sub-float/2addr v0, v10

    int-to-float v10, v5

    sub-float/2addr v0, v10

    .line 258
    .local v0, "errorX":F
    invoke-virtual/range {v41 .. v41}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v10

    invoke-virtual/range {v41 .. v41}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v11

    add-int/2addr v10, v11

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v11

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v52

    add-int v11, v11, v52

    sub-int/2addr v10, v11

    sub-int v10, v10, v37

    .line 259
    .local v10, "errorY":I
    mul-float v11, v0, v0

    move/from16 v52, v0

    .end local v0    # "errorX":F
    .local v52, "errorX":F
    mul-int v0, v10, v10

    int-to-float v0, v0

    add-float/2addr v11, v0

    .line 1125
    .end local v10    # "errorY":I
    .end local v41    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v42    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$3$objectEvent$candidate$1":I
    .end local v52    # "errorX":F
    move v0, v11

    .line 1127
    .local v0, "minValue$iv":F
    :goto_2e
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1128
    .local v10, "e$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v11, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v41, 0x0

    .line 257
    .local v41, "$i$a$-minByOrNull-GbaOverworldSceneReader$read$3$objectEvent$candidate$1":I
    move-object/from16 v52, v13

    .end local v13    # "eventBytes":[B
    .local v52, "eventBytes":[B
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v13

    int-to-float v13, v13

    move-object/from16 v53, v14

    .end local v14    # "allEvents":Ljava/util/List;
    .local v53, "allEvents":Ljava/util/List;
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v14

    int-to-float v14, v14

    div-float v14, v14, v22

    add-float/2addr v13, v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v14

    int-to-float v14, v14

    move-object/from16 v57, v15

    .end local v15    # "events":Ljava/util/List;
    .local v57, "events":Ljava/util/List;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float v15, v15, v22

    add-float/2addr v14, v15

    sub-float/2addr v13, v14

    int-to-float v14, v5

    sub-float/2addr v13, v14

    .line 258
    .local v13, "errorX":F
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v14

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v15

    add-int/2addr v14, v15

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v15

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v42

    add-int v15, v15, v42

    sub-int/2addr v14, v15

    sub-int v14, v14, v37

    .line 259
    .local v14, "errorY":I
    mul-float v15, v13, v13

    move-object/from16 v42, v11

    .end local v11    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .local v42, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    mul-int v11, v14, v14

    int-to-float v11, v11

    add-float/2addr v15, v11

    .line 1128
    .end local v13    # "errorX":F
    .end local v14    # "errorY":I
    .end local v41    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$3$objectEvent$candidate$1":I
    .end local v42    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    move v11, v15

    .line 1129
    .local v11, "v$iv":F
    invoke-static {v0, v11}, Ljava/lang/Float;->compare(FF)I

    move-result v13

    if-lez v13, :cond_4e

    .line 1130
    move-object v13, v10

    .line 1131
    .end local v40    # "minElem$iv":Ljava/lang/Object;
    .local v13, "minElem$iv":Ljava/lang/Object;
    move v0, v11

    move-object/from16 v40, v13

    .line 1133
    .end local v10    # "e$iv":Ljava/lang/Object;
    .end local v11    # "v$iv":F
    .end local v13    # "minElem$iv":Ljava/lang/Object;
    .restart local v40    # "minElem$iv":Ljava/lang/Object;
    :cond_4e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_72

    .line 1134
    nop

    .line 256
    .end local v0    # "minValue$iv":F
    .end local v12    # "iterator$iv":Ljava/util/Iterator;
    .end local v40    # "minElem$iv":Ljava/lang/Object;
    .end local v49    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v50    # "$i$f$minByOrNull":I
    :goto_2f
    move-object/from16 v0, v40

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .line 261
    .local v0, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    if-eqz v0, :cond_4f

    move-object v10, v0

    .local v10, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v11, 0x0

    .line 262
    .local v11, "$i$a$-let-GbaOverworldSceneReader$read$3$objectEvent$error$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v13

    int-to-float v13, v13

    div-float v13, v13, v22

    add-float/2addr v12, v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v14

    int-to-float v14, v14

    div-float v14, v14, v22

    add-float/2addr v13, v14

    sub-float/2addr v12, v13

    int-to-float v13, v5

    sub-float/2addr v12, v13

    .line 263
    .local v12, "errorX":F
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v13

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v14

    add-int/2addr v13, v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v14

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v15

    add-int/2addr v14, v15

    sub-int/2addr v13, v14

    sub-int v13, v13, v37

    .line 264
    .local v13, "errorY":I
    mul-float v14, v12, v12

    mul-int v15, v13, v13

    int-to-float v15, v15

    add-float/2addr v14, v15

    .line 261
    .end local v10    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v11    # "$i$a$-let-GbaOverworldSceneReader$read$3$objectEvent$error$1":I
    .end local v12    # "errorX":F
    .end local v13    # "errorY":I
    goto :goto_30

    .line 265
    :cond_4f
    const v14, 0x7f7fffff    # Float.MAX_VALUE

    .line 261
    :goto_30
    move v10, v14

    .line 266
    .local v10, "error":F
    if-eqz v0, :cond_50

    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectMatchMaxErrorSquared()F

    move-result v11

    cmpg-float v11, v10, v11

    if-gtz v11, :cond_50

    .line 267
    invoke-interface {v4, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 268
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    goto :goto_31

    .line 270
    :cond_50
    const/4 v0, 0x0

    .line 216
    .end local v0    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v5    # "expectedX":I
    .end local v10    # "error":F
    .end local v37    # "expectedY":I
    .end local v38    # "playerCoordinatesMatchMap":Z
    .end local v43    # "eligibleObjects":Ljava/util/List;
    .end local v51    # "referencePlayerX":I
    .end local v54    # "referencePlayerY":I
    .end local v56    # "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    :goto_31
    move-object v10, v0

    # ObjectEvent identity gives Éclat the exact hardware sprite even when a
    # scripted actor has moved far from the event's authored map tile.
    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->authoritativeEclatObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    move-result-object v0
    if-eqz v0, :eclat_authoritative_object_done
    move-object v10, v0
    :eclat_authoritative_object_done

    .line 272
    .local v10, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    invoke-direct {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cacheKey(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)I

    move-result v11

    .line 273
    .local v11, "cacheKey":I
    nop

    .line 274
    if-eqz v44, :cond_51

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v0

    move/from16 v37, v0

    goto :goto_32

    .line 275
    :cond_51
    if-eqz v45, :cond_52

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v0

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v5

    add-int/2addr v0, v5

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v5

    sub-int/2addr v0, v5

    move/from16 v37, v0

    goto :goto_32

    .line 276
    :cond_52
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v0

    move/from16 v37, v0

    .line 273
    :goto_32
    nop

    .line 278
    .local v37, "mapX":I
    nop

    .line 279
    if-eqz v44, :cond_53

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v0

    move/from16 v38, v0

    goto :goto_33

    .line 280
    :cond_53
    if-eqz v45, :cond_54

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v0

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v5

    add-int/2addr v0, v5

    invoke-virtual/range {v17 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v5

    sub-int/2addr v0, v5

    move/from16 v38, v0

    goto :goto_33

    .line 281
    :cond_54
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v0

    move/from16 v38, v0

    .line 278
    :goto_33
    nop

    .line 287
    .local v38, "mapY":I
    if-eqz v45, :cond_57

    .line 288
    if-nez v46, :cond_56

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_55

    const v5, 0xcfff

    and-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_34

    :cond_55
    const/4 v0, 0x0

    goto :goto_34

    :cond_56
    move-object/from16 v0, v46

    goto :goto_34

    .line 289
    :cond_57
    const/4 v0, 0x0

    .line 287
    :goto_34
    move-object v12, v0

    .line 297
    .local v12, "followerReference":Landroid/graphics/Bitmap;
    if-eqz v45, :cond_58

    .line 298
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    goto :goto_35

    .line 299
    :cond_58
    const/4 v0, 0x0

    .line 297
    :goto_35
    move-object v13, v0

    .line 300
    .local v13, "learnedFollower":Landroid/graphics/Bitmap;
    if-eqz v10, :cond_5f

    move-object v0, v10

    .line 1135
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v5, 0x0

    .line 300
    .local v5, "$i$a$-takeIf-GbaOverworldSceneReader$read$3$liveBitmap$1":I
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getOamSlot()I

    move-result v14

    if-ltz v14, :cond_59

    const/4 v0, 0x1

    goto :goto_36

    :cond_59
    const/4 v0, 0x0

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v5    # "$i$a$-takeIf-GbaOverworldSceneReader$read$3$liveBitmap$1":I
    :goto_36
    if-eqz v0, :cond_5a

    move-object v0, v10

    goto :goto_37

    :cond_5a
    const/4 v0, 0x0

    :goto_37
    if-eqz v0, :cond_5f

    move-object v14, v0

    .local v14, "liveObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v15, 0x0

    .line 301
    .local v15, "$i$a$-let-GbaOverworldSceneReader$read$3$liveBitmap$2":I
    if-eqz v45, :cond_5c

    if-eqz v8, :cond_5c

    .line 303
    nop

    .line 302
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x1

    invoke-direct {v6, v14, v0, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 303
    if-eqz v0, :cond_5b

    .line 302
    nop

    .line 303
    nop

    .line 1135
    .local v0, "it":Landroid/graphics/Bitmap;
    const/4 v5, 0x0

    .line 303
    .local v5, "$i$a$-let-GbaOverworldSceneReader$read$3$liveBitmap$2$1":I
    invoke-direct {v6, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->normalizeBrightness(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object/from16 v58, v1

    move/from16 v60, v2

    move-object/from16 v61, v4

    move-object/from16 v49, v10

    move-object/from16 v50, v13

    move-object/from16 v59, v36

    move-object/from16 v10, v39

    move-object v13, v3

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v5    # "$i$a$-let-GbaOverworldSceneReader$read$3$liveBitmap$2$1":I
    goto/16 :goto_38

    :cond_5b
    move-object/from16 v58, v1

    move/from16 v60, v2

    move-object/from16 v61, v4

    move-object/from16 v49, v10

    move-object/from16 v50, v13

    move-object/from16 v59, v36

    move-object/from16 v10, v39

    const/4 v0, 0x0

    move-object v13, v3

    goto/16 :goto_38

    .line 304
    :cond_5c
    if-eqz v8, :cond_5e

    .line 306
    nop

    .line 305
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v40, 0x4

    const/16 v41, 0x0

    const/16 v42, 0x0

    move-object/from16 v0, p0

    move-object/from16 v58, v1

    .end local v1    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .local v58, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    move-object v1, v14

    move/from16 v60, v2

    move-object/from16 v59, v36

    .end local v2    # "resolvedGraphicsId":I
    .end local v36    # "destination$iv$iv":Ljava/util/Collection;
    .local v59, "destination$iv$iv":Ljava/util/Collection;
    .local v60, "resolvedGraphicsId":I
    move-object v2, v5

    move-object v5, v3

    .end local v3    # "matchedEventObjects":Ljava/util/List;
    .local v5, "matchedEventObjects":Ljava/util/List;
    move/from16 v3, v42

    move-object/from16 v61, v4

    .end local v4    # "availableObjects":Ljava/util/List;
    .local v61, "availableObjects":Ljava/util/List;
    move/from16 v4, v40

    move-object/from16 v49, v10

    move-object/from16 v50, v13

    move-object/from16 v10, v39

    move-object v13, v5

    .end local v5    # "matchedEventObjects":Ljava/util/List;
    .end local v39    # "dynamicGraphics":Ljava/util/Map;
    .local v10, "dynamicGraphics":Ljava/util/Map;
    .local v13, "matchedEventObjects":Ljava/util/List;
    .local v49, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .local v50, "learnedFollower":Landroid/graphics/Bitmap;
    move-object/from16 v5, v41

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;ZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 306
    if-eqz v0, :cond_5d

    .line 305
    nop

    .line 306
    nop

    .line 1135
    .restart local v0    # "it":Landroid/graphics/Bitmap;
    const/4 v1, 0x0

    .line 306
    .local v1, "$i$a$-let-GbaOverworldSceneReader$read$3$liveBitmap$2$2":I
    invoke-direct {v6, v0, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->normalizeBrightness(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .end local v0    # "it":Landroid/graphics/Bitmap;
    .end local v1    # "$i$a$-let-GbaOverworldSceneReader$read$3$liveBitmap$2$2":I
    goto :goto_38

    :cond_5d
    const/4 v0, 0x0

    goto :goto_38

    .line 308
    .end local v49    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v50    # "learnedFollower":Landroid/graphics/Bitmap;
    .end local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v59    # "destination$iv$iv":Ljava/util/Collection;
    .end local v60    # "resolvedGraphicsId":I
    .end local v61    # "availableObjects":Ljava/util/List;
    .local v1, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v2    # "resolvedGraphicsId":I
    .restart local v3    # "matchedEventObjects":Ljava/util/List;
    .restart local v4    # "availableObjects":Ljava/util/List;
    .local v10, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .local v13, "learnedFollower":Landroid/graphics/Bitmap;
    .restart local v36    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v39    # "dynamicGraphics":Ljava/util/Map;
    :cond_5e
    move-object/from16 v58, v1

    move/from16 v60, v2

    move-object/from16 v61, v4

    move-object/from16 v49, v10

    move-object/from16 v50, v13

    move-object/from16 v59, v36

    move-object/from16 v10, v39

    move-object v13, v3

    .end local v1    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v2    # "resolvedGraphicsId":I
    .end local v3    # "matchedEventObjects":Ljava/util/List;
    .end local v4    # "availableObjects":Ljava/util/List;
    .end local v36    # "destination$iv$iv":Ljava/util/Collection;
    .end local v39    # "dynamicGraphics":Ljava/util/Map;
    .local v10, "dynamicGraphics":Ljava/util/Map;
    .local v13, "matchedEventObjects":Ljava/util/List;
    .restart local v49    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .restart local v50    # "learnedFollower":Landroid/graphics/Bitmap;
    .restart local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v59    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v60    # "resolvedGraphicsId":I
    .restart local v61    # "availableObjects":Ljava/util/List;
    invoke-virtual/range {v58 .. v58}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object v1, v14

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;ZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 309
    :goto_38
    nop

    .line 300
    .end local v14    # "liveObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v15    # "$i$a$-let-GbaOverworldSceneReader$read$3$liveBitmap$2":I
    goto :goto_39

    .end local v49    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v50    # "learnedFollower":Landroid/graphics/Bitmap;
    .end local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v59    # "destination$iv$iv":Ljava/util/Collection;
    .end local v60    # "resolvedGraphicsId":I
    .end local v61    # "availableObjects":Ljava/util/List;
    .restart local v1    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v2    # "resolvedGraphicsId":I
    .restart local v3    # "matchedEventObjects":Ljava/util/List;
    .restart local v4    # "availableObjects":Ljava/util/List;
    .local v10, "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .local v13, "learnedFollower":Landroid/graphics/Bitmap;
    .restart local v36    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v39    # "dynamicGraphics":Ljava/util/Map;
    :cond_5f
    move-object/from16 v58, v1

    move/from16 v60, v2

    move-object/from16 v61, v4

    move-object/from16 v49, v10

    move-object/from16 v50, v13

    move-object/from16 v59, v36

    move-object/from16 v10, v39

    move-object v13, v3

    .end local v1    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v2    # "resolvedGraphicsId":I
    .end local v3    # "matchedEventObjects":Ljava/util/List;
    .end local v4    # "availableObjects":Ljava/util/List;
    .end local v36    # "destination$iv$iv":Ljava/util/Collection;
    .end local v39    # "dynamicGraphics":Ljava/util/Map;
    .local v10, "dynamicGraphics":Ljava/util/Map;
    .local v13, "matchedEventObjects":Ljava/util/List;
    .restart local v49    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .restart local v50    # "learnedFollower":Landroid/graphics/Bitmap;
    .restart local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v59    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v60    # "resolvedGraphicsId":I
    .restart local v61    # "availableObjects":Ljava/util/List;
    const/4 v0, 0x0

    .line 316
    .local v0, "liveBitmap":Landroid/graphics/Bitmap;
    :goto_39
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_61

    .line 317
    if-nez v44, :cond_61

    if-eqz v45, :cond_60

    goto :goto_3a

    :cond_60
    const/4 v1, 0x0

    goto :goto_3b

    :cond_61
    :goto_3a
    const/4 v1, 0x1

    .line 316
    :goto_3b
    nop

    .line 318
    .local v1, "allowStaticEventFallback":Z
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRetainLastLiveEventSprite()Z

    move-result v2

    if-eqz v2, :cond_63

    if-nez v44, :cond_63

    .line 319
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    if-eqz v2, :cond_62

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_3c

    :cond_62
    const/4 v2, 0x0

    goto :goto_3c

    .line 320
    :cond_63
    const/4 v2, 0x0

    .line 318
    :goto_3c
    nop

    .line 321
    .local v2, "retainedLiveBitmap":Landroid/graphics/Bitmap;
    nop

    .line 322
    if-eqz v8, :cond_66

    .line 323
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getPreferStaticEventSprites()Z

    move-result v3

    if-eqz v3, :cond_64

    if-eqz v44, :cond_65

    :cond_64
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getPreferStaticPlayerSprite()Z

    move-result v3

    if-eqz v3, :cond_66

    if-eqz v44, :cond_66

    .line 325
    :cond_65
    goto :goto_3e

    .line 327
    :cond_66
    if-nez v0, :cond_6c

    if-nez v2, :cond_6b

    if-nez v1, :cond_68

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getAllowStaticEventFallback()Z

    move-result v3

    if-nez v3, :cond_68

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getPreferStaticEventSprites()Z

    move-result v3

    if-eqz v3, :cond_67

    goto :goto_3d

    .line 329
    :cond_67
    const/4 v3, 0x0

    goto :goto_3f

    .line 328
    :cond_68
    :goto_3d
    if-nez v8, :cond_6a

    if-nez v12, :cond_69

    move-object/from16 v3, v50

    goto :goto_3f

    :cond_69
    move-object v3, v12

    goto :goto_3f

    .line 321
    :cond_6a
    :goto_3e
    move-object v3, v8

    goto :goto_3f

    .line 327
    :cond_6b
    move-object v3, v2

    goto :goto_3f

    :cond_6c
    move-object v3, v0

    .line 321
    :goto_3f
    nop

    .line 331
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_6e

    .line 332
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 333
    nop

    .line 334
    nop

    .line 335
    nop

    .line 336
    nop

    .line 337
    move/from16 v14, v60

    .end local v60    # "resolvedGraphicsId":I
    .local v14, "resolvedGraphicsId":I
    invoke-direct {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->categoryFor(I)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    move-result-object v41

    .line 338
    invoke-virtual/range {v58 .. v58}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v42

    .line 339
    nop

    .line 332
    move-object/from16 v36, v4

    move-object/from16 v39, v3

    move/from16 v40, v44

    move/from16 v43, v14

    invoke-direct/range {v36 .. v43}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;II)V

    if-eqz v44, :eclat_oam_actor_slot
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getOamSlot()I
    move-result v15
    invoke-virtual {v4, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    goto :eclat_oam_slot_ready
    :eclat_oam_actor_slot
    if-eqz v49, :eclat_oam_slot_ready
    invoke-virtual/range {v49 .. v49}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getOamSlot()I
    move-result v15
    invoke-virtual {v4, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->setLiveOamSlot(I)V
    :eclat_oam_slot_ready

    .line 340
    move-object v5, v4

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v15, 0x0

    move/from16 v36, v1

    .end local v1    # "allowStaticEventFallback":Z
    .local v15, "$i$a$-also-GbaOverworldSceneReader$read$3$1":I
    .local v36, "allowStaticEventFallback":Z
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 341
    move-object/from16 v39, v2

    .end local v2    # "retainedLiveBitmap":Landroid/graphics/Bitmap;
    .local v39, "retainedLiveBitmap":Landroid/graphics/Bitmap;
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-interface {v2, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    if-eqz v0, :cond_6d

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    :cond_6d
    nop

    .line 340
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v15    # "$i$a$-also-GbaOverworldSceneReader$read$3$1":I
    goto :goto_40

    .line 345
    .end local v14    # "resolvedGraphicsId":I
    .end local v36    # "allowStaticEventFallback":Z
    .end local v39    # "retainedLiveBitmap":Landroid/graphics/Bitmap;
    .restart local v1    # "allowStaticEventFallback":Z
    .restart local v2    # "retainedLiveBitmap":Landroid/graphics/Bitmap;
    .restart local v60    # "resolvedGraphicsId":I
    :cond_6e
    move/from16 v36, v1

    move-object/from16 v39, v2

    move/from16 v14, v60

    .end local v1    # "allowStaticEventFallback":Z
    .end local v2    # "retainedLiveBitmap":Landroid/graphics/Bitmap;
    .end local v60    # "resolvedGraphicsId":I
    .restart local v14    # "resolvedGraphicsId":I
    .restart local v36    # "allowStaticEventFallback":Z
    .restart local v39    # "retainedLiveBitmap":Landroid/graphics/Bitmap;
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-eqz v1, :cond_6f

    .line 346
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    const/4 v4, 0x0

    goto :goto_40

    .line 349
    :cond_6f
    nop

    .line 350
    nop

    .line 349
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v62, v1

    check-cast v62, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    if-eqz v62, :cond_70

    const/16 v70, 0x7c

    const/16 v71, 0x0

    const/16 v65, 0x0

    const/16 v66, 0x0

    const/16 v67, 0x0

    const/16 v68, 0x0

    const/16 v69, 0x0

    move/from16 v63, v37

    move/from16 v64, v38

    invoke-static/range {v62 .. v71}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v4

    .line 350
    if-eqz v4, :cond_70

    .line 349
    nop

    .line 350
    move-object v1, v4

    .line 1135
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v2, 0x0

    .local v2, "$i$a$-also-GbaOverworldSceneReader$read$3$2":I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 350
    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-interface {v15, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v2    # "$i$a$-also-GbaOverworldSceneReader$read$3$2":I
    goto :goto_40

    .line 349
    :cond_70
    const/4 v4, 0x0

    .line 352
    :goto_40
    nop

    .line 1116
    .end local v0    # "liveBitmap":Landroid/graphics/Bitmap;
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v8    # "directStatic":Landroid/graphics/Bitmap;
    .end local v11    # "cacheKey":I
    .end local v12    # "followerReference":Landroid/graphics/Bitmap;
    .end local v14    # "resolvedGraphicsId":I
    .end local v35    # "$i$a$-mapNotNull-GbaOverworldSceneReader$read$3":I
    .end local v36    # "allowStaticEventFallback":Z
    .end local v37    # "mapX":I
    .end local v38    # "mapY":I
    .end local v39    # "retainedLiveBitmap":Landroid/graphics/Bitmap;
    .end local v44    # "isPlayer":Z
    .end local v45    # "isFollower":Z
    .end local v46    # "trustedFollowerBitmap":Landroid/graphics/Bitmap;
    .end local v49    # "objectEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v50    # "learnedFollower":Landroid/graphics/Bitmap;
    .end local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    if-eqz v4, :cond_71

    move-object v0, v4

    .line 1136
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 1116
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move-object/from16 v2, v59

    .end local v59    # "destination$iv$iv":Ljava/util/Collection;
    .local v2, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    goto :goto_41

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v59    # "destination$iv$iv":Ljava/util/Collection;
    :cond_71
    move-object/from16 v2, v59

    .line 1117
    .end local v33    # "element$iv$iv":Ljava/lang/Object;
    .end local v34    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v59    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    :goto_41
    move-object/from16 v8, p2

    move-object v5, v10

    move-object v3, v13

    move-object/from16 v10, v47

    move-object/from16 v11, v48

    move-object/from16 v13, v52

    move-object/from16 v14, v53

    move-object/from16 v12, v55

    move-object/from16 v15, v57

    move-object/from16 v4, v61

    .end local v32    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_1a

    .line 1133
    .end local v10    # "dynamicGraphics":Ljava/util/Map;
    .end local v13    # "matchedEventObjects":Ljava/util/List;
    .end local v61    # "availableObjects":Ljava/util/List;
    .local v0, "minValue$iv":F
    .local v1, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .local v2, "resolvedGraphicsId":I
    .local v3, "matchedEventObjects":Ljava/util/List;
    .restart local v4    # "availableObjects":Ljava/util/List;
    .local v5, "expectedX":I
    .restart local v8    # "directStatic":Landroid/graphics/Bitmap;
    .local v12, "iterator$iv":Ljava/util/Iterator;
    .restart local v32    # "element$iv$iv$iv":Ljava/lang/Object;
    .restart local v33    # "element$iv$iv":Ljava/lang/Object;
    .restart local v34    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .restart local v35    # "$i$a$-mapNotNull-GbaOverworldSceneReader$read$3":I
    .local v36, "destination$iv$iv":Ljava/util/Collection;
    .local v37, "expectedY":I
    .local v38, "playerCoordinatesMatchMap":Z
    .local v39, "dynamicGraphics":Ljava/util/Map;
    .restart local v40    # "minElem$iv":Ljava/lang/Object;
    .restart local v43    # "eligibleObjects":Ljava/util/List;
    .restart local v44    # "isPlayer":Z
    .restart local v45    # "isFollower":Z
    .restart local v46    # "trustedFollowerBitmap":Landroid/graphics/Bitmap;
    .local v49, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .local v50, "$i$f$minByOrNull":I
    .restart local v51    # "referencePlayerX":I
    .restart local v54    # "referencePlayerY":I
    .restart local v56    # "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    :cond_72
    move-object/from16 v58, v1

    move v14, v2

    move-object v13, v3

    move-object/from16 v61, v4

    move-object/from16 v2, v36

    move-object/from16 v10, v39

    .end local v1    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v3    # "matchedEventObjects":Ljava/util/List;
    .end local v4    # "availableObjects":Ljava/util/List;
    .end local v36    # "destination$iv$iv":Ljava/util/Collection;
    .end local v39    # "dynamicGraphics":Ljava/util/Map;
    .local v2, "destination$iv$iv":Ljava/util/Collection;
    .restart local v10    # "dynamicGraphics":Ljava/util/Map;
    .restart local v13    # "matchedEventObjects":Ljava/util/List;
    .restart local v14    # "resolvedGraphicsId":I
    .restart local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .restart local v61    # "availableObjects":Ljava/util/List;
    move v2, v14

    move-object/from16 v13, v52

    move-object/from16 v14, v53

    move-object/from16 v15, v57

    goto/16 :goto_2e

    .line 1137
    .end local v0    # "minValue$iv":F
    .end local v8    # "directStatic":Landroid/graphics/Bitmap;
    .end local v32    # "element$iv$iv$iv":Ljava/lang/Object;
    .end local v33    # "element$iv$iv":Ljava/lang/Object;
    .end local v34    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v35    # "$i$a$-mapNotNull-GbaOverworldSceneReader$read$3":I
    .end local v37    # "expectedY":I
    .end local v38    # "playerCoordinatesMatchMap":Z
    .end local v40    # "minElem$iv":Ljava/lang/Object;
    .end local v43    # "eligibleObjects":Ljava/util/List;
    .end local v44    # "isPlayer":Z
    .end local v45    # "isFollower":Z
    .end local v46    # "trustedFollowerBitmap":Landroid/graphics/Bitmap;
    .end local v47    # "objectAttributes":[B
    .end local v48    # "objects":Ljava/util/List;
    .end local v49    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v50    # "$i$f$minByOrNull":I
    .end local v51    # "referencePlayerX":I
    .end local v52    # "eventBytes":[B
    .end local v53    # "allEvents":Ljava/util/List;
    .end local v54    # "referencePlayerY":I
    .end local v55    # "characterObjects":Ljava/util/List;
    .end local v56    # "category":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;
    .end local v57    # "events":Ljava/util/List;
    .end local v58    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v61    # "availableObjects":Ljava/util/List;
    .restart local v3    # "matchedEventObjects":Ljava/util/List;
    .restart local v4    # "availableObjects":Ljava/util/List;
    .local v5, "dynamicGraphics":Ljava/util/Map;
    .local v10, "objectAttributes":[B
    .local v11, "objects":Ljava/util/List;
    .local v12, "characterObjects":Ljava/util/List;
    .local v13, "eventBytes":[B
    .local v14, "allEvents":Ljava/util/List;
    .local v15, "events":Ljava/util/List;
    :cond_73
    move-object/from16 v61, v4

    move-object/from16 v47, v10

    move-object/from16 v48, v11

    move-object/from16 v55, v12

    move-object/from16 v52, v13

    move-object/from16 v53, v14

    move-object/from16 v57, v15

    move-object v13, v3

    move-object v10, v5

    .line 1138
    .end local v3    # "matchedEventObjects":Ljava/util/List;
    .end local v4    # "availableObjects":Ljava/util/List;
    .end local v5    # "dynamicGraphics":Ljava/util/Map;
    .end local v11    # "objects":Ljava/util/List;
    .end local v12    # "characterObjects":Ljava/util/List;
    .end local v14    # "allEvents":Ljava/util/List;
    .end local v15    # "events":Ljava/util/List;
    .end local v28    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$forEach":I
    .local v10, "dynamicGraphics":Ljava/util/Map;
    .local v13, "matchedEventObjects":Ljava/util/List;
    .restart local v47    # "objectAttributes":[B
    .restart local v48    # "objects":Ljava/util/List;
    .restart local v52    # "eventBytes":[B
    .restart local v53    # "allEvents":Ljava/util/List;
    .restart local v55    # "characterObjects":Ljava/util/List;
    .restart local v57    # "events":Ljava/util/List;
    .restart local v61    # "availableObjects":Ljava/util/List;
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v26    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$mapNotNullTo":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1108
    nop

    .line 360
    .end local v23    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$mapNotNull":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getCaptureUnmatchedCharacters()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 361
    move-object/from16 v0, v61

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda2;-><init>()V

    .line 362
    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 363
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda3;

    invoke-direct {v1, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda3;-><init>(Ljava/util/List;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 364
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda4;

    invoke-direct {v1, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)V

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 378
    const/16 v1, 0x8

    invoke-static {v0, v1}, Lkotlin/sequences/SequencesKt;->take(Lkotlin/sequences/Sequence;I)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 379
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    goto :goto_42

    .line 380
    :cond_74
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 360
    :goto_42
    move-object v8, v0

    .line 385
    .local v8, "transientCharacters":Ljava/util/List;
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v1, v22

    add-float v11, v0, v1

    .line 386
    .local v11, "playerCenterX":F
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v0

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int v12, v0, v1

    .line 387
    .local v12, "playerFeetY":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v0

    check-cast v14, Ljava/util/List;

    .line 388
    .local v14, "propObjects":Ljava/util/List;
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getCaptureUnmatchedFieldProps()Z

    move-result v0

    if-eqz v0, :cond_83

    .line 389
    move-object/from16 v0, v61

    check-cast v0, Ljava/lang/Iterable;

    .line 390
    nop

    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1139
    .local v1, "$i$f$filterNot":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1140
    .local v4, "$i$f$filterNotTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_43
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_78

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v23, v15

    check-cast v23, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v23, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v24, 0x0

    .line 390
    .local v24, "$i$a$-filterNot-GbaOverworldSceneReader$read$4":I
    move-object/from16 v26, v0

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v26, "$this$filterNot$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v0

    move/from16 v27, v1

    const/16 v1, 0x10

    .end local v1    # "$i$f$filterNot":I
    .local v27, "$i$f$filterNot":I
    if-ne v0, v1, :cond_75

    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v0

    const/16 v1, 0x20

    if-ne v0, v1, :cond_76

    const/4 v0, 0x1

    goto :goto_44

    :cond_75
    const/16 v1, 0x20

    :cond_76
    const/4 v0, 0x0

    .line 1140
    .end local v23    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v24    # "$i$a$-filterNot-GbaOverworldSceneReader$read$4":I
    :goto_44
    if-nez v0, :cond_77

    invoke-interface {v2, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_77
    move-object/from16 v0, v26

    move/from16 v1, v27

    goto :goto_43

    .line 1141
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$filterNot":I
    .restart local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$filterNot":I
    :cond_78
    move-object/from16 v26, v0

    move/from16 v27, v1

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo":I
    .restart local v26    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v27    # "$i$f$filterNot":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1139
    nop

    .end local v26    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$filterNot":I
    check-cast v0, Ljava/lang/Iterable;

    .line 391
    nop

    .restart local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1142
    .restart local v1    # "$i$f$filterNot":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .restart local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1143
    .restart local v4    # "$i$f$filterNotTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_45
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_7d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v18, v0

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v15    # "element$iv$iv":Ljava/lang/Object;
    .local v18, "$this$filterNot$iv":Ljava/lang/Iterable;
    move-object v0, v15

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v0, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v23, 0x0

    .line 391
    .local v23, "$i$a$-filterNot-GbaOverworldSceneReader$read$5":I
    move/from16 v24, v1

    .end local v1    # "$i$f$filterNot":I
    .local v24, "$i$f$filterNot":I
    move-object v1, v13

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v26, 0x0

    .line 1144
    .local v26, "$i$f$any":I
    move-object/from16 v27, v3

    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .local v27, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    instance-of v3, v1, Ljava/util/Collection;

    if-eqz v3, :cond_79

    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_79

    const/4 v1, 0x0

    goto :goto_47

    .line 1145
    :cond_79
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_46
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-eqz v28, :cond_7b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    move-object/from16 v29, v1

    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .local v28, "element$iv":Ljava/lang/Object;
    .local v29, "$this$any$iv":Ljava/lang/Iterable;
    move-object/from16 v1, v28

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v31, 0x0

    .line 391
    .local v31, "$i$a$-any-GbaOverworldSceneReader$read$5$1":I
    move-object/from16 v32, v3

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->isNear(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;F)Z

    move-result v1

    .line 1145
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v31    # "$i$a$-any-GbaOverworldSceneReader$read$5$1":I
    if-eqz v1, :cond_7a

    const/4 v1, 0x1

    goto :goto_47

    :cond_7a
    move-object/from16 v1, v29

    move-object/from16 v3, v32

    goto :goto_46

    .line 1146
    .end local v28    # "element$iv":Ljava/lang/Object;
    .end local v29    # "$this$any$iv":Ljava/lang/Iterable;
    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    :cond_7b
    move-object/from16 v29, v1

    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v29    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 391
    .end local v26    # "$i$f$any":I
    .end local v29    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_47
    nop

    .line 1143
    .end local v0    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v23    # "$i$a$-filterNot-GbaOverworldSceneReader$read$5":I
    if-nez v1, :cond_7c

    invoke-interface {v2, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7c
    move-object/from16 v0, v18

    move/from16 v1, v24

    move-object/from16 v3, v27

    goto :goto_45

    .line 1147
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v18    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$filterNot":I
    .end local v27    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v1, "$i$f$filterNot":I
    .restart local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    :cond_7d
    move-object/from16 v18, v0

    move/from16 v24, v1

    move-object/from16 v27, v3

    .end local v0    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filterNot":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterNotTo":I
    .restart local v18    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v24    # "$i$f$filterNot":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1142
    nop

    .end local v18    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$filterNot":I
    check-cast v0, Ljava/lang/Iterable;

    .line 392
    const/16 v1, 0x10

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 393
    nop

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1148
    .local v1, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_48
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_82

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v4, "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/4 v5, 0x0

    .line 394
    .local v5, "$i$a$-forEach-GbaOverworldSceneReader$read$6":I
    move-object v15, v14

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$none$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 1149
    .local v18, "$i$f$none":I
    move-object/from16 v23, v0

    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v23, "$this$forEach$iv":Ljava/lang/Iterable;
    instance-of v0, v15, Ljava/util/Collection;

    if-eqz v0, :cond_7e

    move-object v0, v15

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7e

    move/from16 v27, v1

    const/4 v1, 0x1

    goto :goto_4a

    .line 1150
    :cond_7e
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v25, v0

    .local v24, "element$iv":Ljava/lang/Object;
    move-object/from16 v0, v24

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v26, 0x0

    .line 394
    .local v26, "$i$a$-none-GbaOverworldSceneReader$read$6$1":I
    move/from16 v27, v1

    .end local v1    # "$i$f$forEach":I
    .local v27, "$i$f$forEach":I
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->isNear(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;F)Z

    move-result v0

    .line 1150
    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v26    # "$i$a$-none-GbaOverworldSceneReader$read$6$1":I
    if-eqz v0, :cond_7f

    const/4 v1, 0x0

    goto :goto_4a

    :cond_7f
    move-object/from16 v0, v25

    move/from16 v1, v27

    goto :goto_49

    .line 1151
    .end local v24    # "element$iv":Ljava/lang/Object;
    .end local v27    # "$i$f$forEach":I
    .restart local v1    # "$i$f$forEach":I
    :cond_80
    move/from16 v27, v1

    .end local v1    # "$i$f$forEach":I
    .restart local v27    # "$i$f$forEach":I
    const/4 v1, 0x1

    .line 394
    .end local v15    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$none":I
    :goto_4a
    if-eqz v1, :cond_81

    invoke-interface {v14, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 395
    :cond_81
    nop

    .line 1148
    .end local v4    # "possible":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v5    # "$i$a$-forEach-GbaOverworldSceneReader$read$6":I
    move-object/from16 v0, v23

    move/from16 v1, v27

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_48

    .line 1152
    .end local v23    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$forEach":I
    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$forEach":I
    :cond_82
    move-object/from16 v23, v0

    move/from16 v27, v1

    .line 398
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    :cond_83
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v15, v0

    check-cast v15, Ljava/util/Map;

    .line 399
    .local v15, "identityCounts":Ljava/util/Map;
    move-object v0, v14

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$compareBy$1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$compareBy$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$1;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/Iterable;

    .local v18, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v23, 0x0

    .line 1153
    .local v23, "$i$f$forEach":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_4b
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_91

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v25

    .local v25, "element$iv":Ljava/lang/Object;
    move-object/from16 v26, v25

    check-cast v26, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;

    .local v26, "fieldObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const/16 v27, 0x0

    .line 400
    .local v27, "$i$a$-forEach-GbaOverworldSceneReader$read$9":I
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v1, v22

    add-float v28, v0, v1

    .line 401
    .local v28, "objectCenterX":F
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v0

    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int v29, v0, v1

    .line 402
    .local v29, "objectFeetY":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v0

    sub-float v1, v28, v11

    const/high16 v2, 0x41800000    # 16.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    add-int v41, v0, v1

    .line 403
    .local v41, "anchoredMapX":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v0

    sub-int v1, v29, v12

    int-to-float v1, v1

    div-float/2addr v1, v2

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    add-int v42, v0, v1

    .line 404
    .local v42, "anchoredMapY":I
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;

    .line 405
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getTileIndex()I

    move-result v1

    .line 406
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getPaletteIndex()I

    move-result v2

    .line 407
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v3

    .line 408
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v4

    .line 404
    invoke-direct {v0, v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;-><init>(IIII)V

    move-object v5, v0

    .line 410
    .local v5, "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    const/16 v19, 0x0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v15, v5, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v43

    .line 411
    .local v43, "ordinal":I
    add-int/lit8 v0, v43, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v15, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    nop

    .line 416
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 417
    nop

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1154
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .restart local v2    # "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1155
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v31

    :goto_4c
    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->hasNext()Z

    move-result v32

    if-eqz v32, :cond_86

    move-object/from16 v32, v0

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v32, "$this$filter$iv":Ljava/lang/Iterable;
    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v33, v0

    check-cast v33, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    .local v33, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    const/16 v34, 0x0

    .line 417
    .local v34, "$i$a$-filter-GbaOverworldSceneReader$read$9$existing$1":I
    move/from16 v35, v1

    .end local v1    # "$i$f$filter":I
    .local v35, "$i$f$filter":I
    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getWidth()I

    move-result v1

    move-object/from16 v36, v3

    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v36, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v3

    if-ne v1, v3, :cond_84

    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getHeight()I

    move-result v1

    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v3

    if-ne v1, v3, :cond_84

    const/4 v1, 0x1

    goto :goto_4d

    :cond_84
    move/from16 v1, v19

    .line 1155
    .end local v33    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    .end local v34    # "$i$a$-filter-GbaOverworldSceneReader$read$9$existing$1":I
    :goto_4d
    if-eqz v1, :cond_85

    invoke-interface {v2, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_85
    move-object/from16 v0, v32

    move/from16 v1, v35

    move-object/from16 v3, v36

    goto :goto_4c

    .line 1156
    .end local v32    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v35    # "$i$f$filter":I
    .end local v36    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$filter":I
    .restart local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_86
    move-object/from16 v32, v0

    move/from16 v35, v1

    move-object/from16 v36, v3

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    .restart local v32    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v35    # "$i$f$filter":I
    move-object v0, v2

    check-cast v0, Ljava/util/List;

    .line 1154
    nop

    .line 417
    .end local v32    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v35    # "$i$f$filter":I
    check-cast v0, Ljava/lang/Iterable;

    .line 418
    nop

    .local v0, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1157
    .local v1, "$i$f$minByOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 1158
    .local v2, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_87

    const/4 v3, 0x0

    goto :goto_4f

    .line 1159
    :cond_87
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1160
    .local v3, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_88

    goto :goto_4f

    .line 1161
    :cond_88
    move-object v4, v3

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    .local v4, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    const/16 v31, 0x0

    .line 418
    .local v31, "$i$a$-minByOrNull-GbaOverworldSceneReader$read$9$existing$2":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v32

    sub-int v32, v32, v41

    invoke-static/range {v32 .. v32}, Ljava/lang/Math;->abs(I)I

    move-result v32

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v33

    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v33

    sub-int v33, v33, v42

    invoke-static/range {v33 .. v33}, Ljava/lang/Math;->abs(I)I

    move-result v33

    add-int v32, v32, v33

    .line 1161
    .end local v4    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    .end local v31    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$9$existing$2":I
    move/from16 v4, v32

    .line 1163
    .local v4, "minValue$iv":I
    :goto_4e
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v31

    .line 1164
    .local v31, "e$iv":Ljava/lang/Object;
    move-object/from16 v32, v31

    check-cast v32, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    .local v32, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    const/16 v33, 0x0

    .line 418
    .local v33, "$i$a$-minByOrNull-GbaOverworldSceneReader$read$9$existing$2":I
    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v34

    invoke-virtual/range {v34 .. v34}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v34

    sub-int v34, v34, v41

    invoke-static/range {v34 .. v34}, Ljava/lang/Math;->abs(I)I

    move-result v34

    invoke-virtual/range {v32 .. v32}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v35

    invoke-virtual/range {v35 .. v35}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v35

    sub-int v35, v35, v42

    invoke-static/range {v35 .. v35}, Ljava/lang/Math;->abs(I)I

    move-result v35

    add-int v34, v34, v35

    .line 1164
    .end local v32    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    .end local v33    # "$i$a$-minByOrNull-GbaOverworldSceneReader$read$9$existing$2":I
    move/from16 v32, v34

    .line 1165
    .local v32, "v$iv":I
    move-object/from16 v33, v0

    move/from16 v0, v32

    .end local v32    # "v$iv":I
    .local v0, "v$iv":I
    .local v33, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    if-le v4, v0, :cond_89

    .line 1166
    move-object/from16 v3, v31

    .line 1167
    move v4, v0

    .line 1169
    .end local v0    # "v$iv":I
    .end local v31    # "e$iv":Ljava/lang/Object;
    :cond_89
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_90

    .line 1170
    nop

    .line 418
    .end local v1    # "$i$f$minByOrNull":I
    .end local v2    # "iterator$iv":Ljava/util/Iterator;
    .end local v3    # "minElem$iv":Ljava/lang/Object;
    .end local v4    # "minValue$iv":I
    .end local v33    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    :goto_4f
    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    .line 419
    if-eqz v3, :cond_8b

    .line 416
    nop

    .line 419
    move-object v0, v3

    .line 1171
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    const/4 v1, 0x0

    .line 419
    .local v1, "$i$a$-takeIf-GbaOverworldSceneReader$read$9$existing$3":I
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapX()I

    move-result v2

    sub-int v2, v2, v41

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v4, 0x1

    if-gt v2, v4, :cond_8a

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->getMapY()I

    move-result v2

    sub-int v2, v2, v42

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-gt v2, v4, :cond_8a

    move v1, v4

    goto :goto_50

    :cond_8a
    move/from16 v1, v19

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    .end local v1    # "$i$a$-takeIf-GbaOverworldSceneReader$read$9$existing$3":I
    :goto_50
    if-eqz v1, :cond_8c

    goto :goto_51

    :cond_8b
    const/4 v4, 0x1

    :cond_8c
    const/4 v3, 0x0

    .line 416
    :goto_51
    move-object/from16 v16, v3

    .line 420
    .local v16, "existing":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    if-nez v16, :cond_8f

    .line 421
    const/16 v31, 0x6

    const/16 v32, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v26

    move/from16 v44, v4

    move/from16 v4, v31

    move/from16 v45, v11

    move-object v11, v5

    .end local v5    # "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .local v11, "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .local v45, "playerCenterX":F
    move-object/from16 v5, v32

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->decodeObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;Ljava/lang/Integer;ZILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object v34

    if-nez v34, :cond_8d

    goto :goto_54

    .line 422
    .local v34, "bitmap":Landroid/graphics/Bitmap;
    :cond_8d
    move/from16 v0, v43

    .line 423
    .local v0, "uniqueOrdinal":I
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;

    invoke-direct {v1, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;I)V

    .line 424
    .local v1, "identity":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;
    :goto_52
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8e

    .line 425
    add-int/lit8 v0, v0, 0x1

    .line 426
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;

    invoke-direct {v2, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;I)V

    move-object v1, v2

    goto :goto_52

    .line 428
    :cond_8e
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    .line 429
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 430
    nop

    .line 431
    nop

    .line 432
    nop

    .line 433
    nop

    .line 434
    sget-object v36, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->FIELD_PROP:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    .line 429
    const/16 v39, 0x60

    const/16 v40, 0x0

    const/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    move-object/from16 v31, v4

    move/from16 v32, v41

    move/from16 v33, v42

    invoke-direct/range {v31 .. v40}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 436
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I

    move-result v5

    .line 437
    move/from16 v31, v0

    .end local v0    # "uniqueOrdinal":I
    .local v31, "uniqueOrdinal":I
    invoke-virtual/range {v26 .. v26}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I

    move-result v0

    .line 428
    invoke-direct {v3, v4, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;II)V

    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    .line 420
    .end local v1    # "identity":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropIdentity;
    .end local v31    # "uniqueOrdinal":I
    .end local v34    # "bitmap":Landroid/graphics/Bitmap;
    .end local v45    # "playerCenterX":F
    .restart local v5    # "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .local v11, "playerCenterX":F
    :cond_8f
    move/from16 v44, v4

    move/from16 v45, v11

    move-object v11, v5

    .line 440
    .end local v5    # "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .local v11, "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .restart local v45    # "playerCenterX":F
    :goto_53
    nop

    .line 1153
    .end local v11    # "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .end local v16    # "existing":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    .end local v26    # "fieldObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v27    # "$i$a$-forEach-GbaOverworldSceneReader$read$9":I
    .end local v28    # "objectCenterX":F
    .end local v29    # "objectFeetY":I
    .end local v41    # "anchoredMapX":I
    .end local v42    # "anchoredMapY":I
    .end local v43    # "ordinal":I
    :goto_54
    move/from16 v11, v45

    .end local v25    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_4b

    .line 1169
    .end local v45    # "playerCenterX":F
    .local v1, "$i$f$minByOrNull":I
    .restart local v2    # "iterator$iv":Ljava/util/Iterator;
    .restart local v3    # "minElem$iv":Ljava/lang/Object;
    .restart local v4    # "minValue$iv":I
    .restart local v5    # "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .local v11, "playerCenterX":F
    .restart local v25    # "element$iv":Ljava/lang/Object;
    .restart local v26    # "fieldObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .restart local v27    # "$i$a$-forEach-GbaOverworldSceneReader$read$9":I
    .restart local v28    # "objectCenterX":F
    .restart local v29    # "objectFeetY":I
    .restart local v33    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .restart local v41    # "anchoredMapX":I
    .restart local v42    # "anchoredMapY":I
    .restart local v43    # "ordinal":I
    :cond_90
    move/from16 v45, v11

    const/16 v44, 0x1

    move-object v11, v5

    .end local v5    # "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .local v11, "signature":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$PropSignature;
    .restart local v45    # "playerCenterX":F
    move-object/from16 v0, v33

    move/from16 v11, v45

    goto/16 :goto_4e

    .line 1172
    .end local v1    # "$i$f$minByOrNull":I
    .end local v2    # "iterator$iv":Ljava/util/Iterator;
    .end local v3    # "minElem$iv":Ljava/lang/Object;
    .end local v4    # "minValue$iv":I
    .end local v25    # "element$iv":Ljava/lang/Object;
    .end local v26    # "fieldObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .end local v27    # "$i$a$-forEach-GbaOverworldSceneReader$read$9":I
    .end local v28    # "objectCenterX":F
    .end local v29    # "objectFeetY":I
    .end local v33    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .end local v41    # "anchoredMapX":I
    .end local v42    # "anchoredMapY":I
    .end local v43    # "ordinal":I
    .end local v45    # "playerCenterX":F
    .local v11, "playerCenterX":F
    :cond_91
    move/from16 v45, v11

    .line 441
    .end local v11    # "playerCenterX":F
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v45    # "playerCenterX":F
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapGroup()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x4

    if-ne v0, v2, :cond_92

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getMapNumber()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_92

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->diagnosticFrame:I

    add-int/lit8 v2, v0, 0x1

    iput v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->diagnosticFrame:I

    rem-int/2addr v0, v1

    if-nez v0, :cond_92

    .line 442
    move-object/from16 v18, v14

    check-cast v18, Ljava/lang/Iterable;

    const-string v0, ";"

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/CharSequence;

    new-instance v24, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda5;

    invoke-direct/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda5;-><init>()V

    const/16 v25, 0x1e

    const/16 v26, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v18 .. v26}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 445
    .local v2, "raw":Ljava/lang/String;
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Ljava/lang/Iterable;

    move-object/from16 v19, v0

    check-cast v19, Ljava/lang/CharSequence;

    new-instance v24, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda6;

    invoke-direct/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda6;-><init>()V

    invoke-static/range {v18 .. v26}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 446
    .local v0, "anchors":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v4

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getX()I

    move-result v5

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getY()I

    move-result v11

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v9

    .end local v9    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .local v18, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    const-string v9, "loc="

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " player="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " raw=["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "] anchors=["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "PixelNavigatorProps"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .end local v0    # "anchors":Ljava/lang/String;
    .end local v2    # "raw":Ljava/lang/String;
    goto :goto_55

    .line 441
    .end local v18    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .restart local v9    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    :cond_92
    move-object/from16 v18, v9

    .line 452
    .end local v9    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    .restart local v18    # "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;
    :goto_55
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->staticSpriteProvider:Lkotlin/jvm/functions/Function1;

    if-eqz v0, :cond_94

    .line 453
    move-object/from16 v0, v57

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapTo$iv":Ljava/lang/Iterable;
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v1, Ljava/util/Set;

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv":Ljava/util/Collection;
    const/4 v2, 0x0

    .line 1173
    .local v2, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_56
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_93

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1174
    .local v4, "item$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/4 v9, 0x0

    .line 453
    .local v9, "$i$a$-mapTo-GbaOverworldSceneReader$read$activeKeys$1":I
    invoke-direct {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cacheKey(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;)I

    move-result v5

    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v9    # "$i$a$-mapTo-GbaOverworldSceneReader$read$activeKeys$1":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1174
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_56

    .line 1175
    .end local v4    # "item$iv":Ljava/lang/Object;
    :cond_93
    nop

    .line 453
    .end local v0    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v1    # "destination$iv":Ljava/util/Collection;
    .end local v2    # "$i$f$mapTo":I
    move-object v0, v1

    check-cast v0, Ljava/util/Set;

    .line 454
    .local v0, "activeKeys":Ljava/util/Set;
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getRetainConfirmedActorsBeyondTiles()Ljava/lang/Integer;

    move-result-object v1

    .line 455
    .local v1, "retainBeyond":Ljava/lang/Integer;
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$$ExternalSyntheticLambda7;-><init>(Ljava/util/Set;Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)V

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/lang/Iterable;Lkotlin/jvm/functions/Function1;)Z

    .line 468
    .end local v0    # "activeKeys":Ljava/util/Set;
    .end local v1    # "retainBeyond":Ljava/lang/Integer;
    :cond_94
    move-object/from16 v0, v57

    .end local v57    # "events":Ljava/util/List;
    .local v0, "events":Ljava/util/List;
    invoke-direct {v6, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->addFullMapTemplates(Ljava/util/List;Ljava/util/Map;)V

    .line 470
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedFieldProps:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1176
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

    .line 1177
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_57
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_95

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1178
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v11

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;

    .local v16, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    const/16 v19, 0x0

    .local v19, "$i$f$read$stub_for_inlining$43":I
    const/16 v20, 0x0

    .line 470
    .local v20, "$i$a$-map-GbaOverworldSceneReader$read$11":I
    move-object/from16 v57, v0

    .end local v0    # "events":Ljava/util/List;
    .restart local v57    # "events":Ljava/util/List;
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    move-result-object v0

    .line 1178
    .end local v16    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$CachedFieldProp;
    .end local v19    # "$i$f$read$stub_for_inlining$43":I
    .end local v20    # "$i$a$-map-GbaOverworldSceneReader$read$11":I
    invoke-interface {v3, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v57

    goto :goto_57

    .line 1179
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .end local v57    # "events":Ljava/util/List;
    .restart local v0    # "events":Ljava/util/List;
    :cond_95
    move-object/from16 v57, v0

    .end local v0    # "events":Ljava/util/List;
    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    .restart local v57    # "events":Ljava/util/List;
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 1176
    nop

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    check-cast v0, Ljava/util/Collection;

    .line 470
    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedSprites:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object v1, v8

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 474
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$compareBy$2;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$compareBy$2;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$2;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$2;-><init>(Ljava/util/Comparator;)V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v1, v57
    invoke-direct {v6, v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->filterEclatBirdDuplicates(Ljava/util/List;Ljava/util/List;Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;)Ljava/util/List;
    move-result-object v0

    .line 470
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final readTrustedFollower(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;IZ)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .locals 19
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;
    .param p2, "speciesId"    # I
    .param p3, "shiny"    # Z

    move-object/from16 v0, p0

    const-string v1, "location"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 506
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getFollowerLocalId()Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 507
    .local v1, "followerLocalId":I
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 508
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventsAddress()J

    move-result-wide v5

    .line 509
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I

    move-result v7

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v8

    mul-int/2addr v7, v8

    .line 507
    invoke-virtual {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v4

    if-nez v4, :cond_0

    .line 510
    return-object v3

    .line 511
    .local v4, "eventBytes":[B
    :cond_0
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventCount()I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v6, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .line 512
    nop

    .local v5, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1180
    .local v7, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1188
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 1189
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2

    move-object v14, v13

    check-cast v14, Lkotlin/collections/IntIterator;

    invoke-virtual {v14}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v14

    .local v14, "element$iv$iv$iv":I
    move v15, v14

    .local v15, "element$iv$iv":I
    const/16 v16, 0x0

    .line 1188
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v17, v15

    .local v17, "it":I
    const/16 v18, 0x0

    .line 512
    .local v18, "$i$a$-mapNotNull-GbaOverworldSceneReader$readTrustedFollower$events$1":I
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getObjectEventSize()I

    move-result v6

    move/from16 v3, v17

    .end local v17    # "it":I
    .local v3, "it":I
    mul-int/2addr v6, v3

    invoke-direct {v0, v4, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readEvent([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    move-result-object v3

    .line 1188
    .end local v3    # "it":I
    .end local v18    # "$i$a$-mapNotNull-GbaOverworldSceneReader$readTrustedFollower$events$1":I
    if-eqz v3, :cond_1

    .line 1190
    .local v3, "it$iv$iv":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 1188
    .local v6, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1189
    .end local v3    # "it$iv$iv":Ljava/lang/Object;
    .end local v6    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v15    # "element$iv$iv":I
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_1
    const/4 v3, 0x0

    const/4 v6, 0x0

    .end local v14    # "element$iv$iv$iv":I
    goto :goto_0

    .line 1191
    :cond_2
    nop

    .line 1192
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object v3, v8

    check-cast v3, Ljava/util/List;

    .line 1180
    nop

    .line 512
    .end local v5    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNull":I
    nop

    .line 511
    nop

    .line 513
    .local v3, "events":Ljava/util/List;
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1193
    .local v6, "$i$f$firstOrNull":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v9, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/4 v10, 0x0

    .local v10, "$i$f$readTrustedFollower$stub_for_inlining$47":I
    const/4 v11, 0x0

    .line 513
    .local v11, "$i$a$-firstOrNull-GbaOverworldSceneReader$readTrustedFollower$playerEvent$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->isPlayer()Z

    move-result v9

    .line 1193
    .end local v9    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v10    # "$i$f$readTrustedFollower$stub_for_inlining$47":I
    .end local v11    # "$i$a$-firstOrNull-GbaOverworldSceneReader$readTrustedFollower$playerEvent$1":I
    if-eqz v9, :cond_3

    goto :goto_1

    .line 1194
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_4
    const/4 v8, 0x0

    .line 513
    .end local v5    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    if-nez v8, :cond_5

    const/4 v5, 0x0

    return-object v5

    :cond_5
    move-object v5, v8

    .line 514
    .local v5, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    move-object v6, v3

    check-cast v6, Ljava/lang/Iterable;

    .line 515
    nop

    .local v6, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1195
    .local v7, "$i$f$firstOrNull":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .local v10, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    const/4 v11, 0x0

    .line 516
    .local v11, "$i$a$-firstOrNull-GbaOverworldSceneReader$readTrustedFollower$event$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v12

    if-ne v12, v1, :cond_7

    .line 517
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v12

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v13

    sub-int/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    const/4 v13, 0x4

    if-gt v12, v13, :cond_7

    .line 518
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v12

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v14

    sub-int/2addr v12, v14

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v12

    if-gt v12, v13, :cond_7

    const/4 v12, 0x1

    goto :goto_2

    :cond_7
    const/4 v12, 0x0

    .line 1195
    .end local v10    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v11    # "$i$a$-firstOrNull-GbaOverworldSceneReader$readTrustedFollower$event$1":I
    :goto_2
    if-eqz v12, :cond_6

    goto :goto_3

    .line 1196
    .end local v9    # "element$iv":Ljava/lang/Object;
    :cond_8
    const/4 v9, 0x0

    .line 515
    .end local v6    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$firstOrNull":I
    :goto_3
    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;

    .line 514
    if-nez v9, :cond_9

    .line 520
    const/4 v6, 0x0

    return-object v6

    .line 514
    :cond_9
    move-object v6, v9

    .line 521
    .local v6, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->readDynamicGraphics()Ljava/util/Map;

    move-result-object v7

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_a

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_4

    :cond_a
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v7

    :goto_4
    move v15, v7

    .line 522
    .local v15, "resolvedGraphicsId":I
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->followerSpriteProvider:Lkotlin/jvm/functions/Function2;

    if-eqz v7, :cond_b

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static/range {p3 .. p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-interface {v7, v8, v9}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    goto :goto_5

    :cond_b
    const/4 v7, 0x0

    .line 523
    .local v7, "supplied":Landroid/graphics/Bitmap;
    :goto_5
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->followerSpriteProvider:Lkotlin/jvm/functions/Function2;

    if-eqz v8, :cond_d

    .line 526
    if-nez v7, :cond_c

    .line 527
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 528
    const/4 v8, 0x0

    return-object v8

    .line 530
    :cond_c
    move-object v8, v7

    .line 1197
    .local v8, "it":Landroid/graphics/Bitmap;
    const/4 v9, 0x0

    .local v9, "$i$a$-also-GbaOverworldSceneReader$readTrustedFollower$bitmap$1":I
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 530
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-interface {v11, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v11, v7

    .end local v8    # "it":Landroid/graphics/Bitmap;
    .end local v9    # "$i$a$-also-GbaOverworldSceneReader$readTrustedFollower$bitmap$1":I
    goto :goto_6

    .line 532
    :cond_d
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedGraphics:Ljava/util/Map;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Bitmap;

    if-nez v8, :cond_e

    const/4 v8, 0x0

    return-object v8

    :cond_e
    move-object v11, v8

    .line 523
    :goto_6
    nop

    .line 534
    .local v11, "bitmap":Landroid/graphics/Bitmap;
    new-instance v16, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 535
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getX()I

    move-result v8

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v9

    add-int/2addr v8, v9

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapX()I

    move-result v9

    sub-int v9, v8, v9

    .line 536
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;->getY()I

    move-result v8

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    add-int/2addr v8, v10

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getMapY()I

    move-result v10

    sub-int v10, v8, v10

    .line 537
    nop

    .line 538
    nop

    .line 539
    sget-object v13, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;->CHARACTER:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;

    .line 540
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;->getLocalId()I

    move-result v14

    .line 541
    nop

    .line 534
    const/4 v12, 0x0

    move-object/from16 v8, v16

    invoke-direct/range {v8 .. v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;-><init>(IILandroid/graphics/Bitmap;ZLcom/chimeragaming/pixelnavigator/games/pokemonclover/MapSpriteCategory;II)V

    return-object v16

    .line 506
    .end local v1    # "followerLocalId":I
    .end local v3    # "events":Ljava/util/List;
    .end local v4    # "eventBytes":[B
    .end local v5    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v6    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ActiveObjectEvent;
    .end local v7    # "supplied":Landroid/graphics/Bitmap;
    .end local v11    # "bitmap":Landroid/graphics/Bitmap;
    .end local v15    # "resolvedGraphicsId":I
    :cond_f
    const/4 v1, 0x0

    return-object v1
.end method

.method public final resolvedGraphicsId(I)I
    .locals 2
    .param p1, "graphicsId"    # I

    .line 481
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->cachedDynamicGraphics:Ljava/util/Map;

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

.method private final isCharacterObject(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;)Z
    .locals 4

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getWidth()I
    move-result v0
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$ObjectAttributes;->getHeight()I
    move-result v1
    const/16 v2, 0x10
    if-ne v0, v2, :expanded
    const/16 v2, 0x20
    if-eq v1, v2, :yes

    :expanded
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->layout:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getAllowSquareCharacterSprites()Z
    move-result v3
    if-eqz v3, :no
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneLayout;->getMaximumLiveObjectSize()I
    move-result v3
    if-ne v0, v1, :tall
    if-le v0, v3, :yes
    goto :no

    :tall
    const/16 v2, 0x20
    if-ne v0, v2, :no
    const/16 v2, 0x40
    if-ne v1, v2, :no
    if-lt v3, v2, :no

    :yes
    const/4 v0, 0x1
    return v0

    :no
    const/4 v0, 0x0
    return v0
.end method
