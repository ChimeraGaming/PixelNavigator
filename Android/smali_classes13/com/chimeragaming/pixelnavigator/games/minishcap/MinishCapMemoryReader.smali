.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;,
        Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMinishCapMemoryReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MinishCapMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,961:1\n1#2:962\n1#2:993\n1557#3:963\n1628#3,3:964\n1663#3,8:967\n1663#3,8:975\n1611#3,9:983\n1863#3:992\n1864#3:994\n1620#3:995\n1663#3,8:996\n1557#3:1004\n1628#3,3:1005\n774#3:1008\n865#3,2:1009\n827#3:1011\n855#3,2:1012\n1557#3:1014\n1628#3,3:1015\n1863#3,2:1018\n1368#3:1020\n1454#3,5:1021\n1202#3,2:1026\n1230#3,4:1028\n1557#3:1032\n1628#3,3:1033\n1628#3,3:1036\n774#3:1039\n865#3,2:1040\n1734#3,3:1042\n1663#3,8:1045\n1557#3:1053\n1628#3,3:1054\n1557#3:1057\n1628#3,3:1058\n1863#3,2:1061\n1663#3,8:1063\n1863#3,2:1076\n678#4:1071\n708#4,4:1072\n*S KotlinDebug\n*F\n+ 1 MinishCapMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader\n*L\n383#1:993\n270#1:963\n270#1:964,3\n300#1:967,8\n353#1:975,8\n383#1:983,9\n383#1:992\n383#1:994\n383#1:995\n402#1:996,8\n408#1:1004\n408#1:1005,3\n409#1:1008\n409#1:1009,2\n411#1:1011\n411#1:1012,2\n413#1:1014\n413#1:1015,3\n414#1:1018,2\n420#1:1020\n420#1:1021,5\n522#1:1026,2\n522#1:1028,4\n523#1:1032\n523#1:1033,3\n524#1:1036,3\n525#1:1039\n525#1:1040,2\n562#1:1042,3\n588#1:1045,8\n634#1:1053\n634#1:1054,3\n635#1:1057\n635#1:1058,3\n659#1:1061,2\n690#1:1063,8\n759#1:1076,2\n756#1:1071\n756#1:1072,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00a4\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0014\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0005\n\u0002\u0008\u000b\u0018\u0000 o2\u00020\u0001:\u0007ijklmnoB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u00a2\u0006\u0002\u0010\u0016J\u0018\u0010\u0017\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00120\u00180\u000bJ \u0010\u0019\u001a\u0004\u0018\u00010\u001a2\u0016\u0008\u0002\u0010\u001b\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u001d\u0018\u00010\u001cJ\u0008\u0010\u001e\u001a\u00020\u001fH\u0002J\n\u0010 \u001a\u0004\u0018\u00010\u001aH\u0002JQ\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\"0\u000b2\u0006\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020\u00122\u0006\u0010%\u001a\u00020\u00122\u0006\u0010&\u001a\u00020\u00122\u0008\u0010\'\u001a\u0004\u0018\u00010\u001d2\u0008\u0010(\u001a\u0004\u0018\u00010\u001d2\u0008\u0010)\u001a\u0004\u0018\u00010\u0008H\u0002\u00a2\u0006\u0002\u0010*Jm\u0010+\u001a\u0008\u0012\u0004\u0012\u00020\"0\u000b2\u0006\u0010,\u001a\u00020\u00122\u0006\u0010-\u001a\u00020\u00122\u0006\u0010%\u001a\u00020\u00122\u0006\u0010&\u001a\u00020\u00122\u0006\u0010.\u001a\u00020\u00122\u0008\u0010/\u001a\u0004\u0018\u00010\u001d2\u0008\u00100\u001a\u0004\u0018\u00010\u001d2\u0008\u00101\u001a\u0004\u0018\u00010\u001d2\u0008\u0010)\u001a\u0004\u0018\u00010\u00082\u0008\u00102\u001a\u0004\u0018\u00010\u0012H\u0002\u00a2\u0006\u0002\u00103J\u0018\u00104\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u000b2\u0008\u00105\u001a\u0004\u0018\u00010\u001dH\u0002J\u000c\u00106\u001a\u00020\u000e*\u000207H\u0002J \u00108\u001a\n\u0012\u0004\u0012\u00020\u000e\u0018\u00010\u000b2\u0006\u00109\u001a\u00020\u00082\u0006\u0010:\u001a\u00020\u001dH\u0002J\"\u0010;\u001a\u0004\u0018\u00010\u000e2\u0006\u0010<\u001a\u00020\u00082\u0006\u0010:\u001a\u00020\u001d2\u0006\u0010=\u001a\u00020\u0012H\u0002J\u0010\u0010>\u001a\u00020?2\u0006\u0010@\u001a\u00020\u000eH\u0002J*\u0010A\u001a\u0008\u0012\u0004\u0012\u00020\"0\u000b2\u000c\u0010B\u001a\u0008\u0012\u0004\u0012\u00020\"0\u000b2\u000c\u0010C\u001a\u0008\u0012\u0004\u0012\u00020\"0\u000bH\u0002J\u001f\u0010D\u001a\u00020\u00152\u0006\u0010E\u001a\u00020\u00122\u0008\u0010)\u001a\u0004\u0018\u00010\u0008H\u0002\u00a2\u0006\u0002\u0010FJ3\u0010G\u001a\u0004\u0018\u00010\u00152\u0006\u0010H\u001a\u00020\u00122\u0006\u0010.\u001a\u00020\u00122\u0008\u00100\u001a\u0004\u0018\u00010\u001d2\u0008\u00101\u001a\u0004\u0018\u00010\u001dH\u0002\u00a2\u0006\u0002\u0010IJB\u0010J\u001a\u0008\u0012\u0004\u0012\u00020?0\u000b2\u0006\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020\u00122\u0006\u0010%\u001a\u00020\u00122\u0006\u0010&\u001a\u00020\u00122\u0008\u0010\'\u001a\u0004\u0018\u00010\u001d2\u0008\u0010(\u001a\u0004\u0018\u00010\u001dH\u0002J:\u0010K\u001a\u0008\u0012\u0004\u0012\u00020L0\u000b2\u0006\u0010.\u001a\u00020\u00122\u0006\u0010%\u001a\u00020\u00122\u0006\u0010&\u001a\u00020\u00122\u0008\u0010M\u001a\u0004\u0018\u00010\u001d2\u0008\u00100\u001a\u0004\u0018\u00010\u001dH\u0002JR\u0010N\u001a\u0008\u0012\u0004\u0012\u00020?0\u000b2\u0006\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020\u00122\u0006\u0010%\u001a\u00020\u00122\u0006\u0010&\u001a\u00020\u00122\u0006\u0010O\u001a\u00020\u00122\u0006\u0010P\u001a\u00020\u00122\u0008\u0010\'\u001a\u0004\u0018\u00010\u001d2\u0008\u0010(\u001a\u0004\u0018\u00010\u001dH\u0002JQ\u0010Q\u001a\u00020R2\u0006\u0010%\u001a\u00020\u00122\u0006\u0010&\u001a\u00020\u00122\u0006\u0010S\u001a\u00020\u00122\u0008\u00102\u001a\u0004\u0018\u00010\u00122\u0008\u0010T\u001a\u0004\u0018\u00010\u001d2\u0008\u0010U\u001a\u0004\u0018\u00010\u001d2\u000c\u0010V\u001a\u0008\u0012\u0004\u0012\u00020?0\u000bH\u0002\u00a2\u0006\u0002\u0010WJ\u0010\u0010X\u001a\u00020?2\u0006\u0010Y\u001a\u00020ZH\u0002J8\u0010[\u001a\u00020\u00152\u0006\u0010\\\u001a\u00020\u00122\u0006\u0010]\u001a\u00020\u00122\u0006\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020\u00122\u0006\u0010O\u001a\u00020\u00122\u0006\u0010P\u001a\u00020\u0012H\u0002J(\u0010^\u001a\u00020?2\u0006\u0010<\u001a\u00020\u00082\u0006\u0010_\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u00122\u0006\u0010$\u001a\u00020\u0012H\u0002J\u0012\u0010`\u001a\u0004\u0018\u00010a2\u0006\u0010_\u001a\u00020\u001dH\u0002J\u001c\u0010b\u001a\u0004\u0018\u00010\u001d2\u0006\u0010<\u001a\u00020\u00082\u0008\u0010c\u001a\u0004\u0018\u00010\u001dH\u0002J\u000c\u0010d\u001a\u00020\u0012*\u00020eH\u0002J\u0014\u0010f\u001a\u00020\u0012*\u00020\u001d2\u0006\u0010=\u001a\u00020\u0012H\u0002J\u0014\u0010g\u001a\u00020\u0012*\u00020\u001d2\u0006\u0010=\u001a\u00020\u0012H\u0002J\u0014\u0010h\u001a\u00020\u0008*\u00020\u001d2\u0006\u0010=\u001a\u00020\u0012H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R*\u0010\u0006\u001a\u001e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u00080\u0007j\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008`\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R6\u0010\n\u001a*\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000c0\u000b0\u0007j\u0014\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000c0\u000b`\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R6\u0010\r\u001a*\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\u000b0\u0007j\u0014\u0012\u0004\u0012\u00020\u0008\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u000e0\u000b`\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006p"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "tileEntityPointers",
        "Ljava/util/HashMap;",
        "",
        "Lkotlin/collections/HashMap;",
        "chestDefinitions",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;",
        "authoredCollectibleLists",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;",
        "readyRoom",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;",
        "readyTick",
        "",
        "consecutiveReadyFrames",
        "headerMatches",
        "",
        "()Ljava/lang/Boolean;",
        "snapshotRequests",
        "Lkotlin/Pair;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;",
        "snapshot",
        "",
        "",
        "resetReadiness",
        "",
        "rejectLiveRead",
        "readCollectibles",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
        "originX",
        "originY",
        "width",
        "height",
        "lists",
        "entityPool",
        "windcrests",
        "(IIII[B[BLjava/lang/Long;)Ljava/util/List;",
        "readAuthoredCollectibles",
        "area",
        "room",
        "localFlagOffset",
        "roomPropertyPointers",
        "saveFlags",
        "roomFlags",
        "globalProgress",
        "(IIIII[B[B[BLjava/lang/Long;Ljava/lang/Integer;)Ljava/util/List;",
        "readRoomCollectibleDefinitions",
        "propertyPointers",
        "asDefinition",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;",
        "parseEntityList",
        "baseAddress",
        "bytes",
        "parseCollectibleDefinition",
        "address",
        "offset",
        "authoredCollectibleActor",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "definition",
        "mergeCollectibles",
        "live",
        "authored",
        "windcrestUnlocked",
        "crest",
        "(ILjava/lang/Long;)Z",
        "flagIsSet",
        "encodedFlag",
        "(II[B[B)Ljava/lang/Boolean;",
        "readObjects",
        "readChests",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
        "propertiesBytes",
        "readActors",
        "scrollX",
        "scrollY",
        "readDelayedActors",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;",
        "currentBank",
        "managerPool",
        "npcData",
        "activeActors",
        "(IIILjava/lang/Integer;[B[BLjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;",
        "dormantDelayedNpc",
        "record",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
        "isNearCamera",
        "x",
        "y",
        "parseActor",
        "entity",
        "authoredEntity",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;",
        "entityAt",
        "pool",
        "u8",
        "",
        "u16",
        "s16",
        "u32",
        "ChestDefinition",
        "AuthoredCollectibleDefinition",
        "WindCrestLocation",
        "DelayedNpcRecord",
        "DelayedActors",
        "ReadyRoom",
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
.field public static final AREA_STATE:J = 0x2033a90L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final BIG_CHEST:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final CURRENT_ROOM_PROPERTIES:J = 0x2017654L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$Companion;

.field public static final DELAYED_BANK_MASK:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DELAYED_BANK_RECORDS:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DELAYED_ENTITY_LOAD_MANAGER:I = 0x16
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DELAYED_NPC_ADDRESS_BASE:J = -0x10000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DORMANT_MARGIN:I = 0x18
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ENEMY_LIST:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ENTITY_DATA_SIZE:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ENTITY_DELETED:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ENTITY_DID_INIT:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ENTITY_LISTS:J = 0x3003d70L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final ENTITY_MEMORY:Lkotlin/ranges/LongRange;

.field public static final ENTITY_POOL_SIZE:I = 0x2b10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final EWRAM_MEMORY:Lkotlin/ranges/LongRange;

.field public static final FADE_CONTROL:J = 0x3000fd0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GAME_MAIN_BARREL_UPDATE:I = 0x5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GAME_MAIN_UPDATE:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GAME_TASK_MAIN:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GBA_SCREEN_HEIGHT:I = 0xa0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GBA_SCREEN_WIDTH:I = 0xf0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GENERIC_ENTITY_SIZE:I = 0x88
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final GROUND_ITEM:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final G_MAIN:J = 0x3001000L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HEART_CONTAINER_OBJECT:I = 0x47
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final HYRULE_TOWN_WIND_CREST:J = 0x80eebacL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ITEM_HEART_PIECE:I = 0x63
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ITEM_KINSTONE:I = 0x5c
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ITEM_KINSTONE_GREEN:I = 0xfe
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ITEM_KINSTONE_RED:I = 0xfc
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MANAGER_COUNT:I = 0x20
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MANAGER_KIND:I = 0x9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MANAGER_POOL:J = 0x2033290L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MANAGER_POOL_SIZE:I = 0x800
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MANAGER_SLOT_SIZE:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_AUTHORED_COORDINATE:I = 0x1000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_AUTHORED_ENTITIES:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final MAX_TILE_ENTITIES:I = 0x100
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_DATA:J = 0x2031ec0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_DATA_SIZE:I = 0x1000
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_KIND:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_LIST:I = 0x7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final NPC_RECORD_SIZE:I = 0x10
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_KIND:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OBJECT_LIST:I = 0x6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_ENTITY:J = 0x3001160L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_ID:I = 0x0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_KIND:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_ROOM_MARGIN:I = 0x40
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final REQUIRED_READY_FRAMES:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_HEADER:J = 0x80000a0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final ROM_MEMORY:Lkotlin/ranges/LongRange;

.field public static final ROOM_CONTROLS:J = 0x3000bf0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_ENTITY_PROPERTY_COUNT:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_FLAGS_SIZE:I = 0x34
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_VAR_FLAGS:J = 0x2034364L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROOM_VAR_PROPERTIES:J = 0x20343bcL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SAVE_FLAGS:J = 0x2002c9cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SAVE_FLAGS_SNAPSHOT_SIZE:I = 0x200
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SAVE_GLOBAL_PROGRESS:J = 0x2002a48L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SAVE_WINDCRESTS:J = 0x2002a80L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SMALL_CHEST:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TASK_GAME:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final TILE_ENTITY_PROPERTY:I = 0x3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WINDCREST_FLAG_BASE:I = 0x18
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WINDCREST_OBJECT:I = 0xbb
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WINDCREST_SCRIPT:J = 0x800b00cL
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final WIND_CREST_LOCATIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final authoredCollectibleLists:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;",
            ">;>;"
        }
    .end annotation
.end field

.field private final chestDefinitions:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;",
            ">;>;"
        }
    .end annotation
.end field

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private consecutiveReadyFrames:I

.field private readyRoom:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;

.field private readyTick:I

.field private final tileEntityPointers:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$0TngGLIlOkEs4WD3T7WsW66UmDY(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readAuthoredCollectibles$lambda$13(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1r-7RUHYNmszTsUh2qirgMN_bQ0(IILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readAuthoredCollectibles$lambda$11(IILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$27sRXOwi-m8PHeXqvQPzb1d-Eo4(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readDelayedActors$lambda$40(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$N4pI26iS1Z1zYPZmxKOck-K5GlQ(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readAuthoredCollectibles$lambda$12(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 20

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$Companion;

    .line 939
    new-instance v0, Lkotlin/ranges/LongRange;

    const-wide/32 v1, 0x3001160

    const-wide/32 v3, 0x3003c6f

    invoke-direct {v0, v1, v2, v3, v4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    .line 940
    new-instance v0, Lkotlin/ranges/LongRange;

    const-wide/32 v1, 0x2000000

    const-wide/32 v3, 0x203ffff

    invoke-direct {v0, v1, v2, v3, v4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->EWRAM_MEMORY:Lkotlin/ranges/LongRange;

    .line 941
    new-instance v0, Lkotlin/ranges/LongRange;

    const-wide/32 v1, 0x8000000

    const-wide/32 v3, 0x9ffffff

    invoke-direct {v0, v1, v2, v3, v4}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ROM_MEMORY:Lkotlin/ranges/LongRange;

    .line 942
    nop

    .line 944
    const/4 v0, 0x7

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const/4 v10, 0x0

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v7, 0x128

    const/16 v8, 0x2a8

    const/4 v2, 0x0

    const-wide/32 v4, 0x80f4e10

    const/4 v6, 0x7

    move-object v1, v9

    move-object v3, v11

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    aput-object v9, v0, v10

    .line 947
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const/16 v18, 0x278

    const/16 v19, 0x58

    const/4 v13, 0x2

    const/4 v14, 0x0

    const-wide/32 v15, 0x80eebac

    const/16 v17, 0x3

    move-object v12, v1

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 944
    nop

    .line 949
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v9, 0x2c8

    const/16 v10, 0x128

    const/4 v4, 0x3

    const-wide/32 v6, 0x80f70d8

    const/4 v8, 0x6

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    const/4 v9, 0x2

    aput-object v1, v0, v9

    .line 944
    nop

    .line 951
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const/16 v7, 0x228

    const/16 v8, 0x398

    const/4 v2, 0x4

    const-wide/32 v4, 0x80d9ce8

    const/4 v6, 0x5

    move-object v1, v10

    move-object v3, v11

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    const/4 v1, 0x3

    aput-object v10, v0, v1

    .line 944
    nop

    .line 953
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v18, 0x98

    const/16 v19, 0xf8

    const/4 v13, 0x6

    const-wide/32 v15, 0x80fb004

    const/16 v17, 0x0

    move-object v12, v1

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    aput-object v1, v0, v2

    .line 944
    nop

    .line 955
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const/16 v7, 0x1e8

    const/16 v8, 0x1a8

    const/16 v2, 0x8

    const-wide/32 v4, 0x80dd364

    const/4 v6, 0x2

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    const/4 v1, 0x5

    aput-object v9, v0, v1

    .line 944
    nop

    .line 957
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const/16 v7, 0xf8

    const/16 v8, 0xf8

    const/16 v2, 0xa

    const-wide/32 v4, 0x80f9304

    const/4 v6, 0x1

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    const/4 v1, 0x6

    aput-object v9, v0, v1

    .line 944
    nop

    .line 942
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->WIND_CREST_LOCATIONS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 126
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->tileEntityPointers:Ljava/util/HashMap;

    .line 127
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->chestDefinitions:Ljava/util/HashMap;

    .line 128
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredCollectibleLists:Ljava/util/HashMap;

    .line 130
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyTick:I

    .line 81
    return-void
.end method

.method public static final synthetic access$getENTITY_MEMORY$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 81
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getEWRAM_MEMORY$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 81
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->EWRAM_MEMORY:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getROM_MEMORY$cp()Lkotlin/ranges/LongRange;
    .locals 1

    .line 81
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ROM_MEMORY:Lkotlin/ranges/LongRange;

    return-object v0
.end method

.method public static final synthetic access$getWIND_CREST_LOCATIONS$cp()Ljava/util/List;
    .locals 1

    .line 81
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->WIND_CREST_LOCATIONS:Ljava/util/List;

    return-object v0
.end method

.method private final asDefinition(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .locals 21
    .param p1, "$this$asDefinition"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    .line 423
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    .line 424
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getEntityAddress()J

    move-result-wide v1

    .line 425
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    .line 426
    nop

    .line 427
    nop

    .line 428
    nop

    .line 429
    nop

    .line 430
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getCrest()I

    move-result v0

    int-to-long v4, v0

    .line 431
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getX()I

    move-result v17

    .line 432
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getY()I

    move-result v18

    .line 433
    nop

    .line 425
    const/4 v11, 0x6

    const/16 v12, 0x4f

    const/16 v13, 0xbb

    const/4 v14, 0x0

    const-wide/32 v19, 0x800b00c

    move-object v10, v3

    move-wide v15, v4

    invoke-direct/range {v10 .. v20}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;-><init>(IIIIJIIJ)V

    .line 435
    nop

    .line 423
    const/16 v7, 0x18

    const/4 v8, 0x0

    const-string v4, "Wind Crest"

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;-><init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 436
    return-object v9
.end method

.method private final authoredCollectibleActor(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 33
    .param p1, "definition"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    .line 489
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getEntity()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    move-result-object v31

    .local v31, "entity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    move-object/from16 v24, v31

    .line 490
    new-instance v32, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-object/from16 v0, v32

    .line 491
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getSourceAddress()J

    move-result-wide v1

    neg-long v1, v1

    .line 492
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getKind()I

    move-result v3

    and-int/lit8 v3, v3, 0xf

    .line 493
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getId()I

    move-result v4

    .line 494
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getX()I

    move-result v5

    .line 495
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getY()I

    move-result v6

    .line 496
    nop

    .line 497
    nop

    .line 498
    nop

    .line 499
    nop

    .line 500
    nop

    .line 501
    nop

    .line 502
    nop

    .line 503
    nop

    .line 504
    nop

    .line 505
    nop

    .line 506
    nop

    .line 507
    nop

    .line 508
    nop

    .line 509
    nop

    .line 510
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getType()I

    move-result v22

    .line 511
    invoke-virtual/range {v31 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getType2()J

    move-result-wide v7

    long-to-int v7, v7

    and-int/lit16 v7, v7, 0xff

    move/from16 v23, v7

    .line 512
    nop

    .line 513
    nop

    .line 514
    nop

    .line 490
    const/high16 v29, 0x3000000

    const/16 v30, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/16 v9, 0xff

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

    const-wide/16 v20, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-direct/range {v0 .. v30}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;-><init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v32
.end method

.method private final authoredEntity([B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .locals 27
    .param p1, "entity"    # [B

    .line 834
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    array-length v2, v1

    const/16 v3, 0x88

    const/4 v4, 0x0

    if-ge v2, v3, :cond_0

    return-object v4

    .line 835
    :cond_0
    const/16 v2, 0x8

    aget-byte v2, v1, v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v2

    .line 836
    .local v2, "runtimeKind":I
    const/16 v3, 0x9

    aget-byte v5, v1, v3

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v5

    .line 837
    .local v5, "runtimeId":I
    const/16 v6, 0x78

    aget-byte v6, v1, v6

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v6

    .line 838
    .local v6, "rawKind":I
    const/16 v7, 0x79

    aget-byte v7, v1, v7

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v18

    .line 839
    .local v18, "rawFlags":I
    const/16 v7, 0x7a

    aget-byte v7, v1, v7

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v15

    .line 840
    .local v15, "id":I
    const/16 v7, 0x7b

    aget-byte v7, v1, v7

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v19

    .line 841
    .local v19, "type":I
    const/16 v7, 0x7c

    invoke-direct {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v20

    .line 842
    .local v20, "type2":J
    const/16 v7, 0x80

    invoke-direct {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v14

    .line 843
    .local v14, "x":I
    const/16 v7, 0x82

    invoke-direct {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v12

    .line 844
    .local v12, "y":I
    const/16 v7, 0x84

    invoke-direct {v0, v1, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v22

    .line 849
    .local v22, "scriptPointer":J
    const/16 v7, 0xff

    if-eq v6, v7, :cond_b

    and-int/lit8 v7, v6, 0xf

    if-ne v7, v2, :cond_b

    if-eq v15, v5, :cond_1

    move/from16 v24, v12

    move/from16 v25, v14

    move/from16 v26, v15

    goto/16 :goto_5

    .line 850
    :cond_1
    and-int/lit8 v7, v18, 0xf

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ltz v7, :cond_2

    if-ge v7, v3, :cond_2

    move v3, v8

    goto :goto_0

    :cond_2
    move v3, v9

    :goto_0
    if-nez v3, :cond_3

    and-int/lit8 v3, v18, 0xf

    const/16 v7, 0xf

    if-eq v3, v7, :cond_3

    return-object v4

    .line 851
    :cond_3
    const/16 v3, 0x1000

    if-gt v14, v3, :cond_a

    if-le v12, v3, :cond_4

    move/from16 v24, v12

    move/from16 v25, v14

    move/from16 v26, v15

    goto/16 :goto_4

    .line 854
    :cond_4
    const/4 v3, 0x6

    if-ne v2, v3, :cond_6

    .line 855
    if-eqz v5, :cond_5

    const/16 v3, 0x47

    if-ne v5, v3, :cond_6

    :cond_5
    move v3, v8

    goto :goto_1

    :cond_6
    move v3, v9

    .line 854
    :goto_1
    nop

    .line 856
    .local v3, "flagPayload":Z
    if-nez v3, :cond_9

    const-wide/16 v10, 0x0

    cmp-long v7, v22, v10

    if-eqz v7, :cond_9

    .line 857
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ROM_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v10

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v16

    cmp-long v7, v22, v16

    if-gtz v7, :cond_7

    cmp-long v7, v10, v22

    if-gtz v7, :cond_7

    move v7, v8

    goto :goto_2

    :cond_7
    move v7, v9

    :goto_2
    if-nez v7, :cond_9

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->EWRAM_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v10

    invoke-virtual {v7}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v16

    cmp-long v7, v22, v16

    if-gtz v7, :cond_8

    cmp-long v7, v10, v22

    if-gtz v7, :cond_8

    goto :goto_3

    :cond_8
    move v8, v9

    :goto_3
    if-nez v8, :cond_9

    return-object v4

    .line 858
    :cond_9
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    move-object v7, v4

    move v8, v6

    move/from16 v9, v18

    move v10, v15

    move/from16 v11, v19

    move/from16 v24, v12

    .end local v12    # "y":I
    .local v24, "y":I
    move-wide/from16 v12, v20

    move/from16 v25, v14

    .end local v14    # "x":I
    .local v25, "x":I
    move/from16 v26, v15

    .end local v15    # "id":I
    .local v26, "id":I
    move/from16 v15, v24

    move-wide/from16 v16, v22

    invoke-direct/range {v7 .. v17}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;-><init>(IIIIJIIJ)V

    return-object v4

    .line 851
    .end local v3    # "flagPayload":Z
    .end local v24    # "y":I
    .end local v25    # "x":I
    .end local v26    # "id":I
    .restart local v12    # "y":I
    .restart local v14    # "x":I
    .restart local v15    # "id":I
    :cond_a
    move/from16 v24, v12

    move/from16 v25, v14

    move/from16 v26, v15

    .end local v12    # "y":I
    .end local v14    # "x":I
    .end local v15    # "id":I
    .restart local v24    # "y":I
    .restart local v25    # "x":I
    .restart local v26    # "id":I
    :goto_4
    return-object v4

    .line 849
    .end local v24    # "y":I
    .end local v25    # "x":I
    .end local v26    # "id":I
    .restart local v12    # "y":I
    .restart local v14    # "x":I
    .restart local v15    # "id":I
    :cond_b
    move/from16 v24, v12

    move/from16 v25, v14

    move/from16 v26, v15

    .end local v12    # "y":I
    .end local v14    # "x":I
    .end local v15    # "id":I
    .restart local v24    # "y":I
    .restart local v25    # "x":I
    .restart local v26    # "id":I
    :goto_5
    return-object v4
.end method

.method private final dormantDelayedNpc(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 30
    .param p1, "record"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    .line 770
    new-instance v29, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-object/from16 v0, v29

    .line 771
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getIndex()I

    move-result v1

    int-to-long v1, v1

    const-wide/32 v3, -0x10000

    sub-long v1, v3, v1

    .line 772
    nop

    .line 773
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getId()I

    move-result v4

    .line 774
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getX()I

    move-result v5

    .line 775
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getY()I

    move-result v6

    .line 776
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getIndex()I

    move-result v3

    add-int/lit8 v7, v3, 0x1

    .line 780
    nop

    .line 781
    nop

    .line 782
    nop

    .line 783
    nop

    .line 784
    nop

    .line 785
    nop

    .line 786
    nop

    .line 787
    nop

    .line 788
    nop

    .line 789
    nop

    .line 790
    nop

    .line 791
    nop

    .line 792
    nop

    .line 793
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getType()I

    move-result v22

    .line 794
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getType2()I

    move-result v23

    .line 795
    nop

    .line 796
    nop

    .line 797
    nop

    .line 798
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getIndex()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    .line 799
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getTimer()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    .line 770
    const/4 v3, 0x7

    const/4 v8, -0x1

    const/16 v9, 0xff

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

    const-wide/16 v20, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-direct/range {v0 .. v28}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;-><init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;)V

    .line 800
    return-object v29
.end method

.method private final entityAt(J[B)[B
    .locals 4
    .param p1, "address"    # J
    .param p3, "pool"    # [B

    .line 862
    const/4 v0, 0x0

    if-nez p3, :cond_0

    return-object v0

    .line 863
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v1}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    sub-long v1, p1, v1

    long-to-int v1, v1

    .line 864
    .local v1, "offset":I
    if-ltz v1, :cond_2

    add-int/lit16 v2, v1, 0x88

    array-length v3, p3

    if-le v2, v3, :cond_1

    goto :goto_0

    .line 865
    :cond_1
    add-int/lit16 v0, v1, 0x88

    invoke-static {p3, v1, v0}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v0

    return-object v0

    .line 864
    :cond_2
    :goto_0
    return-object v0
.end method

.method private final flagIsSet(II[B[B)Ljava/lang/Boolean;
    .locals 17
    .param p1, "encodedFlag"    # I
    .param p2, "localFlagOffset"    # I
    .param p3, "saveFlags"    # [B
    .param p4, "roomFlags"    # [B

    .line 541
    move/from16 v0, p1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    if-nez v0, :cond_0

    return-object v2

    .line 542
    :cond_0
    and-int/lit16 v3, v0, 0x3ff

    .line 543
    .local v3, "index":I
    shr-int/lit8 v4, v0, 0xa

    and-int/lit8 v4, v4, 0xf

    const/4 v5, 0x1

    add-int/2addr v4, v5

    .line 544
    .local v4, "count":I
    shr-int/lit8 v6, v0, 0xe

    and-int/lit8 v6, v6, 0x3

    .line 545
    .local v6, "type":I
    const/4 v7, 0x0

    .line 546
    .local v7, "source":[B
    const/4 v8, 0x0

    .line 547
    .local v8, "firstBit":I
    const/4 v9, 0x0

    packed-switch v6, :pswitch_data_0

    .line 560
    move-object/from16 v9, p0

    return-object v2

    .line 557
    :pswitch_0
    if-nez p4, :cond_1

    return-object v9

    :cond_1
    move-object/from16 v2, p4

    .line 558
    .end local v7    # "source":[B
    .local v2, "source":[B
    move v7, v3

    .end local v8    # "firstBit":I
    .local v7, "firstBit":I
    goto :goto_0

    .line 553
    .end local v2    # "source":[B
    .local v7, "source":[B
    .restart local v8    # "firstBit":I
    :pswitch_1
    if-nez p3, :cond_2

    return-object v9

    :cond_2
    move-object/from16 v2, p3

    .line 554
    .end local v7    # "source":[B
    .restart local v2    # "source":[B
    move v7, v3

    .end local v8    # "firstBit":I
    .local v7, "firstBit":I
    goto :goto_0

    .line 549
    .end local v2    # "source":[B
    .local v7, "source":[B
    .restart local v8    # "firstBit":I
    :pswitch_2
    if-nez p3, :cond_3

    return-object v9

    :cond_3
    move-object/from16 v2, p3

    .line 550
    .end local v7    # "source":[B
    .restart local v2    # "source":[B
    add-int v7, p2, v3

    .line 562
    .end local v8    # "firstBit":I
    .local v7, "firstBit":I
    :goto_0
    invoke-static {v1, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$all$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 1042
    .local v10, "$i$f$all":I
    instance-of v11, v8, Ljava/util/Collection;

    if-eqz v11, :cond_4

    move-object v11, v8

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_4

    move-object/from16 v9, p0

    move v1, v5

    goto :goto_3

    .line 1043
    :cond_4
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_8

    move-object v12, v11

    check-cast v12, Lkotlin/collections/IntIterator;

    invoke-virtual {v12}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v12

    .local v12, "element$iv":I
    move v13, v12

    .local v13, "relative":I
    const/4 v14, 0x0

    .line 563
    .local v14, "$i$a$-all-MinishCapMemoryReader$flagIsSet$1":I
    add-int v15, v7, v13

    .line 564
    .local v15, "bit":I
    div-int/lit8 v1, v15, 0x8

    invoke-static {v2, v1}, Lkotlin/collections/ArraysKt;->getOrNull([BI)Ljava/lang/Byte;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Byte;->byteValue()B

    move-result v1

    move-object/from16 v9, p0

    invoke-direct {v9, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v1

    .line 565
    .local v1, "value":I
    and-int/lit8 v16, v15, 0x7

    shl-int v16, v5, v16

    and-int v16, v1, v16

    if-eqz v16, :cond_5

    move v1, v5

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    .line 1043
    .end local v1    # "value":I
    .end local v13    # "relative":I
    .end local v14    # "$i$a$-all-MinishCapMemoryReader$flagIsSet$1":I
    .end local v15    # "bit":I
    :goto_2
    if-nez v1, :cond_6

    const/4 v1, 0x0

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    const/4 v9, 0x0

    goto :goto_1

    .line 564
    .restart local v13    # "relative":I
    .restart local v14    # "$i$a$-all-MinishCapMemoryReader$flagIsSet$1":I
    .restart local v15    # "bit":I
    :cond_7
    move-object/from16 v9, p0

    const/4 v1, 0x0

    return-object v1

    .line 1044
    .end local v12    # "element$iv":I
    .end local v13    # "relative":I
    .end local v14    # "$i$a$-all-MinishCapMemoryReader$flagIsSet$1":I
    .end local v15    # "bit":I
    :cond_8
    move-object/from16 v9, p0

    move v1, v5

    .end local v8    # "$this$all$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$all":I
    :goto_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 562
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final isNearCamera(IIIIII)Z
    .locals 6
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "originX"    # I
    .param p4, "originY"    # I
    .param p5, "scrollX"    # I
    .param p6, "scrollY"    # I

    .line 810
    sub-int v0, p5, p3

    .line 811
    .local v0, "cameraLeft":I
    sub-int v1, p6, p4

    .line 812
    .local v1, "cameraTop":I
    add-int/lit8 v2, v0, -0x18

    add-int/lit16 v3, v0, 0xf0

    add-int/lit8 v3, v3, 0x18

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gt p1, v3, :cond_0

    if-gt v2, p1, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    if-eqz v2, :cond_2

    .line 813
    add-int/lit8 v2, v1, -0x18

    add-int/lit16 v3, v1, 0xa0

    add-int/lit8 v3, v3, 0x18

    if-gt p2, v3, :cond_1

    if-gt v2, p2, :cond_1

    move v2, v4

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v4, v5

    .line 812
    :goto_2
    return v4
.end method

.method private final mergeCollectibles(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 18
    .param p1, "live"    # Ljava/util/List;
    .param p2, "authored"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;"
        }
    .end annotation

    .line 522
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1026
    .local v1, "$i$f$associateBy":I
    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 1027
    .local v3, "capacity$iv":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination$iv$iv":Ljava/util/Map;
    move-object v5, v0

    .local v5, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1028
    .local v6, "$i$f$associateByTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1029
    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/4 v10, 0x0

    .line 522
    .local v10, "$i$a$-associateBy-MinishCapMemoryReader$mergeCollectibles$liveByPosition$1":I
    new-instance v11, Lkotlin/Triple;

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getLabel()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v14

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-direct {v11, v12, v13, v14}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1029
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v10    # "$i$a$-associateBy-MinishCapMemoryReader$mergeCollectibles$liveByPosition$1":I
    invoke-interface {v4, v11, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1031
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .line 1027
    .end local v4    # "destination$iv$iv":Ljava/util/Map;
    .end local v5    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateByTo":I
    nop

    .line 522
    .end local v0    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$associateBy":I
    .end local v3    # "capacity$iv":I
    move-object v0, v4

    .line 523
    .local v0, "liveByPosition":Ljava/util/Map;
    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1032
    .local v3, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v2, v4

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1033
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1034
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/4 v9, 0x0

    .line 523
    .local v9, "$i$a$-map-MinishCapMemoryReader$mergeCollectibles$result$1":I
    new-instance v10, Lkotlin/Triple;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getLabel()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v12

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v13

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-direct {v10, v11, v12, v13}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    if-nez v10, :cond_1

    goto :goto_2

    :cond_1
    move-object v8, v10

    .line 1034
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v9    # "$i$a$-map-MinishCapMemoryReader$mergeCollectibles$result$1":I
    :goto_2
    invoke-interface {v2, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1035
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 1032
    nop

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map":I
    check-cast v2, Ljava/util/Collection;

    .line 523
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 524
    .local v1, "result":Ljava/util/List;
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapTo$iv":Ljava/lang/Iterable;
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv":Ljava/util/Collection;
    const/4 v4, 0x0

    .line 1036
    .local v4, "$i$f$mapTo":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1037
    .local v6, "item$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/4 v8, 0x0

    .line 524
    .local v8, "$i$a$-mapTo-MinishCapMemoryReader$mergeCollectibles$positions$1":I
    new-instance v9, Lkotlin/Triple;

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getLabel()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v11

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v12

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-direct {v9, v10, v11, v12}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1037
    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v8    # "$i$a$-mapTo-MinishCapMemoryReader$mergeCollectibles$positions$1":I
    invoke-interface {v3, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1038
    .end local v6    # "item$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 524
    .end local v2    # "$this$mapTo$iv":Ljava/lang/Iterable;
    .end local v3    # "destination$iv":Ljava/util/Collection;
    .end local v4    # "$i$f$mapTo":I
    move-object v2, v3

    check-cast v2, Ljava/util/HashSet;

    .line 525
    .local v2, "positions":Ljava/util/HashSet;
    move-object v3, v1

    check-cast v3, Ljava/util/Collection;

    move-object/from16 v4, p1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1039
    .local v5, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1040
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/4 v12, 0x0

    .line 525
    .local v12, "$i$a$-filter-MinishCapMemoryReader$mergeCollectibles$1":I
    new-instance v13, Lkotlin/Triple;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getLabel()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v15

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v16

    move-object/from16 v17, v0

    .end local v0    # "liveByPosition":Ljava/util/Map;
    .local v17, "liveByPosition":Ljava/util/Map;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v13, v14, v15, v0}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v13}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 1040
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v12    # "$i$a$-filter-MinishCapMemoryReader$mergeCollectibles$1":I
    if-nez v0, :cond_4

    invoke-interface {v6, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_4
    move-object/from16 v0, v17

    goto :goto_4

    .line 1041
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    .end local v17    # "liveByPosition":Ljava/util/Map;
    .restart local v0    # "liveByPosition":Ljava/util/Map;
    :cond_5
    move-object/from16 v17, v0

    .end local v0    # "liveByPosition":Ljava/util/Map;
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    .restart local v17    # "liveByPosition":Ljava/util/Map;
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 1039
    nop

    .end local v4    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filter":I
    check-cast v0, Ljava/lang/Iterable;

    .line 525
    invoke-static {v3, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    .line 526
    return-object v1
.end method

.method private final parseActor(J[BII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .locals 37
    .param p1, "address"    # J
    .param p3, "entity"    # [B
    .param p4, "originX"    # I
    .param p5, "originY"    # I

    .line 816
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    new-instance v33, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .line 817
    const/16 v2, 0x8

    aget-byte v3, v1, v2

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v5

    const/16 v3, 0x9

    aget-byte v3, v1, v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v6

    .line 818
    const/16 v3, 0x2e

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v3

    sub-int v7, v3, p4

    const/16 v3, 0x32

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v3

    sub-int v8, v3, p5

    const/16 v3, 0x45

    aget-byte v3, v1, v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v9

    .line 819
    const/16 v3, 0x12

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->s16([BI)I

    move-result v10

    const/16 v3, 0x1e

    aget-byte v3, v1, v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v11

    const/16 v3, 0x1a

    aget-byte v3, v1, v3

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    and-int/lit8 v12, v3, 0xf

    .line 820
    const/16 v3, 0x60

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v3

    and-int/lit16 v13, v3, 0x3ff

    .line 821
    const/16 v3, 0x18

    aget-byte v4, v1, v3

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v4

    const/16 v14, 0x5b

    aget-byte v15, v1, v14

    invoke-direct {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v15

    xor-int/2addr v4, v15

    and-int/lit8 v4, v4, 0x40

    const/4 v15, 0x1

    if-eqz v4, :cond_0

    move/from16 v17, v15

    goto :goto_0

    :cond_0
    const/16 v17, 0x0

    .line 822
    :goto_0
    aget-byte v4, v1, v3

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v4

    aget-byte v14, v1, v14

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v14

    xor-int/2addr v4, v14

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_1

    move/from16 v18, v15

    goto :goto_1

    :cond_1
    const/16 v18, 0x0

    .line 823
    :goto_1
    const/16 v4, 0x36

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->s16([BI)I

    move-result v19

    const/16 v4, 0x62

    aget-byte v20, v1, v4

    const/16 v4, 0x63

    aget-byte v21, v1, v4

    .line 824
    const/16 v4, 0x28

    aget-byte v22, v1, v4

    const/16 v4, 0x19

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v4

    and-int/lit8 v4, v4, 0x20

    if-eqz v4, :cond_2

    move/from16 v23, v15

    goto :goto_2

    :cond_2
    const/16 v23, 0x0

    .line 825
    :goto_2
    const/16 v4, 0x1b

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v24

    const/16 v4, 0x64

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v25

    .line 826
    const/16 v4, 0xa

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v27

    const/16 v4, 0xb

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v34

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredEntity([B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    move-result-object v35

    .line 829
    aget-byte v2, v1, v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v2

    if-eq v2, v15, :cond_4

    const/16 v2, 0x10

    aget-byte v2, v1, v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v2

    and-int/2addr v2, v15

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    const/16 v36, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    move/from16 v36, v15

    .line 830
    :goto_4
    aget-byte v2, v1, v3

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v2

    and-int/lit8 v28, v2, 0x3

    .line 816
    const/high16 v31, 0x3000000

    const/16 v32, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v2, v33

    move-wide/from16 v3, p1

    move/from16 v14, v17

    move/from16 v15, v18

    move/from16 v16, v19

    move/from16 v17, v20

    move/from16 v18, v21

    move/from16 v19, v22

    move/from16 v20, v23

    move/from16 v21, v24

    move-wide/from16 v22, v25

    move/from16 v24, v27

    move/from16 v25, v34

    move-object/from16 v26, v35

    move/from16 v27, v36

    invoke-direct/range {v2 .. v32}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;-><init>(JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 831
    return-object v33
.end method

.method private final parseCollectibleDefinition(J[BI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .locals 23
    .param p1, "address"    # J
    .param p3, "bytes"    # [B
    .param p4, "offset"    # I

    .line 456
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    if-ltz p4, :cond_3

    add-int/lit8 v3, p4, 0x10

    array-length v4, v1

    if-le v3, v4, :cond_0

    goto/16 :goto_1

    .line 457
    :cond_0
    aget-byte v3, v1, p4

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    .line 458
    .local v3, "rawKind":I
    and-int/lit8 v15, v3, 0xf

    .line 459
    .local v15, "kind":I
    add-int/lit8 v4, p4, 0x1

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v16

    .line 460
    .local v16, "rawFlags":I
    add-int/lit8 v4, p4, 0x2

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v13

    .line 461
    .local v13, "id":I
    add-int/lit8 v4, p4, 0x3

    aget-byte v4, v1, v4

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v14

    .line 462
    .local v14, "type":I
    add-int/lit8 v4, p4, 0x4

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v17

    .line 463
    .local v17, "type2":J
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    .line 464
    nop

    .line 465
    nop

    .line 466
    nop

    .line 467
    nop

    .line 468
    nop

    .line 469
    add-int/lit8 v4, p4, 0x8

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v11

    .line 470
    add-int/lit8 v4, p4, 0xa

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v12

    .line 471
    add-int/lit8 v4, p4, 0xc

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v20

    .line 463
    move-object/from16 v4, v19

    move v5, v3

    move/from16 v6, v16

    move v7, v13

    move v8, v14

    move-wide/from16 v9, v17

    move/from16 v22, v3

    move v2, v13

    move v3, v14

    .end local v13    # "id":I
    .end local v14    # "type":I
    .local v2, "id":I
    .local v3, "type":I
    .local v22, "rawKind":I
    move-wide/from16 v13, v20

    invoke-direct/range {v4 .. v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;-><init>(IIIIJIIJ)V

    move-object/from16 v7, v19

    .line 473
    .local v7, "entity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    nop

    .line 474
    const/4 v4, 0x6

    if-ne v15, v4, :cond_1

    if-nez v2, :cond_1

    const/16 v5, 0x63

    if-ne v3, v5, :cond_1

    .line 475
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    add-int/lit8 v4, p4, 0xe

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v9

    const/16 v11, 0x10

    const/4 v12, 0x0

    const-string v8, "Heart Piece"

    const/4 v10, 0x0

    move-object v4, v13

    move-wide/from16 v5, p1

    invoke-direct/range {v4 .. v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;-><init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_0

    .line 476
    :cond_1
    if-ne v15, v4, :cond_2

    const/16 v4, 0x47

    if-ne v2, v4, :cond_2

    .line 477
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    .line 478
    nop

    .line 479
    nop

    .line 480
    nop

    .line 481
    add-int/lit8 v5, p4, 0xc

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v13

    .line 482
    add-int/lit8 v5, p4, 0xe

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v14

    .line 477
    const-string v12, "Heart Piece"

    move-object v8, v4

    move-wide/from16 v9, p1

    move-object v11, v7

    invoke-direct/range {v8 .. v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;-><init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)V

    move-object v13, v4

    goto :goto_0

    .line 484
    :cond_2
    const/4 v13, 0x0

    .line 473
    :goto_0
    return-object v13

    .line 456
    .end local v2    # "id":I
    .end local v3    # "type":I
    .end local v7    # "entity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .end local v15    # "kind":I
    .end local v16    # "rawFlags":I
    .end local v17    # "type2":J
    .end local v22    # "rawKind":I
    :cond_3
    :goto_1
    const/4 v2, 0x0

    return-object v2
.end method

.method private final parseEntityList(J[B)Ljava/util/List;
    .locals 10
    .param p1, "baseAddress"    # J
    .param p3, "bytes"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;",
            ">;"
        }
    .end annotation

    .line 440
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 441
    .local v0, "result":Ljava/util/ArrayList;
    array-length v1, p3

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Lkotlin/ranges/IntProgression;

    const/16 v3, 0x10

    invoke-static {v1, v3}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v1

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v3

    .local v3, "offset":I
    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v4

    invoke-virtual {v1}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v1

    const/4 v5, 0x0

    if-lez v1, :cond_0

    if-le v3, v4, :cond_1

    :cond_0
    if-gez v1, :cond_7

    if-gt v4, v3, :cond_7

    .line 442
    :cond_1
    :goto_0
    add-int/lit8 v6, v3, 0x10

    array-length v7, p3

    if-le v6, v7, :cond_2

    return-object v5

    .line 443
    :cond_2
    aget-byte v6, p3, v3

    invoke-direct {p0, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v6

    .line 444
    .local v6, "rawKind":I
    const/16 v7, 0xff

    if-ne v6, v7, :cond_3

    move-object v1, v0

    check-cast v1, Ljava/util/List;

    return-object v1

    .line 445
    :cond_3
    and-int/lit8 v7, v6, 0xf

    if-ltz v7, :cond_4

    const/16 v8, 0xa

    if-ge v7, v8, :cond_4

    const/4 v7, 0x1

    goto :goto_1

    :cond_4
    move v7, v2

    :goto_1
    if-nez v7, :cond_5

    return-object v5

    .line 446
    :cond_5
    int-to-long v7, v3

    add-long/2addr v7, p1

    invoke-direct {p0, v7, v8, p3, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->parseCollectibleDefinition(J[BI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 962
    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    const/4 v8, 0x0

    .local v8, "$i$f$parseEntityList$stub_for_inlining$23":I
    const/4 v9, 0x0

    .line 446
    .local v9, "$i$a$-let-MinishCapMemoryReader$parseEntityList$1":I
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 441
    .end local v6    # "rawKind":I
    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .end local v8    # "$i$f$parseEntityList$stub_for_inlining$23":I
    .end local v9    # "$i$a$-let-MinishCapMemoryReader$parseEntityList$1":I
    :cond_6
    if-eq v3, v4, :cond_7

    add-int/2addr v3, v1

    goto :goto_0

    .line 448
    .end local v3    # "offset":I
    :cond_7
    return-object v5
.end method

.method public static synthetic read$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;Ljava/util/Map;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 0

    .line 165
    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->read(Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object p0

    return-object p0
.end method

.method private final readActors(IIIIII[B[B)Ljava/util/List;
    .locals 67
    .param p1, "originX"    # I
    .param p2, "originY"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "scrollX"    # I
    .param p6, "scrollY"    # I
    .param p7, "lists"    # [B
    .param p8, "entityPool"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIII[B[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    .line 657
    move-object/from16 v7, p0

    move-object/from16 v8, p7

    if-nez v8, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 658
    :cond_0
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v9

    move-object v10, v9

    .local v10, "$this$readActors_u24lambda_u2437":Ljava/util/List;
    const/4 v11, 0x0

    .line 659
    .local v11, "$i$a$-buildList-MinishCapMemoryReader$readActors$1":I
    const/4 v0, 0x2

    new-array v0, v0, [Lkotlin/Pair;

    const/4 v12, 0x4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v13, 0x3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v14, 0x0

    aput-object v1, v0, v14

    const/4 v1, 0x7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    const/4 v15, 0x1

    aput-object v1, v0, v15

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/Iterable;

    .local v16, "$this$forEach$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 1061
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element$iv":Ljava/lang/Object;
    move-object/from16 v0, v19

    check-cast v0, Lkotlin/Pair;

    const/16 v20, 0x0

    .line 659
    .local v20, "$i$a$-forEach-MinishCapMemoryReader$readActors$1$1":I
    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "listIndex":I
    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 660
    .local v5, "expectedKind":I
    int-to-long v0, v6

    const-wide/16 v2, 0x8

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x3003d70

    add-long v21, v0, v2

    .line 661
    .local v21, "sentinel":J
    mul-int/lit8 v0, v6, 0x8

    add-int/2addr v0, v12

    invoke-direct {v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v0

    .line 662
    .local v0, "pointer":J
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move-object v4, v2

    move-wide v2, v0

    .line 663
    .end local v0    # "pointer":J
    .local v2, "pointer":J
    .local v4, "visited":Ljava/util/HashSet;
    :goto_1
    cmp-long v0, v2, v21

    if-eqz v0, :cond_13

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v23

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v0

    cmp-long v0, v2, v0

    if-gtz v0, :cond_1

    cmp-long v0, v23, v2

    if-gtz v0, :cond_1

    move v0, v15

    goto :goto_2

    :cond_1
    move v0, v14

    :goto_2
    if-eqz v0, :cond_13

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x48

    if-ge v0, v1, :cond_13

    .line 664
    move-object/from16 v1, p8

    invoke-direct {v7, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->entityAt(J[B)[B

    move-result-object v0

    if-nez v0, :cond_2

    move v8, v5

    move/from16 v34, v6

    move v1, v12

    goto/16 :goto_c

    .line 665
    .local v0, "entity":[B
    :cond_2
    const/16 v23, 0x8

    aget-byte v14, v0, v23

    invoke-direct {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v14

    .line 666
    .local v14, "kind":I
    const/16 v23, 0x10

    aget-byte v15, v0, v23

    invoke-direct {v7, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v15

    .line 667
    .local v15, "flags":I
    const/16 v23, 0x18

    aget-byte v12, v0, v23

    invoke-direct {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v12

    and-int/2addr v12, v13

    .line 668
    .local v12, "drawMode":I
    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredEntity([B)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    move-result-object v23

    .line 669
    .local v23, "authored":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    const/16 v13, 0x2e

    invoke-direct {v7, v0, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v13

    sub-int v13, v13, p1

    .line 670
    .local v13, "runtimeX":I
    const/16 v1, 0x32

    invoke-direct {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v1

    sub-int v25, v1, p2

    .line 671
    .local v25, "runtimeY":I
    const/4 v1, 0x0

    if-eqz v23, :cond_3

    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getX()I

    move-result v26

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    goto :goto_3

    :cond_3
    move-object/from16 v26, v1

    .line 672
    .local v26, "authoredX":Ljava/lang/Integer;
    :goto_3
    if-eqz v23, :cond_4

    invoke-virtual/range {v23 .. v23}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_4
    move-object/from16 v27, v1

    .line 673
    .local v27, "authoredY":Ljava/lang/Integer;
    and-int/lit8 v1, v15, 0x1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    move/from16 v28, v1

    .line 674
    .local v28, "initialized":Z
    and-int/lit8 v1, v15, 0x10

    if-eqz v1, :cond_6

    const/4 v1, 0x1

    goto :goto_5

    :cond_6
    const/4 v1, 0x0

    :goto_5
    move/from16 v29, v1

    .line 675
    .local v29, "deleted":Z
    if-eqz v26, :cond_7

    if-eqz v27, :cond_7

    .line 676
    invoke-virtual/range {v26 .. v26}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual/range {v27 .. v27}, Ljava/lang/Integer;->intValue()I

    move-result v30

    move-object/from16 v31, v0

    .end local v0    # "entity":[B
    .local v31, "entity":[B
    move-object/from16 v0, p0

    move-wide/from16 v32, v2

    .end local v2    # "pointer":J
    .local v32, "pointer":J
    move/from16 v2, v30

    move/from16 v3, p1

    move-object/from16 v30, v4

    .end local v4    # "visited":Ljava/util/HashSet;
    .local v30, "visited":Ljava/util/HashSet;
    move/from16 v4, p2

    move v8, v5

    .end local v5    # "expectedKind":I
    .local v8, "expectedKind":I
    move/from16 v5, p5

    move/from16 v34, v6

    .end local v6    # "listIndex":I
    .local v34, "listIndex":I
    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->isNearCamera(IIIIII)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_6

    .line 675
    .end local v8    # "expectedKind":I
    .end local v30    # "visited":Ljava/util/HashSet;
    .end local v31    # "entity":[B
    .end local v32    # "pointer":J
    .end local v34    # "listIndex":I
    .restart local v0    # "entity":[B
    .restart local v2    # "pointer":J
    .restart local v4    # "visited":Ljava/util/HashSet;
    .restart local v5    # "expectedKind":I
    .restart local v6    # "listIndex":I
    :cond_7
    move-object/from16 v31, v0

    move-wide/from16 v32, v2

    move-object/from16 v30, v4

    move v8, v5

    move/from16 v34, v6

    .line 676
    .end local v0    # "entity":[B
    .end local v2    # "pointer":J
    .end local v4    # "visited":Ljava/util/HashSet;
    .end local v5    # "expectedKind":I
    .end local v6    # "listIndex":I
    .restart local v8    # "expectedKind":I
    .restart local v30    # "visited":Ljava/util/HashSet;
    .restart local v31    # "entity":[B
    .restart local v32    # "pointer":J
    .restart local v34    # "listIndex":I
    :cond_8
    const/4 v0, 0x0

    .line 675
    :goto_6
    move v6, v0

    .line 677
    .local v6, "authoredDormant":Z
    if-ne v14, v8, :cond_b

    if-nez v29, :cond_b

    .line 678
    if-eqz v28, :cond_9

    if-nez v12, :cond_a

    :cond_9
    if-eqz v6, :cond_b

    :cond_a
    const/4 v0, 0x1

    goto :goto_7

    :cond_b
    const/4 v0, 0x0

    .line 677
    :goto_7
    move/from16 v35, v0

    .line 679
    .local v35, "include":Z
    if-eqz v35, :cond_12

    .line 680
    move-object/from16 v0, p0

    move-wide/from16 v1, v32

    move-object/from16 v3, v31

    move/from16 v4, p1

    move/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->parseActor(J[BII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v0

    .line 681
    .local v0, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    if-eqz v28, :cond_c

    if-nez v12, :cond_d

    :cond_c
    if-eqz v26, :cond_d

    invoke-virtual/range {v26 .. v26}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_8

    :cond_d
    move v1, v13

    .line 682
    .local v1, "stableX":I
    :goto_8
    if-eqz v28, :cond_e

    if-nez v12, :cond_f

    :cond_e
    if-eqz v27, :cond_f

    invoke-virtual/range {v27 .. v27}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_9

    :cond_f
    move/from16 v2, v25

    .line 683
    .local v2, "stableY":I
    :goto_9
    const/16 v3, -0x20

    if-gt v3, v1, :cond_10

    add-int/lit8 v3, p3, 0x20

    if-gt v1, v3, :cond_10

    const/4 v3, 0x1

    goto :goto_a

    :cond_10
    const/4 v3, 0x0

    :goto_a
    if-eqz v3, :cond_12

    const/16 v3, -0x30

    if-gt v3, v2, :cond_11

    add-int/lit8 v3, p4, 0x20

    if-gt v2, v3, :cond_11

    const/4 v3, 0x1

    goto :goto_b

    :cond_11
    const/4 v3, 0x0

    :goto_b
    if-eqz v3, :cond_12

    .line 684
    const v65, 0x3ffffe7

    const/16 v66, 0x0

    const-wide/16 v37, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const-wide/16 v56, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x0

    const/16 v64, 0x0

    move-object/from16 v36, v0

    move/from16 v41, v1

    move/from16 v42, v2

    invoke-static/range {v36 .. v66}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 687
    .end local v0    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v1    # "stableX":I
    .end local v2    # "stableY":I
    :cond_12
    move-object/from16 v0, v31

    const/4 v1, 0x4

    .end local v31    # "entity":[B
    .local v0, "entity":[B
    invoke-direct {v7, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v2

    move v12, v1

    move v5, v8

    move-object/from16 v4, v30

    move/from16 v6, v34

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v15, 0x1

    move-object/from16 v8, p7

    .end local v0    # "entity":[B
    .end local v6    # "authoredDormant":Z
    .end local v12    # "drawMode":I
    .end local v13    # "runtimeX":I
    .end local v14    # "kind":I
    .end local v15    # "flags":I
    .end local v23    # "authored":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .end local v25    # "runtimeY":I
    .end local v26    # "authoredX":Ljava/lang/Integer;
    .end local v27    # "authoredY":Ljava/lang/Integer;
    .end local v28    # "initialized":Z
    .end local v29    # "deleted":Z
    .end local v32    # "pointer":J
    .end local v35    # "include":Z
    .local v2, "pointer":J
    goto/16 :goto_1

    .line 663
    .end local v8    # "expectedKind":I
    .end local v30    # "visited":Ljava/util/HashSet;
    .end local v34    # "listIndex":I
    .restart local v4    # "visited":Ljava/util/HashSet;
    .restart local v5    # "expectedKind":I
    .local v6, "listIndex":I
    :cond_13
    move-wide/from16 v32, v2

    move-object/from16 v30, v4

    move v8, v5

    move/from16 v34, v6

    move v1, v12

    .line 689
    .end local v2    # "pointer":J
    .end local v4    # "visited":Ljava/util/HashSet;
    .end local v5    # "expectedKind":I
    .end local v6    # "listIndex":I
    .end local v21    # "sentinel":J
    .restart local v8    # "expectedKind":I
    .restart local v34    # "listIndex":I
    :goto_c
    nop

    .line 1061
    .end local v8    # "expectedKind":I
    .end local v20    # "$i$a$-forEach-MinishCapMemoryReader$readActors$1$1":I
    .end local v34    # "listIndex":I
    move-object/from16 v8, p7

    move v12, v1

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v15, 0x1

    .end local v19    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 1062
    :cond_14
    nop

    .line 690
    .end local v16    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    nop

    .line 658
    .end local v10    # "$this$readActors_u24lambda_u2437":Ljava/util/List;
    .end local v11    # "$i$a$-buildList-MinishCapMemoryReader$readActors$1":I
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 690
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1063
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1064
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1065
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_15
    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1066
    .local v5, "e$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v8, 0x0

    .line 690
    .local v8, "$i$a$-distinctBy-MinishCapMemoryReader$readActors$2":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v8

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v8    # "$i$a$-distinctBy-MinishCapMemoryReader$readActors$2":I
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 1066
    nop

    .line 1067
    .local v6, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_15

    .line 1068
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 1070
    .end local v5    # "e$iv":Ljava/lang/Object;
    .end local v6    # "key$iv":Ljava/lang/Object;
    :cond_16
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 658
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    return-object v0
.end method

.method private final readAuthoredCollectibles(IIIII[B[B[BLjava/lang/Long;Ljava/lang/Integer;)Ljava/util/List;
    .locals 28
    .param p1, "area"    # I
    .param p2, "room"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "localFlagOffset"    # I
    .param p6, "roomPropertyPointers"    # [B
    .param p7, "saveFlags"    # [B
    .param p8, "roomFlags"    # [B
    .param p9, "windcrests"    # Ljava/lang/Long;
    .param p10, "globalProgress"    # Ljava/lang/Integer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIII[B[B[B",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;"
        }
    .end annotation

    .line 374
    move-object/from16 v0, p0

    move/from16 v1, p5

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    move-object/from16 v4, p6

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readRoomCollectibleDefinitions([B)Ljava/util/List;

    move-result-object v5

    .line 375
    .local v5, "roomDefinitions":Ljava/util/List;
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->WIND_CREST_LOCATIONS:Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .line 376
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda0;

    move/from16 v8, p1

    move/from16 v9, p2

    invoke-direct {v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda0;-><init>(II)V

    invoke-static {v6, v7}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .line 379
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda1;

    move-object/from16 v10, p10

    invoke-direct {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Integer;)V

    invoke-static {v6, v7}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .line 380
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda2;

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;)V

    invoke-static {v6, v7}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v6

    .line 381
    invoke-static {v6}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v6

    .line 375
    nop

    .line 383
    .local v6, "crestDefinitions":Ljava/util/List;
    move-object v7, v5

    check-cast v7, Ljava/util/Collection;

    move-object v11, v6

    check-cast v11, Ljava/lang/Iterable;

    invoke-static {v7, v11}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 983
    .local v11, "$i$f$mapNotNull":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v7

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 991
    .local v14, "$i$f$mapNotNullTo":I
    move-object v15, v13

    .local v15, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 992
    .local v16, "$i$f$forEach":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_a

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v18

    .local v19, "element$iv$iv":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 991
    .local v20, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v4, v19

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    .local v4, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    const/16 v21, 0x0

    .line 384
    .local v21, "$i$a$-mapNotNull-MinishCapMemoryReader$readAuthoredCollectibles$1":I
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getEntity()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    move-result-object v22

    .line 385
    .local v22, "entity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    move-object/from16 v23, v5

    .end local v5    # "roomDefinitions":Ljava/util/List;
    .local v23, "roomDefinitions":Ljava/util/List;
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getX()I

    move-result v5

    const/16 v24, 0x1

    const/16 v25, 0x0

    if-ltz v5, :cond_0

    move-object/from16 v26, v6

    move/from16 v6, p3

    .end local v6    # "crestDefinitions":Ljava/util/List;
    .local v26, "crestDefinitions":Ljava/util/List;
    if-gt v5, v6, :cond_1

    move/from16 v5, v24

    goto :goto_1

    .end local v26    # "crestDefinitions":Ljava/util/List;
    .restart local v6    # "crestDefinitions":Ljava/util/List;
    :cond_0
    move-object/from16 v26, v6

    move/from16 v6, p3

    .end local v6    # "crestDefinitions":Ljava/util/List;
    .restart local v26    # "crestDefinitions":Ljava/util/List;
    :cond_1
    move/from16 v5, v25

    :goto_1
    const/16 v27, 0x0

    if-eqz v5, :cond_8

    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getY()I

    move-result v5

    if-ltz v5, :cond_2

    move/from16 v6, p4

    if-gt v5, v6, :cond_3

    move/from16 v25, v24

    goto :goto_2

    :cond_2
    move/from16 v6, p4

    :cond_3
    :goto_2
    if-nez v25, :cond_4

    goto :goto_3

    .line 386
    :cond_4
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getLabel()Ljava/lang/String;

    move-result-object v5

    .line 387
    const-string v6, "Wind Crest"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 388
    invoke-virtual/range {v22 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->getType2()J

    move-result-wide v5

    long-to-int v5, v5

    and-int/lit16 v5, v5, 0xff

    .line 389
    .local v5, "crest":I
    move-object/from16 v6, p9

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->windcrestUnlocked(ILjava/lang/Long;)Z

    move-result v24

    if-eqz v24, :cond_7

    goto :goto_3

    .line 392
    .end local v5    # "crest":I
    :cond_5
    move-object/from16 v6, p9

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getCollectedFlag()I

    move-result v5

    invoke-direct {v0, v5, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->flagIsSet(II[B[B)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static/range {v24 .. v24}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 393
    goto :goto_3

    .line 395
    :cond_6
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getRevealFlag()I

    move-result v5

    if-eqz v5, :cond_7

    .line 396
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getRevealFlag()I

    move-result v5

    invoke-direct {v0, v5, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->flagIsSet(II[B[B)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static/range {v24 .. v24}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 397
    goto :goto_3

    .line 401
    :cond_7
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredCollectibleActor(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v6

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/lang/String;)V

    move-object/from16 v27, v5

    .line 991
    .end local v4    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .end local v21    # "$i$a$-mapNotNull-MinishCapMemoryReader$readAuthoredCollectibles$1":I
    .end local v22    # "entity":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    :cond_8
    :goto_3
    if-eqz v27, :cond_9

    move-object/from16 v0, v27

    .line 993
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v4, 0x0

    .line 991
    .local v4, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v12, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 992
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v4    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v19    # "element$iv$iv":Ljava/lang/Object;
    .end local v20    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_9
    move-object/from16 v0, p0

    move-object/from16 v4, p6

    move-object/from16 v5, v23

    move-object/from16 v6, v26

    .end local v18    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 994
    .end local v23    # "roomDefinitions":Ljava/util/List;
    .end local v26    # "crestDefinitions":Ljava/util/List;
    .local v5, "roomDefinitions":Ljava/util/List;
    .restart local v6    # "crestDefinitions":Ljava/util/List;
    :cond_a
    move-object/from16 v23, v5

    move-object/from16 v26, v6

    .line 995
    .end local v5    # "roomDefinitions":Ljava/util/List;
    .end local v6    # "crestDefinitions":Ljava/util/List;
    .end local v15    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$forEach":I
    .restart local v23    # "roomDefinitions":Ljava/util/List;
    .restart local v26    # "crestDefinitions":Ljava/util/List;
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapNotNullTo":I
    move-object v0, v12

    check-cast v0, Ljava/util/List;

    .line 983
    nop

    .end local v7    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 402
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 996
    .local v4, "$i$f$distinctBy":I
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 997
    .local v5, "set$iv":Ljava/util/HashSet;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 998
    .local v6, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 999
    .local v11, "e$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/4 v13, 0x0

    .line 402
    .local v13, "$i$a$-distinctBy-MinishCapMemoryReader$readAuthoredCollectibles$2":I
    new-instance v14, Lkotlin/Triple;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getLabel()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getX()I

    move-result v16

    move-object/from16 v17, v0

    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .local v17, "$this$distinctBy$iv":Ljava/lang/Iterable;
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getY()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v14, v15, v0, v1}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 999
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v13    # "$i$a$-distinctBy-MinishCapMemoryReader$readAuthoredCollectibles$2":I
    move-object v0, v14

    .line 1000
    .local v0, "key$iv":Ljava/lang/Object;
    invoke-virtual {v5, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1001
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v1, p5

    move-object/from16 v0, v17

    goto :goto_4

    .line 1000
    :cond_b
    move/from16 v1, p5

    move-object/from16 v0, v17

    goto :goto_4

    .line 1003
    .end local v11    # "e$iv":Ljava/lang/Object;
    .end local v17    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    :cond_c
    move-object/from16 v17, v0

    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .restart local v17    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    move-object v0, v6

    check-cast v0, Ljava/util/List;

    .line 383
    .end local v4    # "$i$f$distinctBy":I
    .end local v5    # "set$iv":Ljava/util/HashSet;
    .end local v6    # "list$iv":Ljava/util/ArrayList;
    .end local v17    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    return-object v0
.end method

.method private static final readAuthoredCollectibles$lambda$11(IILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Z
    .locals 1
    .param p0, "$area"    # I
    .param p1, "$room"    # I
    .param p2, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const-string v0, "it"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 376
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getArea()I

    move-result v0

    if-ne v0, p0, :cond_2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getRoom()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getRoom()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method private static final readAuthoredCollectibles$lambda$12(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Z
    .locals 4
    .param p0, "$globalProgress"    # Ljava/lang/Integer;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 379
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->getEntityAddress()J

    move-result-wide v0

    const-wide/32 v2, 0x80eebac

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method private static final readAuthoredCollectibles$lambda$13(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 380
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->asDefinition(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    move-result-object v0

    return-object v0
.end method

.method private final readChests(III[B[B)Ljava/util/List;
    .locals 23
    .param p1, "localFlagOffset"    # I
    .param p2, "width"    # I
    .param p3, "height"    # I
    .param p4, "propertiesBytes"    # [B
    .param p5, "saveFlags"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III[B[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;",
            ">;"
        }
    .end annotation

    .line 598
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    if-eqz v1, :cond_18

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v4

    .line 599
    .local v4, "properties":J
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ROM_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v6}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v7

    invoke-virtual {v6}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v9

    cmp-long v6, v4, v9

    if-gtz v6, :cond_0

    cmp-long v6, v7, v4

    if-gtz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    move v6, v3

    :goto_0
    if-nez v6, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 600
    :cond_1
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->tileEntityPointers:Ljava/util/HashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 601
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->tileEntityPointers:Ljava/util/HashMap;

    check-cast v6, Ljava/util/Map;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    goto :goto_1

    .line 603
    :cond_2
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/16 v7, 0xc

    add-long/2addr v7, v4

    const/4 v10, 0x4

    invoke-virtual {v6, v7, v8, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v6

    if-eqz v6, :cond_17

    invoke-direct {v0, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v6

    .local v6, "pointer":J
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 605
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->tileEntityPointers:Ljava/util/HashMap;

    check-cast v11, Ljava/util/Map;

    invoke-interface {v11, v8, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 606
    nop

    .line 600
    .end local v6    # "pointer":J
    :goto_1
    nop

    .line 608
    .local v6, "tileEntities":J
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ROM_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v8}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v10

    invoke-virtual {v8}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v12

    cmp-long v8, v6, v12

    if-gtz v8, :cond_3

    cmp-long v8, v10, v6

    if-gtz v8, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    :cond_3
    move v8, v3

    :goto_2
    if-nez v8, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 609
    :cond_4
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->chestDefinitions:Ljava/util/HashMap;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    if-nez v8, :cond_11

    move-object v8, v0

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;

    .local v8, "$this$readChests_u24lambda_u2433":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
    const/4 v10, 0x0

    .line 610
    .local v10, "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const/16 v13, 0x800

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    const/4 v15, 0x2

    const/16 v16, 0x0

    const-wide/16 v13, 0x0

    invoke-static/range {v11 .. v16}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v11

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    if-nez v11, :cond_5

    .line 611
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 612
    .local v11, "tileData":[B
    :cond_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v12

    move-object v13, v12

    .local v13, "$this$readChests_u24lambda_u2433_u24lambda_u2431":Ljava/util/List;
    const/4 v14, 0x0

    .line 613
    .local v14, "$i$a$-buildList-MinishCapMemoryReader$readChests$definitions$1$1":I
    const/4 v15, 0x0

    .local v15, "index":I
    :goto_3
    const/16 v9, 0x100

    if-ge v15, v9, :cond_10

    .line 614
    mul-int/lit8 v9, v15, 0x8

    .line 615
    .local v9, "offset":I
    aget-byte v3, v11, v9

    invoke-direct {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    .line 616
    .local v3, "type":I
    if-eqz v3, :cond_f

    .line 617
    const/4 v1, 0x2

    if-eq v3, v1, :cond_7

    const/4 v1, 0x3

    if-ne v3, v1, :cond_6

    goto :goto_4

    :cond_6
    move-wide/from16 v21, v4

    move/from16 v19, v10

    goto/16 :goto_9

    .line 618
    :cond_7
    :goto_4
    add-int/lit8 v1, v9, 0x4

    invoke-direct {v8, v11, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v1

    .line 619
    .local v1, "tilePos":I
    const/16 v19, 0x0

    .line 620
    .local v19, "x":I
    const/16 v20, 0x0

    .line 621
    .local v20, "y":I
    move-wide/from16 v21, v4

    const/4 v4, 0x2

    .end local v4    # "properties":J
    .local v21, "properties":J
    if-ne v3, v4, :cond_8

    .line 622
    shl-int/lit8 v4, v1, 0x4

    and-int/lit16 v4, v4, 0x3f0

    or-int/lit8 v4, v4, 0x8

    .line 623
    .end local v19    # "x":I
    .local v4, "x":I
    shr-int/lit8 v5, v1, 0x2

    and-int/lit16 v5, v5, 0x3f0

    or-int/lit8 v5, v5, 0x8

    .end local v20    # "y":I
    .local v5, "y":I
    goto :goto_5

    .line 625
    .end local v4    # "x":I
    .end local v5    # "y":I
    .restart local v19    # "x":I
    .restart local v20    # "y":I
    :cond_8
    move v4, v1

    .line 626
    .end local v19    # "x":I
    .restart local v4    # "x":I
    add-int/lit8 v5, v9, 0x6

    invoke-direct {v8, v11, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v5

    .line 628
    .end local v20    # "y":I
    .restart local v5    # "y":I
    :goto_5
    if-ltz v4, :cond_9

    move/from16 v18, v1

    move/from16 v1, p2

    .end local v1    # "tilePos":I
    .local v18, "tilePos":I
    if-gt v4, v1, :cond_a

    const/16 v19, 0x1

    goto :goto_6

    .end local v18    # "tilePos":I
    .restart local v1    # "tilePos":I
    :cond_9
    move/from16 v18, v1

    move/from16 v1, p2

    .end local v1    # "tilePos":I
    .restart local v18    # "tilePos":I
    :cond_a
    const/16 v19, 0x0

    :goto_6
    if-eqz v19, :cond_e

    if-ltz v5, :cond_b

    move/from16 v1, p3

    if-gt v5, v1, :cond_c

    const/16 v19, 0x1

    goto :goto_7

    :cond_b
    move/from16 v1, p3

    :cond_c
    const/16 v19, 0x0

    :goto_7
    if-eqz v19, :cond_e

    .line 629
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    move/from16 v19, v10

    const/4 v10, 0x3

    .end local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .local v19, "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    if-ne v3, v10, :cond_d

    const/4 v10, 0x1

    goto :goto_8

    :cond_d
    const/4 v10, 0x0

    :goto_8
    add-int/lit8 v17, v9, 0x1

    move/from16 v20, v3

    .end local v3    # "type":I
    .local v20, "type":I
    aget-byte v3, v11, v17

    invoke-direct {v8, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    invoke-direct {v1, v4, v5, v10, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;-><init>(IIZI)V

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 628
    .end local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .end local v20    # "type":I
    .restart local v3    # "type":I
    .restart local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    :cond_e
    move/from16 v20, v3

    move/from16 v19, v10

    .line 613
    .end local v3    # "type":I
    .end local v4    # "x":I
    .end local v5    # "y":I
    .end local v9    # "offset":I
    .end local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .end local v18    # "tilePos":I
    .restart local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    :goto_9
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p4

    move/from16 v10, v19

    move-wide/from16 v4, v21

    const/4 v3, 0x0

    goto/16 :goto_3

    .line 616
    .end local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .end local v21    # "properties":J
    .restart local v3    # "type":I
    .local v4, "properties":J
    .restart local v9    # "offset":I
    .restart local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    :cond_f
    move/from16 v20, v3

    move-wide/from16 v21, v4

    move/from16 v19, v10

    .end local v3    # "type":I
    .end local v4    # "properties":J
    .end local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .restart local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .restart local v20    # "type":I
    .restart local v21    # "properties":J
    goto :goto_a

    .line 613
    .end local v9    # "offset":I
    .end local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .end local v20    # "type":I
    .end local v21    # "properties":J
    .restart local v4    # "properties":J
    .restart local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    :cond_10
    move-wide/from16 v21, v4

    move/from16 v19, v10

    .line 632
    .end local v4    # "properties":J
    .end local v10    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .end local v15    # "index":I
    .restart local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    .restart local v21    # "properties":J
    :goto_a
    nop

    .line 612
    .end local v13    # "$this$readChests_u24lambda_u2433_u24lambda_u2431":Ljava/util/List;
    .end local v14    # "$i$a$-buildList-MinishCapMemoryReader$readChests$definitions$1$1":I
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 632
    move-object v3, v1

    .line 962
    .local v3, "it":Ljava/util/List;
    const/4 v4, 0x0

    .local v4, "$i$a$-also-MinishCapMemoryReader$readChests$definitions$1$2":I
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 632
    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->chestDefinitions:Ljava/util/HashMap;

    check-cast v9, Ljava/util/Map;

    invoke-interface {v9, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 609
    .end local v3    # "it":Ljava/util/List;
    .end local v4    # "$i$a$-also-MinishCapMemoryReader$readChests$definitions$1$2":I
    .end local v8    # "$this$readChests_u24lambda_u2433":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
    .end local v11    # "tileData":[B
    .end local v19    # "$i$a$-run-MinishCapMemoryReader$readChests$definitions$1":I
    move-object v8, v1

    goto :goto_b

    .end local v21    # "properties":J
    .local v4, "properties":J
    :cond_11
    move-wide/from16 v21, v4

    .end local v4    # "properties":J
    .restart local v21    # "properties":J
    :goto_b
    move-object v1, v8

    .line 634
    .local v1, "definitions":Ljava/util/List;
    const/16 v3, 0xa

    if-nez v2, :cond_13

    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1053
    .local v5, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v4, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v8, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v8

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v4

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1054
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_12

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1055
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
    const/4 v13, 0x0

    .line 634
    .local v13, "$i$a$-map-MinishCapMemoryReader$readChests$1":I
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getX()I

    move-result v15

    move-object/from16 v16, v4

    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .local v16, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getY()I

    move-result v4

    move/from16 v17, v5

    .end local v5    # "$i$f$map":I
    .local v17, "$i$f$map":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getBig()Z

    move-result v5

    move-wide/from16 v18, v6

    const/4 v6, 0x0

    .end local v6    # "tileEntities":J
    .local v18, "tileEntities":J
    invoke-direct {v14, v15, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;-><init>(IIZZ)V

    .line 1055
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
    .end local v13    # "$i$a$-map-MinishCapMemoryReader$readChests$1":I
    invoke-interface {v3, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v16

    move/from16 v5, v17

    move-wide/from16 v6, v18

    goto :goto_c

    .line 1056
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    .end local v16    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$map":I
    .end local v18    # "tileEntities":J
    .restart local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v5    # "$i$f$map":I
    .restart local v6    # "tileEntities":J
    :cond_12
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 1053
    nop

    .line 634
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    return-object v3

    .line 635
    :cond_13
    move-wide/from16 v18, v6

    const/4 v6, 0x0

    .end local v6    # "tileEntities":J
    .restart local v18    # "tileEntities":J
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .restart local v4    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1057
    .restart local v5    # "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v4, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v7, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v7

    check-cast v3, Ljava/util/Collection;

    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1058
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_16

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1059
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    .local v11, "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
    const/4 v12, 0x0

    .line 636
    .local v12, "$i$a$-map-MinishCapMemoryReader$readChests$2":I
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getLocalFlag()I

    move-result v13

    add-int v13, p1, v13

    .line 637
    .local v13, "flagBit":I
    div-int/lit8 v14, v13, 0x8

    invoke-static {v2, v14}, Lkotlin/collections/ArraysKt;->getOrNull([BI)Ljava/lang/Byte;

    move-result-object v14

    if-eqz v14, :cond_14

    invoke-virtual {v14}, Ljava/lang/Byte;->byteValue()B

    move-result v14

    invoke-direct {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v14

    goto :goto_e

    :cond_14
    move v14, v6

    .line 638
    .local v14, "flagByte":I
    :goto_e
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;

    .line 639
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getX()I

    move-result v6

    .line 640
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getY()I

    move-result v0

    .line 641
    move-object/from16 v17, v1

    .end local v1    # "definitions":Ljava/util/List;
    .local v17, "definitions":Ljava/util/List;
    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->getBig()Z

    move-result v1

    .line 642
    and-int/lit8 v20, v13, 0x7

    const/16 v16, 0x1

    shl-int v20, v16, v20

    and-int v20, v14, v20

    if-eqz v20, :cond_15

    move/from16 v2, v16

    goto :goto_f

    :cond_15
    const/4 v2, 0x0

    .line 638
    :goto_f
    invoke-direct {v15, v6, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapChest;-><init>(IIZZ)V

    .line 643
    nop

    .line 1059
    .end local v11    # "definition":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
    .end local v12    # "$i$a$-map-MinishCapMemoryReader$readChests$2":I
    .end local v13    # "flagBit":I
    .end local v14    # "flagByte":I
    invoke-interface {v3, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    move-object/from16 v2, p5

    move-object/from16 v1, v17

    const/4 v6, 0x0

    goto :goto_d

    .line 1060
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    .end local v17    # "definitions":Ljava/util/List;
    .restart local v1    # "definitions":Ljava/util/List;
    :cond_16
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 1057
    nop

    .line 635
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    return-object v0

    .line 604
    .end local v1    # "definitions":Ljava/util/List;
    .end local v18    # "tileEntities":J
    .end local v21    # "properties":J
    .local v4, "properties":J
    :cond_17
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 598
    .end local v4    # "properties":J
    :cond_18
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final readCollectibles(IIII[B[BLjava/lang/Long;)Ljava/util/List;
    .locals 25
    .param p1, "originX"    # I
    .param p2, "originY"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "lists"    # [B
    .param p6, "entityPool"    # [B
    .param p7, "windcrests"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII[B[B",
            "Ljava/lang/Long;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;",
            ">;"
        }
    .end annotation

    .line 325
    move-object/from16 v6, p0

    move-object/from16 v7, p5

    if-nez v7, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 326
    :cond_0
    const-wide/32 v8, 0x3003da0

    .line 327
    .local v8, "sentinel":J
    const-wide/16 v0, 0x0

    .local v0, "pointer":J
    const/16 v2, 0x34

    invoke-direct {v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v0

    .line 328
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move-object v10, v2

    .line 329
    .local v10, "visited":Ljava/util/HashSet;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v11

    move-object v12, v11

    .local v12, "$this$readCollectibles_u24lambda_u249":Ljava/util/List;
    const/4 v13, 0x0

    move-wide v14, v0

    .line 330
    .end local v0    # "pointer":J
    .local v13, "$i$a$-buildList-MinishCapMemoryReader$readCollectibles$1":I
    .local v14, "pointer":J
    :goto_0
    cmp-long v0, v14, v8

    if-eqz v0, :cond_e

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v3

    cmp-long v0, v14, v3

    if-gtz v0, :cond_1

    cmp-long v0, v1, v14

    if-gtz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_e

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x48

    if-ge v0, v1, :cond_e

    .line 331
    move-object/from16 v5, p6

    invoke-direct {v6, v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->entityAt(J[B)[B

    move-result-object v0

    if-nez v0, :cond_2

    move-wide/from16 v18, v8

    goto/16 :goto_7

    :cond_2
    move-object v1, v0

    .line 332
    .local v1, "entity":[B
    const/16 v0, 0x8

    aget-byte v0, v1, v0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v2

    .line 333
    .local v2, "kind":I
    const/16 v0, 0x9

    aget-byte v0, v1, v0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    .line 334
    .local v0, "id":I
    const/16 v16, 0xa

    aget-byte v3, v1, v16

    invoke-direct {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    .line 335
    .local v3, "item":I
    const/16 v4, 0x2e

    invoke-direct {v6, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v4

    sub-int v4, v4, p1

    .line 336
    .local v4, "x":I
    const/16 v5, 0x32

    invoke-direct {v6, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v5

    sub-int v5, v5, p2

    .line 337
    .local v5, "y":I
    nop

    .line 338
    const-string v18, "Heart Piece"

    const/4 v7, 0x6

    if-ne v2, v7, :cond_3

    const/16 v7, 0x47

    if-ne v0, v7, :cond_3

    move-object/from16 v7, v18

    move-wide/from16 v18, v8

    move-object/from16 v8, p7

    goto :goto_3

    .line 339
    :cond_3
    const/4 v7, 0x6

    if-ne v2, v7, :cond_4

    if-nez v0, :cond_4

    const/16 v7, 0x63

    if-ne v3, v7, :cond_4

    move-object/from16 v7, v18

    move-wide/from16 v18, v8

    move-object/from16 v8, p7

    goto :goto_3

    .line 340
    :cond_4
    const/4 v7, 0x6

    if-ne v2, v7, :cond_7

    if-nez v0, :cond_7

    const/16 v7, 0x5c

    if-eq v3, v7, :cond_6

    const/16 v7, 0xfc

    if-gt v7, v3, :cond_5

    const/16 v7, 0xff

    if-ge v3, v7, :cond_5

    const/4 v7, 0x1

    goto :goto_2

    :cond_5
    const/4 v7, 0x0

    :goto_2
    if-eqz v7, :cond_7

    :cond_6
    const-string v18, "Kinstone"

    move-object/from16 v7, v18

    move-wide/from16 v18, v8

    move-object/from16 v8, p7

    goto :goto_3

    .line 341
    :cond_7
    const/4 v7, 0x6

    if-ne v2, v7, :cond_8

    const/16 v7, 0xbb

    if-ne v0, v7, :cond_8

    .line 342
    const/16 v7, 0xb

    aget-byte v7, v1, v7

    invoke-direct {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v7

    move-wide/from16 v18, v8

    move-object/from16 v8, p7

    .end local v8    # "sentinel":J
    .local v18, "sentinel":J
    invoke-direct {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->windcrestUnlocked(ILjava/lang/Long;)Z

    move-result v7

    if-nez v7, :cond_9

    const-string v7, "Wind Crest"

    goto :goto_3

    .line 341
    .end local v18    # "sentinel":J
    .restart local v8    # "sentinel":J
    :cond_8
    move-wide/from16 v18, v8

    move-object/from16 v8, p7

    .line 343
    .end local v8    # "sentinel":J
    .restart local v18    # "sentinel":J
    :cond_9
    const/4 v7, 0x0

    .line 337
    :goto_3
    nop

    .line 345
    .local v7, "label":Ljava/lang/String;
    const/16 v9, 0x10

    aget-byte v9, v1, v9

    invoke-direct {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v9

    .line 346
    .local v9, "flags":I
    const/16 v20, 0x18

    move/from16 v21, v0

    .end local v0    # "id":I
    .local v21, "id":I
    aget-byte v0, v1, v20

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    and-int/lit8 v20, v0, 0x3

    .line 347
    .local v20, "drawMode":I
    if-eqz v7, :cond_d

    and-int/lit8 v0, v9, 0x1

    if-eqz v0, :cond_d

    and-int/lit8 v0, v9, 0x10

    if-nez v0, :cond_d

    if-eqz v20, :cond_d

    .line 348
    const/16 v0, -0x20

    if-gt v0, v4, :cond_a

    add-int/lit8 v0, p3, 0x20

    if-gt v4, v0, :cond_a

    const/4 v0, 0x1

    goto :goto_4

    :cond_a
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_c

    const/16 v0, -0x30

    if-gt v0, v5, :cond_b

    add-int/lit8 v0, p4, 0x20

    if-gt v5, v0, :cond_b

    const/16 v16, 0x1

    goto :goto_5

    :cond_b
    const/16 v16, 0x0

    :goto_5
    if-eqz v16, :cond_c

    .line 349
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    move-object v8, v0

    move/from16 v16, v21

    .end local v21    # "id":I
    .local v16, "id":I
    move-object/from16 v0, p0

    move-object/from16 v17, v1

    move/from16 v21, v2

    .end local v1    # "entity":[B
    .end local v2    # "kind":I
    .local v17, "entity":[B
    .local v21, "kind":I
    move-wide v1, v14

    move/from16 v22, v3

    .end local v3    # "item":I
    .local v22, "item":I
    move-object/from16 v3, v17

    move/from16 v23, v4

    .end local v4    # "x":I
    .local v23, "x":I
    move/from16 v4, p1

    move/from16 v24, v5

    .end local v5    # "y":I
    .local v24, "y":I
    move/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->parseActor(J[BII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v0

    invoke-direct {v8, v0, v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/lang/String;)V

    invoke-interface {v12, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 348
    .end local v16    # "id":I
    .end local v17    # "entity":[B
    .end local v22    # "item":I
    .end local v23    # "x":I
    .end local v24    # "y":I
    .restart local v1    # "entity":[B
    .restart local v2    # "kind":I
    .restart local v3    # "item":I
    .restart local v4    # "x":I
    .restart local v5    # "y":I
    .local v21, "id":I
    :cond_c
    move-object/from16 v17, v1

    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 v16, v21

    move/from16 v21, v2

    .end local v1    # "entity":[B
    .end local v2    # "kind":I
    .end local v3    # "item":I
    .end local v4    # "x":I
    .end local v5    # "y":I
    .restart local v16    # "id":I
    .restart local v17    # "entity":[B
    .local v21, "kind":I
    .restart local v22    # "item":I
    .restart local v23    # "x":I
    .restart local v24    # "y":I
    goto :goto_6

    .line 347
    .end local v16    # "id":I
    .end local v17    # "entity":[B
    .end local v22    # "item":I
    .end local v23    # "x":I
    .end local v24    # "y":I
    .restart local v1    # "entity":[B
    .restart local v2    # "kind":I
    .restart local v3    # "item":I
    .restart local v4    # "x":I
    .restart local v5    # "y":I
    .local v21, "id":I
    :cond_d
    move-object/from16 v17, v1

    move/from16 v22, v3

    move/from16 v23, v4

    move/from16 v24, v5

    move/from16 v16, v21

    move/from16 v21, v2

    .line 351
    .end local v1    # "entity":[B
    .end local v2    # "kind":I
    .end local v3    # "item":I
    .end local v4    # "x":I
    .end local v5    # "y":I
    .restart local v16    # "id":I
    .restart local v17    # "entity":[B
    .local v21, "kind":I
    .restart local v22    # "item":I
    .restart local v23    # "x":I
    .restart local v24    # "y":I
    :goto_6
    const/4 v0, 0x4

    move-object/from16 v1, v17

    .end local v17    # "entity":[B
    .restart local v1    # "entity":[B
    invoke-direct {v6, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v14

    move-object/from16 v7, p5

    move-wide/from16 v8, v18

    .end local v1    # "entity":[B
    .end local v7    # "label":Ljava/lang/String;
    .end local v9    # "flags":I
    .end local v16    # "id":I
    .end local v20    # "drawMode":I
    .end local v21    # "kind":I
    .end local v22    # "item":I
    .end local v23    # "x":I
    .end local v24    # "y":I
    goto/16 :goto_0

    .line 330
    .end local v18    # "sentinel":J
    .restart local v8    # "sentinel":J
    :cond_e
    move-wide/from16 v18, v8

    .line 353
    .end local v8    # "sentinel":J
    .restart local v18    # "sentinel":J
    :goto_7
    nop

    .line 329
    .end local v12    # "$this$readCollectibles_u24lambda_u249":Ljava/util/List;
    .end local v13    # "$i$a$-buildList-MinishCapMemoryReader$readCollectibles$1":I
    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 353
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 975
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 976
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 977
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_f
    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 978
    .local v5, "e$iv":Ljava/lang/Object;
    move-object v7, v5

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    const/4 v8, 0x0

    .line 353
    .local v8, "$i$a$-distinctBy-MinishCapMemoryReader$readCollectibles$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;->getActor()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v9

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v7

    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapCollectible;
    .end local v8    # "$i$a$-distinctBy-MinishCapMemoryReader$readCollectibles$2":I
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 978
    nop

    .line 979
    .local v7, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 980
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 982
    .end local v5    # "e$iv":Ljava/lang/Object;
    .end local v7    # "key$iv":Ljava/lang/Object;
    :cond_10
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 329
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    return-object v0
.end method

.method private final readDelayedActors(IIILjava/lang/Integer;[B[BLjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;
    .locals 31
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "currentBank"    # I
    .param p4, "globalProgress"    # Ljava/lang/Integer;
    .param p5, "managerPool"    # [B
    .param p6, "npcData"    # [B
    .param p7, "activeActors"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/Integer;",
            "[B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;"
        }
    .end annotation

    .line 708
    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p6

    const/4 v3, 0x0

    if-eqz p4, :cond_19

    if-eqz v1, :cond_19

    if-eqz v2, :cond_19

    .line 709
    array-length v4, v1

    const/16 v5, 0x800

    if-lt v4, v5, :cond_18

    array-length v4, v2

    const/16 v5, 0x1000

    if-ge v4, v5, :cond_0

    move/from16 v13, p3

    goto/16 :goto_c

    .line 712
    :cond_0
    const/16 v4, 0x10

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Lkotlin/ranges/IntRange;->contains(I)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    .line 713
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    shl-int v5, v6, v5

    goto :goto_0

    .line 715
    :cond_1
    move v5, v3

    .line 712
    :goto_0
    nop

    .line 717
    .local v5, "progressMask":I
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 718
    .local v7, "records":Ljava/util/LinkedHashMap;
    const/4 v8, 0x0

    .local v8, "slot":I
    :goto_1
    const/16 v9, 0x20

    if-ge v8, v9, :cond_14

    .line 719
    mul-int/lit8 v9, v8, 0x40

    .line 720
    .local v9, "offset":I
    invoke-direct {v0, v1, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v10, v10, v12

    if-eqz v10, :cond_13

    add-int/lit8 v10, v9, 0x4

    invoke-direct {v0, v1, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v10

    cmp-long v10, v10, v12

    if-nez v10, :cond_2

    move/from16 v13, p3

    move/from16 v28, v5

    goto/16 :goto_8

    .line 721
    :cond_2
    add-int/lit8 v10, v9, 0x8

    aget-byte v10, v1, v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v10

    const/16 v11, 0x9

    if-ne v10, v11, :cond_12

    .line 722
    add-int/lit8 v10, v9, 0x9

    aget-byte v10, v1, v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v10

    const/16 v11, 0x16

    if-ne v10, v11, :cond_11

    .line 723
    add-int/lit8 v10, v9, 0xc

    aget-byte v10, v1, v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v10

    if-eqz v10, :cond_10

    .line 724
    add-int/lit8 v10, v9, 0xe

    aget-byte v10, v1, v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v10

    if-eqz v10, :cond_3

    move/from16 v13, p3

    move/from16 v28, v5

    goto/16 :goto_8

    .line 726
    :cond_3
    add-int/lit8 v10, v9, 0x20

    aget-byte v10, v1, v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v10

    .line 727
    .local v10, "bank":I
    add-int/lit8 v11, v9, 0xb

    aget-byte v11, v1, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v11

    .line 728
    .local v11, "start":I
    add-int/lit8 v12, v9, 0x21

    aget-byte v12, v1, v12

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v12

    .line 729
    .local v12, "count":I
    move/from16 v13, p3

    if-ne v10, v13, :cond_f

    if-ltz v11, :cond_4

    const/16 v14, 0x80

    if-ge v11, v14, :cond_4

    move v14, v6

    goto :goto_2

    :cond_4
    move v14, v3

    :goto_2
    if-eqz v14, :cond_f

    .line 730
    if-gt v6, v12, :cond_5

    rsub-int v14, v11, 0x80

    if-gt v12, v14, :cond_5

    move v14, v6

    goto :goto_3

    :cond_5
    move v14, v3

    :goto_3
    if-nez v14, :cond_6

    move/from16 v28, v5

    goto/16 :goto_8

    .line 732
    :cond_6
    move v14, v3

    :goto_4
    if-ge v14, v12, :cond_e

    move v15, v14

    .local v15, "relative":I
    const/16 v16, 0x0

    .line 733
    .local v16, "$i$a$-repeat-MinishCapMemoryReader$readDelayedActors$1":I
    add-int v25, v11, v15

    .line 734
    .local v25, "index":I
    add-int v17, v10, v25

    mul-int/lit8 v26, v17, 0x10

    .line 735
    .local v26, "dataOffset":I
    aget-byte v4, v2, v26

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v4

    .line 736
    .local v4, "id":I
    const/16 v3, 0xff

    if-eq v4, v3, :cond_d

    .line 737
    add-int/lit8 v3, v26, 0xe

    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v3

    .line 738
    .local v3, "progress":I
    if-eqz v5, :cond_c

    and-int v17, v3, v5

    if-nez v17, :cond_7

    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    goto/16 :goto_7

    .line 739
    :cond_7
    add-int/lit8 v6, v26, 0x4

    invoke-direct {v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v6

    .line 740
    .local v6, "x":I
    add-int/lit8 v1, v26, 0x6

    invoke-direct {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v1

    .line 741
    .local v1, "y":I
    move/from16 v27, v3

    .end local v3    # "progress":I
    .local v27, "progress":I
    const/16 v3, -0x20

    if-gt v3, v6, :cond_8

    add-int/lit8 v3, p1, 0x20

    if-gt v6, v3, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    :goto_5
    if-eqz v3, :cond_b

    const/16 v3, -0x30

    if-gt v3, v1, :cond_9

    add-int/lit8 v3, p2, 0x20

    if-gt v1, v3, :cond_9

    const/4 v3, 0x1

    goto :goto_6

    :cond_9
    const/4 v3, 0x0

    :goto_6
    if-nez v3, :cond_a

    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    goto :goto_7

    :cond_a
    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 742
    move/from16 v28, v5

    .end local v5    # "progressMask":I
    .local v28, "progressMask":I
    move-object v5, v7

    check-cast v5, Ljava/util/Map;

    move/from16 v29, v9

    .end local v9    # "offset":I
    .local v29, "offset":I
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    .line 743
    nop

    .line 744
    nop

    .line 745
    add-int/lit8 v17, v26, 0x1

    move/from16 v30, v10

    .end local v10    # "bank":I
    .local v30, "bank":I
    aget-byte v10, v2, v17

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v20

    .line 746
    add-int/lit8 v10, v26, 0x2

    aget-byte v10, v2, v10

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v21

    .line 747
    nop

    .line 748
    nop

    .line 749
    add-int/lit8 v10, v26, 0xc

    invoke-direct {v0, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v24

    .line 742
    move-object/from16 v17, v9

    move/from16 v18, v25

    move/from16 v19, v4

    move/from16 v22, v6

    move/from16 v23, v1

    invoke-direct/range {v17 .. v24}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;-><init>(IIIIIII)V

    invoke-interface {v5, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 751
    goto :goto_7

    .line 741
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .end local v30    # "bank":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    .restart local v10    # "bank":I
    :cond_b
    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .end local v10    # "bank":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    .restart local v30    # "bank":I
    goto :goto_7

    .line 738
    .end local v1    # "y":I
    .end local v6    # "x":I
    .end local v27    # "progress":I
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .end local v30    # "bank":I
    .restart local v3    # "progress":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    .restart local v10    # "bank":I
    :cond_c
    move/from16 v27, v3

    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    .end local v3    # "progress":I
    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .end local v10    # "bank":I
    .restart local v27    # "progress":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    .restart local v30    # "bank":I
    goto :goto_7

    .line 736
    .end local v27    # "progress":I
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .end local v30    # "bank":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    .restart local v10    # "bank":I
    :cond_d
    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    .line 732
    .end local v4    # "id":I
    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .end local v10    # "bank":I
    .end local v15    # "relative":I
    .end local v16    # "$i$a$-repeat-MinishCapMemoryReader$readDelayedActors$1":I
    .end local v25    # "index":I
    .end local v26    # "dataOffset":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    .restart local v30    # "bank":I
    :goto_7
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p5

    move/from16 v5, v28

    move/from16 v9, v29

    move/from16 v10, v30

    const/4 v3, 0x0

    const/16 v4, 0x10

    const/4 v6, 0x1

    goto/16 :goto_4

    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .end local v30    # "bank":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    .restart local v10    # "bank":I
    :cond_e
    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .end local v10    # "bank":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    .restart local v30    # "bank":I
    goto :goto_8

    .line 729
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .end local v30    # "bank":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    .restart local v10    # "bank":I
    :cond_f
    move/from16 v28, v5

    move/from16 v29, v9

    move/from16 v30, v10

    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .end local v10    # "bank":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    .restart local v30    # "bank":I
    goto :goto_8

    .line 723
    .end local v11    # "start":I
    .end local v12    # "count":I
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .end local v30    # "bank":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    :cond_10
    move/from16 v13, p3

    move/from16 v28, v5

    move/from16 v29, v9

    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    goto :goto_8

    .line 722
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    :cond_11
    move/from16 v13, p3

    move/from16 v28, v5

    move/from16 v29, v9

    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    goto :goto_8

    .line 721
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    :cond_12
    move/from16 v13, p3

    move/from16 v28, v5

    move/from16 v29, v9

    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .restart local v28    # "progressMask":I
    .restart local v29    # "offset":I
    goto :goto_8

    .line 720
    .end local v28    # "progressMask":I
    .end local v29    # "offset":I
    .restart local v5    # "progressMask":I
    .restart local v9    # "offset":I
    :cond_13
    move/from16 v13, p3

    move/from16 v28, v5

    move/from16 v29, v9

    .line 718
    .end local v5    # "progressMask":I
    .end local v9    # "offset":I
    .restart local v28    # "progressMask":I
    :goto_8
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p5

    move/from16 v5, v28

    const/4 v3, 0x0

    const/16 v4, 0x10

    const/4 v6, 0x1

    goto/16 :goto_1

    .end local v28    # "progressMask":I
    .restart local v5    # "progressMask":I
    :cond_14
    move/from16 v13, p3

    move/from16 v28, v5

    .line 754
    .end local v5    # "progressMask":I
    .end local v8    # "slot":I
    .restart local v28    # "progressMask":I
    move-object/from16 v1, p7

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$$ExternalSyntheticLambda3;-><init>()V

    .line 755
    invoke-static {v1, v3}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 756
    nop

    .local v1, "$this$associateBy$iv":Lkotlin/sequences/Sequence;
    const/4 v3, 0x0

    .line 1071
    .local v3, "$i$f$associateBy":I
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v4, Ljava/util/Map;

    .local v4, "destination$iv$iv":Ljava/util/Map;
    move-object v5, v1

    .local v5, "$this$associateByTo$iv$iv":Lkotlin/sequences/Sequence;
    const/4 v6, 0x0

    .line 1072
    .local v6, "$i$f$associateByTo":I
    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_15

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1073
    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v11, 0x0

    .line 756
    .local v11, "$i$a$-associateBy-MinishCapMemoryReader$readDelayedActors$activeByIndex$2":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getHealth()I

    move-result v12

    and-int/lit8 v12, v12, 0x7f

    const/4 v14, 0x1

    sub-int/2addr v12, v14

    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v11    # "$i$a$-associateBy-MinishCapMemoryReader$readDelayedActors$activeByIndex$2":I
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 1073
    invoke-interface {v4, v10, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 1075
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_15
    nop

    .line 1071
    .end local v4    # "destination$iv$iv":Ljava/util/Map;
    .end local v5    # "$this$associateByTo$iv$iv":Lkotlin/sequences/Sequence;
    .end local v6    # "$i$f$associateByTo":I
    nop

    .line 756
    .end local v1    # "$this$associateBy$iv":Lkotlin/sequences/Sequence;
    .end local v3    # "$i$f$associateBy":I
    nop

    .line 754
    move-object v1, v4

    .line 757
    .local v1, "activeByIndex":Ljava/util/Map;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 758
    .local v3, "activeMetadata":Ljava/util/HashMap;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 759
    .local v4, "dormant":Ljava/util/ArrayList;
    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v5

    const-string v6, "<get-values>(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1076
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_a
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    .local v10, "record":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
    const/4 v11, 0x0

    .line 760
    .local v11, "$i$a$-forEach-MinishCapMemoryReader$readDelayedActors$2":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getIndex()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .line 761
    .local v12, "active":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    if-eqz v12, :cond_16

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getId()I

    move-result v14

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getId()I

    move-result v15

    if-ne v14, v15, :cond_16

    .line 762
    move-object v14, v3

    check-cast v14, Ljava/util/Map;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-interface {v14, v15, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    .line 764
    :cond_16
    move-object v14, v4

    check-cast v14, Ljava/util/Collection;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->dormantDelayedNpc(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 766
    :goto_b
    nop

    .line 1076
    .end local v10    # "record":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
    .end local v11    # "$i$a$-forEach-MinishCapMemoryReader$readDelayedActors$2":I
    .end local v12    # "active":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    nop

    .end local v9    # "element$iv":Ljava/lang/Object;
    goto :goto_a

    .line 1077
    :cond_17
    nop

    .line 767
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    move-object v6, v3

    check-cast v6, Ljava/util/Map;

    move-object v8, v4

    check-cast v8, Ljava/util/List;

    const/4 v9, 0x1

    invoke-direct {v5, v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;-><init>(Ljava/util/Map;Ljava/util/List;Z)V

    return-object v5

    .line 709
    .end local v1    # "activeByIndex":Ljava/util/Map;
    .end local v3    # "activeMetadata":Ljava/util/HashMap;
    .end local v4    # "dormant":Ljava/util/ArrayList;
    .end local v7    # "records":Ljava/util/LinkedHashMap;
    .end local v28    # "progressMask":I
    :cond_18
    move/from16 v13, p3

    goto :goto_c

    .line 708
    :cond_19
    move/from16 v13, p3

    .line 710
    :goto_c
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;-><init>(Ljava/util/Map;Ljava/util/List;Z)V

    return-object v1
.end method

.method private static final readDelayedActors$lambda$40(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 755
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getKind()I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getHealth()I

    move-result v0

    and-int/lit8 v0, v0, 0x7f

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private final readObjects(IIII[B[B)Ljava/util/List;
    .locals 21
    .param p1, "originX"    # I
    .param p2, "originY"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "lists"    # [B
    .param p6, "entityPool"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII[B[B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    .line 570
    move-object/from16 v6, p0

    move-object/from16 v7, p5

    if-nez v7, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 571
    :cond_0
    const-wide/32 v8, 0x3003da0

    .line 572
    .local v8, "sentinel":J
    const-wide/16 v0, 0x0

    .local v0, "pointer":J
    const/16 v2, 0x34

    invoke-direct {v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v0

    .line 573
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move-object v10, v2

    .line 574
    .local v10, "visited":Ljava/util/HashSet;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v11

    move-object v12, v11

    .local v12, "$this$readObjects_u24lambda_u2429":Ljava/util/List;
    const/4 v13, 0x0

    move-wide v14, v0

    .line 575
    .end local v0    # "pointer":J
    .local v13, "$i$a$-buildList-MinishCapMemoryReader$readObjects$1":I
    .local v14, "pointer":J
    :goto_0
    cmp-long v0, v14, v8

    if-eqz v0, :cond_7

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v1

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v3

    cmp-long v0, v14, v3

    if-gtz v0, :cond_1

    cmp-long v0, v1, v14

    if-gtz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_7

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x60

    if-ge v0, v1, :cond_7

    .line 576
    move-object/from16 v5, p6

    invoke-direct {v6, v14, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->entityAt(J[B)[B

    move-result-object v0

    if-nez v0, :cond_2

    goto/16 :goto_5

    :cond_2
    move-object v1, v0

    .line 577
    .local v1, "entity":[B
    const/16 v0, 0x8

    aget-byte v0, v1, v0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v2

    .line 578
    .local v2, "kind":I
    const/16 v0, 0x10

    aget-byte v0, v1, v0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v16

    .line 579
    .local v16, "flags":I
    const/16 v0, 0x18

    aget-byte v0, v1, v0

    invoke-direct {v6, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    and-int/lit8 v17, v0, 0x3

    .line 580
    .local v17, "drawMode":I
    const/16 v0, 0x2e

    invoke-direct {v6, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v0

    sub-int v0, v0, p1

    .line 581
    .local v0, "x":I
    const/16 v3, 0x32

    invoke-direct {v6, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v3

    sub-int v3, v3, p2

    .line 582
    .local v3, "y":I
    const/4 v4, 0x6

    if-ne v2, v4, :cond_6

    and-int/lit8 v4, v16, 0x1

    if-eqz v4, :cond_6

    and-int/lit8 v4, v16, 0x10

    if-nez v4, :cond_6

    if-eqz v17, :cond_6

    .line 583
    const/16 v4, -0x40

    if-gt v4, v0, :cond_3

    add-int/lit8 v4, p3, 0x40

    if-gt v0, v4, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-eqz v4, :cond_5

    const/16 v4, -0x40

    if-gt v4, v3, :cond_4

    add-int/lit8 v4, p4, 0x40

    if-gt v3, v4, :cond_4

    const/16 v19, 0x1

    goto :goto_3

    :cond_4
    const/16 v19, 0x0

    :goto_3
    if-eqz v19, :cond_5

    .line 584
    move/from16 v18, v0

    .end local v0    # "x":I
    .local v18, "x":I
    move-object/from16 v0, p0

    move-object v4, v1

    move/from16 v19, v2

    .end local v1    # "entity":[B
    .end local v2    # "kind":I
    .local v4, "entity":[B
    .local v19, "kind":I
    move-wide v1, v14

    move/from16 v20, v3

    .end local v3    # "y":I
    .local v20, "y":I
    move-object v3, v4

    move-object v7, v4

    .end local v4    # "entity":[B
    .local v7, "entity":[B
    move/from16 v4, p1

    move/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->parseActor(J[BII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 583
    .end local v7    # "entity":[B
    .end local v18    # "x":I
    .end local v19    # "kind":I
    .end local v20    # "y":I
    .restart local v0    # "x":I
    .restart local v1    # "entity":[B
    .restart local v2    # "kind":I
    .restart local v3    # "y":I
    :cond_5
    move/from16 v18, v0

    move-object v7, v1

    move/from16 v19, v2

    move/from16 v20, v3

    .end local v0    # "x":I
    .end local v1    # "entity":[B
    .end local v2    # "kind":I
    .end local v3    # "y":I
    .restart local v7    # "entity":[B
    .restart local v18    # "x":I
    .restart local v19    # "kind":I
    .restart local v20    # "y":I
    goto :goto_4

    .line 582
    .end local v7    # "entity":[B
    .end local v18    # "x":I
    .end local v19    # "kind":I
    .end local v20    # "y":I
    .restart local v0    # "x":I
    .restart local v1    # "entity":[B
    .restart local v2    # "kind":I
    .restart local v3    # "y":I
    :cond_6
    move/from16 v18, v0

    move-object v7, v1

    move/from16 v19, v2

    move/from16 v20, v3

    .line 586
    .end local v0    # "x":I
    .end local v1    # "entity":[B
    .end local v2    # "kind":I
    .end local v3    # "y":I
    .restart local v7    # "entity":[B
    .restart local v18    # "x":I
    .restart local v19    # "kind":I
    .restart local v20    # "y":I
    :goto_4
    const/4 v0, 0x4

    invoke-direct {v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v14

    move-object/from16 v7, p5

    .end local v7    # "entity":[B
    .end local v16    # "flags":I
    .end local v17    # "drawMode":I
    .end local v18    # "x":I
    .end local v19    # "kind":I
    .end local v20    # "y":I
    goto/16 :goto_0

    .line 588
    :cond_7
    :goto_5
    nop

    .line 574
    .end local v12    # "$this$readObjects_u24lambda_u2429":Ljava/util/List;
    .end local v13    # "$i$a$-buildList-MinishCapMemoryReader$readObjects$1":I
    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 588
    nop

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1045
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1046
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1047
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1048
    .local v5, "e$iv":Ljava/lang/Object;
    move-object v7, v5

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v7, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/4 v11, 0x0

    .line 588
    .local v11, "$i$a$-distinctBy-MinishCapMemoryReader$readObjects$2":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v11

    .end local v7    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v11    # "$i$a$-distinctBy-MinishCapMemoryReader$readObjects$2":I
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 1048
    nop

    .line 1049
    .local v7, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    .line 1050
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1052
    .end local v5    # "e$iv":Ljava/lang/Object;
    .end local v7    # "key$iv":Ljava/lang/Object;
    :cond_9
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 574
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    return-object v0
.end method

.method private final readRoomCollectibleDefinitions([B)Ljava/util/List;
    .locals 19
    .param p1, "propertyPointers"    # [B
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;",
            ">;"
        }
    .end annotation

    .line 406
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 407
    :cond_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 408
    nop

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1004
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v2

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1005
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

    .line 1006
    .local v10, "item$iv$iv":I
    move v11, v10

    .local v11, "it":I
    const/4 v12, 0x0

    .line 408
    .local v12, "$i$a$-map-MinishCapMemoryReader$readRoomCollectibleDefinitions$pointers$1":I
    mul-int/lit8 v13, v11, 0x4

    invoke-direct {v0, v1, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v11

    .end local v11    # "it":I
    .end local v12    # "$i$a$-map-MinishCapMemoryReader$readRoomCollectibleDefinitions$pointers$1":I
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 1006
    invoke-interface {v5, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1007
    .end local v10    # "item$iv$iv":I
    :cond_1
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 1004
    nop

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    check-cast v5, Ljava/lang/Iterable;

    .line 409
    move-object v2, v5

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1008
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v2

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1009
    .local v8, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .local v11, "it":J
    const/4 v13, 0x0

    .line 409
    .local v13, "$i$a$-filter-MinishCapMemoryReader$readRoomCollectibleDefinitions$pointers$2":I
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ROM_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v14}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v15

    invoke-virtual {v14}, Lkotlin/ranges/LongRange;->getLast()J

    move-result-wide v17

    cmp-long v14, v11, v17

    if-gtz v14, :cond_3

    cmp-long v14, v15, v11

    if-gtz v14, :cond_3

    const/4 v14, 0x1

    goto :goto_2

    :cond_3
    move v14, v3

    .line 1009
    .end local v11    # "it":J
    .end local v13    # "$i$a$-filter-MinishCapMemoryReader$readRoomCollectibleDefinitions$pointers$2":I
    :goto_2
    if-eqz v14, :cond_2

    invoke-interface {v5, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1010
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$filterTo":I
    move-object v3, v5

    check-cast v3, Ljava/util/List;

    .line 1008
    nop

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 410
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    .line 407
    nop

    .line 411
    .local v2, "pointers":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$filterNot$iv":Ljava/lang/Iterable;
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredCollectibleLists:Ljava/util/HashMap;

    const/4 v5, 0x0

    .line 1011
    .local v5, "$i$f$filterNot":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .local v8, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1012
    .local v9, "$i$f$filterNotTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_5
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Long;

    .local v12, "p0":Ljava/lang/Long;
    const/4 v13, 0x0

    .local v13, "$i$f$readRoomCollectibleDefinitions$stub_for_inlining":I
    const/4 v14, 0x0

    .line 411
    .local v14, "$i$a$-filterNot-MinishCapMemoryReader$readRoomCollectibleDefinitions$missing$1":I
    invoke-virtual {v4, v12}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    .line 1012
    .end local v12    # "p0":Ljava/lang/Long;
    .end local v13    # "$i$f$readRoomCollectibleDefinitions$stub_for_inlining":I
    .end local v14    # "$i$a$-filterNot-MinishCapMemoryReader$readRoomCollectibleDefinitions$missing$1":I
    if-nez v12, :cond_5

    invoke-interface {v7, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1013
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterNotTo":I
    move-object v4, v7

    check-cast v4, Ljava/util/List;

    .line 1011
    nop

    .line 411
    .end local v3    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterNot":I
    move-object v3, v4

    .line 412
    .local v3, "missing":Ljava/util/List;
    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_b

    .line 413
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1014
    .local v5, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v4, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v8, v6}, Ljava/util/ArrayList;-><init>(I)V

    move-object v6, v8

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v4

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 1015
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 1016
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/Long;

    .local v12, "it":Ljava/lang/Long;
    const/4 v13, 0x0

    .line 413
    .local v13, "$i$a$-map-MinishCapMemoryReader$readRoomCollectibleDefinitions$replies$1":I
    const/16 v14, 0x800

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    .line 1016
    .end local v12    # "it":Ljava/lang/Long;
    .end local v13    # "$i$a$-map-MinishCapMemoryReader$readRoomCollectibleDefinitions$replies$1":I
    invoke-interface {v6, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1017
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    move-object v8, v6

    check-cast v8, Ljava/util/List;

    .line 1014
    nop

    .line 413
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$map":I
    const/4 v11, 0x2

    const/4 v12, 0x0

    const-wide/16 v9, 0x0

    invoke-static/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    .line 414
    .local v4, "replies":Ljava/util/Map;
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1018
    .local v6, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/lang/Long;

    .local v9, "pointer":Ljava/lang/Long;
    const/4 v10, 0x0

    .line 415
    .local v10, "$i$a$-forEach-MinishCapMemoryReader$readRoomCollectibleDefinitions$1":I
    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    if-eqz v11, :cond_9

    .local v11, "bytes":[B
    const/4 v12, 0x0

    .line 416
    .local v12, "$i$a$-let-MinishCapMemoryReader$readRoomCollectibleDefinitions$1$1":I
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    invoke-direct {v0, v13, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->parseEntityList(J[B)Ljava/util/List;

    move-result-object v13

    if-eqz v13, :cond_8

    .line 962
    .local v13, "it":Ljava/util/List;
    const/4 v14, 0x0

    .line 416
    .local v14, "$i$a$-let-MinishCapMemoryReader$readRoomCollectibleDefinitions$1$1$1":I
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredCollectibleLists:Ljava/util/HashMap;

    check-cast v15, Ljava/util/Map;

    invoke-interface {v15, v9, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    .end local v13    # "it":Ljava/util/List;
    .end local v14    # "$i$a$-let-MinishCapMemoryReader$readRoomCollectibleDefinitions$1$1$1":I
    :cond_8
    nop

    .line 415
    .end local v11    # "bytes":[B
    .end local v12    # "$i$a$-let-MinishCapMemoryReader$readRoomCollectibleDefinitions$1$1":I
    nop

    .line 418
    :cond_9
    nop

    .line 1018
    .end local v9    # "pointer":Ljava/lang/Long;
    .end local v10    # "$i$a$-forEach-MinishCapMemoryReader$readRoomCollectibleDefinitions$1":I
    nop

    .end local v8    # "element$iv":Ljava/lang/Object;
    goto :goto_5

    .line 1019
    :cond_a
    nop

    .line 420
    .end local v4    # "replies":Ljava/util/Map;
    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    :cond_b
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1020
    .local v5, "$i$f$flatMap":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v4

    .local v7, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1021
    .local v8, "$i$f$flatMapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1022
    .local v10, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .local v11, "it":J
    const/4 v13, 0x0

    .line 420
    .local v13, "$i$a$-flatMap-MinishCapMemoryReader$readRoomCollectibleDefinitions$2":I
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->authoredCollectibleLists:Ljava/util/HashMap;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/List;

    if-nez v14, :cond_c

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v14

    :cond_c
    check-cast v14, Ljava/lang/Iterable;

    .line 1022
    .end local v11    # "it":J
    .end local v13    # "$i$a$-flatMap-MinishCapMemoryReader$readRoomCollectibleDefinitions$2":I
    move-object v11, v14

    .line 1023
    .local v11, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v6, v11}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    goto :goto_6

    .line 1025
    .end local v10    # "element$iv$iv":Ljava/lang/Object;
    .end local v11    # "list$iv$iv":Ljava/lang/Iterable;
    :cond_d
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$flatMapTo":I
    check-cast v6, Ljava/util/List;

    .line 1020
    nop

    .line 420
    .end local v4    # "$this$flatMap$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$flatMap":I
    return-object v6
.end method

.method private final rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 1

    .line 312
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->resetReadiness()V

    .line 313
    const/4 v0, 0x0

    return-object v0
.end method

.method private final resetReadiness()V
    .locals 1

    .line 306
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyRoom:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;

    .line 307
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyTick:I

    .line 308
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->consecutiveReadyFrames:I

    .line 309
    return-void
.end method

.method private final s16([BI)I
    .locals 1
    .param p1, "$this$s16"    # [B
    .param p2, "offset"    # I

    .line 870
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v0

    int-to-short v0, v0

    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 869
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 5
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 871
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v0

    int-to-long v0, v0

    add-int/lit8 v2, p2, 0x2

    invoke-direct {p0, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 868
    and-int/lit16 v0, p1, 0xff

    return v0
.end method

.method private final windcrestUnlocked(ILjava/lang/Long;)Z
    .locals 7
    .param p1, "crest"    # I
    .param p2, "windcrests"    # Ljava/lang/Long;

    .line 530
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/16 v2, 0x8

    if-ge p1, v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_3

    if-nez p2, :cond_1

    goto :goto_2

    .line 531
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    add-int/lit8 v4, p1, 0x18

    const-wide/16 v5, 0x1

    shl-long v4, v5, v4

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    return v0

    .line 530
    :cond_3
    :goto_2
    return v1
.end method


# virtual methods
.method public final headerMatches()Ljava/lang/Boolean;
    .locals 6

    .line 134
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 135
    .local v0, "bytes":[B
    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v3, 0x2

    new-array v3, v3, [C

    fill-array-data v3, :array_0

    invoke-static {v5, v3}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v3

    .line 136
    .local v3, "title":Ljava/lang/String;
    const/16 v4, 0x10

    invoke-static {v0, v2, v4}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v5

    .line 137
    .local v2, "code":Ljava/lang/String;
    const-string v4, "GBAZELDA MC"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "BZME"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 138
    const/16 v4, 0x12

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x96

    if-ne v4, v5, :cond_1

    const/16 v4, 0x1c

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    if-nez v4, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 137
    return-object v1

    nop

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method

.method public final read(Ljava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;
    .locals 105
    .param p1, "snapshot"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;"
        }
    .end annotation

    .line 166
    move-object/from16 v15, p0

    if-nez p1, :cond_0

    iget-object v0, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->snapshotRequests()Ljava/util/List;

    move-result-object v1

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Ljava/util/List;JILjava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object/from16 v0, p1

    :goto_0
    move-object v14, v0

    .line 167
    .local v14, "fixed":Ljava/util/Map;
    const-wide/32 v0, 0x3000bf0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    :cond_1
    move-object v12, v0

    .line 173
    .local v12, "room":[B
    const-wide/32 v0, 0x3001000

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, [B

    .line 174
    .local v11, "main":[B
    const-wide/32 v0, 0x3000fd0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, [B

    .line 175
    .local v10, "fade":[B
    array-length v0, v12

    const/16 v1, 0x22

    const/4 v6, 0x0

    if-lt v0, v1, :cond_3c

    if-eqz v11, :cond_3c

    array-length v0, v11

    const/16 v1, 0xe

    if-lt v0, v1, :cond_3c

    if-eqz v10, :cond_3c

    array-length v0, v10

    const/4 v7, 0x1

    const/4 v9, 0x0

    if-nez v0, :cond_2

    move v0, v7

    goto :goto_1

    :cond_2
    move v0, v9

    :goto_1
    if-eqz v0, :cond_3

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    goto/16 :goto_24

    .line 179
    :cond_3
    const/4 v8, 0x4

    aget-byte v0, v11, v8

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_5

    aget-byte v0, v11, v8

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    if-ne v0, v1, :cond_4

    goto :goto_2

    :cond_4
    move v0, v9

    goto :goto_3

    :cond_5
    :goto_2
    move v0, v7

    :goto_3
    move/from16 v32, v0

    .line 180
    .local v32, "safeSubstate":Z
    invoke-direct {v15, v12, v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v0

    if-nez v0, :cond_3b

    aget-byte v0, v11, v2

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    if-ne v0, v2, :cond_3b

    const/4 v0, 0x3

    aget-byte v3, v11, v0

    invoke-direct {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    if-ne v3, v2, :cond_3b

    .line 181
    if-eqz v32, :cond_3a

    aget-byte v3, v10, v9

    invoke-direct {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v3

    if-eqz v3, :cond_6

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    goto/16 :goto_23

    .line 185
    :cond_6
    aget-byte v3, v12, v8

    invoke-direct {v15, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v5

    .line 186
    .local v5, "area":I
    aget-byte v1, v12, v1

    invoke-direct {v15, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v4

    .line 187
    .local v4, "roomId":I
    const/4 v1, 0x6

    invoke-direct {v15, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v50

    .line 188
    .local v50, "originX":I
    const/16 v3, 0x8

    invoke-direct {v15, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v51

    .line 189
    .local v51, "originY":I
    const/16 v1, 0x1e

    invoke-direct {v15, v12, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v1

    .line 190
    .local v1, "width":I
    const/16 v13, 0x20

    invoke-direct {v15, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v13

    .line 191
    .local v13, "height":I
    if-ltz v5, :cond_7

    const/16 v8, 0x90

    if-ge v5, v8, :cond_7

    move v8, v7

    goto :goto_4

    :cond_7
    move v8, v9

    :goto_4
    if-eqz v8, :cond_39

    const/16 v8, 0x40

    if-ltz v4, :cond_8

    if-ge v4, v8, :cond_8

    move/from16 v16, v7

    goto :goto_5

    :cond_8
    move/from16 v16, v9

    :goto_5
    if-eqz v16, :cond_39

    const/16 v9, 0x401

    const/16 v8, 0x10

    if-gt v8, v1, :cond_9

    if-ge v1, v9, :cond_9

    move/from16 v16, v7

    goto :goto_6

    :cond_9
    const/16 v16, 0x0

    :goto_6
    if-eqz v16, :cond_39

    if-gt v8, v13, :cond_a

    if-ge v13, v9, :cond_a

    move v9, v7

    goto :goto_7

    :cond_a
    const/4 v9, 0x0

    :goto_7
    if-eqz v9, :cond_39

    .line 192
    and-int/lit8 v9, v1, 0xf

    if-nez v9, :cond_38

    and-int/lit8 v9, v13, 0xf

    if-eqz v9, :cond_b

    move/from16 v60, v4

    move/from16 v61, v5

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move v12, v13

    move-object/from16 v70, v14

    move v11, v1

    goto/16 :goto_22

    .line 194
    :cond_b
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;

    move-object/from16 v16, v9

    move/from16 v17, v5

    move/from16 v18, v4

    move/from16 v19, v50

    move/from16 v20, v51

    move/from16 v21, v1

    move/from16 v22, v13

    invoke-direct/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;-><init>(IIIIII)V

    .line 195
    .local v9, "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    const/16 v3, 0xc

    invoke-direct {v15, v11, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v0

    .line 196
    .local v0, "tick":I
    iget-object v3, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyRoom:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 197
    iput-object v9, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyRoom:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;

    .line 198
    iput v0, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyTick:I

    .line 199
    iput v7, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->consecutiveReadyFrames:I

    .line 200
    return-object v6

    .line 202
    :cond_c
    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyTick:I

    if-eq v0, v3, :cond_d

    .line 203
    iput v0, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readyTick:I

    .line 204
    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->consecutiveReadyFrames:I

    add-int/2addr v3, v7

    iput v3, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->consecutiveReadyFrames:I

    .line 206
    :cond_d
    iget v3, v15, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->consecutiveReadyFrames:I

    if-ge v3, v2, :cond_e

    return-object v6

    .line 211
    :cond_e
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v2}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v14, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-nez v2, :cond_f

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v2

    return-object v2

    :cond_f
    move-object v3, v2

    .line 212
    .local v3, "entityPool":[B
    const-wide/32 v19, 0x3003d70

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v14, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-nez v2, :cond_10

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v2

    return-object v2

    :cond_10
    move/from16 v52, v13

    .end local v13    # "height":I
    .local v52, "height":I
    move-object v13, v2

    .line 213
    .local v13, "lists":[B
    const-wide/32 v6, 0x3001160

    invoke-direct {v15, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->entityAt(J[B)[B

    move-result-object v2

    if-nez v2, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v2

    return-object v2

    :cond_11
    move-object v7, v2

    .line 214
    .local v7, "player":[B
    const/16 v2, 0x2e

    invoke-direct {v15, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v6

    .line 215
    .local v6, "playerWorldX":I
    const/16 v2, 0x32

    invoke-direct {v15, v7, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v2

    .line 216
    .local v2, "playerWorldY":I
    aget-byte v8, v7, v8

    invoke-direct {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v53

    .line 217
    .local v53, "playerFlags":I
    const/16 v8, 0x18

    aget-byte v8, v7, v8

    invoke-direct {v15, v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v8

    const/16 v17, 0x3

    and-int/lit8 v54, v8, 0x3

    .line 224
    .local v54, "playerDrawMode":I
    move/from16 v16, v0

    const/16 v8, 0x8

    .end local v0    # "tick":I
    .local v16, "tick":I
    aget-byte v0, v7, v8

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    const/4 v8, 0x1

    if-ne v0, v8, :cond_37

    const/16 v0, 0x9

    aget-byte v0, v7, v0

    invoke-direct {v15, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v0

    if-nez v0, :cond_37

    .line 225
    if-eqz v54, :cond_36

    and-int/lit8 v0, v53, 0x10

    if-nez v0, :cond_36

    .line 226
    add-int/lit8 v0, v50, -0x40

    add-int v20, v50, v1

    const/16 v21, 0x40

    add-int/lit8 v8, v20, 0x40

    if-gt v6, v8, :cond_12

    if-gt v0, v6, :cond_12

    const/4 v0, 0x1

    goto :goto_8

    :cond_12
    const/4 v0, 0x0

    :goto_8
    if-eqz v0, :cond_35

    .line 227
    add-int/lit8 v0, v51, -0x40

    move/from16 v8, v52

    .end local v52    # "height":I
    .local v8, "height":I
    add-int v20, v51, v8

    move/from16 v22, v1

    const/16 v21, 0x40

    .end local v1    # "width":I
    .local v22, "width":I
    add-int/lit8 v1, v20, 0x40

    if-gt v2, v1, :cond_13

    if-gt v0, v2, :cond_13

    const/4 v0, 0x1

    goto :goto_9

    :cond_13
    const/4 v0, 0x0

    :goto_9
    if-nez v0, :cond_14

    move/from16 v56, v2

    move-object/from16 v57, v3

    move/from16 v60, v4

    move/from16 v61, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v70, v14

    move/from16 v52, v16

    move/from16 v11, v22

    move-object/from16 v16, v12

    move v12, v8

    goto/16 :goto_21

    .line 230
    :cond_14
    const-wide/32 v20, 0x3001160

    move/from16 v52, v16

    .end local v16    # "tick":I
    .local v52, "tick":I
    move-object/from16 v0, p0

    move/from16 v56, v2

    move/from16 v55, v22

    .end local v2    # "playerWorldY":I
    .end local v22    # "width":I
    .local v55, "width":I
    .local v56, "playerWorldY":I
    move-wide/from16 v1, v20

    move-object/from16 v57, v3

    .end local v3    # "entityPool":[B
    .local v57, "entityPool":[B
    move-object v3, v7

    move/from16 v60, v4

    .end local v4    # "roomId":I
    .local v60, "roomId":I
    move/from16 v4, v50

    move/from16 v61, v5

    .end local v5    # "area":I
    .local v61, "area":I
    move/from16 v5, v51

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->parseActor(J[BII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v62

    .line 231
    .local v62, "playerActor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const-wide/32 v0, 0x2033a94

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-nez v0, :cond_15

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    :cond_15
    move-object v5, v0

    .line 232
    .local v5, "areaData":[B
    const/4 v0, 0x0

    invoke-direct {v15, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v4

    .line 233
    .local v4, "localFlagOffset":I
    if-ltz v4, :cond_16

    const/16 v0, 0xa81

    if-ge v4, v0, :cond_16

    const/4 v0, 0x1

    goto :goto_a

    :cond_16
    const/4 v0, 0x0

    :goto_a
    if-nez v0, :cond_17

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 237
    :cond_17
    const-wide/32 v0, 0x2002a48

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 238
    if-eqz v0, :cond_34

    .line 237
    nop

    .line 238
    move-object v1, v0

    .line 962
    .local v1, "it":[B
    const/4 v2, 0x0

    .line 238
    .local v2, "$i$a$-takeIf-MinishCapMemoryReader$read$globalProgressBytes$1":I
    array-length v3, v1

    if-nez v3, :cond_18

    const/4 v3, 0x1

    goto :goto_b

    :cond_18
    const/4 v3, 0x0

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-takeIf-MinishCapMemoryReader$read$globalProgressBytes$1":I
    :goto_b
    if-nez v3, :cond_19

    goto :goto_c

    :cond_19
    const/4 v0, 0x0

    .line 237
    :goto_c
    if-eqz v0, :cond_33

    move-object/from16 v63, v0

    .line 239
    .local v63, "globalProgressBytes":[B
    const-wide/32 v0, 0x20343bc

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 240
    if-eqz v0, :cond_32

    .line 239
    nop

    .line 240
    move-object v1, v0

    .line 962
    .restart local v1    # "it":[B
    const/4 v2, 0x0

    .line 240
    .local v2, "$i$a$-takeIf-MinishCapMemoryReader$read$roomPropertyPointers$1":I
    array-length v3, v1

    move-object/from16 v16, v0

    const/16 v0, 0x8

    if-lt v3, v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_d

    :cond_1a
    const/4 v0, 0x0

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-takeIf-MinishCapMemoryReader$read$roomPropertyPointers$1":I
    :goto_d
    if-eqz v0, :cond_1b

    move-object/from16 v21, v16

    goto :goto_e

    :cond_1b
    const/16 v21, 0x0

    .line 239
    :goto_e
    if-eqz v21, :cond_31

    .line 241
    .local v21, "roomPropertyPointers":[B
    const-wide/32 v0, 0x2034364

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 242
    if-eqz v0, :cond_30

    .line 241
    nop

    .line 242
    move-object v1, v0

    .line 962
    .restart local v1    # "it":[B
    const/4 v2, 0x0

    .line 242
    .local v2, "$i$a$-takeIf-MinishCapMemoryReader$read$roomFlags$1":I
    array-length v3, v1

    move-object/from16 v16, v0

    const/16 v0, 0x34

    if-lt v3, v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_f

    :cond_1c
    const/4 v0, 0x0

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-takeIf-MinishCapMemoryReader$read$roomFlags$1":I
    :goto_f
    if-eqz v0, :cond_1d

    move-object/from16 v23, v16

    goto :goto_10

    :cond_1d
    const/16 v23, 0x0

    .line 241
    :goto_10
    if-eqz v23, :cond_2f

    .line 243
    .local v23, "roomFlags":[B
    const-wide/32 v0, 0x2002a80

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 244
    if-eqz v0, :cond_2e

    .line 243
    nop

    .line 244
    move-object v1, v0

    .line 962
    .restart local v1    # "it":[B
    const/4 v2, 0x0

    .line 244
    .local v2, "$i$a$-takeIf-MinishCapMemoryReader$read$windcrestBytes$1":I
    array-length v3, v1

    move-object/from16 v16, v0

    const/4 v0, 0x4

    if-lt v3, v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_11

    :cond_1e
    const/4 v0, 0x0

    .end local v1    # "it":[B
    .end local v2    # "$i$a$-takeIf-MinishCapMemoryReader$read$windcrestBytes$1":I
    :goto_11
    if-eqz v0, :cond_1f

    goto :goto_12

    :cond_1f
    const/16 v16, 0x0

    .line 243
    :goto_12
    if-eqz v16, :cond_2d

    move-object/from16 v3, v16

    .line 245
    .local v3, "windcrestBytes":[B
    const-wide/32 v0, 0x2002c9c

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 246
    if-eqz v0, :cond_2c

    .line 245
    nop

    .line 246
    move-object v1, v0

    .line 962
    .restart local v1    # "it":[B
    const/4 v2, 0x0

    .line 246
    .local v2, "$i$a$-takeIf-MinishCapMemoryReader$read$saveFlags$1":I
    move-object/from16 v16, v0

    array-length v0, v1

    move-object/from16 v17, v1

    .end local v1    # "it":[B
    .local v17, "it":[B
    const/16 v1, 0x200

    if-lt v0, v1, :cond_20

    const/4 v0, 0x1

    goto :goto_13

    :cond_20
    const/4 v0, 0x0

    .end local v2    # "$i$a$-takeIf-MinishCapMemoryReader$read$saveFlags$1":I
    .end local v17    # "it":[B
    :goto_13
    if-eqz v0, :cond_21

    move-object/from16 v22, v16

    goto :goto_14

    :cond_21
    const/16 v22, 0x0

    .line 245
    :goto_14
    if-eqz v22, :cond_2b

    .line 247
    .local v22, "saveFlags":[B
    const-wide/32 v0, 0x2017654

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 248
    if-eqz v0, :cond_2a

    .line 247
    nop

    .line 248
    move-object v1, v0

    .line 962
    .restart local v1    # "it":[B
    const/4 v2, 0x0

    .line 248
    .local v2, "$i$a$-takeIf-MinishCapMemoryReader$read$currentRoomProperties$1":I
    move-object/from16 v16, v0

    array-length v0, v1

    move-object/from16 v17, v1

    const/4 v1, 0x4

    .end local v1    # "it":[B
    .restart local v17    # "it":[B
    if-lt v0, v1, :cond_22

    const/16 v26, 0x1

    goto :goto_15

    :cond_22
    const/16 v26, 0x0

    .end local v2    # "$i$a$-takeIf-MinishCapMemoryReader$read$currentRoomProperties$1":I
    .end local v17    # "it":[B
    :goto_15
    if-eqz v26, :cond_23

    move-object/from16 v30, v16

    goto :goto_16

    :cond_23
    const/16 v30, 0x0

    .line 247
    :goto_16
    if-eqz v30, :cond_29

    .line 249
    .local v30, "currentRoomProperties":[B
    const/4 v0, 0x0

    aget-byte v2, v63, v0

    invoke-direct {v15, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v59

    .line 251
    .local v59, "globalProgress":I
    nop

    .line 252
    nop

    .line 253
    nop

    .line 254
    nop

    .line 255
    nop

    .line 256
    const/16 v2, 0xa

    invoke-direct {v15, v12, v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v16

    .line 257
    move/from16 v17, v4

    const/16 v4, 0xc

    .end local v4    # "localFlagOffset":I
    .local v17, "localFlagOffset":I
    invoke-direct {v15, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v18

    .line 258
    nop

    .line 259
    nop

    .line 251
    move/from16 v58, v6

    .end local v6    # "playerWorldX":I
    .local v58, "playerWorldX":I
    move-object/from16 v6, p0

    move-object/from16 v64, v7

    .end local v7    # "player":[B
    .local v64, "player":[B
    move/from16 v7, v50

    move/from16 v19, v1

    move v1, v8

    .end local v8    # "height":I
    .local v1, "height":I
    move/from16 v8, v51

    move-object/from16 v65, v9

    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .local v65, "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    move/from16 v9, v55

    move-object/from16 v66, v10

    .end local v10    # "fade":[B
    .local v66, "fade":[B
    move v10, v1

    move-object/from16 v67, v11

    .end local v11    # "main":[B
    .local v67, "main":[B
    move/from16 v11, v16

    move-object/from16 v68, v12

    .end local v12    # "room":[B
    .local v68, "room":[B
    move/from16 v12, v18

    move-object v4, v14

    .end local v14    # "fixed":Ljava/util/Map;
    .local v4, "fixed":Ljava/util/Map;
    move-object/from16 v14, v57

    invoke-direct/range {v6 .. v14}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readActors(IIIIII[B[B)Ljava/util/List;

    move-result-object v8

    .line 261
    .local v8, "activeActors":Ljava/util/List;
    nop

    .line 262
    nop

    .line 263
    nop

    .line 264
    aget-byte v6, v5, v19

    invoke-direct {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u8(B)I

    move-result v6

    and-int/lit16 v6, v6, 0x80

    .line 265
    invoke-static/range {v59 .. v59}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 266
    const-wide/32 v9, 0x2033290

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 267
    const-wide/32 v10, 0x2031ec0

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [B

    .line 268
    nop

    .line 261
    move v11, v0

    move-object/from16 v0, p0

    move v12, v1

    .end local v1    # "height":I
    .local v12, "height":I
    move/from16 v1, v55

    move v14, v2

    move v2, v12

    move-object/from16 v69, v3

    .end local v3    # "windcrestBytes":[B
    .local v69, "windcrestBytes":[B
    move v3, v6

    move-object/from16 v70, v4

    move/from16 v71, v17

    const/16 v6, 0xc

    .end local v4    # "fixed":Ljava/util/Map;
    .end local v17    # "localFlagOffset":I
    .local v70, "fixed":Ljava/util/Map;
    .local v71, "localFlagOffset":I
    move-object v4, v7

    move-object/from16 v72, v5

    .end local v5    # "areaData":[B
    .local v72, "areaData":[B
    move-object v5, v9

    move v9, v6

    move-object v6, v10

    move-object v7, v8

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readDelayedActors(IIILjava/lang/Integer;[B[BLjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    move-result-object v10

    .line 270
    .local v10, "delayed":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;
    move-object v0, v8

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 963
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 964
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_17
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_26

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 965
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v7, "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v16, 0x0

    .line 271
    .local v16, "$i$a$-map-MinishCapMemoryReader$read$actorsWithDelayedIdentity$1":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->getActiveMetadata()Ljava/util/Map;

    move-result-object v9

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v9, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    if-eqz v9, :cond_25

    .local v9, "record":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
    const/4 v14, 0x0

    .line 272
    .local v14, "$i$a$-let-MinishCapMemoryReader$read$actorsWithDelayedIdentity$1$1":I
    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getIndex()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v100

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->getTimer()I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v101

    const v102, 0xffffff

    const/16 v103, 0x0

    const-wide/16 v74, 0x0

    const/16 v76, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    const/16 v79, 0x0

    const/16 v80, 0x0

    const/16 v81, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const/16 v84, 0x0

    const/16 v85, 0x0

    const/16 v86, 0x0

    const/16 v87, 0x0

    const/16 v88, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const/16 v92, 0x0

    const-wide/16 v93, 0x0

    const/16 v95, 0x0

    const/16 v96, 0x0

    const/16 v97, 0x0

    const/16 v98, 0x0

    const/16 v99, 0x0

    move-object/from16 v73, v7

    invoke-static/range {v73 .. v103}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;JIIIIIIIIIZZIIIIZIJIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;ZILjava/lang/Integer;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    move-result-object v9

    .line 271
    .end local v9    # "record":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
    .end local v14    # "$i$a$-let-MinishCapMemoryReader$read$actorsWithDelayedIdentity$1$1":I
    if-nez v9, :cond_24

    goto :goto_18

    :cond_24
    move-object v7, v9

    goto :goto_19

    .line 273
    :cond_25
    :goto_18
    nop

    .line 965
    .end local v7    # "actor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v16    # "$i$a$-map-MinishCapMemoryReader$read$actorsWithDelayedIdentity$1":I
    :goto_19
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v9, 0xc

    const/16 v14, 0xa

    goto :goto_17

    .line 966
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_26
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 963
    nop

    .line 270
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    move-object v9, v2

    .line 275
    .local v9, "actorsWithDelayedIdentity":Ljava/util/List;
    move-object/from16 v14, v69

    .end local v69    # "windcrestBytes":[B
    .local v14, "windcrestBytes":[B
    invoke-direct {v15, v14, v11}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u32([BI)J

    move-result-wide v73

    .line 276
    .local v73, "windcrests":J
    nop

    .line 277
    invoke-static/range {v73 .. v74}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 276
    move-object/from16 v0, p0

    move/from16 v1, v50

    move/from16 v2, v51

    move/from16 v3, v55

    move v4, v12

    move-object v5, v13

    move-object/from16 v6, v57

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readCollectibles(IIII[B[BLjava/lang/Long;)Ljava/util/List;

    move-result-object v7

    .line 279
    .local v7, "liveCollectibles":Ljava/util/List;
    nop

    .line 280
    nop

    .line 281
    nop

    .line 282
    nop

    .line 283
    nop

    .line 284
    nop

    .line 285
    nop

    .line 286
    nop

    .line 287
    nop

    .line 288
    invoke-static/range {v73 .. v74}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v24

    .line 289
    invoke-static/range {v59 .. v59}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    .line 279
    move-object v6, v15

    move-object/from16 v15, p0

    move/from16 v16, v61

    move/from16 v17, v60

    move/from16 v18, v55

    move/from16 v19, v12

    move/from16 v20, v71

    invoke-direct/range {v15 .. v25}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readAuthoredCollectibles(IIIII[B[B[BLjava/lang/Long;Ljava/lang/Integer;)Ljava/util/List;

    move-result-object v15

    .line 292
    .local v15, "authoredCollectibles":Ljava/util/List;
    nop

    .line 293
    move-object/from16 v5, v68

    const/16 v0, 0xa

    .end local v68    # "room":[B
    .local v5, "room":[B
    invoke-direct {v6, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v38

    const/16 v0, 0xc

    invoke-direct {v6, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->u16([BI)I

    move-result v39

    .line 294
    sub-int v0, v58, v50

    move/from16 v4, v55

    .end local v55    # "width":I
    .local v4, "width":I
    invoke-static {v0, v11, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v42

    .line 295
    sub-int v2, v56, v51

    invoke-static {v2, v11, v12}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v43

    .line 296
    nop

    .line 297
    move-object/from16 v26, p0

    move/from16 v27, v71

    move/from16 v28, v4

    move/from16 v29, v12

    move-object/from16 v31, v22

    invoke-direct/range {v26 .. v31}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readChests(III[B[B)Ljava/util/List;

    move-result-object v45

    .line 298
    invoke-direct {v6, v7, v15}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->mergeCollectibles(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v46

    .line 299
    move-object/from16 v0, p0

    move/from16 v2, v51

    move v3, v4

    move v11, v4

    .end local v4    # "width":I
    .local v11, "width":I
    move v4, v12

    move-object/from16 v16, v5

    .end local v5    # "room":[B
    .local v16, "room":[B
    move-object v5, v13

    move-object/from16 v6, v57

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->readObjects(IIII[B[B)Ljava/util/List;

    move-result-object v47

    .line 300
    move-object v0, v9

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->getDormant()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 967
    .local v1, "$i$f$distinctBy":I
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 968
    .local v2, "set$iv":Ljava/util/HashSet;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 969
    .local v3, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_27
    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_28

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 970
    .local v5, "e$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;

    .local v6, "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    const/16 v17, 0x0

    .line 300
    .local v17, "$i$a$-distinctBy-MinishCapMemoryReader$read$1":I
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;->getAddress()J

    move-result-wide v17

    .end local v6    # "it":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v17    # "$i$a$-distinctBy-MinishCapMemoryReader$read$1":I
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    .line 970
    nop

    .line 971
    .local v6, "key$iv":Ljava/lang/Object;
    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_27

    .line 972
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 974
    .end local v5    # "e$iv":Ljava/lang/Object;
    .end local v6    # "key$iv":Ljava/lang/Object;
    :cond_28
    move-object/from16 v48, v3

    check-cast v48, Ljava/util/List;

    .line 301
    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$distinctBy":I
    .end local v2    # "set$iv":Ljava/util/HashSet;
    .end local v3    # "list$iv":Ljava/util/ArrayList;
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->getComplete()Z

    move-result v49

    .line 292
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-object/from16 v33, v0

    move/from16 v34, v61

    move/from16 v35, v60

    move/from16 v36, v50

    move/from16 v37, v51

    move/from16 v40, v11

    move/from16 v41, v12

    move-object/from16 v44, v62

    invoke-direct/range {v33 .. v49}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;-><init>(IIIIIIIIIILcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)V

    return-object v0

    .line 247
    .end local v15    # "authoredCollectibles":Ljava/util/List;
    .end local v16    # "room":[B
    .end local v30    # "currentRoomProperties":[B
    .end local v58    # "playerWorldX":I
    .end local v59    # "globalProgress":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .end local v73    # "windcrests":J
    .local v3, "windcrestBytes":[B
    .local v4, "localFlagOffset":I
    .local v5, "areaData":[B
    .local v6, "playerWorldX":I
    .local v7, "player":[B
    .local v8, "height":I
    .local v9, "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .local v10, "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .local v14, "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_29
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move-object v14, v3

    move v12, v8

    .end local v3    # "windcrestBytes":[B
    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .local v14, "windcrestBytes":[B
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    goto :goto_1b

    .line 248
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v3    # "windcrestBytes":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .local v14, "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_2a
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move-object v14, v3

    move v12, v8

    .end local v3    # "windcrestBytes":[B
    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .local v14, "windcrestBytes":[B
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    :goto_1b
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 245
    .end local v16    # "room":[B
    .end local v22    # "saveFlags":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v3    # "windcrestBytes":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .local v14, "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_2b
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move-object v14, v3

    move v12, v8

    .end local v3    # "windcrestBytes":[B
    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .local v14, "windcrestBytes":[B
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    goto :goto_1c

    .line 246
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v3    # "windcrestBytes":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .local v14, "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_2c
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move-object v14, v3

    move v12, v8

    .end local v3    # "windcrestBytes":[B
    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .local v14, "windcrestBytes":[B
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    :goto_1c
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 243
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .local v14, "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_2d
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    goto :goto_1d

    .line 244
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_2e
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    :goto_1d
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 241
    .end local v16    # "room":[B
    .end local v23    # "roomFlags":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_2f
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    goto :goto_1e

    .line 242
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_30
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    :goto_1e
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 239
    .end local v16    # "room":[B
    .end local v21    # "roomPropertyPointers":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_31
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    goto :goto_1f

    .line 240
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_32
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    :goto_1f
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 237
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v63    # "globalProgressBytes":[B
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_33
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    goto :goto_20

    .line 238
    .end local v16    # "room":[B
    .end local v58    # "playerWorldX":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .restart local v4    # "localFlagOffset":I
    .restart local v5    # "areaData":[B
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v8    # "height":I
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .restart local v55    # "width":I
    :cond_34
    move/from16 v71, v4

    move-object/from16 v72, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    move/from16 v11, v55

    move v12, v8

    .end local v4    # "localFlagOffset":I
    .end local v5    # "areaData":[B
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v8    # "height":I
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .end local v55    # "width":I
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v58    # "playerWorldX":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    .restart local v71    # "localFlagOffset":I
    .restart local v72    # "areaData":[B
    :goto_20
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 226
    .end local v56    # "playerWorldY":I
    .end local v57    # "entityPool":[B
    .end local v58    # "playerWorldX":I
    .end local v60    # "roomId":I
    .end local v61    # "area":I
    .end local v62    # "playerActor":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .end local v71    # "localFlagOffset":I
    .end local v72    # "areaData":[B
    .local v1, "width":I
    .local v2, "playerWorldY":I
    .local v3, "entityPool":[B
    .local v4, "roomId":I
    .local v5, "area":I
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .local v16, "tick":I
    .local v52, "height":I
    :cond_35
    move/from16 v56, v2

    move-object/from16 v57, v3

    move/from16 v60, v4

    move/from16 v61, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v70, v14

    move v11, v1

    move/from16 v104, v16

    move-object/from16 v16, v12

    move/from16 v12, v52

    move/from16 v52, v104

    .end local v1    # "width":I
    .end local v2    # "playerWorldY":I
    .end local v3    # "entityPool":[B
    .end local v4    # "roomId":I
    .end local v5    # "area":I
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .local v11, "width":I
    .local v12, "height":I
    .local v16, "room":[B
    .local v52, "tick":I
    .restart local v56    # "playerWorldY":I
    .restart local v57    # "entityPool":[B
    .restart local v58    # "playerWorldX":I
    .restart local v60    # "roomId":I
    .restart local v61    # "area":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    goto :goto_21

    .line 225
    .end local v56    # "playerWorldY":I
    .end local v57    # "entityPool":[B
    .end local v58    # "playerWorldX":I
    .end local v60    # "roomId":I
    .end local v61    # "area":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v1    # "width":I
    .restart local v2    # "playerWorldY":I
    .restart local v3    # "entityPool":[B
    .restart local v4    # "roomId":I
    .restart local v5    # "area":I
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .local v16, "tick":I
    .local v52, "height":I
    :cond_36
    move/from16 v56, v2

    move-object/from16 v57, v3

    move/from16 v60, v4

    move/from16 v61, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v70, v14

    move v11, v1

    move/from16 v104, v16

    move-object/from16 v16, v12

    move/from16 v12, v52

    move/from16 v52, v104

    .end local v1    # "width":I
    .end local v2    # "playerWorldY":I
    .end local v3    # "entityPool":[B
    .end local v4    # "roomId":I
    .end local v5    # "area":I
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .local v11, "width":I
    .local v12, "height":I
    .local v16, "room":[B
    .local v52, "tick":I
    .restart local v56    # "playerWorldY":I
    .restart local v57    # "entityPool":[B
    .restart local v58    # "playerWorldX":I
    .restart local v60    # "roomId":I
    .restart local v61    # "area":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    goto :goto_21

    .line 224
    .end local v56    # "playerWorldY":I
    .end local v57    # "entityPool":[B
    .end local v58    # "playerWorldX":I
    .end local v60    # "roomId":I
    .end local v61    # "area":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v1    # "width":I
    .restart local v2    # "playerWorldY":I
    .restart local v3    # "entityPool":[B
    .restart local v4    # "roomId":I
    .restart local v5    # "area":I
    .restart local v6    # "playerWorldX":I
    .restart local v7    # "player":[B
    .restart local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    .local v16, "tick":I
    .local v52, "height":I
    :cond_37
    move/from16 v56, v2

    move-object/from16 v57, v3

    move/from16 v60, v4

    move/from16 v61, v5

    move/from16 v58, v6

    move-object/from16 v64, v7

    move-object/from16 v65, v9

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v70, v14

    move v11, v1

    move/from16 v104, v16

    move-object/from16 v16, v12

    move/from16 v12, v52

    move/from16 v52, v104

    .line 228
    .end local v1    # "width":I
    .end local v2    # "playerWorldY":I
    .end local v3    # "entityPool":[B
    .end local v4    # "roomId":I
    .end local v5    # "area":I
    .end local v6    # "playerWorldX":I
    .end local v7    # "player":[B
    .end local v9    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v10    # "fade":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .local v11, "width":I
    .local v12, "height":I
    .local v16, "room":[B
    .local v52, "tick":I
    .restart local v56    # "playerWorldY":I
    .restart local v57    # "entityPool":[B
    .restart local v58    # "playerWorldX":I
    .restart local v60    # "roomId":I
    .restart local v61    # "area":I
    .restart local v64    # "player":[B
    .restart local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    :goto_21
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 192
    .end local v16    # "room":[B
    .end local v52    # "tick":I
    .end local v53    # "playerFlags":I
    .end local v54    # "playerDrawMode":I
    .end local v56    # "playerWorldY":I
    .end local v57    # "entityPool":[B
    .end local v58    # "playerWorldX":I
    .end local v60    # "roomId":I
    .end local v61    # "area":I
    .end local v64    # "player":[B
    .end local v65    # "readiness":Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ReadyRoom;
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v1    # "width":I
    .restart local v4    # "roomId":I
    .restart local v5    # "area":I
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .local v13, "height":I
    .restart local v14    # "fixed":Ljava/util/Map;
    :cond_38
    move/from16 v60, v4

    move/from16 v61, v5

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move v12, v13

    move-object/from16 v70, v14

    move v11, v1

    .end local v1    # "width":I
    .end local v4    # "roomId":I
    .end local v5    # "area":I
    .end local v10    # "fade":[B
    .end local v13    # "height":I
    .end local v14    # "fixed":Ljava/util/Map;
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v60    # "roomId":I
    .restart local v61    # "area":I
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    goto :goto_22

    .line 191
    .end local v16    # "room":[B
    .end local v60    # "roomId":I
    .end local v61    # "area":I
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v1    # "width":I
    .restart local v4    # "roomId":I
    .restart local v5    # "area":I
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v13    # "height":I
    .restart local v14    # "fixed":Ljava/util/Map;
    :cond_39
    move/from16 v60, v4

    move/from16 v61, v5

    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move v12, v13

    move-object/from16 v70, v14

    move v11, v1

    .line 192
    .end local v1    # "width":I
    .end local v4    # "roomId":I
    .end local v5    # "area":I
    .end local v10    # "fade":[B
    .end local v13    # "height":I
    .end local v14    # "fixed":Ljava/util/Map;
    .local v11, "width":I
    .local v12, "height":I
    .restart local v16    # "room":[B
    .restart local v60    # "roomId":I
    .restart local v61    # "area":I
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    :goto_22
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->rejectLiveRead()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapLiveState;

    move-result-object v0

    return-object v0

    .line 181
    .end local v16    # "room":[B
    .end local v50    # "originX":I
    .end local v51    # "originY":I
    .end local v60    # "roomId":I
    .end local v61    # "area":I
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v10    # "fade":[B
    .local v11, "main":[B
    .local v12, "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    :cond_3a
    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    .end local v10    # "fade":[B
    .end local v11    # "main":[B
    .end local v12    # "room":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .restart local v16    # "room":[B
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    goto :goto_23

    .line 180
    .end local v16    # "room":[B
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v10    # "fade":[B
    .restart local v11    # "main":[B
    .restart local v12    # "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    :cond_3b
    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    .line 182
    .end local v10    # "fade":[B
    .end local v11    # "main":[B
    .end local v12    # "room":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .restart local v16    # "room":[B
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    :goto_23
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->resetReadiness()V

    .line 183
    const/4 v0, 0x0

    return-object v0

    .line 175
    .end local v16    # "room":[B
    .end local v32    # "safeSubstate":Z
    .end local v66    # "fade":[B
    .end local v67    # "main":[B
    .end local v70    # "fixed":Ljava/util/Map;
    .restart local v10    # "fade":[B
    .restart local v11    # "main":[B
    .restart local v12    # "room":[B
    .restart local v14    # "fixed":Ljava/util/Map;
    :cond_3c
    move-object/from16 v66, v10

    move-object/from16 v67, v11

    move-object/from16 v16, v12

    move-object/from16 v70, v14

    .line 176
    .end local v10    # "fade":[B
    .end local v11    # "main":[B
    .end local v12    # "room":[B
    .end local v14    # "fixed":Ljava/util/Map;
    .restart local v16    # "room":[B
    .restart local v66    # "fade":[B
    .restart local v67    # "main":[B
    .restart local v70    # "fixed":Ljava/util/Map;
    :goto_24
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->resetReadiness()V

    .line 177
    const/4 v0, 0x0

    return-object v0
.end method

.method public final snapshotRequests()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 143
    const/16 v0, 0xe

    new-array v1, v0, [Lkotlin/Pair;

    const-wide/32 v2, 0x3000bf0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/16 v3, 0x22

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 147
    const-wide/32 v2, 0x3001000

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x1

    .line 148
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 147
    aput-object v0, v1, v2

    .line 143
    nop

    .line 148
    const-wide/32 v4, 0x3000fd0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    .line 143
    nop

    .line 150
    const-wide/32 v4, 0x2033a94

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x3

    aput-object v0, v1, v4

    .line 143
    nop

    .line 151
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;->ENTITY_MEMORY:Lkotlin/ranges/LongRange;

    invoke-virtual {v0}, Lkotlin/ranges/LongRange;->getFirst()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v4, 0x2b10

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v4, 0x4

    .line 156
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 151
    aput-object v0, v1, v4

    .line 143
    nop

    .line 152
    const-wide/32 v6, 0x3003d70

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v4, 0x48

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v1, v2

    .line 143
    nop

    .line 153
    const-wide/32 v6, 0x2031ec0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v2, 0x1000

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    .line 143
    nop

    .line 154
    const-wide/32 v6, 0x2033290

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v2, 0x800

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v2, 0x7

    aput-object v0, v1, v2

    .line 143
    nop

    .line 155
    const-wide/32 v6, 0x2002a48

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0x8

    aput-object v0, v1, v2

    .line 143
    nop

    .line 156
    const-wide/32 v3, 0x2017654

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v3, 0x9

    aput-object v0, v1, v3

    .line 143
    nop

    .line 159
    const-wide/32 v3, 0x20343bc

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xa

    aput-object v0, v1, v2

    .line 143
    nop

    .line 160
    const-wide/32 v2, 0x2034364

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v2, 0x34

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xb

    aput-object v0, v1, v2

    .line 143
    nop

    .line 161
    const-wide/32 v2, 0x2002a80

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xc

    aput-object v0, v1, v2

    .line 143
    nop

    .line 162
    const-wide/32 v2, 0x2002c9c

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v2, 0x200

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/16 v2, 0xd

    aput-object v0, v1, v2

    .line 143
    nop

    .line 142
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 163
    return-object v0
.end method
