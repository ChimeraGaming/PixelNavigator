.class public final Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
.super Ljava/lang/Object;
.source "BattleDexPanel.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBattleDexPanel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BattleDexPanel.kt\ncom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,250:1\n1#2:251\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;",
        "",
        "<init>",
        "()V",
        "SHARED_BACKGROUND",
        "",
        "shared",
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;",
        "context",
        "Landroid/content/Context;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final shared(Landroid/content/Context;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;
    .locals 8
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;

    .local v1, "$this$shared_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
    const/4 v2, 0x0

    .line 240
    .local v2, "$i$a$-runCatching-BattleDexPanel$Companion$shared$art$1":I
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "shared/pokemon/battle_dex/Battldex_Background.png"

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    check-cast v3, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/InputStream;

    .line 251
    .local v4, "p0":Ljava/io/InputStream;
    const/4 v5, 0x0

    .local v5, "$i$a$-use-BattleDexPanel$Companion$shared$art$1$1":I
    const/4 v6, 0x0

    .line 240
    .local v6, "$i$f$shared$lambda$0$stub_for_inlining":I
    invoke-static {v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v4    # "p0":Ljava/io/InputStream;
    .end local v5    # "$i$a$-use-BattleDexPanel$Companion$shared$art$1$1":I
    .end local v6    # "$i$f$shared$lambda$0$stub_for_inlining":I
    :try_start_2
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 239
    .end local v1    # "$this$shared_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
    .end local v2    # "$i$a$-runCatching-BattleDexPanel$Companion$shared$art$1":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_0

    .line 240
    .restart local v1    # "$this$shared_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
    .restart local v2    # "$i$a$-runCatching-BattleDexPanel$Companion$shared$art$1":I
    :catchall_0
    move-exception v4

    .end local v1    # "$this$shared_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
    .end local v2    # "$i$a$-runCatching-BattleDexPanel$Companion$shared$art$1":I
    .end local p1    # "context":Landroid/content/Context;
    :try_start_3
    throw v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v1    # "$this$shared_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
    .restart local v2    # "$i$a$-runCatching-BattleDexPanel$Companion$shared$art$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_1
    move-exception v5

    :try_start_4
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 239
    .end local v1    # "$this$shared_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel$Companion;
    .end local v2    # "$i$a$-runCatching-BattleDexPanel$Companion$shared$art$1":I
    .restart local p1    # "context":Landroid/content/Context;
    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 241
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    move-object v0, v1

    :goto_1
    check-cast v0, Landroid/graphics/Bitmap;

    .line 239
    nop

    .line 242
    .local v0, "art":Landroid/graphics/Bitmap;
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;

    .line 243
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 244
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 245
    nop

    .line 242
    invoke-direct {v1, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexPanel;-><init>(FFLandroid/graphics/Bitmap;)V

    return-object v1
.end method
