.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
.super Ljava/lang/Object;
.source "RetroArchLauncher.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchLauncher.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchLauncher.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,206:1\n1557#2:207\n1628#2,3:208\n774#2:211\n865#2,2:212\n1611#2,9:214\n1863#2:223\n1864#2:226\n1620#2:227\n774#2:228\n865#2,2:229\n1863#2,2:231\n295#2,2:233\n774#2:235\n865#2,2:236\n774#2:238\n865#2,2:239\n1#3:224\n1#3:225\n*S KotlinDebug\n*F\n+ 1 RetroArchLauncher.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher\n*L\n56#1:207\n56#1:208,3\n58#1:211\n58#1:212,2\n61#1:214,9\n61#1:223\n61#1:226\n61#1:227\n78#1:228\n78#1:229,2\n84#1:231,2\n191#1:233,2\n192#1:235\n192#1:236,2\n193#1:238\n193#1:239,2\n61#1:225\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\"\n\u0002\u0008\u000c\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u00010B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u00072\u0006\u0010\u001d\u001a\u00020\u001eJ\u0014\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u001c0\u00072\u0006\u0010\u001d\u001a\u00020\u001eJ\u000e\u0010 \u001a\u00020!2\u0006\u0010\u001d\u001a\u00020\u001eJ\u0016\u0010\"\u001a\u00020#2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0005J\u001a\u0010%\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u001d\u001a\u00020\u001e2\u0008\u0008\u0002\u0010&\u001a\u00020\u0005J\u001f\u0010\'\u001a\u00020!2\u0006\u0010\u001d\u001a\u00020\u001e2\n\u0008\u0002\u0010(\u001a\u0004\u0018\u00010\u0016\u00a2\u0006\u0002\u0010)J \u0010*\u001a\u00020!2\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010+\u001a\u00020,2\u0008\u0008\u0002\u0010(\u001a\u00020\u0016J\u001c\u0010-\u001a\u0004\u0018\u00010\u001c2\u0006\u0010\u001d\u001a\u00020\u001e2\u0008\u0008\u0002\u0010&\u001a\u00020\u0005H\u0002J\u0010\u0010.\u001a\u00020\u00052\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0018\u0010/\u001a\u00020\u00052\u0006\u0010\u001d\u001a\u00020\u001e2\u0006\u0010$\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0008\u001a\u0008\u0012\u0004\u0012\u00020\u00050\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u000b\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\"\u0010\u000e\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\"\u0010\u0010\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\"\u0010\u0012\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\rR\"\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0008\u0010\n\u001a\u0004\u0018\u00010\u0005@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\rR$\u0010\u0017\u001a\u0004\u0018\u00010\u00162\u0008\u0010\n\u001a\u0004\u0018\u00010\u0016@BX\u0086\u000e\u00a2\u0006\n\n\u0002\u0010\u001a\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u00061"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;",
        "",
        "<init>",
        "()V",
        "ACTIVITY",
        "",
        "KNOWN_PACKAGES",
        "",
        "RETROARCH_SYSTEMS",
        "",
        "value",
        "lastConfigError",
        "getLastConfigError",
        "()Ljava/lang/String;",
        "lastLaunchError",
        "getLastLaunchError",
        "lastTargetPackage",
        "getLastTargetPackage",
        "lastConfigPath",
        "getLastConfigPath",
        "lastRomPath",
        "getLastRomPath",
        "",
        "lastDisplayId",
        "getLastDisplayId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "targets",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;",
        "activity",
        "Landroid/app/Activity;",
        "runningTargets",
        "hasOpenDetectionAccess",
        "",
        "select",
        "",
        "packageName",
        "selectedPackage",
        "systemId",
        "open",
        "displayId",
        "(Landroid/app/Activity;Ljava/lang/Integer;)Z",
        "launch",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "findInstalled",
        "selectionError",
        "mainConfigPath",
        "Target",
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
.field private static final ACTIVITY:Ljava/lang/String; = "com.retroarch.browser.retroactivity.RetroActivityFuture"

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

.field private static final KNOWN_PACKAGES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final RETROARCH_SYSTEMS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile lastConfigError:Ljava/lang/String;

.field private static volatile lastConfigPath:Ljava/lang/String;

.field private static volatile lastDisplayId:Ljava/lang/Integer;

.field private static volatile lastLaunchError:Ljava/lang/String;

.field private static volatile lastRomPath:Ljava/lang/String;

.field private static volatile lastTargetPackage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

    .line 13
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "com.retroarch.aarch64"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "com.retroarch"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->KNOWN_PACKAGES:Ljava/util/List;

    .line 14
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "game_boy"

    aput-object v2, v1, v3

    const-string v2, "game_boy_advance"

    aput-object v2, v1, v4

    const-string v2, "playstation"

    aput-object v2, v1, v0

    const-string v2, "playstation_2"

    const/4 v0, 0x3

    aput-object v2, v1, v0

    const-string v2, "nes"

    const/4 v0, 0x4

    aput-object v2, v1, v0

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->RETROARCH_SYSTEMS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getKNOWN_PACKAGES$p()Ljava/util/List;
    .locals 1

    .line 11
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->KNOWN_PACKAGES:Ljava/util/List;

    return-object v0
.end method

.method private final findInstalled(Landroid/app/Activity;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .locals 15
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "systemId"    # Ljava/lang/String;

    .line 187
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    .line 188
    .local v0, "available":Ljava/util/List;
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->selectedPackage(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 190
    .local v1, "selected":Ljava/lang/String;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    sget-object v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->RETROARCH_SYSTEMS:Ljava/util/Set;

    move-object/from16 v4, p2

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return-object v2

    :cond_0
    move-object/from16 v4, p2

    .line 191
    :cond_1
    move-object v3, v0

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 233
    .local v5, "$i$f$firstOrNull":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .local v8, "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    const/4 v9, 0x0

    .line 191
    .local v9, "$i$a$-firstOrNull-RetroArchLauncher$findInstalled$1":I
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 233
    .end local v8    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v9    # "$i$a$-firstOrNull-RetroArchLauncher$findInstalled$1":I
    if-eqz v8, :cond_2

    move-object v2, v7

    goto :goto_0

    .line 234
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 191
    .end local v3    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$firstOrNull":I
    :goto_0
    check-cast v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    if-nez v2, :cond_9

    .line 192
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 235
    .local v3, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 236
    .local v7, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    const/4 v11, 0x0

    .line 192
    .local v11, "$i$a$-filter-RetroArchLauncher$findInstalled$2":I
    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v12

    check-cast v12, Ljava/lang/CharSequence;

    const-string v13, "retroarch"

    check-cast v13, Ljava/lang/CharSequence;

    const/4 v14, 0x1

    invoke-static {v12, v13, v14}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_2

    :cond_5
    const/4 v14, 0x0

    .line 236
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v11    # "$i$a$-filter-RetroArchLauncher$findInstalled$2":I
    :goto_2
    if-eqz v14, :cond_4

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 237
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 235
    nop

    .line 192
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .line 191
    if-nez v2, :cond_9

    .line 193
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .restart local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 238
    .restart local v3    # "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .restart local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 239
    .restart local v7    # "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .restart local v9    # "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .restart local v10    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    const/4 v11, 0x0

    .line 193
    .local v11, "$i$a$-filter-RetroArchLauncher$findInstalled$3":I
    sget-object v12, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->KNOWN_PACKAGES:Ljava/util/List;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    .line 239
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v11    # "$i$a$-filter-RetroArchLauncher$findInstalled$3":I
    if-eqz v10, :cond_7

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 240
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    :cond_8
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterTo":I
    check-cast v5, Ljava/util/List;

    .line 238
    nop

    .line 193
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->singleOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .line 191
    :cond_9
    return-object v2
.end method

.method static synthetic findInstalled$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .locals 0

    .line 186
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const-string p2, "game_boy_advance"

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->findInstalled(Landroid/app/Activity;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic launch$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/GameProfile;IILjava/lang/Object;)Z
    .locals 0

    .line 136
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->launch(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/GameProfile;I)Z

    move-result p0

    return p0
.end method

.method private final mainConfigPath(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 202
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->path(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/storage/emulated/0/Android/data/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/files/retroarch.cfg"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    invoke-static {p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->prepare(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic open$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;Landroid/app/Activity;Ljava/lang/Integer;ILjava/lang/Object;)Z
    .locals 0

    .line 100
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->open(Landroid/app/Activity;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static synthetic selectedPackage$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 89
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const-string p2, "game_boy_advance"

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->selectedPackage(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final selectionError(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1
    .param p1, "activity"    # Landroid/app/Activity;

    .line 196
    nop

    .line 197
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RetroArch was not found. Open the installed RetroArch app, then use Rescan."

    goto :goto_0

    .line 198
    :cond_0
    const-string v0, "Select the RetroArch app you use from the open-app list, then continue."

    .line 199
    :goto_0
    return-object v0
.end method


# virtual methods
.method public final getLastConfigError()Ljava/lang/String;
    .locals 1

    .line 38
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastConfigError:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastConfigPath()Ljava/lang/String;
    .locals 1

    .line 44
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastConfigPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastDisplayId()Ljava/lang/Integer;
    .locals 1

    .line 48
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastDisplayId:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getLastLaunchError()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastRomPath()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastRomPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getLastTargetPackage()Ljava/lang/String;
    .locals 1

    .line 42
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastTargetPackage:Ljava/lang/String;

    return-object v0
.end method

.method public final hasOpenDetectionAccess(Landroid/app/Activity;)Z
    .locals 2
    .param p1, "activity"    # Landroid/app/Activity;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchOpenDetector;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchOpenDetector;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchOpenDetector;->hasUsageAccess(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public final launch(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/GameProfile;I)Z
    .locals 20
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;
    .param p3, "displayId"    # I

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "activity"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "game"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    const/4 v0, 0x0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .line 138
    sget-object v4, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomStore;

    move-object v5, v2

    check-cast v5, Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->path(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    const/4 v0, 0x0

    .line 139
    .local v0, "$i$a$-ifBlank-RetroArchLauncher$launch$romPath$1":I
    move v4, v6

    .line 224
    .local v4, "it":Z
    const/4 v5, 0x0

    .line 139
    .local v5, "$i$a$-also-RetroArchLauncher$launch$romPath$1$1":I
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "No ROM is configured for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sput-object v7, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .end local v4    # "it":Z
    .end local v5    # "$i$a$-also-RetroArchLauncher$launch$romPath$1$1":I
    return v6

    .line 138
    .end local v0    # "$i$a$-ifBlank-RetroArchLauncher$launch$romPath$1":I
    :cond_0
    check-cast v4, Ljava/lang/String;

    .line 141
    .local v4, "romPath":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->findInstalled(Landroid/app/Activity;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    move-result-object v5

    if-nez v5, :cond_1

    move v0, v6

    .local v0, "it":Z
    const/4 v5, 0x0

    .line 142
    .local v5, "$i$a$-also-RetroArchLauncher$launch$target$1":I
    sget-object v7, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

    invoke-direct {v7, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->selectionError(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v7

    sput-object v7, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .line 143
    nop

    .line 141
    .end local v0    # "it":Z
    .end local v5    # "$i$a$-also-RetroArchLauncher$launch$target$1":I
    return v6

    .line 144
    .local v5, "target":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    :cond_1
    sget-object v7, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;

    move-object/from16 v8, p2

    invoke-virtual {v7, v8}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller;->coreForGame(Lcom/chimeragaming/pixelnavigator/GameProfile;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;

    move-result-object v7

    if-nez v7, :cond_2

    move v0, v6

    .restart local v0    # "it":Z
    const/4 v7, 0x0

    .line 145
    .local v7, "$i$a$-also-RetroArchLauncher$launch$core$1":I
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "No RetroArch core is configured for "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sput-object v8, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .line 146
    nop

    .line 144
    .end local v0    # "it":Z
    .end local v7    # "$i$a$-also-RetroArchLauncher$launch$core$1":I
    return v6

    .line 147
    .local v7, "core":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;
    :cond_2
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchCoreInstaller$Core;->getFileName()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "/data/user/0/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, "/cores/"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 148
    .local v8, "corePath":Ljava/lang/String;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->select(Landroid/app/Activity;Ljava/lang/String;)V

    .line 149
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v9

    sput-object v9, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastTargetPackage:Ljava/lang/String;

    .line 150
    sput-object v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastRomPath:Ljava/lang/String;

    .line 151
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sput-object v9, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastDisplayId:Ljava/lang/Integer;

    .line 152
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->mainConfigPath(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 153
    .local v9, "configPath":Ljava/lang/String;
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v10
    const-string v11, "dragon_quest_iv"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :dq4_renderer_ready
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;
    move-result-object v0
    invoke-static {v2, v3, v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererSetup;->prepare(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :dq4_renderer_prepared
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererSetup;->getLastError()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;
    const/4 v0, 0x0
    return v0
    :dq4_renderer_prepared
    move-object v9, v0
    :dq4_renderer_ready

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v10
    const-string v11, "wizardry_proving_grounds_nes"
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :wizardry_display_ready
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;
    move-result-object v0
    move/from16 v10, p3
    invoke-static {v2, v3, v0, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/WizardryDisplaySetup;->prepare(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :wizardry_display_prepared
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/WizardryDisplaySetup;->getLastError()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;
    const/4 v0, 0x0
    return v0
    :wizardry_display_prepared
    move-object v9, v0
    :wizardry_display_ready
    const/4 v0, 0x0
    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastConfigError:Ljava/lang/String;

    .line 154
    sput-object v9, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastConfigPath:Ljava/lang/String;

    .line 155
    new-instance v0, Landroid/content/Intent;

    const-string v10, "android.intent.action.MAIN"

    invoke-direct {v0, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v10, v0

    .local v10, "$this$launch_u24lambda_u2419":Landroid/content/Intent;
    const/4 v11, 0x0

    .line 156
    .local v11, "$i$a$-apply-RetroArchLauncher$launch$intent$1":I
    new-instance v12, Landroid/content/ComponentName;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "com.retroarch.browser.retroactivity.RetroActivityFuture"

    invoke-direct {v12, v13, v14}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 160
    const/high16 v12, 0x34000000

    invoke-virtual {v10, v12}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 161
    const-string v13, "ROM"

    invoke-virtual {v10, v13, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    const-string v14, "LIBRETRO"

    invoke-virtual {v10, v14, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    const-string v15, "CONFIGFILE"

    invoke-virtual {v10, v15, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    nop

    .line 155
    .end local v10    # "$this$launch_u24lambda_u2419":Landroid/content/Intent;
    .end local v11    # "$i$a$-apply-RetroArchLauncher$launch$intent$1":I
    nop

    .line 165
    .local v10, "intent":Landroid/content/Intent;
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    move/from16 v11, p3

    invoke-virtual {v0, v11}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v6

    .line 166
    .local v6, "options":Landroid/os/Bundle;
    nop

    .line 167
    const/16 v17, 0x1

    :try_start_0
    invoke-virtual {v2, v10, v6}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 168
    goto :goto_1

    .line 169
    :catch_0
    move-exception v0

    move-object/from16 v18, v0

    .line 170
    .local v18, "explicitError":Ljava/lang/Exception;
    nop

    .line 171
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getLaunchIntent$app_debug()Landroid/content/Intent;

    move-result-object v12

    invoke-direct {v0, v12}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v12, v0

    .local v12, "$this$launch_u24lambda_u2420":Landroid/content/Intent;
    const/16 v19, 0x0

    .line 172
    .local v19, "$i$a$-apply-RetroArchLauncher$launch$fallback$1":I
    const/high16 v1, 0x34000000

    invoke-virtual {v12, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 173
    invoke-virtual {v12, v13, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    invoke-virtual {v12, v14, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 175
    invoke-virtual {v12, v15, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 176
    nop

    .line 171
    .end local v12    # "$this$launch_u24lambda_u2420":Landroid/content/Intent;
    .end local v19    # "$i$a$-apply-RetroArchLauncher$launch$fallback$1":I
    nop

    .line 177
    .local v0, "fallback":Landroid/content/Intent;
    invoke-virtual {v2, v0, v6}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 178
    move/from16 v16, v17

    .end local v0    # "fallback":Landroid/content/Intent;
    goto :goto_0

    .line 179
    :catch_1
    move-exception v0

    .line 180
    .local v0, "fallbackError":Ljava/lang/Exception;
    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_3

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_3

    const-string v12, "launch activity unavailable"

    :cond_3
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v13, ": "

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .line 181
    const/16 v16, 0x0

    .end local v0    # "fallbackError":Ljava/lang/Exception;
    :goto_0
    move/from16 v17, v16

    .line 166
    .end local v18    # "explicitError":Ljava/lang/Exception;
    :goto_1
    return v17
.end method

.method public final open(Landroid/app/Activity;Ljava/lang/Integer;)Z
    .locals 12
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "displayId"    # Ljava/lang/Integer;

    const-string v0, "CONFIGFILE"

    const-string v1, "activity"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    nop

    .line 101
    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-static {p0, p1, v3, v1, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->findInstalled$default(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    move-result-object v1

    if-nez v1, :cond_0

    move v0, v2

    .local v0, "it":Z
    const/4 v1, 0x0

    .line 102
    .local v1, "$i$a$-also-RetroArchLauncher$open$target$1":I
    sget-object v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

    invoke-direct {v3, p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->selectionError(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .line 103
    nop

    .line 101
    .end local v0    # "it":Z
    .end local v1    # "$i$a$-also-RetroArchLauncher$open$target$1":I
    return v2

    .line 104
    .local v1, "target":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    :cond_0
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, p1, v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->select(Landroid/app/Activity;Ljava/lang/String;)V

    .line 105
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.MAIN"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v5, v4

    .local v5, "$this$open_u24lambda_u2412":Landroid/content/Intent;
    const/4 v6, 0x0

    .line 106
    .local v6, "$i$a$-apply-RetroArchLauncher$open$intent$1":I
    new-instance v7, Landroid/content/ComponentName;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "com.retroarch.browser.retroactivity.RetroActivityFuture"

    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 107
    nop

    .line 108
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning()Z

    move-result v7

    const/high16 v8, 0x14000000

    if-eqz v7, :cond_1

    const/high16 v7, 0x10020000

    goto :goto_0

    .line 109
    :cond_1
    move v7, v8

    .line 107
    :goto_0
    invoke-virtual {v5, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 111
    nop

    .line 105
    .end local v5    # "$this$open_u24lambda_u2412":Landroid/content/Intent;
    .end local v6    # "$i$a$-apply-RetroArchLauncher$open$intent$1":I
    nop

    .line 112
    .local v4, "intent":Landroid/content/Intent;
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->mainConfigPath(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 113
    .local v5, "configPath":Ljava/lang/String;
    sput-object v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastConfigError:Ljava/lang/String;

    .line 114
    sput-object v5, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastConfigPath:Ljava/lang/String;

    .line 115
    invoke-virtual {v4, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    if-eqz p2, :cond_2

    move-object v6, p2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .local v6, "it":I
    const/4 v7, 0x0

    .line 117
    .local v7, "$i$a$-let-RetroArchLauncher$open$options$1":I
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sput-object v9, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastDisplayId:Ljava/lang/Integer;

    .line 118
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v9

    invoke-virtual {v9, v6}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    move-result-object v9

    invoke-virtual {v9}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 116
    .end local v6    # "it":I
    .end local v7    # "$i$a$-let-RetroArchLauncher$open$options$1":I
    goto :goto_1

    :cond_2
    move-object v9, v3

    :goto_1
    move-object v6, v9

    .line 120
    .local v6, "options":Landroid/os/Bundle;
    nop

    .line 121
    if-nez v6, :cond_3

    :try_start_1
    invoke-virtual {p1, v4}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    :cond_3
    invoke-virtual {p1, v4, v6}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 122
    :catch_0
    move-exception v7

    .line 123
    .local v7, "explicitError":Ljava/lang/Exception;
    :try_start_2
    new-instance v9, Landroid/content/Intent;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getLaunchIntent$app_debug()Landroid/content/Intent;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v10, v9

    .local v10, "$this$open_u24lambda_u2414":Landroid/content/Intent;
    const/4 v11, 0x0

    .line 124
    .local v11, "$i$a$-apply-RetroArchLauncher$open$fallback$1":I
    invoke-virtual {v10, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 125
    invoke-virtual {v10, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    nop

    .line 123
    .end local v10    # "$this$open_u24lambda_u2414":Landroid/content/Intent;
    .end local v11    # "$i$a$-apply-RetroArchLauncher$open$fallback$1":I
    move-object v0, v9

    .line 127
    .local v0, "fallback":Landroid/content/Intent;
    if-nez v6, :cond_4

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p1, v0, v6}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    .line 129
    .end local v0    # "fallback":Landroid/content/Intent;
    .end local v7    # "explicitError":Ljava/lang/Exception;
    :goto_2
    sput-object v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 130
    nop

    .end local v1    # "target":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v4    # "intent":Landroid/content/Intent;
    .end local v5    # "configPath":Ljava/lang/String;
    .end local v6    # "options":Landroid/os/Bundle;
    const/4 v2, 0x1

    goto :goto_3

    .line 131
    :catch_1
    move-exception v0

    .line 132
    .local v0, "error":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    :cond_5
    sput-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->lastLaunchError:Ljava/lang/String;

    .line 133
    nop

    .line 134
    .end local v0    # "error":Ljava/lang/Exception;
    :goto_3
    return v2
.end method

.method public final runningTargets(Landroid/app/Activity;)Ljava/util/List;
    .locals 10
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;",
            ">;"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->targets(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 228
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 229
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .local v7, "p0":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    const/4 v8, 0x0

    .local v8, "$i$f$runningTargets$stub_for_inlining$8":I
    const/4 v9, 0x0

    .line 78
    .local v9, "$i$a$-filter-RetroArchLauncher$runningTargets$1":I
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->isRunning()Z

    move-result v7

    .line 229
    .end local v7    # "p0":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v8    # "$i$f$runningTargets$stub_for_inlining$8":I
    .end local v9    # "$i$a$-filter-RetroArchLauncher$runningTargets$1":I
    if-eqz v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 230
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 228
    nop

    .line 78
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    return-object v2
.end method

.method public final select(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 9
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "packageName"    # Ljava/lang/String;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    const-string v2, "retroarch_package"

    invoke-virtual {v0, v1, v2, p2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->setText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->RETROARCH_SYSTEMS:Ljava/util/Set;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 231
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

    check-cast v4, Ljava/lang/String;

    .local v4, "systemId":Ljava/lang/String;
    const/4 v5, 0x0

    .line 85
    .local v5, "$i$a$-forEach-RetroArchLauncher$select$1":I
    sget-object v6, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    move-object v7, p1

    check-cast v7, Landroid/content/Context;

    sget-object v8, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {v8, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->systemEmulatorPackageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8, p2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->setText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    nop

    .line 231
    .end local v4    # "systemId":Ljava/lang/String;
    .end local v5    # "$i$a$-forEach-RetroArchLauncher$select$1":I
    nop

    .end local v3    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 232
    :cond_0
    nop

    .line 87
    .end local v0    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach":I
    return-void
.end method

.method public final selectedPackage(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "systemId"    # Ljava/lang/String;

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    .line 91
    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    .line 92
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    invoke-virtual {v2, p2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->systemEmulatorPackageKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 93
    nop

    .line 90
    const-string v3, "N/A"

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 95
    .local v0, "assigned":Ljava/lang/String;
    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 96
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->RETROARCH_SYSTEMS:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return-object v2

    .line 97
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    move-object v3, p1

    check-cast v3, Landroid/content/Context;

    const-string v4, "retroarch_package"

    const-string v5, ""

    invoke-virtual {v1, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 224
    const/4 v1, 0x0

    .line 97
    .local v1, "$i$a$-ifBlank-RetroArchLauncher$selectedPackage$1":I
    nop

    .end local v1    # "$i$a$-ifBlank-RetroArchLauncher$selectedPackage$1":I
    goto :goto_0

    :cond_2
    move-object v2, v1

    :goto_0
    check-cast v2, Ljava/lang/String;

    return-object v2
.end method

.method public final targets(Landroid/app/Activity;)Ljava/util/List;
    .locals 27
    .param p1, "activity"    # Landroid/app/Activity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p1

    const-string v0, "activity"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 53
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    nop

    .line 54
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 55
    nop

    .line 53
    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    const-string v4, "queryIntentActivities(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .line 56
    nop

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 207
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v0

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 208
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 209
    .local v9, "item$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Landroid/content/pm/ResolveInfo;

    .local v10, "it":Landroid/content/pm/ResolveInfo;
    const/4 v11, 0x0

    .line 56
    .local v11, "$i$a$-map-RetroArchLauncher$targets$launcherPackages$1":I
    iget-object v12, v10, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v10, v12, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 209
    .end local v10    # "it":Landroid/content/pm/ResolveInfo;
    .end local v11    # "$i$a$-map-RetroArchLauncher$targets$launcherPackages$1":I
    invoke-interface {v5, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 210
    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    check-cast v5, Ljava/util/List;

    .line 207
    nop

    .line 56
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    nop

    .line 53
    move-object v4, v5

    .line 57
    .local v4, "launcherPackages":Ljava/util/List;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchOpenDetector;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchOpenDetector;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchOpenDetector;->openPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v5

    .line 58
    .local v5, "openPackages":Ljava/util/Set;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->KNOWN_PACKAGES:Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    move-object v6, v5

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v0, v6}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object v6, v4

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 211
    .local v7, "$i$f$filter":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 212
    .local v10, "$i$f$filterTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    .local v13, "it":Ljava/lang/String;
    const/4 v14, 0x0

    .line 58
    .local v14, "$i$a$-filter-RetroArchLauncher$targets$candidatePackages$1":I
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v15, v13

    check-cast v15, Ljava/lang/CharSequence;

    const-string v16, "retroarch"

    move-object/from16 v3, v16

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    invoke-static {v15, v3, v1}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    .line 212
    .end local v13    # "it":Ljava/lang/String;
    .end local v14    # "$i$a$-filter-RetroArchLauncher$targets$candidatePackages$1":I
    if-eqz v1, :cond_1

    invoke-interface {v8, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_1
    move-object/from16 v1, p1

    const/4 v3, 0x0

    goto :goto_1

    .line 213
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterTo":I
    move-object v1, v8

    check-cast v1, Ljava/util/List;

    .line 211
    nop

    .end local v6    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filter":I
    check-cast v1, Ljava/lang/Iterable;

    .line 58
    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 59
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    .line 58
    move-object v1, v0

    .line 60
    .local v1, "candidatePackages":Ljava/util/List;
    move-object v0, v1

    check-cast v0, Ljava/lang/Iterable;

    .line 61
    move-object v3, v0

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 214
    .local v6, "$i$f$mapNotNull":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    move-object v8, v0

    .end local v0    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    const/4 v9, 0x0

    .line 222
    .local v9, "$i$f$mapNotNullTo":I
    move-object v10, v7

    .local v10, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 223
    .local v11, "$i$f$forEach":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    .local v14, "element$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 222
    .local v15, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v16, v1

    .end local v1    # "candidatePackages":Ljava/util/List;
    .local v16, "candidatePackages":Ljava/util/List;
    move-object v1, v14

    check-cast v1, Ljava/lang/String;

    .local v1, "packageName":Ljava/lang/String;
    const/16 v24, 0x0

    .line 62
    .local v24, "$i$a$-mapNotNull-RetroArchLauncher$targets$1":I
    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v23

    const/16 v18, 0x0

    if-nez v23, :cond_3

    move-object/from16 v25, v3

    move-object/from16 v26, v4

    goto/16 :goto_a

    .line 63
    .local v23, "launchIntent":Landroid/content/Intent;
    :cond_3
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

    :try_start_0
    sget-object v19, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 224
    .local v0, "$this$targets_u24lambda_u244_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
    const/16 v19, 0x0

    .line 63
    .local v19, "$i$a$-runCatching-RetroArchLauncher$targets$1$app$1":I
    move-object/from16 v25, v3

    const/4 v3, 0x0

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v25, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :try_start_1
    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v20

    .end local v0    # "$this$targets_u24lambda_u244_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
    .end local v19    # "$i$a$-runCatching-RetroArchLauncher$targets$1$app$1":I
    invoke-static/range {v20 .. v20}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_3

    .end local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :catchall_1
    move-exception v0

    move-object/from16 v25, v3

    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .restart local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    :goto_3
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_4
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v0, v18

    :cond_4
    move-object v3, v0

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 64
    .local v3, "app":Landroid/content/pm/ApplicationInfo;
    sget-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;

    :try_start_2
    sget-object v19, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 224
    .local v0, "$this$targets_u24lambda_u244_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
    const/16 v19, 0x0

    .line 64
    .local v19, "$i$a$-runCatching-RetroArchLauncher$targets$1$version$1":I
    move-object/from16 v17, v0

    move-object/from16 v26, v4

    const/4 v4, 0x0

    .end local v0    # "$this$targets_u24lambda_u244_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
    .end local v4    # "launcherPackages":Ljava/util/List;
    .local v17, "$this$targets_u24lambda_u244_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
    .local v26, "launcherPackages":Ljava/util/List;
    :try_start_3
    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .end local v17    # "$this$targets_u24lambda_u244_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;
    .end local v19    # "$i$a$-runCatching-RetroArchLauncher$targets$1$version$1":I
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    goto :goto_5

    .end local v26    # "launcherPackages":Ljava/util/List;
    .restart local v4    # "launcherPackages":Ljava/util/List;
    :catchall_3
    move-exception v0

    move-object/from16 v26, v4

    const/4 v4, 0x0

    .end local v4    # "launcherPackages":Ljava/util/List;
    .restart local v26    # "launcherPackages":Ljava/util/List;
    :goto_5
    sget-object v17, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_6
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_5

    goto :goto_7

    :cond_5
    move-object/from16 v18, v0

    :goto_7
    move-object/from16 v0, v18

    check-cast v0, Ljava/lang/String;

    .line 65
    .local v0, "version":Ljava/lang/String;
    nop

    .line 66
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 67
    if-eqz v3, :cond_7

    .line 224
    move-object/from16 v17, v3

    .local v17, "p0":Landroid/content/pm/ApplicationInfo;
    const/16 v18, 0x0

    .local v18, "$i$a$-let-RetroArchLauncher$targets$1$1":I
    const/16 v19, 0x0

    .line 67
    .local v19, "$i$f$targets$lambda$4$stub_for_inlining":I
    move-object/from16 v4, v17

    .end local v17    # "p0":Landroid/content/pm/ApplicationInfo;
    .local v4, "p0":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {v2, v4}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v4

    .end local v4    # "p0":Landroid/content/pm/ApplicationInfo;
    .end local v18    # "$i$a$-let-RetroArchLauncher$targets$1$1":I
    .end local v19    # "$i$f$targets$lambda$4$stub_for_inlining":I
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_6

    goto :goto_8

    :cond_6
    move-object/from16 v20, v4

    goto :goto_9

    :cond_7
    :goto_8
    move-object/from16 v20, v1

    :goto_9
    invoke-static/range {v20 .. v20}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 68
    nop

    .line 69
    invoke-interface {v5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v22

    .line 70
    nop

    .line 65
    new-instance v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    move-object/from16 v18, v4

    move-object/from16 v19, v1

    move-object/from16 v21, v0

    invoke-direct/range {v18 .. v23}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/content/Intent;)V

    .line 71
    nop

    .line 222
    .end local v0    # "version":Ljava/lang/String;
    .end local v1    # "packageName":Ljava/lang/String;
    .end local v3    # "app":Landroid/content/pm/ApplicationInfo;
    .end local v23    # "launchIntent":Landroid/content/Intent;
    .end local v24    # "$i$a$-mapNotNull-RetroArchLauncher$targets$1":I
    :goto_a
    if-eqz v18, :cond_8

    move-object/from16 v0, v18

    .line 225
    .local v0, "it$iv$iv":Ljava/lang/Object;
    const/4 v1, 0x0

    .line 222
    .local v1, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 223
    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v1    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v15    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_8
    move-object/from16 v1, v16

    move-object/from16 v3, v25

    move-object/from16 v4, v26

    .end local v13    # "element$iv$iv$iv":Ljava/lang/Object;
    goto/16 :goto_2

    .line 226
    .end local v16    # "candidatePackages":Ljava/util/List;
    .end local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v26    # "launcherPackages":Ljava/util/List;
    .local v1, "candidatePackages":Ljava/util/List;
    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .local v4, "launcherPackages":Ljava/util/List;
    :cond_9
    move-object/from16 v16, v1

    move-object/from16 v25, v3

    .line 227
    .end local v1    # "candidatePackages":Ljava/util/List;
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v10    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$forEach":I
    .restart local v16    # "candidatePackages":Ljava/util/List;
    .restart local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    nop

    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$i$f$mapNotNullTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 214
    nop

    .end local v6    # "$i$f$mapNotNull":I
    .end local v25    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    check-cast v0, Ljava/lang/Iterable;

    .line 73
    new-instance v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$compareByDescending$1;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$compareByDescending$1;-><init>()V

    check-cast v1, Ljava/util/Comparator;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$thenBy$1;

    invoke-direct {v3, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$thenBy$1;-><init>(Ljava/util/Comparator;)V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 60
    return-object v0
.end method
