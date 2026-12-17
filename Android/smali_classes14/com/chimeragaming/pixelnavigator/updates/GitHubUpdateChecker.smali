.class public final Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;
.super Ljava/lang/Object;
.source "GitHubUpdateChecker.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;,
        Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGitHubUpdateChecker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GitHubUpdateChecker.kt\ncom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,110:1\n1#2:111\n1557#3:112\n1628#3,3:113\n295#3,2:116\n1557#3:118\n1628#3,3:119\n1557#3:122\n1628#3,3:123\n*S KotlinDebug\n*F\n+ 1 GitHubUpdateChecker.kt\ncom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker\n*L\n67#1:112\n67#1:113,3\n68#1:116,2\n101#1:118\n101#1:119,3\n102#1:122\n102#1:123,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002\u0015\u0016B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\"\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u00052\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u000b0\u000eJ\u0010\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u000c\u001a\u00020\u0005H\u0002J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00052\u0006\u0010\u0014\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;",
        "",
        "<init>",
        "()V",
        "PROJECT_URL",
        "",
        "RELEASES_URL",
        "API_URL",
        "versionTag",
        "Lkotlin/text/Regex;",
        "check",
        "",
        "currentVersion",
        "callback",
        "Lkotlin/Function1;",
        "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;",
        "fetch",
        "compareVersions",
        "",
        "left",
        "right",
        "ApkAsset",
        "Result",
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
.field private static final API_URL:Ljava/lang/String; = "https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases?per_page=20"

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;

.field public static final PROJECT_URL:Ljava/lang/String; = "https://github.com/ChimeraGaming/PixelNavigator"

.field public static final RELEASES_URL:Ljava/lang/String; = "https://github.com/ChimeraGaming/PixelNavigator/releases"

.field private static final versionTag:Lkotlin/text/Regex;


# direct methods
.method public static synthetic $r8$lambda$zQ9dz-AClQe_ceROvloa_nxmxlU(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->check$lambda$3(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zZq87phogxB4Z7pJxwGJJ1fFUOE(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->check$lambda$3$lambda$2(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;

    .line 13
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^v?(\\d+(?:\\.\\d+){1,3})$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->versionTag:Lkotlin/text/Regex;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final check$lambda$3(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 4
    .param p0, "$currentVersion"    # Ljava/lang/String;
    .param p1, "$callback"    # Lkotlin/jvm/functions/Function1;

    .line 36
    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 111
    .local v0, "$this$check_u24lambda_u243_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;
    const/4 v1, 0x0

    .line 36
    .local v1, "$i$a$-runCatching-GitHubUpdateChecker$check$1$result$1":I
    invoke-direct {v0, p0}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->fetch(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    move-result-object v2

    .end local v0    # "$this$check_u24lambda_u243_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;
    .end local v1    # "$i$a$-runCatching-GitHubUpdateChecker$check$1$result$1":I
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 37
    :goto_0
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, v1

    .line 111
    .local v0, "it":Ljava/lang/Throwable;
    const/4 v1, 0x0

    .line 37
    .local v1, "$i$a$-getOrElse-GitHubUpdateChecker$check$1$result$2":I
    new-instance v2, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$Failed;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    const-string v3, "Could not check GitHub releases"

    :cond_1
    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$Failed;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    check-cast v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    .end local v0    # "it":Ljava/lang/Throwable;
    .end local v1    # "$i$a$-getOrElse-GitHubUpdateChecker$check$1$result$2":I
    :goto_1
    check-cast v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    .line 36
    nop

    .line 38
    .local v0, "result":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, v0}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda1;-><init>(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 39
    return-void
.end method

.method private static final check$lambda$3$lambda$2(Lkotlin/jvm/functions/Function1;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;)V
    .locals 0
    .param p0, "$callback"    # Lkotlin/jvm/functions/Function1;
    .param p1, "$result"    # Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    .line 38
    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .locals 16
    .param p1, "left"    # Ljava/lang/String;
    .param p2, "right"    # Ljava/lang/String;

    .line 101
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    new-array v1, v6, [C

    const/4 v7, 0x0

    .line 104
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 101
    const/16 v9, 0x2e

    aput-char v9, v1, v7

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 118
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 119
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 120
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .local v12, "it":Ljava/lang/String;
    const/4 v13, 0x0

    .line 101
    .local v13, "$i$a$-map-GitHubUpdateChecker$compareVersions$leftParts$1":I
    invoke-static {v12}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v14

    if-eqz v14, :cond_0

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto :goto_1

    :cond_0
    move v14, v7

    .end local v12    # "it":Ljava/lang/String;
    .end local v13    # "$i$a$-map-GitHubUpdateChecker$compareVersions$leftParts$1":I
    :goto_1
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 120
    invoke-interface {v2, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 121
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 118
    nop

    .line 101
    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    move-object v0, v2

    .line 102
    .local v0, "leftParts":Ljava/util/List;
    move-object/from16 v10, p2

    check-cast v10, Ljava/lang/CharSequence;

    new-array v11, v6, [C

    aput-char v9, v11, v7

    const/4 v14, 0x6

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 122
    .local v2, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v4

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .restart local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 123
    .restart local v5    # "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 124
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    .local v11, "it":Ljava/lang/String;
    const/4 v12, 0x0

    .line 102
    .local v12, "$i$a$-map-GitHubUpdateChecker$compareVersions$rightParts$1":I
    invoke-static {v11}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v13

    if-eqz v13, :cond_2

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    goto :goto_3

    :cond_2
    move v13, v7

    .end local v11    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-map-GitHubUpdateChecker$compareVersions$rightParts$1":I
    :goto_3
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 124
    invoke-interface {v3, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 125
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 122
    nop

    .line 102
    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    move-object v1, v3

    .line 103
    .local v1, "rightParts":Ljava/util/List;
    const/4 v2, 0x0

    .local v2, "index":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_4
    if-ge v2, v3, :cond_9

    .line 104
    if-ltz v2, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_4

    move v4, v6

    goto :goto_5

    :cond_4
    move v4, v7

    :goto_5
    if-eqz v4, :cond_5

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    goto :goto_6

    :cond_5
    move v4, v2

    .line 111
    .local v4, "it":I
    const/4 v5, 0x0

    .line 104
    .local v5, "$i$a$-getOrElse-GitHubUpdateChecker$compareVersions$comparison$1":I
    move-object v4, v8

    .end local v4    # "it":I
    .end local v5    # "$i$a$-getOrElse-GitHubUpdateChecker$compareVersions$comparison$1":I
    :goto_6
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-ltz v2, :cond_6

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_6

    move v5, v6

    goto :goto_7

    :cond_6
    move v5, v7

    :goto_7
    if-eqz v5, :cond_7

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    goto :goto_8

    .line 111
    :cond_7
    move v5, v2

    .local v5, "it":I
    const/4 v9, 0x0

    .line 104
    .local v9, "$i$a$-getOrElse-GitHubUpdateChecker$compareVersions$comparison$2":I
    move-object v5, v8

    .end local v5    # "it":I
    .end local v9    # "$i$a$-getOrElse-GitHubUpdateChecker$compareVersions$comparison$2":I
    :goto_8
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v4

    .line 105
    .local v4, "comparison":I
    if-eqz v4, :cond_8

    return v4

    .line 103
    .end local v4    # "comparison":I
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 107
    .end local v2    # "index":I
    :cond_9
    return v7
.end method

.method private final fetch(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;
    .locals 32
    .param p1, "currentVersion"    # Ljava/lang/String;

    .line 46
    move-object/from16 v1, p1

    const/16 v31, 0x0

    const-string v0, "getString(...)"

    const-string v2, "ifBlank(...)"

    new-instance v3, Ljava/net/URL;

    const-string v4, "https://api.github.com/repos/ChimeraGaming/PixelNavigator/releases?per_page=20"

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/net/HttpURLConnection;

    move-object v4, v3

    .local v4, "$this$fetch_u24lambda_u245":Ljava/net/HttpURLConnection;
    const/4 v5, 0x0

    .line 47
    .local v5, "$i$a$-apply-GitHubUpdateChecker$fetch$connection$1":I
    const/16 v6, 0x1f40

    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 48
    invoke-virtual {v4, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 49
    const-string v6, "Accept"

    const-string v7, "application/vnd.github+json"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PixelNavigator-Android/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "User-Agent"

    invoke-virtual {v4, v7, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    const-string v6, "X-GitHub-Api-Version"

    const-string v7, "2022-11-28"

    invoke-virtual {v4, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    nop

    .line 46
    .end local v4    # "$this$fetch_u24lambda_u245":Ljava/net/HttpURLConnection;
    .end local v5    # "$i$a$-apply-GitHubUpdateChecker$fetch$connection$1":I
    nop

    .line 53
    .local v3, "connection":Ljava/net/HttpURLConnection;
    nop

    .line 54
    :try_start_0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-gt v5, v4, :cond_0

    const/16 v5, 0x12c

    if-ge v4, v5, :cond_0

    move v4, v7

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    if-eqz v4, :cond_12

    .line 57
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const-string v5, "getInputStream(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-direct {v8, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v8, Ljava/io/Reader;

    instance-of v4, v8, Ljava/io/BufferedReader;

    if-eqz v4, :cond_1

    check-cast v8, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_1
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v5, 0x2000

    invoke-direct {v4, v8, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v8, v4

    :goto_1
    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v8

    check-cast v4, Ljava/io/BufferedReader;

    .line 111
    .local v4, "it":Ljava/io/BufferedReader;
    const/4 v5, 0x0

    .line 57
    .local v5, "$i$a$-use-GitHubUpdateChecker$fetch$releases$1":I
    move-object v9, v4

    check-cast v9, Ljava/io/Reader;

    invoke-static {v9}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "it":Ljava/io/BufferedReader;
    .end local v5    # "$i$a$-use-GitHubUpdateChecker$fetch$releases$1":I
    const/4 v4, 0x0

    :try_start_2
    invoke-static {v8, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v9}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 58
    .local v5, "releases":Lorg/json/JSONArray;
    const/4 v8, 0x0

    .local v8, "index":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    :goto_2
    if-ge v8, v9, :cond_11

    .line 59
    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 60
    .local v10, "release":Lorg/json/JSONObject;
    const-string v11, "draft"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_10

    const-string v11, "prerelease"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    move v14, v7

    goto/16 :goto_b

    .line 61
    :cond_2
    const-string v11, "tag_name"

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 62
    .local v11, "tag":Ljava/lang/String;
    sget-object v12, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->versionTag:Lkotlin/text/Regex;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v12, v13}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v12

    if-nez v12, :cond_3

    move v14, v7

    goto/16 :goto_b

    :cond_3
    move-object v9, v12

    .line 63
    .local v9, "match":Lkotlin/text/MatchResult;
    invoke-interface {v9}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 64
    .local v12, "latest":Ljava/lang/String;
    move-object/from16 v15, p0

    invoke-direct {v15, v12, v1}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    invoke-static {v10, v13}, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->compare(Lorg/json/JSONObject;I)I

    move-result v13

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->versionName(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-gtz v13, :build_policy_compared

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/UpdateBuildIdentity;->usesBuildCode(Lorg/json/JSONObject;)Z

    move-result v14

    if-eqz v14, :cond_f

    if-nez v31, :build_policy_current_recorded

    move-object/16 v31, v12

    :build_policy_current_recorded
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v9

    goto/16 :cond_10

    :build_policy_compared
    if-lez v13, :cond_f

    .line 65
    const-string v13, "assets"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v14, v13

    .line 66
    .local v14, "assets":Lorg/json/JSONArray;
    const-string v13, "optString(...)"

    const-string v4, "name"

    if-nez v14, :cond_4

    move-object/from16 v20, v11

    move-object/from16 v24, v14

    const/16 v18, 0x0

    goto/16 :goto_9

    .line 71
    :cond_4
    nop

    .line 66
    :try_start_3
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-static {v6, v7}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 67
    nop

    .local v7, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v18, 0x0

    .line 112
    .local v18, "$i$f$map":I
    new-instance v6, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v7, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v6, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    move-object v1, v6

    .local v1, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v7

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v20, 0x0

    .line 113
    .local v20, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_3
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_5

    move-object/from16 v22, v21

    check-cast v22, Lkotlin/collections/IntIterator;

    invoke-virtual/range {v22 .. v22}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v22

    .line 114
    .local v22, "item$iv$iv":I
    move/from16 v23, v22

    .local v23, "it":I
    const/16 v24, 0x0

    .line 67
    .local v24, "$i$a$-map-GitHubUpdateChecker$fetch$apk$1":I
    move-object/from16 v25, v6

    move/from16 v6, v23

    move-object/from16 v23, v7

    .end local v7    # "$this$map$iv":Ljava/lang/Iterable;
    .local v6, "it":I
    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    .local v25, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual {v14, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 114
    .end local v6    # "it":I
    .end local v24    # "$i$a$-map-GitHubUpdateChecker$fetch$apk$1":I
    invoke-interface {v1, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v7, v23

    move-object/from16 v6, v25

    goto :goto_3

    .line 115
    .end local v22    # "item$iv$iv":I
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v25    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v7    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_5
    move-object/from16 v25, v6

    move-object/from16 v23, v7

    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$mapTo":I
    .restart local v23    # "$this$map$iv":Ljava/lang/Iterable;
    check-cast v1, Ljava/util/List;

    .line 112
    nop

    .line 67
    .end local v18    # "$i$f$map":I
    .end local v23    # "$this$map$iv":Ljava/lang/Iterable;
    check-cast v1, Ljava/lang/Iterable;

    .line 68
    nop

    .local v1, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 116
    .local v6, "$i$f$firstOrNull":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v18
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v20, v1

    .end local v1    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .local v20, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const-string v1, "browser_download_url"

    if-eqz v18, :cond_8

    :try_start_4
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element$iv":Ljava/lang/Object;
    move-object/from16 v21, v18

    check-cast v21, Lorg/json/JSONObject;

    move-object/from16 v22, v21

    .local v22, "asset":Lorg/json/JSONObject;
    const/16 v21, 0x0

    .line 69
    .local v21, "$i$a$-firstOrNull-GitHubUpdateChecker$fetch$apk$2":I
    move/from16 v23, v6

    move-object/from16 v6, v22

    move-object/from16 v22, v7

    .end local v22    # "asset":Lorg/json/JSONObject;
    .local v6, "asset":Lorg/json/JSONObject;
    .local v23, "$i$f$firstOrNull":I
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v24, v14

    .end local v14    # "assets":Lorg/json/JSONArray;
    .local v24, "assets":Lorg/json/JSONArray;
    const-string v14, ".apk"

    const/4 v15, 0x1

    invoke-static {v7, v14, v15}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 70
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_6

    const/4 v15, 0x1

    goto :goto_5

    :cond_6
    const/4 v15, 0x0

    .line 116
    .end local v6    # "asset":Lorg/json/JSONObject;
    .end local v21    # "$i$a$-firstOrNull-GitHubUpdateChecker$fetch$apk$2":I
    :goto_5
    if-eqz v15, :cond_7

    goto :goto_6

    :cond_7
    move-object/from16 v15, p0

    move-object/from16 v1, v20

    move-object/from16 v7, v22

    move/from16 v6, v23

    move-object/from16 v14, v24

    goto :goto_4

    .line 117
    .end local v18    # "element$iv":Ljava/lang/Object;
    .end local v23    # "$i$f$firstOrNull":I
    .end local v24    # "assets":Lorg/json/JSONArray;
    .local v6, "$i$f$firstOrNull":I
    .restart local v14    # "assets":Lorg/json/JSONArray;
    :cond_8
    move/from16 v23, v6

    move-object/from16 v24, v14

    .end local v6    # "$i$f$firstOrNull":I
    .end local v14    # "assets":Lorg/json/JSONArray;
    .restart local v23    # "$i$f$firstOrNull":I
    .restart local v24    # "assets":Lorg/json/JSONArray;
    const/16 v18, 0x0

    .line 68
    .end local v20    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$firstOrNull":I
    :goto_6
    check-cast v18, Lorg/json/JSONObject;

    .line 71
    if-eqz v18, :cond_c

    .line 66
    nop

    .line 71
    move-object/from16 v6, v18

    .local v6, "asset":Lorg/json/JSONObject;
    const/4 v7, 0x0

    .line 74
    .local v7, "$i$a$-let-GitHubUpdateChecker$fetch$apk$3":I
    nop

    .line 75
    nop

    .line 72
    const-string v14, "digest"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 73
    move-object v15, v14

    .line 111
    .local v15, "it":Ljava/lang/String;
    const/16 v18, 0x0

    .line 73
    .local v18, "$i$a$-takeIf-GitHubUpdateChecker$fetch$apk$3$digest$1":I
    invoke-static {v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move/from16 v19, v7

    .end local v7    # "$i$a$-let-GitHubUpdateChecker$fetch$apk$3":I
    .local v19, "$i$a$-let-GitHubUpdateChecker$fetch$apk$3":I
    const-string v7, "sha256:"

    move-object/from16 v20, v14

    const/4 v14, 0x1

    invoke-static {v15, v7, v14}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    .end local v15    # "it":Ljava/lang/String;
    .end local v18    # "$i$a$-takeIf-GitHubUpdateChecker$fetch$apk$3$digest$1":I
    if-eqz v7, :cond_9

    move-object/from16 v7, v20

    goto :goto_7

    :cond_9
    const/4 v7, 0x0

    .line 74
    :goto_7
    if-eqz v7, :cond_a

    .line 72
    nop

    .line 74
    const/16 v14, 0x3a

    const/4 v15, 0x2

    move-object/from16 v20, v11

    const/4 v11, 0x0

    .end local v11    # "tag":Ljava/lang/String;
    .local v20, "tag":Ljava/lang/String;
    invoke-static {v7, v14, v11, v15, v11}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 75
    if-eqz v7, :cond_b

    .line 72
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "toLowerCase(...)"

    invoke-static {v7, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v30, v7

    goto :goto_8

    .line 74
    .end local v20    # "tag":Ljava/lang/String;
    .restart local v11    # "tag":Ljava/lang/String;
    :cond_a
    move-object/from16 v20, v11

    .end local v11    # "tag":Ljava/lang/String;
    .restart local v20    # "tag":Ljava/lang/String;
    :cond_b
    const/16 v30, 0x0

    .line 72
    :goto_8
    nop

    .line 76
    .local v30, "digest":Ljava/lang/String;
    new-instance v7, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;

    .line 77
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    const-string v0, "size"

    const-wide/16 v14, -0x1

    invoke-virtual {v6, v0, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v28

    .line 80
    nop

    .line 76
    move-object/from16 v25, v7

    move-object/from16 v26, v11

    move-object/from16 v27, v1

    invoke-direct/range {v25 .. v30}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V

    .line 81
    nop

    .line 71
    .end local v6    # "asset":Lorg/json/JSONObject;
    .end local v19    # "$i$a$-let-GitHubUpdateChecker$fetch$apk$3":I
    .end local v30    # "digest":Ljava/lang/String;
    move-object/from16 v18, v7

    goto :goto_9

    .end local v20    # "tag":Ljava/lang/String;
    .restart local v11    # "tag":Ljava/lang/String;
    :cond_c
    move-object/from16 v20, v11

    .end local v11    # "tag":Ljava/lang/String;
    .restart local v20    # "tag":Ljava/lang/String;
    const/16 v18, 0x0

    .line 66
    :goto_9
    nop

    .line 83
    .local v18, "apk":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    nop

    .line 84
    nop

    .line 85
    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 111
    const/4 v0, 0x0

    .line 85
    .local v0, "$i$a$-ifBlank-GitHubUpdateChecker$fetch$1":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "PixelNavigator "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .end local v0    # "$i$a$-ifBlank-GitHubUpdateChecker$fetch$1":I
    :cond_d
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v0

    check-cast v15, Ljava/lang/String;

    .line 86
    const-string v0, "body"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->bodyText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    const-string v1, "html_url"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 111
    const/4 v1, 0x0

    .line 87
    .local v1, "$i$a$-ifBlank-GitHubUpdateChecker$fetch$2":I
    const-string v4, "https://github.com/ChimeraGaming/PixelNavigator/releases"

    move-object v1, v4

    .end local v1    # "$i$a$-ifBlank-GitHubUpdateChecker$fetch$2":I
    :cond_e
    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v1

    check-cast v17, Ljava/lang/String;

    .line 88
    nop

    .line 83
    new-instance v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;

    move-object v13, v1

    move-object/from16 v2, v24

    .end local v24    # "assets":Lorg/json/JSONArray;
    .local v2, "assets":Lorg/json/JSONArray;
    move-object v14, v12

    move-object/from16 v16, v0

    invoke-direct/range {v13 .. v18}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$UpdateAvailable;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;)V

    invoke-static {v1, v10}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkBridge;->record(Ljava/lang/Object;Lorg/json/JSONObject;)V

    .end local v2    # "assets":Lorg/json/JSONArray;
    .end local v18    # "apk":Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$ApkAsset;
    check-cast v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;

    goto :goto_a

    .line 91
    .end local v20    # "tag":Ljava/lang/String;
    .restart local v11    # "tag":Ljava/lang/String;
    :cond_f
    if-eqz v31, :build_policy_legacy_current

    move-object/from16 v12, v31

    :build_policy_legacy_current
    move-object/from16 v20, v11

    .end local v11    # "tag":Ljava/lang/String;
    .restart local v20    # "tag":Ljava/lang/String;
    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$Current;

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$Current;-><init>(Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :goto_a
    nop

    .line 96
    .end local v5    # "releases":Lorg/json/JSONArray;
    .end local v8    # "index":I
    .end local v9    # "match":Lkotlin/text/MatchResult;
    .end local v10    # "release":Lorg/json/JSONObject;
    .end local v12    # "latest":Ljava/lang/String;
    .end local v20    # "tag":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object v0, v10

    .local v0, "release":Lorg/json/JSONObject;
    move v2, v8

    .local v2, "index":I
    move-object v4, v9

    .local v4, "match":Lkotlin/text/MatchResult;
    move-object v6, v12

    .restart local v5    # "releases":Lorg/json/JSONArray;
    .local v6, "latest":Ljava/lang/String;
    move-object/from16 v7, v20

    .line 64
    .local v7, "tag":Ljava/lang/String;
    return-object v1

    .line 60
    .end local v0    # "release":Lorg/json/JSONObject;
    .end local v2    # "index":I
    .end local v4    # "match":Lkotlin/text/MatchResult;
    .end local v6    # "latest":Ljava/lang/String;
    .end local v7    # "tag":Ljava/lang/String;
    .restart local v8    # "index":I
    .restart local v10    # "release":Lorg/json/JSONObject;
    :cond_10
    move v14, v7

    .line 58
    .end local v10    # "release":Lorg/json/JSONObject;
    :goto_b
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p1

    move v7, v14

    const/4 v4, 0x0

    const/4 v6, 0x0

    goto/16 :goto_2

    .line 94
    .end local v8    # "index":I
    :cond_11
    :try_start_5
    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$Current;

    move-object/from16 v1, v31

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result$Current;-><init>(Ljava/lang/String;)V

    check-cast v0, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 96
    .end local v5    # "releases":Lorg/json/JSONArray;
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object v1, v5

    .line 94
    .local v1, "releases":Lorg/json/JSONArray;
    return-object v0

    .line 57
    .end local v1    # "releases":Lorg/json/JSONArray;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "currentVersion":Ljava/lang/String;
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "currentVersion":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_7
    invoke-static {v8, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "currentVersion":Ljava/lang/String;
    throw v2

    .line 55
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "currentVersion":Ljava/lang/String;
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GitHub returned HTTP "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v3    # "connection":Ljava/net/HttpURLConnection;
    .end local p1    # "currentVersion":Ljava/lang/String;
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 96
    .restart local v3    # "connection":Ljava/net/HttpURLConnection;
    .restart local p1    # "currentVersion":Ljava/lang/String;
    :catchall_2
    move-exception v0

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method


# virtual methods
.method public final check(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    .param p1, "currentVersion"    # Ljava/lang/String;
    .param p2, "callback"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$Result;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "currentVersion"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    new-instance v0, Ljava/lang/Thread;

    .line 39
    new-instance v1, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/updates/GitHubUpdateChecker$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V

    .line 35
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 39
    nop

    .local v0, "$this$check_u24lambda_u244":Ljava/lang/Thread;
    const/4 v1, 0x0

    .line 40
    .local v1, "$i$a$-apply-GitHubUpdateChecker$check$2":I
    const-string v2, "pixelnavigator-update-check"

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 42
    nop

    .line 39
    .end local v0    # "$this$check_u24lambda_u244":Ljava/lang/Thread;
    .end local v1    # "$i$a$-apply-GitHubUpdateChecker$check$2":I
    nop

    .line 43
    return-void
.end method
