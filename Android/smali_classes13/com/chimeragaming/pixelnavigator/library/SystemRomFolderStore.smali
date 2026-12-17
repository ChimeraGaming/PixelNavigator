.class public final Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
.super Ljava/lang/Object;
.source "SystemRomFolderStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;,
        Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$WritableRomFile;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSystemRomFolderStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SystemRomFolderStore.kt\ncom/chimeragaming/pixelnavigator/library/SystemRomFolderStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,174:1\n1#2:175\n1971#3,14:176\n774#3:190\n865#3,2:191\n1755#3,3:193\n*S KotlinDebug\n*F\n+ 1 SystemRomFolderStore.kt\ncom/chimeragaming/pixelnavigator/library/SystemRomFolderStore\n*L\n48#1:176,14\n140#1:190\n140#1:191,2\n162#1:193,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000T\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\"\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002!\"B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005J\u001e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0018\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u0010J\u0018\u0010\u0011\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005J \u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005J\u001e\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005J\u0012\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0002J\u0018\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u0014\u001a\u00020\u00052\u0006\u0010\u000f\u001a\u00020\u0010H\u0002J\u0018\u0010\u001a\u001a\u00020\u00162\u0006\u0010\u001b\u001a\u00020\u00052\u0006\u0010\u001c\u001a\u00020\u0005H\u0002J\u0010\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u0005H\u0002J\u0016\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020\u00050 2\u0006\u0010\n\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;",
        "",
        "<init>",
        "()V",
        "PREFS",
        "",
        "uri",
        "Landroid/net/Uri;",
        "context",
        "Landroid/content/Context;",
        "systemId",
        "set",
        "",
        "find",
        "Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "displayName",
        "writableFile",
        "Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$WritableRomFile;",
        "fileName",
        "deleteFile",
        "",
        "physicalPath",
        "matchScore",
        "",
        "hasPartMarker",
        "file",
        "marker",
        "normalize",
        "value",
        "extensions",
        "",
        "RomFile",
        "WritableRomFile",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_system_rom_folders"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final extensions(Ljava/lang/String;)Ljava/util/Set;
    .locals 7
    .param p1, "systemId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "nes"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :not_nes

    const-string v0, "nes"

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    :not_nes
    .line 168
    nop

    .line 169
    const-string v0, "game_boy_advance"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "gba"

    if-eqz v0, :cond_0

    invoke-static {v1}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    .line 170
    :cond_0
    const-string v0, "game_boy"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "gbc"

    const/4 v3, 0x2

    const-string v4, "gb"

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    new-array v0, v3, [Ljava/lang/String;

    aput-object v4, v0, v6

    aput-object v2, v0, v5

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    .line 171
    :cond_1
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    aput-object v1, v0, v6

    aput-object v4, v0, v5

    aput-object v2, v0, v3

    const/4 v1, 0x3

    const-string v2, "bin"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "iso"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "chd"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "cue"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "pbp"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "m3u"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    .line 172
    :goto_0
    return-object v0
.end method

.method private final hasPartMarker(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 15
    .param p1, "file"    # Ljava/lang/String;
    .param p2, "marker"    # Ljava/lang/String;

    .line 159
    move-object/from16 v0, p2

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v7, 0x1

    new-array v2, v7, [C

    const/4 v8, 0x0

    const/16 v3, 0x20

    aput-char v3, v2, v8

    const/4 v5, 0x6

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 160
    .local v1, "tokens":Ljava/util/List;
    const-string v2, "elysium"

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 161
    .local v2, "index":I
    add-int/lit8 v3, v2, 0x1

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 162
    move-object v9, v1

    check-cast v9, Ljava/lang/Iterable;

    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/collections/CollectionsKt;->windowed$default(Ljava/lang/Iterable;IIZILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 193
    .local v4, "$i$f$any":I
    instance-of v5, v3, Ljava/util/Collection;

    if-eqz v5, :cond_0

    move-object v5, v3

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    move v3, v8

    goto :goto_1

    .line 194
    :cond_0
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v9, v6

    check-cast v9, Ljava/util/List;

    const/4 v10, 0x0

    .line 162
    .local v10, "$i$a$-any-SystemRomFolderStore$hasPartMarker$1":I
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .local v11, "first":Ljava/lang/String;
    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .local v9, "second":Ljava/lang/String;
    const-string v12, "part"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    move v9, v7

    goto :goto_0

    :cond_2
    move v9, v8

    .line 194
    .end local v9    # "second":Ljava/lang/String;
    .end local v10    # "$i$a$-any-SystemRomFolderStore$hasPartMarker$1":I
    .end local v11    # "first":Ljava/lang/String;
    :goto_0
    if-eqz v9, :cond_1

    move v3, v7

    goto :goto_1

    .line 195
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_3
    move v3, v8

    .line 162
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_1
    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    move v7, v8

    goto :goto_3

    :cond_5
    :goto_2
    nop

    .line 161
    :goto_3
    return v7
.end method

.method private final matchScore(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/GameProfile;)I
    .locals 32
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;

    invoke-static/range {p1 .. p2}, Lcom/chimeragaming/pixelnavigator/ui/MissingRomPrompt;->rejectFolderMatch(Ljava/lang/String;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :water_blue_match_allowed
    const/4 v0, 0x0
    return v0

    :water_blue_match_allowed

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;
    move-result-object v0
    move-object/from16 v1, p1
    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->allowsFolderMatch(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :title_identity_match_allowed
    const/4 v0, 0x0
    return v0

    :title_identity_match_allowed
    .line 125
    move-object/from16 v0, p0

    const/16 v1, 0x2e

    const/4 v2, 0x0

    const/4 v3, 0x2

    move-object/from16 v4, p1

    invoke-static {v4, v1, v2, v3, v2}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 127
    .local v5, "file":Ljava/lang/String;
    nop

    .line 128
    nop

    .line 126
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getRomPath()Ljava/lang/String;

    move-result-object v6

    .line 127
    if-eqz v6, :cond_0

    .line 126
    nop

    .line 127
    const/16 v7, 0x2f

    invoke-static {v6, v7, v2, v3, v2}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 128
    if-eqz v6, :cond_0

    .line 126
    nop

    .line 128
    invoke-static {v6, v1, v2, v3, v2}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 127
    :cond_0
    move-object v1, v2

    .line 126
    :goto_0
    nop

    .line 130
    .local v1, "registeredName":Ljava/lang/String;
    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v1, v6, v12

    .line 131
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    aput-object v7, v6, v8

    .line 130
    nop

    .line 132
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v13

    const/16 v17, 0x4

    const/16 v18, 0x0

    const/16 v14, 0x5f

    const/16 v15, 0x20

    const/16 v16, 0x0

    invoke-static/range {v13 .. v18}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v3

    .line 130
    nop

    .line 129
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    .line 134
    .local v13, "candidates":Ljava/util/List;
    move-object v6, v13

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .local v7, "candidate":Ljava/lang/String;
    const/4 v9, 0x0

    .line 135
    .local v9, "$i$a$-maxOf-SystemRomFolderStore$matchScore$score$1":I
    sget-object v10, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    invoke-direct {v10, v7}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 136
    .local v10, "normalized":Ljava/lang/String;
    nop

    .line 137
    invoke-static {v5, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    const/16 v14, 0x20

    const/16 v16, 0x3e8

    const/16 v17, 0x2bc

    const/16 v18, 0x1f4

    if-eqz v11, :cond_2

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    move-object/from16 v26, v7

    if-eqz v11, :cond_1

    const/16 v4, 0x7d0

    goto/16 :goto_4

    :cond_1
    move/from16 v4, v16

    goto/16 :goto_4

    .line 138
    :cond_2
    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    move-object v15, v10

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v11, v15, v12, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    move-object/from16 v26, v7

    move/from16 v4, v17

    goto/16 :goto_4

    .line 139
    :cond_3
    move-object v11, v10

    check-cast v11, Ljava/lang/CharSequence;

    move-object v15, v5

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v11, v15, v12, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    move-object/from16 v26, v7

    move/from16 v4, v18

    goto/16 :goto_4

    .line 140
    :cond_4
    move-object/from16 v19, v10

    check-cast v19, Ljava/lang/CharSequence;

    new-array v11, v8, [C

    aput-char v14, v11, v12

    const/16 v23, 0x6

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v20, v11

    invoke-static/range {v19 .. v24}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 190
    .local v15, "$i$f$filter":I
    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v14, v19

    check-cast v14, Ljava/util/Collection;

    .local v14, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v19, v11

    .local v19, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/16 v21, 0x0

    .line 191
    .local v21, "$i$f$filterTo":I
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    :goto_1
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_8

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v24, v8

    check-cast v24, Ljava/lang/String;

    .local v24, "it":Ljava/lang/String;
    const/16 v25, 0x0

    .line 140
    .local v25, "$i$a$-filter-SystemRomFolderStore$matchScore$score$1$1":I
    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->length()I

    move-result v2

    if-le v2, v3, :cond_5

    move-object v2, v5

    check-cast v2, Ljava/lang/CharSequence;

    move-object/from16 v4, v24

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v26, v7

    const/4 v7, 0x0

    .end local v7    # "candidate":Ljava/lang/String;
    .local v26, "candidate":Ljava/lang/String;
    invoke-static {v2, v4, v12, v3, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x1

    goto :goto_2

    .end local v26    # "candidate":Ljava/lang/String;
    .restart local v7    # "candidate":Ljava/lang/String;
    :cond_5
    move-object/from16 v26, v7

    .end local v7    # "candidate":Ljava/lang/String;
    .restart local v26    # "candidate":Ljava/lang/String;
    :cond_6
    move v2, v12

    .line 191
    .end local v24    # "it":Ljava/lang/String;
    .end local v25    # "$i$a$-filter-SystemRomFolderStore$matchScore$score$1$1":I
    :goto_2
    if-eqz v2, :cond_7

    invoke-interface {v14, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_7
    move-object/from16 v4, p1

    move-object/from16 v7, v26

    const/4 v2, 0x0

    const/4 v8, 0x1

    goto :goto_1

    .line 192
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "candidate":Ljava/lang/String;
    .restart local v7    # "candidate":Ljava/lang/String;
    :cond_8
    move-object/from16 v26, v7

    .end local v7    # "candidate":Ljava/lang/String;
    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .end local v19    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$filterTo":I
    .restart local v26    # "candidate":Ljava/lang/String;
    move-object v2, v14

    check-cast v2, Ljava/util/List;

    .line 190
    nop

    .end local v11    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 140
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v12

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 175
    nop

    .local v7, "it":Ljava/lang/String;
    const/4 v8, 0x0

    .line 140
    .local v8, "$i$a$-sumOfInt-SystemRomFolderStore$matchScore$score$1$2":I
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    mul-int/lit8 v11, v11, 0xa

    .end local v7    # "it":Ljava/lang/String;
    .end local v8    # "$i$a$-sumOfInt-SystemRomFolderStore$matchScore$score$1$2":I
    add-int/2addr v4, v11

    goto :goto_3

    .line 141
    :cond_9
    :goto_4
    nop

    .line 134
    .end local v9    # "$i$a$-maxOf-SystemRomFolderStore$matchScore$score$1":I
    .end local v10    # "normalized":Ljava/lang/String;
    .end local v26    # "candidate":Ljava/lang/String;
    nop

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .local v2, "candidate":Ljava/lang/String;
    const/4 v7, 0x0

    .line 135
    .local v7, "$i$a$-maxOf-SystemRomFolderStore$matchScore$score$1":I
    sget-object v8, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    invoke-direct {v8, v2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 136
    .local v8, "normalized":Ljava/lang/String;
    nop

    .line 137
    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    move-object/from16 v26, v1

    move-object/from16 v27, v2

    if-eqz v9, :cond_a

    const/16 v2, 0x7d0

    goto/16 :goto_9

    :cond_a
    move/from16 v2, v16

    goto/16 :goto_9

    .line 138
    :cond_b
    move-object v9, v5

    check-cast v9, Ljava/lang/CharSequence;

    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    const/4 v11, 0x0

    invoke-static {v9, v10, v12, v3, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    move-object/from16 v26, v1

    move-object/from16 v27, v2

    move/from16 v2, v17

    goto/16 :goto_9

    .line 139
    :cond_c
    move-object v9, v8

    check-cast v9, Ljava/lang/CharSequence;

    move-object v10, v5

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v9, v10, v12, v3, v11}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d

    move-object/from16 v26, v1

    move-object/from16 v27, v2

    move/from16 v2, v18

    goto/16 :goto_9

    .line 140
    :cond_d
    move-object/from16 v26, v8

    check-cast v26, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    new-array v10, v9, [C

    const/16 v11, 0x20

    aput-char v11, v10, v12

    const/16 v30, 0x6

    const/16 v31, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v27, v10

    invoke-static/range {v26 .. v31}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 190
    .local v14, "$i$f$filter":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v19, v10

    .restart local v19    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 191
    .local v20, "$i$f$filterTo":I
    invoke-interface/range {v19 .. v19}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_6
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_11

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v22, v9

    check-cast v22, Ljava/lang/String;

    .local v22, "it":Ljava/lang/String;
    const/16 v24, 0x0

    .line 140
    .local v24, "$i$a$-filter-SystemRomFolderStore$matchScore$score$1$1":I
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v11

    if-le v11, v3, :cond_e

    move-object v11, v5

    check-cast v11, Ljava/lang/CharSequence;

    move-object/from16 v26, v1

    .end local v1    # "registeredName":Ljava/lang/String;
    .local v26, "registeredName":Ljava/lang/String;
    move-object/from16 v1, v22

    check-cast v1, Ljava/lang/CharSequence;

    move-object/from16 v27, v2

    const/4 v2, 0x0

    .end local v2    # "candidate":Ljava/lang/String;
    .local v27, "candidate":Ljava/lang/String;
    invoke-static {v11, v1, v12, v3, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_7

    .end local v26    # "registeredName":Ljava/lang/String;
    .end local v27    # "candidate":Ljava/lang/String;
    .restart local v1    # "registeredName":Ljava/lang/String;
    .restart local v2    # "candidate":Ljava/lang/String;
    :cond_e
    move-object/from16 v26, v1

    move-object/from16 v27, v2

    .end local v1    # "registeredName":Ljava/lang/String;
    .end local v2    # "candidate":Ljava/lang/String;
    .restart local v26    # "registeredName":Ljava/lang/String;
    .restart local v27    # "candidate":Ljava/lang/String;
    :cond_f
    move v1, v12

    .line 191
    .end local v22    # "it":Ljava/lang/String;
    .end local v24    # "$i$a$-filter-SystemRomFolderStore$matchScore$score$1$1":I
    :goto_7
    if-eqz v1, :cond_10

    invoke-interface {v15, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_10
    move-object/from16 v1, v26

    move-object/from16 v2, v27

    const/4 v9, 0x1

    const/16 v11, 0x20

    goto :goto_6

    .line 192
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "registeredName":Ljava/lang/String;
    .end local v27    # "candidate":Ljava/lang/String;
    .restart local v1    # "registeredName":Ljava/lang/String;
    .restart local v2    # "candidate":Ljava/lang/String;
    :cond_11
    move-object/from16 v26, v1

    move-object/from16 v27, v2

    .end local v1    # "registeredName":Ljava/lang/String;
    .end local v2    # "candidate":Ljava/lang/String;
    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v19    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$filterTo":I
    .restart local v26    # "registeredName":Ljava/lang/String;
    .restart local v27    # "candidate":Ljava/lang/String;
    move-object v1, v15

    check-cast v1, Ljava/util/List;

    .line 190
    nop

    .end local v10    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$filter":I
    check-cast v1, Ljava/lang/Iterable;

    .line 140
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v12

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 175
    nop

    .local v9, "it":Ljava/lang/String;
    const/4 v10, 0x0

    .line 140
    .local v10, "$i$a$-sumOfInt-SystemRomFolderStore$matchScore$score$1$2":I
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    mul-int/lit8 v11, v11, 0xa

    .end local v9    # "it":Ljava/lang/String;
    .end local v10    # "$i$a$-sumOfInt-SystemRomFolderStore$matchScore$score$1$2":I
    add-int/2addr v2, v11

    goto :goto_8

    .line 141
    :cond_12
    :goto_9
    nop

    .line 134
    .end local v7    # "$i$a$-maxOf-SystemRomFolderStore$matchScore$score$1":I
    .end local v8    # "normalized":Ljava/lang/String;
    .end local v27    # "candidate":Ljava/lang/String;
    if-ge v4, v2, :cond_13

    move v4, v2

    :cond_13
    move-object/from16 v1, v26

    goto/16 :goto_5

    .end local v26    # "registeredName":Ljava/lang/String;
    .restart local v1    # "registeredName":Ljava/lang/String;
    :cond_14
    move-object/from16 v26, v1

    .end local v1    # "registeredName":Ljava/lang/String;
    .restart local v26    # "registeredName":Ljava/lang/String;
    move v1, v4

    .line 146
    .local v1, "score":I
    nop

    .line 147
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v4, "_part_a"

    const/4 v6, 0x0

    invoke-static {v2, v4, v12, v3, v6}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    const-string v6, "a"

    if-eqz v2, :cond_15

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->hasPartMarker(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_a

    .line 148
    :cond_15
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-static {v2, v4, v12, v3, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    const/16 v4, -0x1f4

    const-string v7, "b"

    if-eqz v2, :cond_16

    invoke-direct {v0, v5, v7}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->hasPartMarker(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    move/from16 v18, v4

    goto :goto_a

    .line 149
    :cond_16
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v8, "_part_b"

    const/4 v9, 0x0

    invoke-static {v2, v8, v12, v3, v9}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-direct {v0, v5, v7}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->hasPartMarker(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    goto :goto_a

    .line 150
    :cond_17
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x0

    invoke-static {v2, v8, v12, v3, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-direct {v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->hasPartMarker(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18

    move/from16 v18, v4

    goto :goto_a

    .line 151
    :cond_18
    move/from16 v18, v12

    .line 146
    :goto_a
    add-int v1, v1, v18

    .line 153
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v7, " "

    const-string v8, ""

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 154
    .local v2, "version":Ljava/lang/String;
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_19

    const/4 v10, 0x4

    const/4 v11, 0x0

    const-string v7, " "

    const-string v8, ""

    const/4 v9, 0x0

    move-object v6, v5

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    move-object v6, v2

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    invoke-static {v4, v6, v12, v3, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_19

    add-int/lit16 v1, v1, 0xfa

    .line 155
    :cond_19
    return v1

    .line 134
    .end local v2    # "version":Ljava/lang/String;
    .end local v26    # "registeredName":Ljava/lang/String;
    .local v1, "registeredName":Ljava/lang/String;
    :cond_1a
    move-object/from16 v26, v1

    .end local v1    # "registeredName":Ljava/lang/String;
    .restart local v26    # "registeredName":Ljava/lang/String;
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1
.end method

.method private final normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "value"    # Ljava/lang/String;

    .line 165
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    .line 166
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "[^a-z0-9]+"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final physicalPath(Landroid/net/Uri;)Ljava/lang/String;
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;

    .line 116
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.android.externalstorage.documents"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 117
    :cond_0
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    .line 175
    .local v0, "$this$physicalPath_u24lambda_u2414":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/4 v2, 0x0

    .line 117
    .local v2, "$i$a$-runCatching-SystemRomFolderStore$physicalPath$id$1":I
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->documentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .end local v0    # "$this$physicalPath_u24lambda_u2414":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v2    # "$i$a$-runCatching-SystemRomFolderStore$physicalPath$id$1":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v0, v1

    :cond_1
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    return-object v1

    .line 118
    .local v0, "id":Ljava/lang/String;
    :cond_2
    const/4 v2, 0x2

    const/16 v3, 0x3a

    invoke-static {v0, v3, v1, v2, v1}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 119
    .local v1, "volume":Ljava/lang/String;
    const-string v2, ""

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [C

    const/16 v5, 0x2f

    const/4 v6, 0x0

    aput-char v5, v4, v6

    invoke-static {v2, v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v2

    .line 120
    .local v2, "relative":Ljava/lang/String;
    const-string v4, "primary"

    invoke-static {v1, v4, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "/storage/emulated/0"

    goto :goto_1

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/storage/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 121
    .local v3, "root":Ljava/lang/String;
    :goto_1
    move-object v4, v2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v4, v3

    goto :goto_2

    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    return-object v4
.end method


# virtual methods
.method public final deleteFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemId"    # Ljava/lang/String;
    .param p3, "fileName"    # Ljava/lang/String;

    move-object/from16 v1, p3

    const-string v0, "context"

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemId"

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->uri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v4, 0x0

    if-nez v0, :cond_0

    return v4

    :cond_0
    move-object v5, v0

    .line 93
    .local v5, "tree":Landroid/net/Uri;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    .line 175
    .local v0, "$this$deleteFile_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/4 v6, 0x0

    .line 93
    .local v6, "$i$a$-runCatching-SystemRomFolderStore$deleteFile$rootId$1":I
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->documentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v7

    .end local v0    # "$this$deleteFile_u24lambda_u2411":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v6    # "$i$a$-runCatching-SystemRomFolderStore$deleteFile$rootId$1":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    move-object v0, v7

    :cond_1
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    return v4

    :cond_2
    move-object v6, v0

    .line 94
    .local v6, "rootId":Ljava/lang/String;
    invoke-static {v5, v6}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    .line 96
    .local v14, "children":Landroid/net/Uri;
    const/4 v0, 0x2

    new-array v10, v0, [Ljava/lang/String;

    const-string v0, "document_id"

    aput-object v0, v10, v4

    .line 97
    const/4 v8, 0x1

    const-string v15, "_display_name"

    aput-object v15, v10, v8

    .line 96
    nop

    .line 95
    nop

    .line 99
    .local v10, "projection":[Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object v9, v14

    invoke-virtual/range {v8 .. v13}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    if-eqz v8, :cond_7

    check-cast v8, Ljava/io/Closeable;

    :try_start_1
    move-object v9, v8

    check-cast v9, Landroid/database/Cursor;

    .local v9, "cursor":Landroid/database/Cursor;
    const/4 v11, 0x0

    .line 100
    .local v11, "$i$a$-use-SystemRomFolderStore$deleteFile$documentId$1":I
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 101
    .local v0, "idIndex":I
    invoke-interface {v9, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    .line 102
    .local v12, "nameIndex":I
    const/4 v13, 0x0

    .line 103
    .local v13, "found":Ljava/lang/String;
    :cond_3
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_4

    .line 104
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_3

    .line 105
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v13, v15

    .line 106
    nop

    .line 109
    :cond_4
    nop

    .line 99
    .end local v0    # "idIndex":I
    .end local v9    # "cursor":Landroid/database/Cursor;
    .end local v11    # "$i$a$-use-SystemRomFolderStore$deleteFile$documentId$1":I
    .end local v12    # "nameIndex":I
    .end local v13    # "found":Ljava/lang/String;
    invoke-static {v8, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v13, :cond_5

    goto :goto_2

    :cond_5
    move-object v7, v13

    .line 111
    .local v7, "documentId":Ljava/lang/String;
    invoke-static {v5, v7}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    .line 112
    .local v8, "document":Landroid/net/Uri;
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    .line 175
    .local v0, "$this$deleteFile_u24lambda_u2413":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/4 v9, 0x0

    .line 112
    .local v9, "$i$a$-runCatching-SystemRomFolderStore$deleteFile$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    invoke-static {v11, v8}, Landroid/provider/DocumentsContract;->deleteDocument(Landroid/content/ContentResolver;Landroid/net/Uri;)Z

    move-result v11

    .end local v0    # "$this$deleteFile_u24lambda_u2413":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v9    # "$i$a$-runCatching-SystemRomFolderStore$deleteFile$1":I
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    move-object v0, v4

    :cond_6
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 99
    .end local v7    # "documentId":Ljava/lang/String;
    .end local v8    # "document":Landroid/net/Uri;
    :catchall_2
    move-exception v0

    move-object v4, v0

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v6    # "rootId":Ljava/lang/String;
    .end local v10    # "projection":[Ljava/lang/String;
    .end local v14    # "children":Landroid/net/Uri;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "systemId":Ljava/lang/String;
    .end local p3    # "fileName":Ljava/lang/String;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .restart local v5    # "tree":Landroid/net/Uri;
    .restart local v6    # "rootId":Ljava/lang/String;
    .restart local v10    # "projection":[Ljava/lang/String;
    .restart local v14    # "children":Landroid/net/Uri;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "systemId":Ljava/lang/String;
    .restart local p3    # "fileName":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v7, v0

    invoke-static {v8, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v7

    .line 110
    :cond_7
    :goto_2
    return v4
.end method

.method public final displayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemId"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->uri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 53
    .local v0, "tree":Landroid/net/Uri;
    :cond_0
    :try_start_0
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v2, p0

    check-cast v2, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    .line 175
    .local v2, "$this$displayName_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/4 v3, 0x0

    .line 53
    .local v3, "$i$a$-runCatching-SystemRomFolderStore$displayName$id$1":I
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->documentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    .end local v2    # "$this$displayName_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v3    # "$i$a$-runCatching-SystemRomFolderStore$displayName$id$1":I
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v2}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :goto_0
    invoke-static {v2}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v2, v1

    :cond_1
    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_2

    return-object v1

    .line 54
    .local v2, "id":Ljava/lang/String;
    :cond_2
    const/16 v3, 0x3a

    invoke-static {v2, v3, v2}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2f

    const/4 v5, 0x2

    invoke-static {v3, v4, v1, v5, v1}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 175
    const/4 v1, 0x0

    .line 54
    .local v1, "$i$a$-ifBlank-SystemRomFolderStore$displayName$1":I
    nop

    .end local v1    # "$i$a$-ifBlank-SystemRomFolderStore$displayName$1":I
    const-string v1, "Selected folder"

    :cond_3
    check-cast v1, Ljava/lang/String;

    return-object v1
.end method

.method public final findSingle(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    .locals 22
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "game"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->searchUri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v4, 0x0

    if-nez v0, :cond_0

    return-object v4

    :cond_0
    move-object v5, v0

    .line 26
    .local v5, "tree":Landroid/net/Uri;
    invoke-direct {v1, v5}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->physicalPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v4

    :cond_1
    move-object v6, v0

    .line 27
    .local v6, "rootPath":Ljava/lang/String;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    .line 175
    .local v0, "$this$find_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/4 v7, 0x0

    .line 27
    .local v7, "$i$a$-runCatching-SystemRomFolderStore$find$rootId$1":I
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->documentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v8

    .end local v0    # "$this$find_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v7    # "$i$a$-runCatching-SystemRomFolderStore$find$rootId$1":I
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move-object v0, v4

    :cond_2
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_3

    return-object v4

    :cond_3
    move-object v7, v0

    .line 28
    .local v7, "rootId":Ljava/lang/String;
    invoke-static {v5, v7}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    .line 30
    .local v14, "children":Landroid/net/Uri;
    const/4 v0, 0x2

    new-array v10, v0, [Ljava/lang/String;

    const/4 v15, 0x0

    const-string v0, "_display_name"

    aput-object v0, v10, v15

    .line 31
    const/16 v16, 0x1

    const-string v13, "mime_type"

    aput-object v13, v10, v16

    .line 30
    nop

    .line 29
    nop

    .line 33
    .local v10, "projection":[Ljava/lang/String;
    :try_start_1
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v8, v1

    check-cast v8, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    move-object v12, v8

    .local v12, "$this$find_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/16 v17, 0x0

    .line 34
    .local v17, "$i$a$-runCatching-SystemRomFolderStore$find$files$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v11, 0x0

    move-object v9, v14

    move-object v15, v12

    .end local v12    # "$this$find_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .local v15, "$this$find_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    move-object/from16 v12, v18

    move-object v4, v13

    move-object/from16 v13, v19

    :try_start_2
    invoke-virtual/range {v8 .. v13}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    if-eqz v8, :cond_7

    check-cast v8, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    move-object v9, v8

    check-cast v9, Landroid/database/Cursor;

    .local v9, "cursor":Landroid/database/Cursor;
    const/4 v11, 0x0

    .line 35
    .local v11, "$i$a$-use-SystemRomFolderStore$find$files$1$1":I
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 36
    .local v0, "nameIndex":I
    invoke-interface {v9, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 37
    .local v4, "typeIndex":I
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v12

    move-object v13, v12

    .local v13, "$this$find_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    const/16 v19, 0x0

    .line 38
    .local v19, "$i$a$-buildList-SystemRomFolderStore$find$files$1$1$1":I
    :goto_1
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v20
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v20, :cond_6

    .line 39
    :try_start_4
    invoke-interface {v9, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "vnd.android.document/directory"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 40
    invoke-interface {v9, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 41
    .local v1, "name":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getSystemId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v15, v2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->extensions(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move/from16 v20, v0

    .end local v0    # "nameIndex":I
    .local v20, "nameIndex":I
    const-string v0, ""

    move/from16 v21, v4

    .end local v4    # "typeIndex":I
    .local v21, "typeIndex":I
    const/16 v4, 0x2e

    invoke-static {v1, v4, v0}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "toLowerCase(...)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 42
    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, v20

    move/from16 v4, v21

    goto :goto_1

    .line 41
    :cond_4
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, v20

    move/from16 v4, v21

    goto :goto_1

    .line 39
    .end local v1    # "name":Ljava/lang/String;
    .end local v20    # "nameIndex":I
    .end local v21    # "typeIndex":I
    .restart local v0    # "nameIndex":I
    .restart local v4    # "typeIndex":I
    :cond_5
    move/from16 v20, v0

    move/from16 v21, v4

    .end local v0    # "nameIndex":I
    .end local v4    # "typeIndex":I
    .restart local v20    # "nameIndex":I
    .restart local v21    # "typeIndex":I
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto :goto_1

    .line 34
    .end local v9    # "cursor":Landroid/database/Cursor;
    .end local v11    # "$i$a$-use-SystemRomFolderStore$find$files$1$1":I
    .end local v13    # "$this$find_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    .end local v19    # "$i$a$-buildList-SystemRomFolderStore$find$files$1$1$1":I
    .end local v20    # "nameIndex":I
    .end local v21    # "typeIndex":I
    :catchall_1
    move-exception v0

    move-object v2, v0

    const/4 v1, 0x0

    goto :goto_2

    .line 45
    .restart local v0    # "nameIndex":I
    .restart local v4    # "typeIndex":I
    .restart local v9    # "cursor":Landroid/database/Cursor;
    .restart local v11    # "$i$a$-use-SystemRomFolderStore$find$files$1$1":I
    .restart local v13    # "$this$find_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    .restart local v19    # "$i$a$-buildList-SystemRomFolderStore$find$files$1$1$1":I
    :cond_6
    move/from16 v20, v0

    move/from16 v21, v4

    .line 37
    .end local v0    # "nameIndex":I
    .end local v4    # "typeIndex":I
    .end local v13    # "$this$find_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    .end local v19    # "$i$a$-buildList-SystemRomFolderStore$find$files$1$1$1":I
    .restart local v20    # "nameIndex":I
    .restart local v21    # "typeIndex":I
    :try_start_5
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 45
    nop

    .line 34
    .end local v9    # "cursor":Landroid/database/Cursor;
    .end local v11    # "$i$a$-use-SystemRomFolderStore$find$files$1$1":I
    .end local v20    # "nameIndex":I
    .end local v21    # "typeIndex":I
    const/4 v1, 0x0

    :try_start_6
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_2
    move-exception v0

    const/4 v1, 0x0

    move-object v2, v0

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v6    # "rootPath":Ljava/lang/String;
    .end local v7    # "rootId":Ljava/lang/String;
    .end local v10    # "projection":[Ljava/lang/String;
    .end local v14    # "children":Landroid/net/Uri;
    .end local v15    # "$this$find_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v17    # "$i$a$-runCatching-SystemRomFolderStore$find$files$1":I
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    :goto_2
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .restart local v5    # "tree":Landroid/net/Uri;
    .restart local v6    # "rootPath":Ljava/lang/String;
    .restart local v7    # "rootId":Ljava/lang/String;
    .restart local v10    # "projection":[Ljava/lang/String;
    .restart local v14    # "children":Landroid/net/Uri;
    .restart local v15    # "$this$find_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .restart local v17    # "$i$a$-runCatching-SystemRomFolderStore$find$files$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    :catchall_3
    move-exception v0

    move-object v4, v0

    :try_start_8
    invoke-static {v8, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v6    # "rootPath":Ljava/lang/String;
    .end local v7    # "rootId":Ljava/lang/String;
    .end local v10    # "projection":[Ljava/lang/String;
    .end local v14    # "children":Landroid/net/Uri;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    throw v4

    .restart local v5    # "tree":Landroid/net/Uri;
    .restart local v6    # "rootPath":Ljava/lang/String;
    .restart local v7    # "rootId":Ljava/lang/String;
    .restart local v10    # "projection":[Ljava/lang/String;
    .restart local v14    # "children":Landroid/net/Uri;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    :cond_7
    const/4 v1, 0x0

    move-object v0, v1

    .line 46
    :goto_3
    if-nez v0, :cond_8

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 33
    .end local v15    # "$this$find_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v17    # "$i$a$-runCatching-SystemRomFolderStore$find$files$1":I
    :cond_8
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    goto :goto_4

    :catchall_5
    move-exception v0

    const/4 v1, 0x0

    goto :goto_4

    :catchall_6
    move-exception v0

    move-object v1, v4

    :goto_4
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 47
    :goto_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    move-object v0, v2

    :cond_9
    check-cast v0, Ljava/util/List;

    .line 33
    nop

    .line 48
    .local v0, "files":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 176
    .local v4, "$i$f$maxByOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .line 177
    .local v8, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-nez v9, :cond_a

    move-object/from16 v17, v0

    move-object v9, v1

    goto :goto_7

    .line 178
    :cond_a
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 179
    .local v9, "maxElem$iv":Ljava/lang/Object;
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_b

    move-object/from16 v17, v0

    goto :goto_7

    .line 180
    :cond_b
    move-object v11, v9

    check-cast v11, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;

    .local v11, "it":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    const/4 v12, 0x0

    .line 48
    .local v12, "$i$a$-maxByOrNull-SystemRomFolderStore$find$1":I
    sget-object v13, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    invoke-virtual {v11}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v13, v15, v3}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->matchScore(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/GameProfile;)I

    move-result v11

    .line 180
    .end local v11    # "it":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    .end local v12    # "$i$a$-maxByOrNull-SystemRomFolderStore$find$1":I
    nop

    .line 182
    .local v11, "maxValue$iv":I
    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 183
    .local v12, "e$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;

    .local v13, "it":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    const/4 v15, 0x0

    .line 48
    .local v15, "$i$a$-maxByOrNull-SystemRomFolderStore$find$1":I
    sget-object v1, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    move-object/from16 v17, v0

    .end local v0    # "files":Ljava/util/List;
    .local v17, "files":Ljava/util/List;
    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v3}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->matchScore(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/GameProfile;)I

    move-result v0

    .line 183
    .end local v13    # "it":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    .end local v15    # "$i$a$-maxByOrNull-SystemRomFolderStore$find$1":I
    nop

    .line 184
    .local v0, "v$iv":I
    if-ge v11, v0, :cond_c

    .line 185
    move-object v1, v12

    .line 186
    .end local v9    # "maxElem$iv":Ljava/lang/Object;
    .local v1, "maxElem$iv":Ljava/lang/Object;
    move v9, v0

    move v11, v9

    move-object v9, v1

    .line 188
    .end local v0    # "v$iv":I
    .end local v1    # "maxElem$iv":Ljava/lang/Object;
    .end local v12    # "e$iv":Ljava/lang/Object;
    .restart local v9    # "maxElem$iv":Ljava/lang/Object;
    :cond_c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_f

    .line 189
    nop

    .line 48
    .end local v2    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$maxByOrNull":I
    .end local v8    # "iterator$iv":Ljava/util/Iterator;
    .end local v9    # "maxElem$iv":Ljava/lang/Object;
    .end local v11    # "maxValue$iv":I
    :goto_7
    check-cast v9, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;

    if-eqz v9, :cond_e

    move-object v0, v9

    .line 175
    .local v0, "it":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    const/4 v1, 0x0

    .line 48
    .local v1, "$i$a$-takeIf-SystemRomFolderStore$find$2":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->matchScore(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/GameProfile;)I

    move-result v2

    if-lez v2, :cond_d

    move/from16 v15, v16

    goto :goto_8

    :cond_d
    const/4 v15, 0x0

    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    .end local v1    # "$i$a$-takeIf-SystemRomFolderStore$find$2":I
    :goto_8
    if-eqz v15, :cond_e

    move-object v4, v9

    goto :goto_9

    :cond_e
    const/4 v4, 0x0

    :goto_9
    return-object v4

    .line 188
    .restart local v2    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$maxByOrNull":I
    .restart local v8    # "iterator$iv":Ljava/util/Iterator;
    .restart local v9    # "maxElem$iv":Ljava/lang/Object;
    .restart local v11    # "maxValue$iv":I
    :cond_f
    move-object/from16 v0, v17

    const/4 v1, 0x0

    goto :goto_6
.end method

.method public final set(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemId"    # Ljava/lang/String;
    .param p3, "uri"    # Landroid/net/Uri;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    const-string v0, "pixelnavigator_system_rom_folders"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 21
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    return-void
.end method

.method public final uri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemId"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    nop

    .line 16
    const-string v0, "pixelnavigator_system_rom_folders"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 17
    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 16
    nop

    .line 17
    nop

    .line 175
    .local v0, "p0":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "$i$f$uri$stub_for_inlining":I
    const/4 v2, 0x0

    .line 17
    .local v2, "$i$a$-let-SystemRomFolderStore$uri$1":I
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .end local v0    # "p0":Ljava/lang/String;
    .end local v1    # "$i$f$uri$stub_for_inlining":I
    .end local v2    # "$i$a$-let-SystemRomFolderStore$uri$1":I
    :cond_0
    return-object v1
.end method

.method public final writableFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$WritableRomFile;
    .locals 17
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "systemId"    # Ljava/lang/String;
    .param p3, "fileName"    # Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    const-string v0, "context"

    move-object/from16 v3, p1

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemId"

    move-object/from16 v4, p2

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "fileName"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->uri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v5, 0x0

    if-nez v0, :cond_0

    return-object v5

    :cond_0
    move-object v6, v0

    .line 60
    .local v6, "tree":Landroid/net/Uri;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;

    .line 175
    .local v0, "$this$writableFile_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    const/4 v7, 0x0

    .line 60
    .local v7, "$i$a$-runCatching-SystemRomFolderStore$writableFile$rootId$1":I
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->documentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v8

    .end local v0    # "$this$writableFile_u24lambda_u248":Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;
    .end local v7    # "$i$a$-runCatching-SystemRomFolderStore$writableFile$rootId$1":I
    invoke-static {v8}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move-object v0, v5

    :cond_1
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    return-object v5

    :cond_2
    move-object v7, v0

    .line 61
    .local v7, "rootId":Ljava/lang/String;
    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore;->physicalPath(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    return-object v5

    :cond_3
    move-object v8, v0

    .line 62
    .local v8, "rootPath":Ljava/lang/String;
    invoke-static {v6, v7}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v15

    .line 64
    .local v15, "children":Landroid/net/Uri;
    const/4 v0, 0x2

    new-array v11, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v14, "document_id"

    aput-object v14, v11, v0

    .line 65
    const/4 v0, 0x1

    const-string v13, "_display_name"

    aput-object v13, v11, v0

    .line 64
    nop

    .line 63
    nop

    .line 67
    .local v11, "projection":[Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const/4 v0, 0x0

    const/16 v16, 0x0

    const/4 v12, 0x0

    move-object v10, v15

    move-object v5, v13

    move-object v13, v0

    move-object v0, v14

    move-object/from16 v14, v16

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    if-eqz v9, :cond_6

    check-cast v9, Ljava/io/Closeable;

    :try_start_1
    move-object v10, v9

    check-cast v10, Landroid/database/Cursor;

    .local v10, "cursor":Landroid/database/Cursor;
    const/4 v12, 0x0

    .line 68
    .local v12, "$i$a$-use-SystemRomFolderStore$writableFile$existingId$1":I
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 69
    .local v0, "idIndex":I
    invoke-interface {v10, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 70
    .local v5, "nameIndex":I
    const/4 v13, 0x0

    .line 71
    .local v13, "found":Ljava/lang/String;
    :cond_4
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_5

    .line 72
    invoke-interface {v10, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_4

    .line 73
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v13, v14

    .line 74
    nop

    .line 77
    :cond_5
    nop

    .line 67
    .end local v0    # "idIndex":I
    .end local v5    # "nameIndex":I
    .end local v10    # "cursor":Landroid/database/Cursor;
    .end local v12    # "$i$a$-use-SystemRomFolderStore$writableFile$existingId$1":I
    .end local v13    # "found":Ljava/lang/String;
    const/4 v5, 0x0

    invoke-static {v9, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v5, v0

    .end local v6    # "tree":Landroid/net/Uri;
    .end local v7    # "rootId":Ljava/lang/String;
    .end local v8    # "rootPath":Ljava/lang/String;
    .end local v11    # "projection":[Ljava/lang/String;
    .end local v15    # "children":Landroid/net/Uri;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "systemId":Ljava/lang/String;
    .end local p3    # "fileName":Ljava/lang/String;
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .restart local v6    # "tree":Landroid/net/Uri;
    .restart local v7    # "rootId":Ljava/lang/String;
    .restart local v8    # "rootPath":Ljava/lang/String;
    .restart local v11    # "projection":[Ljava/lang/String;
    .restart local v15    # "children":Landroid/net/Uri;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "systemId":Ljava/lang/String;
    .restart local p3    # "fileName":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v10, v0

    invoke-static {v9, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v10

    :cond_6
    const/4 v13, 0x0

    :goto_1
    move-object v0, v13

    .line 79
    .local v0, "existingId":Ljava/lang/String;
    if-eqz v0, :cond_7

    move-object v5, v0

    .line 175
    .local v5, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 79
    .local v9, "$i$a$-let-SystemRomFolderStore$writableFile$document$1":I
    invoke-static {v6, v5}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .end local v5    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-let-SystemRomFolderStore$writableFile$document$1":I
    if-nez v5, :cond_8

    .line 81
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 82
    invoke-static {v6, v7}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    .line 83
    nop

    .line 84
    nop

    .line 80
    const-string v10, "application/octet-stream"

    invoke-static {v5, v9, v10, v2}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 79
    if-nez v5, :cond_8

    .line 86
    const/4 v5, 0x0

    return-object v5

    .line 87
    .local v5, "document":Landroid/net/Uri;
    :cond_8
    new-instance v9, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$WritableRomFile;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, "/"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v5, v10}, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$WritableRomFile;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    return-object v9
.end method

.method public final find(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    .locals 1
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RootRomDirectory;->find(Ljava/lang/Object;Landroid/content/Context;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/SystemRomFolderStore$RomFile;
    return-object v0
.end method
