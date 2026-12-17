.class public final Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
.super Ljava/lang/Object;
.source "GameAssetPackStore.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameAssetPackStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameAssetPackStore.kt\ncom/chimeragaming/pixelnavigator/assets/GameAssetPackStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,46:1\n1#2:47\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0016\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0016\u0010\u000c\u001a\u00020\u000b2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0016\u0010\r\u001a\u00020\u000e2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ.\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0011\u001a\u00020\u00122\n\u0008\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0012J\u001a\u0010\u0014\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0015\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u0012H\u0002J\u000e\u0010\u0016\u001a\u0004\u0018\u00010\u0012*\u00020\u0005H\u0002\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;",
        "",
        "<init>",
        "()V",
        "installDirectory",
        "Ljava/io/File;",
        "context",
        "Landroid/content/Context;",
        "pack",
        "Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;",
        "isInstalled",
        "",
        "shouldShowWelcome",
        "markWelcomeSeen",
        "",
        "open",
        "Ljava/io/InputStream;",
        "relativePath",
        "",
        "bundledFallback",
        "resolveAlias",
        "root",
        "readTextOrNull",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic open$default(Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/io/InputStream;
    .locals 0

    .line 22
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method private final readTextOrNull(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .param p1, "$this$readTextOrNull"    # Ljava/io/File;

    .line 44
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p1

    .line 47
    .local v1, "$this$readTextOrNull_u24lambda_u248":Ljava/io/File;
    const/4 v2, 0x0

    .line 44
    .local v2, "$i$a$-runCatching-GameAssetPackStore$readTextOrNull$1":I
    const/4 v3, 0x1

    invoke-static {v1, v0, v3, v0}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .end local v1    # "$this$readTextOrNull_u24lambda_u248":Ljava/io/File;
    .end local v2    # "$i$a$-runCatching-GameAssetPackStore$readTextOrNull$1":I
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, v1

    :goto_1
    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method private final resolveAlias(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 13
    .param p1, "root"    # Ljava/io/File;
    .param p2, "relativePath"    # Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/io/File;

    const-string v1, "map_aliases.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v0

    .line 47
    .local v1, "p0":Ljava/io/File;
    const/4 v2, 0x0

    .local v2, "$i$f$resolveAlias$stub_for_inlining":I
    const/4 v3, 0x0

    .line 34
    .local v3, "$i$a$-takeIf-GameAssetPackStore$resolveAlias$manifest$1":I
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    .end local v1    # "p0":Ljava/io/File;
    .end local v2    # "$i$f$resolveAlias$stub_for_inlining":I
    .end local v3    # "$i$a$-takeIf-GameAssetPackStore$resolveAlias$manifest$1":I
    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_1

    return-object v2

    .line 35
    .local v0, "manifest":Ljava/io/File;
    :cond_1
    const/4 v7, 0x4

    const/4 v8, 0x0

    const/16 v4, 0x5c

    const/16 v5, 0x2f

    const/4 v6, 0x0

    move-object v3, p2

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 36
    .local v1, "normalized":Ljava/lang/String;
    const/4 v3, 0x1

    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .local v4, "$this$resolveAlias_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    const/4 v5, 0x0

    .line 37
    .local v5, "$i$a$-runCatching-GameAssetPackStore$resolveAlias$target$1":I
    new-instance v6, Lorg/json/JSONObject;

    invoke-static {v0, v2, v3, v2}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v7, "aliases"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_2

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_2
    move-object v6, v2

    .line 36
    .end local v4    # "$this$resolveAlias_u24lambda_u244":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    .end local v5    # "$i$a$-runCatching-GameAssetPackStore$resolveAlias$target$1":I
    :goto_1
    invoke-static {v6}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 38
    :goto_2
    invoke-static {v4}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move-object v4, v2

    :cond_3
    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_8

    .line 36
    nop

    .line 38
    move-object v5, v4

    .line 47
    .local v5, "p0":Ljava/lang/String;
    const/4 v6, 0x0

    .local v6, "$i$f$resolveAlias$stub_for_inlining$5":I
    const/4 v7, 0x0

    .line 38
    .local v7, "$i$a$-takeIf-GameAssetPackStore$resolveAlias$target$2":I
    move-object v8, v5

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    .end local v5    # "p0":Ljava/lang/String;
    .end local v6    # "$i$f$resolveAlias$stub_for_inlining$5":I
    .end local v7    # "$i$a$-takeIf-GameAssetPackStore$resolveAlias$target$2":I
    if-nez v8, :cond_4

    goto :goto_3

    :cond_4
    move-object v4, v2

    .line 36
    :goto_3
    if-eqz v4, :cond_8

    .line 39
    .local v4, "target":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    .local v5, "file":Ljava/io/File;
    const/4 v6, 0x0

    :try_start_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, p0

    check-cast v7, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 47
    .local v7, "$this$resolveAlias_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    const/4 v8, 0x0

    .line 40
    .local v8, "$i$a$-runCatching-GameAssetPackStore$resolveAlias$safe$1":I
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v9

    const-string v10, "getCanonicalPath(...)"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x2

    invoke-static {v9, v10, v6, v11, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v9

    .end local v7    # "$this$resolveAlias_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    .end local v8    # "$i$a$-runCatching-GameAssetPackStore$resolveAlias$safe$1":I
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v7

    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v7}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    :goto_4
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v7}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    move-object v7, v8

    :cond_5
    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    .line 41
    .local v7, "safe":Z
    move-object v8, v5

    .line 47
    .local v8, "it":Ljava/io/File;
    const/4 v9, 0x0

    .line 41
    .local v9, "$i$a$-takeIf-GameAssetPackStore$resolveAlias$1":I
    if-eqz v7, :cond_6

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_6

    goto :goto_5

    :cond_6
    move v3, v6

    .end local v8    # "it":Ljava/io/File;
    .end local v9    # "$i$a$-takeIf-GameAssetPackStore$resolveAlias$1":I
    :goto_5
    if-eqz v3, :cond_7

    move-object v2, v5

    :cond_7
    return-object v2

    .line 38
    .end local v4    # "target":Ljava/lang/String;
    .end local v5    # "file":Ljava/io/File;
    .end local v7    # "safe":Z
    :cond_8
    return-object v2
.end method


# virtual methods
.method public final installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pack"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "game_asset_packs/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final isInstalled(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Z
    .locals 3

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "final_fantasy_iii_nes"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :nes_factory_checked
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/NesBundledMaps;->ensure(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Z
    move-result v0
    if-eqz v0, :nes_factory_checked
    return v0
    :nes_factory_checked
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_water_blue"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :water_blue_external_install
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->available(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :water_blue_external_install
    return v0
    :water_blue_external_install

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_sunset_edition"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :sunset_external_install
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->availableSunset(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :sunset_external_install
    return v0
    :sunset_external_install

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_eclat_pourpre"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :eclat_external_install
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->availableEclat(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :eclat_external_install
    return v0
    :eclat_external_install

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_team_rocket_edition_dragonsden"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :tre_external_install
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/WaterBlueBundledMaps;->availableTreJohto(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :tre_external_install
    return v0
    :tre_external_install

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_crystal_awakening"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :crystal_external_install
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemoncrystalawakening/CrystalAssets;->hasBundled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :crystal_external_install
    return v0
    :crystal_external_install

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "breath_of_fire_gba"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :bof1_external_install
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaAssets;->hasBundled(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :bof1_external_install
    return v0
    :bof1_external_install

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pack"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object v1

    const-string v2, ".complete"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->readTextOrNull(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final markWelcomeSeen(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pack"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object v1

    const-string v2, ".welcome_pending"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 20
    return-void
.end method

.method public final open(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;
    .param p3, "relativePath"    # Ljava/lang/String;
    .param p4, "bundledFallback"    # Ljava/lang/String;

    if-eqz p2, :crystal_bundled_checked
    if-eqz p4, :crystal_bundled_checked
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getGameId()Ljava/lang/String;
    move-result-object v0
    const-string v1, "pokemon_"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :crystal_bundled_first
    const-string v1, "mariomon"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :crystal_bundled_checked
    :crystal_bundled_first
    :try_start_crystal_bundled
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    invoke-static {v0, p4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
    return-object v0
    :try_end_crystal_bundled
    .catch Ljava/io/IOException; {:try_start_crystal_bundled .. :try_end_crystal_bundled} :crystal_bundled_missing
    :crystal_bundled_missing
    move-exception v0
    :crystal_bundled_checked

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "relativePath"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    const/4 v0, 0x0

    if-eqz p2, :cond_2

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->isInstalled(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 24
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object v1

    .line 25
    .local v1, "root":Ljava/io/File;
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    .local v2, "file":Ljava/io/File;
    const/4 v3, 0x0

    :try_start_0
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v4, p0

    check-cast v4, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    .line 47
    .local v4, "$this$open_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    const/4 v5, 0x0

    .line 26
    .local v5, "$i$a$-runCatching-GameAssetPackStore$open$safe$1":I
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getCanonicalPath(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    invoke-static {v6, v7, v3, v8, v0}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v6

    .end local v4    # "$this$open_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    .end local v5    # "$i$a$-runCatching-GameAssetPackStore$open$safe$1":I
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v4}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v4, v3

    :cond_0
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 27
    .local v3, "safe":Z
    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v0, Ljava/io/InputStream;

    return-object v0

    .line 28
    :cond_1
    invoke-direct {p0, v1, p3}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->resolveAlias(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_2

    move-object v0, v4

    .line 47
    .local v0, "alias":Ljava/io/File;
    const/4 v4, 0x0

    .local v4, "$i$a$-let-GameAssetPackStore$open$1":I
    new-instance v5, Ljava/io/FileInputStream;

    .line 28
    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v5, Ljava/io/InputStream;

    return-object v5

    .line 30
    .end local v0    # "alias":Ljava/io/File;
    .end local v1    # "root":Ljava/io/File;
    .end local v2    # "file":Ljava/io/File;
    .end local v3    # "safe":Z
    .end local v4    # "$i$a$-let-GameAssetPackStore$open$1":I
    :cond_2
    if-eqz p4, :cond_4

    move-object v1, p4

    .line 47
    .local v1, "path":Ljava/lang/String;
    const/4 v2, 0x0

    .line 30
    .local v2, "$i$a$-let-GameAssetPackStore$open$2":I
    sget-object v3, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;

    :try_start_1
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 47
    .local v3, "$this$open_u24lambda_u243_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    const/4 v4, 0x0

    .line 30
    .local v4, "$i$a$-runCatching-GameAssetPackStore$open$2$1":I
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    .end local v3    # "$this$open_u24lambda_u243_u24lambda_u242":Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;
    .end local v4    # "$i$a$-runCatching-GameAssetPackStore$open$2$1":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v3}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_1
    invoke-static {v3}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    move-object v0, v3

    :goto_2
    check-cast v0, Ljava/io/InputStream;

    .end local v1    # "path":Ljava/lang/String;
    .end local v2    # "$i$a$-let-GameAssetPackStore$open$2":I
    :cond_4
    return-object v0
.end method

.method public final shouldShowWelcome(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Z
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pack"    # Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pack"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->installDirectory(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;)Ljava/io/File;

    move-result-object v1

    const-string v2, ".welcome_pending"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPackStore;->readTextOrNull(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/assets/GameAssetPack;->getInstallVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
