.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
.super Ljava/lang/Object;
.source "UnboundLiveObjectReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;,
        Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnboundLiveObjectReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnboundLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader\n+ 2 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,461:1\n183#2,2:462\n1843#2,14:504\n1317#2,2:519\n1317#2:521\n1318#2:524\n1611#3,9:464\n1863#3:473\n1864#3:475\n1620#3:476\n774#3:477\n865#3,2:478\n1611#3,9:480\n1863#3:489\n1864#3:491\n1620#3:492\n295#3,2:493\n774#3:495\n865#3,2:496\n295#3,2:498\n1863#3:500\n1864#3:502\n1863#3:503\n1864#3:518\n295#3,2:522\n1557#3:525\n1628#3,3:526\n1557#3:529\n1628#3,3:530\n1755#3,3:533\n1#4:474\n1#4:490\n1#4:501\n*S KotlinDebug\n*F\n+ 1 UnboundLiveObjectReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader\n*L\n63#1:462,2\n176#1:504,14\n191#1:519,2\n225#1:521\n225#1:524\n103#1:464,9\n103#1:473\n103#1:475\n103#1:476\n104#1:477\n104#1:478,2\n115#1:480,9\n115#1:489\n115#1:491\n115#1:492\n116#1:493,2\n125#1:495\n125#1:496,2\n128#1:498,2\n143#1:500\n143#1:502\n161#1:503\n161#1:518\n233#1:522,2\n274#1:525\n274#1:526,3\n100#1:529\n100#1:530,3\n224#1:533,3\n103#1:474\n115#1:490\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0096\u0001\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010%\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u0000 A2\u00020\u0001:\u0005=>?@AB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u0008J0\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0012\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u001a0\u00192\u0006\u0010\u001b\u001a\u00020\u001cJ\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u000eJ\u0006\u0010\u001e\u001a\u00020\u001fJ(\u0010 \u001a\u00020!2\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020#2\u0006\u0010%\u001a\u00020!2\u0006\u0010&\u001a\u00020!H\u0002J\u001a\u0010\'\u001a\u0004\u0018\u00010(2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0008H\u0002J$\u0010,\u001a\u0004\u0018\u00010#2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u00082\u0008\u0008\u0002\u0010-\u001a\u00020\u0008H\u0002J\u0012\u0010.\u001a\u0004\u0018\u00010/2\u0006\u0010\"\u001a\u00020#H\u0002J0\u00100\u001a\u00020\u001f2\u0006\u00101\u001a\u0002022\u0006\u0010\"\u001a\u00020#2\u0006\u00103\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u00082\u0006\u00105\u001a\u00020\u0008H\u0002J&\u00106\u001a\u0010\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\u0008\u0018\u0001072\u0006\u00108\u001a\u00020\u00082\u0006\u00109\u001a\u00020\u0008H\u0002J\u0010\u0010:\u001a\u00020\u00082\u0006\u0010;\u001a\u00020\u0008H\u0002J\u0018\u0010<\u001a\u00020\u00082\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020\u0008H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000b\u0012\u0004\u0012\u00020\u000c0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006B"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "liveSprites",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;",
        "learnedFieldProps",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
        "suppressedAuthoredIds",
        "",
        "cachedMapKey",
        "",
        "readPlayerFrame",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;",
        "spriteId",
        "read",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "characters",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
        "playerIdentity",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;",
        "authoredIdsToSuppress",
        "close",
        "",
        "matchError",
        "",
        "objectEvent",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;",
        "playerObject",
        "expectedX",
        "expectedY",
        "readEvent",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;",
        "bytes",
        "",
        "offset",
        "readObject",
        "oamSlot",
        "decodeObject",
        "Landroid/graphics/Bitmap;",
        "setPixel",
        "pixels",
        "",
        "x",
        "y",
        "color",
        "dimensions",
        "Lkotlin/Pair;",
        "attribute0",
        "attribute1",
        "gbaColor",
        "value",
        "littleEndianShort",
        "ActiveObjectEvent",
        "ObjectAttributes",
        "FieldPropKey",
        "CachedLiveSprite",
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
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;

.field public static final MAX_ACTOR_MATCH_ERROR:F = 196.0f
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_HEIGHT:I = 0xa0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final SCREEN_WIDTH:I = 0xf0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final SUPPORTED_PLAYER_WIDTHS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final UNBOUND_PLAYER_PALETTE:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private cachedMapKey:Ljava/lang/String;

.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final learnedFieldProps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field private final liveSprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;",
            ">;"
        }
    .end annotation
.end field

.field private suppressedAuthoredIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$2ZXqlAf9MTsEg2S1U8Nbfo3wQ5s(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$32(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$51f7n9ASiUlm1U0C5sVbmcyFXUI(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$23(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$5WH0pcbt_CgJUwS1DuG32ktzWQg(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readPlayerFrame$lambda$0(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6b2yZYQCW4urc4zQF2ZpczmULPE(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$18$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$HGK3q52AU-nV5ocDOrm0BrhRXdA(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$29(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$IV9tnZ2uhiu7MipFLkkxtumm2tU(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$19(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$LGS3ehioxlIR2eFhcYJaZiwqmrU(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$22(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NkcBGJxKSorkocT9Alwl3bypsz4(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$28(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$PVhilMNwKHW9WLBe9leKdl3y5oU(Lkotlin/Pair;)Z
    .locals 0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$18$lambda$16(Lkotlin/Pair;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$R0JhWQtpT3CPB1aMkFWZiZeennE(Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$25(Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$STQsIq-Uy_769vt7bFA1P-VE1m8(FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$30(FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$W8vJZrP3dJModEu8z8tzX_jDYJw(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$9(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ckExbhrGAZ7V0PhGAzi0n58tyP8(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$18$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hy9C_VC3a_KrrYMsG1En9T0FEEM(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$18$lambda$13(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vVfSC6y8Z6Pn_4QhgQTQAu0AV38(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$lambda$8(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;

    .line 448
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Integer;

    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v4, 0x20

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v1, v5

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->SUPPORTED_PLAYER_WIDTHS:Ljava/util/Set;

    .line 449
    new-array v0, v0, [Ljava/lang/Integer;

    aput-object v2, v0, v3

    aput-object v4, v0, v5

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 35
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    .line 36
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    .line 37
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->suppressedAuthoredIds:Ljava/util/Set;

    .line 34
    return-void
.end method

.method public static final synthetic access$getCompanion$p()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;
    .locals 1

    .line 34
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;

    return-object v0
.end method

.method public static final synthetic access$getSUPPORTED_ACTOR_WIDTHS$cp()Ljava/util/Set;
    .locals 1

    .line 34
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getSUPPORTED_PLAYER_WIDTHS$cp()Ljava/util/Set;
    .locals 1

    .line 34
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->SUPPORTED_PLAYER_WIDTHS:Ljava/util/Set;

    return-object v0
.end method

.method private final decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;
    .locals 23
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .line 344
    move-object/from16 v6, p0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v7, 0x8

    div-int/lit8 v8, v0, 0x8

    .line 345
    .local v8, "tileColumns":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    div-int/lit8 v9, v0, 0x8

    .line 346
    .local v9, "tileRows":I
    mul-int v0, v8, v9

    const/16 v10, 0x20

    mul-int/lit8 v11, v0, 0x20

    .line 347
    .local v11, "tileBytes":I
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 348
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getTileIndex()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x20

    mul-long/2addr v1, v3

    const-wide/32 v12, 0x6010000

    add-long/2addr v1, v12

    .line 349
    nop

    .line 347
    invoke-virtual {v0, v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 350
    return-object v1

    .line 347
    :cond_0
    move-object v12, v0

    .line 351
    .local v12, "graphics":[B
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 352
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getPaletteIndex()I

    move-result v2

    int-to-long v13, v2

    mul-long/2addr v13, v3

    const-wide/32 v2, 0x5000200

    add-long/2addr v13, v2

    .line 353
    nop

    .line 351
    invoke-virtual {v0, v13, v14, v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 354
    return-object v1

    .line 351
    :cond_1
    move-object v13, v0

    .line 355
    .local v13, "paletteBytes":[B
    array-length v0, v12

    if-lt v0, v11, :cond_9

    array-length v0, v13

    if-ge v0, v10, :cond_2

    goto/16 :goto_6

    .line 357
    :cond_2
    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_4

    .line 358
    if-nez v3, :cond_3

    move v4, v2

    goto :goto_1

    :cond_3
    mul-int/lit8 v4, v3, 0x2

    invoke-direct {v6, v13, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->littleEndianShort([BI)I

    move-result v4

    invoke-direct {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->gbaColor(I)I

    move-result v4

    :goto_1
    aput v4, v1, v3

    .line 357
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move-object v14, v1

    .line 360
    .local v14, "palette":[I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v15, v0, [I

    .line 361
    .local v15, "pixels":[I
    const/4 v0, 0x0

    move v5, v0

    .local v5, "tileY":I
    :goto_2
    if-ge v5, v9, :cond_8

    .line 362
    const/4 v0, 0x0

    move v4, v0

    .local v4, "tileX":I
    :goto_3
    if-ge v4, v8, :cond_7

    .line 363
    mul-int v0, v5, v8

    add-int/2addr v0, v4

    mul-int/lit8 v16, v0, 0x20

    .line 364
    .local v16, "tileOffset":I
    const/4 v0, 0x0

    move v3, v0

    .local v3, "row":I
    :goto_4
    if-ge v3, v7, :cond_6

    .line 365
    const/4 v0, 0x0

    move v2, v0

    .local v2, "columnPair":I
    :goto_5
    const/4 v0, 0x4

    if-ge v2, v0, :cond_5

    .line 366
    mul-int/lit8 v0, v3, 0x4

    add-int v0, v16, v0

    add-int/2addr v0, v2

    aget-byte v0, v12, v0

    and-int/lit16 v1, v0, 0xff

    .line 367
    .local v1, "packed":I
    mul-int/lit8 v0, v4, 0x8

    mul-int/lit8 v17, v2, 0x2

    add-int v17, v0, v17

    mul-int/lit8 v0, v5, 0x8

    add-int v18, v0, v3

    and-int/lit8 v0, v1, 0xf

    aget v19, v14, v0

    move-object/from16 v0, p0

    move/from16 v20, v1

    .end local v1    # "packed":I
    .local v20, "packed":I
    move-object v1, v15

    move/from16 v21, v2

    .end local v2    # "columnPair":I
    .local v21, "columnPair":I
    move-object/from16 v2, p1

    move/from16 v22, v3

    .end local v3    # "row":I
    .local v22, "row":I
    move/from16 v3, v17

    move/from16 v17, v4

    .end local v4    # "tileX":I
    .local v17, "tileX":I
    move/from16 v4, v18

    move/from16 v18, v5

    .end local v5    # "tileY":I
    .local v18, "tileY":I
    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;III)V

    .line 368
    mul-int/lit8 v4, v17, 0x8

    mul-int/lit8 v2, v21, 0x2

    add-int/2addr v4, v2

    add-int/lit8 v3, v4, 0x1

    mul-int/lit8 v5, v18, 0x8

    add-int v4, v5, v22

    ushr-int/lit8 v0, v20, 0x4

    aget v5, v14, v0

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;III)V

    .line 365
    .end local v20    # "packed":I
    add-int/lit8 v2, v21, 0x1

    move/from16 v4, v17

    move/from16 v5, v18

    move/from16 v3, v22

    .end local v21    # "columnPair":I
    .restart local v2    # "columnPair":I
    goto :goto_5

    .end local v17    # "tileX":I
    .end local v18    # "tileY":I
    .end local v22    # "row":I
    .restart local v3    # "row":I
    .restart local v4    # "tileX":I
    .restart local v5    # "tileY":I
    :cond_5
    move/from16 v21, v2

    move/from16 v22, v3

    move/from16 v17, v4

    move/from16 v18, v5

    .line 364
    .end local v2    # "columnPair":I
    .end local v3    # "row":I
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v17    # "tileX":I
    .restart local v18    # "tileY":I
    .restart local v22    # "row":I
    add-int/lit8 v3, v22, 0x1

    .end local v22    # "row":I
    .restart local v3    # "row":I
    goto :goto_4

    .end local v17    # "tileX":I
    .end local v18    # "tileY":I
    .restart local v4    # "tileX":I
    .restart local v5    # "tileY":I
    :cond_6
    move/from16 v22, v3

    move/from16 v17, v4

    move/from16 v18, v5

    .line 362
    .end local v3    # "row":I
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .end local v16    # "tileOffset":I
    .restart local v17    # "tileX":I
    .restart local v18    # "tileY":I
    add-int/lit8 v4, v17, 0x1

    .end local v17    # "tileX":I
    .restart local v4    # "tileX":I
    goto :goto_3

    .end local v18    # "tileY":I
    .restart local v5    # "tileY":I
    :cond_7
    move/from16 v17, v4

    move/from16 v18, v5

    .line 361
    .end local v4    # "tileX":I
    .end local v5    # "tileY":I
    .restart local v18    # "tileY":I
    add-int/lit8 v5, v18, 0x1

    .end local v18    # "tileY":I
    .restart local v5    # "tileY":I
    goto :goto_2

    .line 373
    .end local v5    # "tileY":I
    :cond_8
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v15, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundSpriteBitmaps;->bitmap([III)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 355
    .end local v14    # "palette":[I
    .end local v15    # "pixels":[I
    :cond_9
    :goto_6
    return-object v1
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

    .line 383
    ushr-int/lit8 v0, p1, 0xe

    const/4 v1, 0x3

    and-int/2addr v0, v1

    .line 384
    .local v0, "shape":I
    ushr-int/lit8 v2, p2, 0xe

    and-int/2addr v2, v1

    .line 389
    .local v2, "size":I
    nop

    .line 386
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

    .line 387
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

    .line 386
    nop

    .line 388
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

    .line 386
    check-cast v3, [Ljava/lang/Object;

    .line 389
    invoke-static {v3, v0}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lkotlin/Pair;

    if-eqz v1, :cond_0

    .line 385
    nop

    .line 389
    invoke-static {v1, v2}, Lkotlin/collections/ArraysKt;->getOrNull([Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 385
    :goto_0
    return-object v1
.end method

.method private final gbaColor(I)I
    .locals 3
    .param p1, "value"    # I

    .line 393
    and-int/lit8 v0, p1, 0x1f

    mul-int/lit16 v0, v0, 0xff

    div-int/lit8 v0, v0, 0x1f

    .line 394
    ushr-int/lit8 v1, p1, 0x5

    and-int/lit8 v1, v1, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    .line 395
    ushr-int/lit8 v2, p1, 0xa

    and-int/lit8 v2, v2, 0x1f

    mul-int/lit16 v2, v2, 0xff

    div-int/lit8 v2, v2, 0x1f

    .line 392
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 396
    return v0
.end method

.method private final littleEndianShort([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 399
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final matchError(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;FF)F
    .locals 4
    .param p1, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p2, "playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p3, "expectedX"    # F
    .param p4, "expectedY"    # F

    .line 293
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 294
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    add-float/2addr v1, v3

    .line 293
    sub-float/2addr v0, v1

    .line 294
    nop

    .line 293
    sub-float/2addr v0, p3

    .line 295
    .local v0, "errorX":F
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    .line 296
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 295
    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 296
    nop

    .line 295
    sub-float/2addr v1, p4

    .line 297
    .local v1, "errorY":F
    mul-float v2, v0, v0

    mul-float v3, v1, v1

    add-float/2addr v2, v3

    return v2
.end method

.method private static final read$fieldPropsOnly(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static final read$lambda$18$lambda$13(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$matchedSlots"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 172
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getTileIndex()I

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

.method private static final read$lambda$18$lambda$14(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$softwareObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    invoke-virtual {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$18$lambda$15(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;FFLcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Lkotlin/Pair;
    .locals 1
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
    .param p1, "$playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p2, "$expectedX"    # F
    .param p3, "$expectedY"    # F
    .param p4, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    invoke-direct {p0, p4, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->matchError(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p4, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method private static final read$lambda$18$lambda$16(Lkotlin/Pair;)Z
    .locals 1

    const-string v0, "<destruct>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 175
    invoke-virtual {p0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    .local p0, "error":F
    const/high16 v0, 0x43440000    # 196.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$19(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z
    .locals 1
    .param p0, "$characters"    # Ljava/util/Map;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 190
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$22(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$matchedSlots"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getTileIndex()I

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

.method private static final read$lambda$23(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    if-le v0, v1, :cond_0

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

.method private static final read$lambda$25(Ljava/util/List;Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 9
    .param p0, "$oamObjects"    # Ljava/util/List;
    .param p1, "$matchedSlots"    # Ljava/util/Set;
    .param p2, "candidate"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "candidate"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 224
    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 533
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

    .line 534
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

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .local v5, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    const/4 v6, 0x0

    .line 224
    .local v6, "$i$a$-any-UnboundLiveObjectReader$read$8$1":I
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_2

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {p2, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->isNear(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;F)Z

    move-result v7

    if-eqz v7, :cond_2

    move v5, v8

    goto :goto_0

    :cond_2
    move v5, v3

    .line 534
    .end local v5    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v6    # "$i$a$-any-UnboundLiveObjectReader$read$8$1":I
    :goto_0
    if-eqz v5, :cond_1

    move v3, v8

    goto :goto_1

    .line 535
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 224
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$any":I
    :goto_1
    return v3
.end method

.method private static final read$lambda$28(Ljava/util/Set;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 1
    .param p0, "$matchedSlots"    # Ljava/util/Set;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 248
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getTileIndex()I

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

.method private static final read$lambda$29(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 2
    .param p0, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 249
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    const/16 v1, 0x10

    if-gt v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v0

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static final read$lambda$30(FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z
    .locals 6
    .param p0, "$playerCenterX"    # F
    .param p1, "$playerFeetY"    # I
    .param p2, "$playerObject"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p3, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "it"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 251
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;

    .line 252
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 253
    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    .line 254
    nop

    .line 255
    int-to-float v4, p1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    sub-float/2addr v4, v5

    .line 251
    invoke-virtual {v0, v1, v2, p0, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$Companion;->squaredDistance(FFFF)F

    move-result v0

    .line 256
    const/high16 v1, 0x44c80000    # 1600.0f

    cmpg-float v0, v0, v1

    .line 251
    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 256
    :goto_0
    return v0
.end method

.method private static final read$lambda$32(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    .locals 13
    .param p0, "$location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p1, "$playerCenterX"    # F
    .param p2, "$playerFeetY"    # I
    .param p3, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
    .param p4, "candidate"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    const-string v0, "candidate"

    move-object/from16 v1, p4

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 259
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v0

    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    sub-float/2addr v2, p1

    const/high16 v3, 0x41800000    # 16.0f

    div-float/2addr v2, v3

    float-to-int v2, v2

    add-int/2addr v0, v2

    .line 260
    .local v0, "mapX":I
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v4

    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    sub-int/2addr v4, p2

    int-to-float v4, v4

    div-float/2addr v4, v3

    float-to-int v3, v4

    add-int/2addr v2, v3

    .line 261
    .local v2, "mapY":I
    invoke-direct/range {p3 .. p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v8

    if-eqz v8, :cond_0

    .local v8, "bitmap":Landroid/graphics/Bitmap;
    const/4 v3, 0x0

    .line 262
    .local v3, "$i$a$-let-UnboundLiveObjectReader$read$transientIndicators$4$1":I
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    invoke-virtual/range {p4 .. p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v4

    rsub-int v5, v4, -0x200

    const/16 v10, 0x10

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v4, v12

    move v6, v0

    move v7, v2

    invoke-direct/range {v4 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 261
    .end local v3    # "$i$a$-let-UnboundLiveObjectReader$read$transientIndicators$4$1":I
    .end local v8    # "bitmap":Landroid/graphics/Bitmap;
    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    .line 263
    :goto_0
    return-object v12
.end method

.method private static final read$lambda$8(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z
    .locals 1
    .param p0, "$characters"    # Ljava/util/Map;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final read$lambda$9(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;)Z
    .locals 1
    .param p0, "$characters"    # Ljava/util/Map;
    .param p1, "it"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static final read$retainedActive(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;
    .locals 11
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 529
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

    .line 530
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 531
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;

    .local v8, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .local v9, "$i$a$-map-UnboundLiveObjectReader$read$retainedActive$1":I
    const/4 v10, 0x0

    .line 100
    .local v10, "$i$f$read$retainedActive$stub_for_inlining":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    move-result-object v8

    .line 531
    .end local v8    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    .end local v9    # "$i$a$-map-UnboundLiveObjectReader$read$retainedActive$1":I
    .end local v10    # "$i$f$read$retainedActive$stub_for_inlining":I
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 532
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 529
    nop

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    check-cast v3, Ljava/lang/Iterable;

    .line 100
    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .locals 12
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 301
    add-int/lit8 v0, p2, 0x24

    array-length v1, p1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return-object v2

    .line 302
    :cond_0
    aget-byte v0, p1, p2

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-object v2

    .line 303
    :cond_1
    # Explicit invisibility is separate from native distance culling.
    add-int/lit8 v0, p2, 0x1
    aget-byte v0, p1, v0
    and-int/lit8 v0, v0, 0x20
    if-eqz v0, :visible_event
    return-object v2

    :visible_event
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .line 304
    add-int/lit8 v2, p2, 0x2

    aget-byte v2, p1, v2

    and-int/2addr v2, v1

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    move v4, v1

    .line 305
    add-int/lit8 v1, p2, 0x4

    aget-byte v1, p1, v1

    and-int/lit16 v5, v1, 0xff

    .line 306
    add-int/lit8 v1, p2, 0x5

    aget-byte v1, p1, v1

    and-int/lit16 v6, v1, 0xff

    .line 307
    add-int/lit8 v1, p2, 0x8

    aget-byte v1, p1, v1

    and-int/lit16 v7, v1, 0xff

    .line 308
    add-int/lit8 v1, p2, 0x9

    aget-byte v1, p1, v1

    and-int/lit16 v8, v1, 0xff

    .line 309
    add-int/lit8 v1, p2, 0xa

    aget-byte v1, p1, v1

    and-int/lit16 v9, v1, 0xff

    .line 310
    add-int/lit8 v1, p2, 0x10

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v10, v1, -0x7

    .line 311
    add-int/lit8 v1, p2, 0x12

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->littleEndianShort([BI)I

    move-result v1

    add-int/lit8 v11, v1, -0x7

    .line 303
    move-object v3, v0

    invoke-direct/range {v3 .. v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;-><init>(ZIIIIIII)V

    return-object v0
.end method

.method private final readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .locals 25
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "oamSlot"    # I

    .line 316
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    add-int/lit8 v2, p2, 0x5

    array-length v3, v1

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    return-object v4

    .line 317
    :cond_0
    invoke-direct/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->littleEndianShort([BI)I

    move-result v2

    .line 318
    .local v2, "attribute0":I
    add-int/lit8 v3, p2, 0x2

    invoke-direct {v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->littleEndianShort([BI)I

    move-result v3

    .line 319
    .local v3, "attribute1":I
    add-int/lit8 v5, p2, 0x4

    invoke-direct {v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->littleEndianShort([BI)I

    move-result v15

    .line 320
    .local v15, "attribute2":I
    and-int/lit16 v5, v2, 0x100

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v7

    :goto_0
    move/from16 v18, v5

    .line 321
    .local v18, "usesAffineMatrix":Z
    if-nez v18, :cond_2

    and-int/lit16 v5, v2, 0x200

    if-eqz v5, :cond_2

    return-object v4

    .line 322
    :cond_2
    invoke-direct {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->dimensions(II)Lkotlin/Pair;

    move-result-object v5

    if-nez v5, :cond_3

    return-object v4

    :cond_3
    move-object v4, v5

    .line 323
    .local v4, "dimensions":Lkotlin/Pair;
    and-int/lit16 v14, v3, 0x1ff

    .line 324
    .local v14, "rawX":I
    and-int/lit16 v13, v2, 0xff

    .line 325
    .local v13, "rawY":I
    new-instance v19, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .line 326
    nop

    .line 327
    nop

    .line 328
    nop

    .line 329
    nop

    .line 332
    const/16 v5, 0x100

    if-lt v14, v5, :cond_4

    add-int/lit16 v5, v14, -0x200

    move v10, v5

    goto :goto_1

    :cond_4
    move v10, v14

    .line 333
    :goto_1
    const/16 v5, 0xa0

    if-lt v13, v5, :cond_5

    add-int/lit16 v5, v13, -0x100

    move v11, v5

    goto :goto_2

    :cond_5
    move v11, v13

    .line 334
    :goto_2
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v12

    .line 335
    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v16

    .line 336
    and-int/lit16 v9, v15, 0x3ff

    .line 337
    ushr-int/lit8 v5, v15, 0xc

    and-int/lit8 v17, v5, 0xf

    .line 338
    if-nez v18, :cond_6

    and-int/lit16 v5, v3, 0x1000

    if-eqz v5, :cond_6

    move/from16 v20, v6

    goto :goto_3

    :cond_6
    move/from16 v20, v7

    .line 339
    :goto_3
    if-nez v18, :cond_7

    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_7

    move/from16 v21, v6

    goto :goto_4

    :cond_7
    move/from16 v21, v7

    .line 325
    :goto_4
    move-object/from16 v5, v19

    move/from16 v6, p3

    move v7, v2

    move v8, v3

    move/from16 v22, v9

    move v9, v15

    move/from16 v23, v13

    .end local v13    # "rawY":I
    .local v23, "rawY":I
    move/from16 v13, v16

    move/from16 v24, v14

    .end local v14    # "rawX":I
    .local v24, "rawX":I
    move/from16 v14, v22

    move/from16 v22, v15

    .end local v15    # "attribute2":I
    .local v22, "attribute2":I
    move/from16 v15, v17

    move/from16 v16, v20

    move/from16 v17, v21

    invoke-direct/range {v5 .. v17}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;-><init>(IIIIIIIIIIZZ)V

    return-object v19
.end method

.method static synthetic readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .locals 0

    .line 315
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    div-int/lit8 p3, p2, 0x8

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object p0

    return-object p0
.end method

.method private static final readPlayerFrame$lambda$0(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[BI)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .locals 6
    .param p0, "this$0"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;
    .param p1, "$hardwareBytes"    # [B
    .param p2, "index"    # I

    .line 62
    mul-int/lit8 v2, p2, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object v0

    return-object v0
.end method

.method private final setPixel([ILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;III)V
    .locals 3
    .param p1, "pixels"    # [I
    .param p2, "objectEvent"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "color"    # I

    .line 377
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getFlipHorizontally()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    sub-int/2addr v0, p3

    goto :goto_0

    :cond_0
    move v0, p3

    .line 378
    .local v0, "destinationX":I
    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getFlipVertically()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    sub-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    .line 379
    .local v1, "destinationY":I
    :goto_1
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v2

    mul-int/2addr v2, v1

    add-int/2addr v2, v0

    aput p5, p1, v2

    .line 380
    return-void
.end method


# virtual methods
.method public final authoredIdsToSuppress()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->suppressedAuthoredIds:Ljava/util/Set;

    return-object v0
.end method

.method public final close()V
    .locals 1

    .line 282
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 283
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 284
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->suppressedAuthoredIds:Ljava/util/Set;

    .line 285
    return-void
.end method


.method private static hiddenAuthoredIds([BLcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;)Ljava/util/Set;
    .locals 7

    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I
    move-result v1
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I
    move-result v2
    const/4 v3, 0x0

    :event_loop
    add-int/lit8 v4, v3, 0x24
    array-length v5, p0
    if-gt v4, v5, :events_done

    aget-byte v5, p0, v3
    and-int/lit8 v5, v5, 0x1
    if-eqz v5, :next_event
    add-int/lit8 v5, v3, 0x1
    aget-byte v5, p0, v5
    and-int/lit8 v5, v5, 0x20
    if-eqz v5, :next_event
    add-int/lit8 v5, v3, 0xa
    aget-byte v5, p0, v5
    and-int/lit16 v5, v5, 0xff
    if-ne v5, v1, :next_event
    add-int/lit8 v5, v3, 0x9
    aget-byte v5, p0, v5
    and-int/lit16 v5, v5, 0xff
    if-ne v5, v2, :next_event
    add-int/lit8 v5, v3, 0x8
    aget-byte v5, p0, v5
    and-int/lit16 v5, v5, 0xff
    const/16 v6, 0xff
    if-eq v5, v6, :next_event
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :next_event
    move v3, v4
    goto :event_loop

    :events_done
    return-object v0
.end method
.method public final read(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;)Ljava/util/List;
    .locals 47
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;
    .param p2, "characters"    # Ljava/util/Map;
    .param p3, "playerIdentity"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapObjectDefinition;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;",
            ">;"
        }
    .end annotation

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const-string v0, "location"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "characters"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "playerIdentity"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 86
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 87
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getAssetKey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->cachedMapKey:Ljava/lang/String;

    .line 93
    :cond_0
    # Unmatched effects belong to this read and must not survive their native removal.
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 94
    invoke-interface/range {p2 .. p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 101
    :cond_1
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x7000000

    const/16 v3, 0x400

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_2

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$fieldPropsOnly(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 102
    .local v1, "oamBytes":[B
    :cond_2
    const/16 v0, 0x80

    const/4 v10, 0x0

    invoke-static {v10, v0}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 103
    move-object v11, v0

    .local v11, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 464
    .local v12, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v13, v11

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    move-object v14, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .local v14, "destination$iv$iv":Ljava/util/Collection;
    const/4 v15, 0x0

    .line 472
    .local v15, "$i$f$mapNotNullTo":I
    move-object/from16 v16, v13

    .local v16, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 473
    .local v17, "$i$f$forEach":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_0
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    move-object/from16 v0, v18

    check-cast v0, Lkotlin/collections/IntIterator;

    invoke-virtual {v0}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v19

    .local v19, "element$iv$iv$iv":I
    move/from16 v20, v19

    .local v20, "element$iv$iv":I
    const/16 v21, 0x0

    .line 472
    .local v21, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v22, v20

    .local v22, "it":I
    const/16 v23, 0x0

    .line 103
    .local v23, "$i$a$-mapNotNull-UnboundLiveObjectReader$read$oamObjects$1":I
    mul-int/lit8 v2, v22, 0x8

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readObject$default(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[BIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object v0

    .line 472
    .end local v22    # "it":I
    .end local v23    # "$i$a$-mapNotNull-UnboundLiveObjectReader$read$oamObjects$1":I
    if-eqz v0, :cond_3

    .line 474
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v2, 0x0

    .line 472
    .local v2, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v14, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 473
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v2    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v20    # "element$iv$iv":I
    .end local v21    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_3
    nop

    .end local v19    # "element$iv$iv$iv":I
    goto :goto_0

    .line 475
    :cond_4
    nop

    .line 476
    .end local v16    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach":I
    nop

    .end local v13    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$i$f$mapNotNullTo":I
    move-object v0, v14

    check-cast v0, Ljava/util/List;

    .line 464
    nop

    .end local v11    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapNotNull":I
    check-cast v0, Ljava/lang/Iterable;

    .line 104
    nop

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 477
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 478
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_5
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    const/16 v13, 0x40

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v12

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    const/16 v16, 0x0

    .line 105
    .local v16, "$i$a$-filter-UnboundLiveObjectReader$read$oamObjects$2":I
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v14

    if-gt v14, v13, :cond_6

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v14

    if-gt v14, v13, :cond_6

    .line 106
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v13

    const/16 v14, 0xf0

    if-ge v13, v14, :cond_6

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v13

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v14

    add-int/2addr v13, v14

    if-lez v13, :cond_6

    .line 107
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v13

    const/16 v14, 0xa0

    if-ge v13, v14, :cond_6

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v13

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v14

    add-int/2addr v13, v14

    if-lez v13, :cond_6

    const/4 v14, 0x1

    goto :goto_2

    :cond_6
    move v14, v10

    .line 478
    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v16    # "$i$a$-filter-UnboundLiveObjectReader$read$oamObjects$2":I
    :goto_2
    if-eqz v14, :cond_5

    invoke-interface {v3, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 479
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_7
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 477
    nop

    .line 104
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    nop

    .line 102
    move-object v0, v3

    .line 110
    .local v0, "oamObjects":Ljava/util/List;
    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 111
    nop

    .line 112
    nop

    .line 110
    const-wide/32 v3, 0x2036e38

    const/16 v5, 0x240

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-nez v2, :cond_8

    .line 113
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$fieldPropsOnly(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 114
    .local v2, "eventBytes":[B
    :cond_8
    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->hiddenAuthoredIds([BLcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;)Ljava/util/Set;

    move-result-object v3

    iput-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->suppressedAuthoredIds:Ljava/util/Set;

    const/16 v3, 0x10

    invoke-static {v10, v3}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 115
    nop

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 480
    .local v4, "$i$f$mapNotNull":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v3

    .local v11, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 488
    .local v12, "$i$f$mapNotNullTo":I
    move-object v14, v11

    .local v14, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 489
    .local v15, "$i$f$forEach":I
    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_a

    move-object/from16 v18, v16

    check-cast v18, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v18 .. v18}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v18

    .local v18, "element$iv$iv$iv":I
    move/from16 v19, v18

    .local v19, "element$iv$iv":I
    const/16 v20, 0x0

    .line 488
    .local v20, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v21, v19

    .local v21, "it":I
    const/16 v22, 0x0

    .line 115
    .local v22, "$i$a$-mapNotNull-UnboundLiveObjectReader$read$events$1":I
    mul-int/lit8 v13, v21, 0x24

    invoke-direct {v6, v2, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readEvent([BI)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    move-result-object v13

    .line 488
    .end local v21    # "it":I
    .end local v22    # "$i$a$-mapNotNull-UnboundLiveObjectReader$read$events$1":I
    if-eqz v13, :cond_9

    .line 490
    .local v13, "it$iv$iv":Ljava/lang/Object;
    const/16 v21, 0x0

    .line 488
    .local v21, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v5, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 489
    .end local v13    # "it$iv$iv":Ljava/lang/Object;
    .end local v19    # "element$iv$iv":I
    .end local v20    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v21    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_9
    const/16 v13, 0x40

    .end local v18    # "element$iv$iv$iv":I
    goto :goto_3

    .line 491
    :cond_a
    nop

    .line 492
    .end local v14    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$forEach":I
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapNotNullTo":I
    check-cast v5, Ljava/util/List;

    .line 480
    nop

    .line 115
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNull":I
    nop

    .line 114
    move-object v3, v5

    .line 116
    .local v3, "events":Ljava/util/List;
    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 493
    .local v5, "$i$f$firstOrNull":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v14, v12

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .local v14, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    const/4 v15, 0x0

    .line 117
    .local v15, "$i$a$-firstOrNull-UnboundLiveObjectReader$read$playerEvent$1":I
    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v16

    if-eqz v16, :cond_b

    invoke-virtual {v14}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v13

    invoke-virtual/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;->getSpriteId()I

    move-result v10

    if-ne v13, v10, :cond_b

    const/4 v10, 0x1

    goto :goto_5

    :cond_b
    const/4 v10, 0x0

    .line 493
    .end local v14    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v15    # "$i$a$-firstOrNull-UnboundLiveObjectReader$read$playerEvent$1":I
    :goto_5
    if-eqz v10, :cond_c

    goto :goto_6

    :cond_c
    const/4 v10, 0x0

    goto :goto_4

    .line 494
    .end local v12    # "element$iv":Ljava/lang/Object;
    :cond_d
    const/4 v12, 0x0

    .line 116
    .end local v4    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$firstOrNull":I
    :goto_6
    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    if-nez v12, :cond_e

    .line 118
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$fieldPropsOnly(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;

    move-result-object v4

    return-object v4

    .line 116
    :cond_e
    move-object v4, v12

    .line 125
    .local v4, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    move-object v5, v3

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 495
    .local v10, "$i$f$filter":I
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v5

    .local v12, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 496
    .local v13, "$i$f$filterTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_7
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_12

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v15

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .local v19, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    const/16 v20, 0x0

    .line 126
    .local v20, "$i$a$-filter-UnboundLiveObjectReader$read$currentEvents$1":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->isPlayer()Z

    move-result v21

    if-nez v21, :cond_10

    move-object/from16 v21, v1

    .end local v1    # "oamBytes":[B
    .local v21, "oamBytes":[B
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapGroup()I

    move-result v1

    move-object/from16 v22, v2

    .end local v2    # "eventBytes":[B
    .local v22, "eventBytes":[B
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapGroup()I

    move-result v2

    if-ne v1, v2, :cond_f

    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapNumber()I

    move-result v1

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getMapNumber()I

    move-result v2

    if-ne v1, v2, :cond_f

    goto :goto_8

    :cond_f
    const/4 v1, 0x0

    goto :goto_9

    .end local v21    # "oamBytes":[B
    .end local v22    # "eventBytes":[B
    .restart local v1    # "oamBytes":[B
    .restart local v2    # "eventBytes":[B
    :cond_10
    move-object/from16 v21, v1

    move-object/from16 v22, v2

    .end local v1    # "oamBytes":[B
    .end local v2    # "eventBytes":[B
    .restart local v21    # "oamBytes":[B
    .restart local v22    # "eventBytes":[B
    :goto_8
    const/4 v1, 0x1

    .line 496
    .end local v19    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v20    # "$i$a$-filter-UnboundLiveObjectReader$read$currentEvents$1":I
    :goto_9
    if-eqz v1, :cond_11

    invoke-interface {v11, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_11
    move-object/from16 v1, v21

    move-object/from16 v2, v22

    goto :goto_7

    .line 497
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v21    # "oamBytes":[B
    .end local v22    # "eventBytes":[B
    .restart local v1    # "oamBytes":[B
    .restart local v2    # "eventBytes":[B
    :cond_12
    move-object/from16 v21, v1

    move-object/from16 v22, v2

    .end local v1    # "oamBytes":[B
    .end local v2    # "eventBytes":[B
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$filterTo":I
    .restart local v21    # "oamBytes":[B
    .restart local v22    # "eventBytes":[B
    move-object v1, v11

    check-cast v1, Ljava/util/List;

    .line 495
    nop

    .line 125
    .end local v5    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filter":I
    nop

    .line 128
    .local v1, "currentEvents":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 498
    .local v5, "$i$f$firstOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_13
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .local v12, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    const/4 v13, 0x0

    .line 128
    .local v13, "$i$a$-firstOrNull-UnboundLiveObjectReader$read$playerObject$1":I
    invoke-virtual {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->matches(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;)Z

    move-result v12

    .line 498
    .end local v12    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v13    # "$i$a$-firstOrNull-UnboundLiveObjectReader$read$playerObject$1":I
    if-eqz v12, :cond_13

    goto :goto_a

    .line 499
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_14
    const/4 v11, 0x0

    .line 128
    .end local v2    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$firstOrNull":I
    :goto_a
    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    if-nez v11, :cond_15

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$fieldPropsOnly(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;

    move-result-object v2

    return-object v2

    :cond_15
    move-object v2, v11

    .line 129
    .local v2, "playerObject":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    move-object v5, v1

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 130
    sget-object v10, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$actorEvents$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$actorEvents$1;

    check-cast v10, Lkotlin/jvm/functions/Function1;

    invoke-static {v5, v10}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 131
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda6;

    invoke-direct {v10, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda6;-><init>(Ljava/util/Map;)V

    invoke-static {v5, v10}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 132
    invoke-static {v5}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v5

    .line 129
    nop

    .line 133
    .local v5, "actorEvents":Ljava/util/List;
    move-object v10, v1

    check-cast v10, Ljava/lang/Iterable;

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v10

    .line 134
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$activeIds$1;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$activeIds$1;

    check-cast v11, Lkotlin/jvm/functions/Function1;

    invoke-static {v10, v11}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v10

    .line 135
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda11;

    invoke-direct {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda11;-><init>(Ljava/util/Map;)V

    invoke-static {v10, v11}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v10

    .line 136
    sget-object v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$activeIds$3;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$activeIds$3;

    check-cast v11, Lkotlin/jvm/functions/Function1;

    invoke-static {v10, v11}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v10

    .line 137
    invoke-static {v10}, Lkotlin/sequences/SequencesKt;->toSet(Lkotlin/sequences/Sequence;)Ljava/util/Set;

    move-result-object v10

    .line 133
    nop

    .line 138
    .local v10, "activeIds":Ljava/util/Set;
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v11}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v11

    move-object v12, v10

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v11, v12}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 143
    move-object v11, v5

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 500
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .local v15, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    const/16 v19, 0x0

    .line 144
    .local v19, "$i$a$-forEach-UnboundLiveObjectReader$read$1":I
    nop

    .line 146
    nop

    .line 144
    move-object/from16 v20, v3

    .end local v3    # "events":Ljava/util/List;
    .local v20, "events":Ljava/util/List;
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;

    if-eqz v3, :cond_18

    move-object v9, v3

    .local v9, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    const/16 v24, 0x0

    .line 145
    .local v24, "$i$a$-takeUnless-UnboundLiveObjectReader$read$1$1":I
    move-object/from16 v25, v3

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;->getSpriteId()I

    move-result v3

    move-object/from16 v26, v10

    .end local v10    # "activeIds":Ljava/util/Set;
    .local v26, "activeIds":Ljava/util/Set;
    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v10

    if-ne v3, v10, :cond_16

    invoke-virtual {v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;->getGraphicsId()I

    move-result v3

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v10

    if-ne v3, v10, :cond_16

    const/4 v3, 0x1

    goto :goto_c

    :cond_16
    const/4 v3, 0x0

    .line 144
    .end local v9    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    .end local v24    # "$i$a$-takeUnless-UnboundLiveObjectReader$read$1$1":I
    :goto_c
    if-nez v3, :cond_17

    move-object/from16 v3, v25

    goto :goto_d

    :cond_17
    const/4 v3, 0x0

    .line 146
    :goto_d
    if-eqz v3, :cond_19

    .line 144
    nop

    .line 146
    nop

    .line 501
    .local v3, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    const/4 v9, 0x0

    .line 146
    .local v9, "$i$a$-let-UnboundLiveObjectReader$read$1$2":I
    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v24

    move-object/from16 v25, v3

    .end local v3    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    .local v25, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .end local v9    # "$i$a$-let-UnboundLiveObjectReader$read$1$2":I
    .end local v25    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_e

    .line 144
    .end local v26    # "activeIds":Ljava/util/Set;
    .restart local v10    # "activeIds":Ljava/util/Set;
    :cond_18
    move-object/from16 v26, v10

    .end local v10    # "activeIds":Ljava/util/Set;
    .restart local v26    # "activeIds":Ljava/util/Set;
    :cond_19
    nop

    .line 147
    :goto_e
    nop

    .line 500
    .end local v15    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v19    # "$i$a$-forEach-UnboundLiveObjectReader$read$1":I
    move-object/from16 v9, p3

    move-object/from16 v3, v20

    move-object/from16 v10, v26

    .end local v14    # "element$iv":Ljava/lang/Object;
    goto :goto_b

    .line 502
    .end local v20    # "events":Ljava/util/List;
    .end local v26    # "activeIds":Ljava/util/Set;
    .local v3, "events":Ljava/util/List;
    .restart local v10    # "activeIds":Ljava/util/Set;
    :cond_1a
    move-object/from16 v20, v3

    move-object/from16 v26, v10

    .line 149
    .end local v3    # "events":Ljava/util/List;
    .end local v10    # "activeIds":Ljava/util/Set;
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    .restart local v20    # "events":Ljava/util/List;
    .restart local v26    # "activeIds":Ljava/util/Set;
    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 150
    nop

    .line 151
    nop

    .line 149
    const-wide/32 v9, 0x202063c

    const/16 v11, 0x1100

    invoke-virtual {v3, v9, v10, v11}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    if-nez v3, :cond_1b

    .line 152
    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->read$retainedActive(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)Ljava/util/List;

    move-result-object v3

    return-object v3

    .line 153
    .local v3, "spriteBytes":[B
    :cond_1b
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v9, Ljava/util/Map;

    .line 154
    .local v9, "matches":Ljava/util/Map;
    const/4 v10, 0x1

    new-array v11, v10, [Ljava/lang/Integer;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v12, 0x0

    aput-object v10, v11, v12

    invoke-static {v11}, Lkotlin/collections/SetsKt;->mutableSetOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v10

    .line 161
    .local v10, "matchedSlots":Ljava/util/Set;
    move-object v11, v5

    check-cast v11, Ljava/lang/Iterable;

    .restart local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 503
    .local v13, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_f
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    const/high16 v18, 0x41800000    # 16.0f

    if-eqz v15, :cond_27

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v19, v15

    check-cast v19, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .local v19, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    const/16 v24, 0x0

    .line 162
    .local v24, "$i$a$-forEach-UnboundLiveObjectReader$read$2":I
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v12

    if-ltz v12, :cond_1c

    move-object/from16 v27, v5

    const/16 v5, 0x40

    .end local v5    # "actorEvents":Ljava/util/List;
    .local v27, "actorEvents":Ljava/util/List;
    if-ge v12, v5, :cond_1d

    const/4 v12, 0x1

    goto :goto_10

    .end local v27    # "actorEvents":Ljava/util/List;
    .restart local v5    # "actorEvents":Ljava/util/List;
    :cond_1c
    move-object/from16 v27, v5

    const/16 v5, 0x40

    .end local v5    # "actorEvents":Ljava/util/List;
    .restart local v27    # "actorEvents":Ljava/util/List;
    :cond_1d
    const/4 v12, 0x0

    :goto_10
    if-eqz v12, :cond_26

    .line 163
    nop

    .line 164
    nop

    .line 165
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v12

    mul-int/lit8 v12, v12, 0x44

    .line 166
    nop

    .line 163
    const/4 v5, -0x1

    invoke-direct {v6, v3, v12, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object v5

    if-nez v5, :cond_1e

    .line 167
    move-object/from16 v28, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v11

    goto/16 :goto_13

    .line 168
    .local v5, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    :cond_1e
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v12

    move-object/from16 v28, v3

    .end local v3    # "spriteBytes":[B
    .local v28, "spriteBytes":[B
    const/16 v3, 0x20

    if-ne v12, v3, :cond_25

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->SUPPORTED_ACTOR_WIDTHS:Ljava/util/Set;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v3, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    move-object/from16 v29, v4

    move-object/from16 v30, v11

    goto/16 :goto_13

    .line 169
    :cond_1f
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v3

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v12

    sub-int/2addr v3, v12

    int-to-float v3, v3

    mul-float v3, v3, v18

    .line 170
    .local v3, "expectedX":F
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v12

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v29

    sub-int v12, v12, v29

    int-to-float v12, v12

    mul-float v12, v12, v18

    .line 171
    .local v12, "expectedY":F
    move-object/from16 v18, v0

    check-cast v18, Ljava/lang/Iterable;

    move-object/from16 v29, v4

    .end local v4    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .local v29, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    invoke-static/range {v18 .. v18}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 172
    move-object/from16 v30, v11

    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v30, "$this$forEach$iv":Ljava/lang/Iterable;
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda12;

    invoke-direct {v11, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda12;-><init>(Ljava/util/Set;)V

    invoke-static {v4, v11}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 173
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda13;

    invoke-direct {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda13;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)V

    invoke-static {v4, v11}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 174
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda14;

    invoke-direct {v11, v6, v2, v3, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda14;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;FF)V

    invoke-static {v4, v11}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda1;

    invoke-direct {v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda1;-><init>()V

    .line 175
    invoke-static {v4, v11}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 176
    nop

    .local v4, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    const/4 v11, 0x0

    .line 504
    .local v11, "$i$f$minByOrNull":I
    invoke-interface {v4}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v18

    .line 505
    .local v18, "iterator$iv":Ljava/util/Iterator;
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-nez v31, :cond_20

    move/from16 v32, v3

    const/16 v31, 0x0

    goto :goto_12

    .line 506
    :cond_20
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v31

    .line 507
    .local v31, "minElem$iv":Ljava/lang/Object;
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v32

    if-nez v32, :cond_21

    move/from16 v32, v3

    goto :goto_12

    .line 508
    :cond_21
    move-object/from16 v32, v31

    check-cast v32, Lkotlin/Pair;

    const/16 v33, 0x0

    .line 176
    .local v33, "$i$a$-minByOrNull-UnboundLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v32 .. v32}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v32

    check-cast v32, Ljava/lang/Number;

    invoke-virtual/range {v32 .. v32}, Ljava/lang/Number;->floatValue()F

    move-result v32

    .line 508
    .end local v33    # "$i$a$-minByOrNull-UnboundLiveObjectReader$read$2$candidate$5":I
    move/from16 v46, v32

    move/from16 v32, v3

    move/from16 v3, v46

    .line 510
    .local v3, "minValue$iv":F
    .local v32, "expectedX":F
    :goto_11
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v33

    .line 511
    .local v33, "e$iv":Ljava/lang/Object;
    move-object/from16 v34, v33

    check-cast v34, Lkotlin/Pair;

    const/16 v35, 0x0

    .line 176
    .local v35, "$i$a$-minByOrNull-UnboundLiveObjectReader$read$2$candidate$5":I
    invoke-virtual/range {v34 .. v34}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v34

    check-cast v34, Ljava/lang/Number;

    invoke-virtual/range {v34 .. v34}, Ljava/lang/Number;->floatValue()F

    move-result v34

    .line 511
    .end local v35    # "$i$a$-minByOrNull-UnboundLiveObjectReader$read$2$candidate$5":I
    move/from16 v35, v34

    .line 512
    .local v35, "v$iv":F
    move-object/from16 v34, v4

    move/from16 v4, v35

    .end local v35    # "v$iv":F
    .local v4, "v$iv":F
    .local v34, "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v35

    if-lez v35, :cond_22

    .line 513
    move-object/from16 v31, v33

    .line 514
    move v3, v4

    .line 516
    .end local v4    # "v$iv":F
    .end local v33    # "e$iv":Ljava/lang/Object;
    :cond_22
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_24

    .line 517
    nop

    .line 176
    .end local v3    # "minValue$iv":F
    .end local v11    # "$i$f$minByOrNull":I
    .end local v18    # "iterator$iv":Ljava/util/Iterator;
    .end local v31    # "minElem$iv":Ljava/lang/Object;
    .end local v34    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :goto_12
    check-cast v31, Lkotlin/Pair;

    .line 177
    if-eqz v31, :cond_23

    .line 171
    nop

    .line 177
    invoke-virtual/range {v31 .. v31}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .line 171
    if-eqz v3, :cond_23

    .line 179
    .local v3, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    invoke-virtual/range {v19 .. v19}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v9, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    move-object v4, v10

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 181
    goto :goto_13

    .line 178
    .end local v3    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    :cond_23
    goto :goto_13

    .line 516
    .local v3, "minValue$iv":F
    .restart local v11    # "$i$f$minByOrNull":I
    .restart local v18    # "iterator$iv":Ljava/util/Iterator;
    .restart local v31    # "minElem$iv":Ljava/lang/Object;
    .restart local v34    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    :cond_24
    move-object/from16 v4, v34

    goto :goto_11

    .line 168
    .end local v3    # "minValue$iv":F
    .end local v12    # "expectedY":F
    .end local v18    # "iterator$iv":Ljava/util/Iterator;
    .end local v29    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v30    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v31    # "minElem$iv":Ljava/lang/Object;
    .end local v32    # "expectedX":F
    .end local v34    # "$this$minByOrNull$iv":Lkotlin/sequences/Sequence;
    .local v4, "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .local v11, "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_25
    move-object/from16 v29, v4

    move-object/from16 v30, v11

    .end local v4    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v29    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .restart local v30    # "$this$forEach$iv":Ljava/lang/Iterable;
    goto :goto_13

    .line 162
    .end local v5    # "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v28    # "spriteBytes":[B
    .end local v29    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v30    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v3, "spriteBytes":[B
    .restart local v4    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .restart local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_26
    move-object/from16 v28, v3

    move-object/from16 v29, v4

    move-object/from16 v30, v11

    .line 503
    .end local v3    # "spriteBytes":[B
    .end local v4    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v19    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v24    # "$i$a$-forEach-UnboundLiveObjectReader$read$2":I
    .restart local v28    # "spriteBytes":[B
    .restart local v29    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .restart local v30    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_13
    move-object/from16 v5, v27

    move-object/from16 v3, v28

    move-object/from16 v4, v29

    move-object/from16 v11, v30

    const/4 v12, 0x0

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_f

    .line 518
    .end local v27    # "actorEvents":Ljava/util/List;
    .end local v28    # "spriteBytes":[B
    .end local v29    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v30    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v3    # "spriteBytes":[B
    .restart local v4    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .local v5, "actorEvents":Ljava/util/List;
    .restart local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    :cond_27
    move-object/from16 v28, v3

    move-object/from16 v29, v4

    move-object/from16 v27, v5

    move-object/from16 v30, v11

    .line 186
    .end local v3    # "spriteBytes":[B
    .end local v4    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v5    # "actorEvents":Ljava/util/List;
    .end local v11    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$forEach":I
    .restart local v27    # "actorEvents":Ljava/util/List;
    .restart local v28    # "spriteBytes":[B
    .restart local v29    # "playerEvent":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .line 188
    move-object v3, v1

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 189
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$3;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$read$3;

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-static {v3, v4}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 190
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda2;

    invoke-direct {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda2;-><init>(Ljava/util/Map;)V

    invoke-static {v3, v4}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .line 191
    nop

    .local v3, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v4, 0x0

    .line 519
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;

    .local v12, "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    const/4 v13, 0x0

    .line 192
    .local v13, "$i$a$-forEach-UnboundLiveObjectReader$read$5":I
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v9, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .line 193
    .local v14, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    if-eqz v14, :cond_29

    move-object v15, v14

    .local v15, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    const/16 v19, 0x0

    .line 198
    .local v19, "$i$a$-let-UnboundLiveObjectReader$read$5$bitmap$1":I
    invoke-direct {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v15

    .line 193
    .end local v15    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v19    # "$i$a$-let-UnboundLiveObjectReader$read$5$bitmap$1":I
    if-nez v15, :cond_28

    goto :goto_15

    :cond_28
    move-object/from16 v23, v1

    goto :goto_16

    .line 199
    :cond_29
    :goto_15
    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v19

    move-object/from16 v23, v1

    .end local v1    # "currentEvents":Ljava/util/List;
    .local v23, "currentEvents":Ljava/util/List;
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    move-result-object v1

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v15

    goto :goto_16

    :cond_2a
    const/4 v15, 0x0

    .line 193
    :goto_16
    move-object v1, v15

    .line 200
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v1, :cond_2b

    .line 201
    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v19

    move-object/from16 v24, v3

    .end local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v24, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move/from16 v19, v4

    .end local v4    # "$i$f$forEach":I
    .local v19, "$i$f$forEach":I
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;

    .line 202
    move-object/from16 v36, v5

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getSpriteId()I

    move-result v5

    .line 203
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v8

    .line 204
    move-object/from16 v37, v9

    .end local v9    # "matches":Ljava/util/Map;
    .local v37, "matches":Ljava/util/Map;
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    .line 205
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getLocalId()I

    move-result v31

    .line 206
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapX()I

    move-result v32

    .line 207
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getMapY()I

    move-result v33

    .line 208
    nop

    .line 209
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;->getGraphicsId()I

    move-result v35

    .line 204
    move-object/from16 v30, v9

    move-object/from16 v34, v1

    invoke-direct/range {v30 .. v35}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;I)V

    .line 201
    invoke-direct {v4, v5, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;-><init>(IILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;)V

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    .line 200
    .end local v19    # "$i$f$forEach":I
    .end local v24    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v37    # "matches":Ljava/util/Map;
    .restart local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v4    # "$i$f$forEach":I
    .restart local v9    # "matches":Ljava/util/Map;
    :cond_2b
    move-object/from16 v24, v3

    move/from16 v19, v4

    move-object/from16 v36, v5

    move-object/from16 v37, v9

    .line 213
    .end local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v4    # "$i$f$forEach":I
    .end local v9    # "matches":Ljava/util/Map;
    .restart local v19    # "$i$f$forEach":I
    .restart local v24    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v37    # "matches":Ljava/util/Map;
    :goto_17
    nop

    .line 519
    .end local v1    # "bitmap":Landroid/graphics/Bitmap;
    .end local v12    # "event":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ActiveObjectEvent;
    .end local v13    # "$i$a$-forEach-UnboundLiveObjectReader$read$5":I
    .end local v14    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    move-object/from16 v8, p2

    move/from16 v4, v19

    move-object/from16 v1, v23

    move-object/from16 v3, v24

    move-object/from16 v5, v36

    move-object/from16 v9, v37

    .end local v11    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_14

    .line 520
    .end local v19    # "$i$f$forEach":I
    .end local v23    # "currentEvents":Ljava/util/List;
    .end local v24    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v37    # "matches":Ljava/util/Map;
    .local v1, "currentEvents":Ljava/util/List;
    .restart local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v4    # "$i$f$forEach":I
    .restart local v9    # "matches":Ljava/util/Map;
    :cond_2c
    move-object/from16 v23, v1

    move-object/from16 v24, v3

    move/from16 v19, v4

    move-object/from16 v37, v9

    .line 215
    .end local v1    # "currentEvents":Ljava/util/List;
    .end local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v4    # "$i$f$forEach":I
    .end local v9    # "matches":Ljava/util/Map;
    .restart local v23    # "currentEvents":Ljava/util/List;
    .restart local v37    # "matches":Ljava/util/Map;
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v1, v3

    .line 216
    .local v1, "playerCenterX":F
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v3

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v5

    add-int/2addr v3, v5

    .line 217
    .local v3, "playerFeetY":I
    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 218
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda3;

    invoke-direct {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda3;-><init>(Ljava/util/Set;)V

    invoke-static {v5, v8}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda4;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda4;-><init>()V

    .line 223
    invoke-static {v5, v8}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 224
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;

    invoke-direct {v8, v0, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda5;-><init>(Ljava/util/List;Ljava/util/Set;)V

    invoke-static {v5, v8}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v5

    .line 225
    nop

    .local v5, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v8, 0x0

    .line 521
    .local v8, "$i$f$forEach":I
    invoke-interface {v5}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_18
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_33

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .restart local v11    # "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .local v12, "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    const/4 v13, 0x0

    .line 226
    .local v13, "$i$a$-forEach-UnboundLiveObjectReader$read$9":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getX()I

    move-result v14

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v15

    int-to-float v15, v15

    move-object/from16 v19, v5

    .end local v5    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v19, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    add-float/2addr v15, v5

    sub-float/2addr v15, v1

    div-float v15, v15, v18

    float-to-int v5, v15

    add-int/2addr v14, v5

    .line 227
    .local v14, "mapX":I
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getY()I

    move-result v5

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v15

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v24

    add-int v15, v15, v24

    sub-int/2addr v15, v3

    int-to-float v15, v15

    div-float v15, v15, v18

    float-to-int v15, v15

    add-int/2addr v5, v15

    .line 228
    .local v5, "mapY":I
    invoke-direct {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v42

    if-nez v42, :cond_2d

    move/from16 v35, v8

    move-object/from16 v36, v9

    move-object/from16 v31, v11

    goto/16 :goto_1d

    .line 229
    .local v42, "bitmap":Landroid/graphics/Bitmap;
    :cond_2d
    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v4

    rsub-int v4, v4, -0x100

    const/16 v44, 0x10

    const/16 v45, 0x0

    const/16 v43, 0x0

    move-object/from16 v38, v15

    move/from16 v39, v4

    move/from16 v40, v14

    move/from16 v41, v5

    invoke-direct/range {v38 .. v45}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;-><init>(IIILandroid/graphics/Bitmap;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v4, v15

    .line 233
    .local v4, "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v15}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v15

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v30, 0x0

    .line 522
    .local v30, "$i$f$firstOrNull":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v31

    :goto_19
    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->hasNext()Z

    move-result v32

    if-eqz v32, :cond_31

    invoke-interface/range {v31 .. v31}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v32

    .local v32, "element$iv":Ljava/lang/Object;
    move-object/from16 v33, v32

    check-cast v33, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;

    .local v33, "key":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    const/16 v34, 0x0

    .line 234
    .local v34, "$i$a$-firstOrNull-UnboundLiveObjectReader$read$9$existingKey$1":I
    move/from16 v35, v8

    .end local v8    # "$i$f$forEach":I
    .local v35, "$i$f$forEach":I
    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;->getWidth()I

    move-result v8

    move-object/from16 v36, v9

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v9

    if-ne v8, v9, :cond_2e

    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;->getHeight()I

    move-result v8

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v9

    if-ne v8, v9, :cond_2e

    .line 235
    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;->getMapX()I

    move-result v8

    sub-int/2addr v8, v14

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/4 v9, 0x1

    if-gt v8, v9, :cond_2f

    invoke-virtual/range {v33 .. v33}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;->getMapY()I

    move-result v8

    sub-int/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    if-gt v8, v9, :cond_2f

    move v8, v9

    goto :goto_1a

    .line 234
    :cond_2e
    const/4 v9, 0x1

    .line 235
    :cond_2f
    const/4 v8, 0x0

    .line 522
    .end local v33    # "key":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .end local v34    # "$i$a$-firstOrNull-UnboundLiveObjectReader$read$9$existingKey$1":I
    :goto_1a
    if-eqz v8, :cond_30

    goto :goto_1b

    :cond_30
    move/from16 v8, v35

    move-object/from16 v9, v36

    goto :goto_19

    .line 523
    .end local v32    # "element$iv":Ljava/lang/Object;
    .end local v35    # "$i$f$forEach":I
    .restart local v8    # "$i$f$forEach":I
    :cond_31
    move/from16 v35, v8

    move-object/from16 v36, v9

    const/4 v9, 0x1

    .end local v8    # "$i$f$forEach":I
    .restart local v35    # "$i$f$forEach":I
    const/16 v32, 0x0

    .line 233
    .end local v15    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v30    # "$i$f$firstOrNull":I
    :goto_1b
    move-object/from16 v8, v32

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;

    .line 237
    .local v8, "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    if-nez v8, :cond_32

    .line 238
    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;

    move-object/from16 v30, v8

    .end local v8    # "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .local v30, "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v8

    move-object/from16 v31, v11

    .end local v11    # "element$iv":Ljava/lang/Object;
    .local v31, "element$iv":Ljava/lang/Object;
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v11

    invoke-direct {v9, v14, v5, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;-><init>(IIII)V

    invoke-interface {v15, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1c

    .line 237
    .end local v30    # "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .end local v31    # "element$iv":Ljava/lang/Object;
    .restart local v8    # "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .restart local v11    # "element$iv":Ljava/lang/Object;
    :cond_32
    move-object/from16 v30, v8

    move-object/from16 v31, v11

    .line 240
    .end local v8    # "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .end local v11    # "element$iv":Ljava/lang/Object;
    .restart local v30    # "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .restart local v31    # "element$iv":Ljava/lang/Object;
    :goto_1c
    nop

    .line 521
    .end local v4    # "sprite":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;
    .end local v5    # "mapY":I
    .end local v12    # "candidate":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v13    # "$i$a$-forEach-UnboundLiveObjectReader$read$9":I
    .end local v14    # "mapX":I
    .end local v30    # "existingKey":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$FieldPropKey;
    .end local v42    # "bitmap":Landroid/graphics/Bitmap;
    :goto_1d
    move-object/from16 v5, v19

    move/from16 v8, v35

    move-object/from16 v9, v36

    const/high16 v4, 0x40000000    # 2.0f

    .end local v31    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_18

    .line 524
    .end local v19    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v35    # "$i$f$forEach":I
    .local v5, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v8, "$i$f$forEach":I
    :cond_33
    move-object/from16 v19, v5

    move/from16 v35, v8

    .line 247
    .end local v5    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v8    # "$i$f$forEach":I
    move-object v4, v0

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 248
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda7;

    invoke-direct {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda7;-><init>(Ljava/util/Set;)V

    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->filterNot(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda8;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda8;-><init>()V

    .line 249
    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 250
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda9;

    invoke-direct {v5, v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda9;-><init>(FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)V

    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 258
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda10;

    invoke-direct {v5, v7, v1, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda10;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;FILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;)V

    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 265
    const/4 v5, 0x4

    invoke-static {v4, v5}, Lkotlin/sequences/SequencesKt;->take(Lkotlin/sequences/Sequence;I)Lkotlin/sequences/Sequence;

    move-result-object v4

    .line 266
    invoke-static {v4}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v4

    .line 247
    nop

    .line 273
    .local v4, "transientIndicators":Ljava/util/List;
    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->learnedFieldProps:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    .line 274
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->liveSprites:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v8

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 525
    .local v9, "$i$f$map":I
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v8, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .local v11, "destination$iv$iv":Ljava/util/Collection;
    move-object v12, v8

    .local v12, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v13, 0x0

    .line 526
    .local v13, "$i$f$mapTo":I
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1e
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_34

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 527
    .local v15, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;

    .local v16, "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    const/16 v17, 0x0

    .local v17, "$i$f$read$stub_for_inlining$33":I
    const/16 v18, 0x0

    .line 274
    .local v18, "$i$a$-map-UnboundLiveObjectReader$read$10":I
    move-object/from16 v19, v0

    .end local v0    # "oamObjects":Ljava/util/List;
    .local v19, "oamObjects":Ljava/util/List;
    invoke-virtual/range {v16 .. v16}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;->getSprite()Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveMapSprite;

    move-result-object v0

    .line 527
    .end local v16    # "p0":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$CachedLiveSprite;
    .end local v17    # "$i$f$read$stub_for_inlining$33":I
    .end local v18    # "$i$a$-map-UnboundLiveObjectReader$read$10":I
    invoke-interface {v11, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v19

    goto :goto_1e

    .line 528
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    .end local v19    # "oamObjects":Ljava/util/List;
    .restart local v0    # "oamObjects":Ljava/util/List;
    :cond_34
    move-object/from16 v19, v0

    .end local v0    # "oamObjects":Ljava/util/List;
    .end local v11    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v13    # "$i$f$mapTo":I
    .restart local v19    # "oamObjects":Ljava/util/List;
    move-object v0, v11

    check-cast v0, Ljava/util/List;

    .line 525
    nop

    .end local v8    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$map":I
    check-cast v0, Ljava/lang/Iterable;

    .line 273
    invoke-static {v5, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    .line 275
    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    .line 273
    invoke-static {v0, v5}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 276
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 272
    return-object v0
.end method

.method public final readPlayerFrame(I)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;
    .locals 14
    .param p1, "spriteId"    # I

    .line 46
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/16 v2, 0x40

    if-ge p1, v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const/4 v3, 0x0

    if-nez v2, :cond_1

    return-object v3

    .line 47
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 48
    int-to-long v4, p1

    const-wide/16 v6, 0x44

    mul-long/2addr v4, v6

    const-wide/32 v6, 0x202063c

    add-long/2addr v4, v6

    .line 49
    nop

    .line 47
    const/16 v6, 0x8

    invoke-virtual {v2, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    if-nez v2, :cond_2

    .line 50
    return-object v3

    .line 51
    .local v2, "softwareBytes":[B
    :cond_2
    const/4 v4, -0x1

    invoke-direct {p0, v2, v1, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->readObject([BII)Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    move-result-object v4

    if-nez v4, :cond_3

    return-object v3

    .line 52
    .local v4, "softwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    :cond_3
    nop

    .line 53
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getPaletteIndex()I

    move-result v5

    if-nez v5, :cond_c

    .line 54
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getHeight()I

    move-result v5

    const/16 v6, 0x20

    if-ne v5, v6, :cond_c

    .line 55
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->SUPPORTED_PLAYER_WIDTHS:Ljava/util/Set;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getWidth()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 56
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getX()I

    move-result v5

    if-ltz v5, :cond_4

    const/16 v6, 0xf0

    if-ge v5, v6, :cond_4

    move v5, v0

    goto :goto_1

    :cond_4
    move v5, v1

    :goto_1
    if-eqz v5, :cond_c

    .line 57
    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getY()I

    move-result v5

    if-ltz v5, :cond_5

    const/16 v6, 0xa0

    if-ge v5, v6, :cond_5

    goto :goto_2

    :cond_5
    move v0, v1

    :goto_2
    if-nez v0, :cond_6

    goto/16 :goto_4

    .line 60
    :cond_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v5, 0x7000000

    const/16 v7, 0x400

    invoke-virtual {v0, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_7

    return-object v3

    .line 61
    .local v0, "hardwareBytes":[B
    :cond_7
    const/16 v5, 0x80

    invoke-static {v1, v5}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 62
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;[B)V

    invoke-static {v1, v5}, Lkotlin/sequences/SequencesKt;->mapNotNull(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v1

    .line 63
    nop

    .local v1, "$this$firstOrNull$iv":Lkotlin/sequences/Sequence;
    const/4 v5, 0x0

    .line 462
    .local v5, "$i$f$firstOrNull":I
    invoke-interface {v1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    const/4 v9, 0x0

    .line 63
    .local v9, "$i$a$-firstOrNull-UnboundLiveObjectReader$readPlayerFrame$hardwareObject$2":I
    invoke-virtual {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->hasSameAttributes(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Z

    move-result v8

    .line 462
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v9    # "$i$a$-firstOrNull-UnboundLiveObjectReader$readPlayerFrame$hardwareObject$2":I
    if-eqz v8, :cond_8

    goto :goto_3

    .line 463
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_9
    move-object v7, v3

    .line 63
    .end local v1    # "$this$firstOrNull$iv":Lkotlin/sequences/Sequence;
    .end local v5    # "$i$f$firstOrNull":I
    :goto_3
    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;

    .line 61
    if-nez v7, :cond_a

    .line 64
    return-object v3

    .line 61
    :cond_a
    move-object v1, v7

    .line 65
    .local v1, "hardwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader;->decodeObject(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_b

    return-object v3

    :cond_b
    move-object v3, v5

    .line 66
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;

    .line 67
    nop

    .line 68
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getPaletteIndex()I

    move-result v6

    .line 69
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;

    .line 70
    nop

    .line 71
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getOamSlot()I

    move-result v9

    .line 72
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getAttribute0()I

    move-result v10

    .line 73
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getAttribute1()I

    move-result v11

    .line 74
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;->getAttribute2()I

    move-result v12

    .line 69
    move-object v7, v13

    move v8, p1

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;-><init>(IIIII)V

    .line 66
    invoke-direct {v5, v3, v6, v13}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerFrame;-><init>(Landroid/graphics/Bitmap;ILcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundPlayerOamIdentity;)V

    return-object v5

    .line 58
    .end local v0    # "hardwareBytes":[B
    .end local v1    # "hardwareObject":Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLiveObjectReader$ObjectAttributes;
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    :cond_c
    :goto_4
    return-object v3
.end method
