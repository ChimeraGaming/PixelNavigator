.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
.super Ljava/lang/Object;
.source "RetroArchManagedConfig.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchManagedConfig.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchManagedConfig.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,86:1\n1#2:87\n487#3,7:88\n216#4,2:95\n295#5,2:97\n*S KotlinDebug\n*F\n+ 1 RetroArchManagedConfig.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig\n*L\n48#1:88,7\n48#1:95,2\n42#1:97,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0007\u001a\u00020\u00052\u0006\u0010\u0008\u001a\u00020\u0005H\u0002J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u0008\u001a\u00020\u0005J\u0018\u0010\u000b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0008\u001a\u00020\u0005J3\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u000f2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J+\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u000f2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0016\u0010\u0017J\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0008\u001a\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;",
        "",
        "<init>",
        "()V",
        "FILE_NAME",
        "",
        "URI_KEY_PREFIX",
        "internalRootPath",
        "targetPackage",
        "initialUri",
        "Landroid/net/Uri;",
        "path",
        "context",
        "Landroid/content/Context;",
        "authorizeAndWrite",
        "Lkotlin/Result;",
        "uri",
        "enabled",
        "",
        "authorizeAndWrite-BWLJW6A",
        "(Landroid/content/Context;Landroid/net/Uri;ZLjava/lang/String;)Ljava/lang/Object;",
        "write",
        "write-0E7RQCE",
        "(Landroid/content/Context;ZLjava/lang/String;)Ljava/lang/Object;",
        "resolvePath",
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
.field public static final FILE_NAME:Ljava/lang/String; = "pixelnavigator.cfg"

.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

.field private static final URI_KEY_PREFIX:Ljava/lang/String; = "retroarch_managed_config_uri.v2."


# direct methods
.method public static synthetic $r8$lambda$lJOwFB6SDo79B1YPHJ7kW1TJv5A(Ljava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->authorizeAndWrite_BWLJW6A$lambda$7$lambda$3(Ljava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->INSTANCE:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final authorizeAndWrite_BWLJW6A$lambda$7$lambda$3(Ljava/util/LinkedHashMap;Ljava/util/Set;Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p0, "$replacements"    # Ljava/util/LinkedHashMap;
    .param p1, "$seen"    # Ljava/util/Set;
    .param p2, "line"    # Ljava/lang/String;

    const-string v0, "line"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    const-string v1, "<get-keys>(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 97
    .local v1, "$i$f$firstOrNull":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element$iv":Ljava/lang/Object;
    move-object v5, v3

    check-cast v5, Ljava/lang/String;

    .local v5, "it":Ljava/lang/String;
    const/4 v6, 0x0

    .line 42
    .local v6, "$i$a$-firstOrNull-RetroArchManagedConfig$authorizeAndWrite$1$updated$1$key$1":I
    move-object v7, p2

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x2

    invoke-static {v7, v8, v9, v10, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    .line 97
    .end local v5    # "it":Ljava/lang/String;
    .end local v6    # "$i$a$-firstOrNull-RetroArchManagedConfig$authorizeAndWrite$1$updated$1$key$1":I
    if-eqz v4, :cond_0

    move-object v4, v3

    goto :goto_0

    .line 98
    .end local v3    # "element$iv":Ljava/lang/Object;
    :cond_1
    nop

    .line 42
    .end local v0    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull":I
    :goto_0
    move-object v0, v4

    check-cast v0, Ljava/lang/String;

    .line 43
    .local v0, "key":Ljava/lang/String;
    if-nez v0, :cond_2

    move-object v1, p2

    goto :goto_1

    .line 44
    :cond_2
    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 45
    move-object v1, p0

    check-cast v1, Ljava/util/Map;

    invoke-static {v1, v0}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " = \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 46
    :goto_1
    return-object v1
.end method

.method private final internalRootPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "targetPackage"    # Ljava/lang/String;

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/data/user/0/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final resolvePath(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "targetPackage"    # Ljava/lang/String;

    .line 64
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

    .line 87
    .local v0, "$this$resolvePath_u24lambda_u2410":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    const/4 v1, 0x0

    .line 64
    .local v1, "$i$a$-runCatching-RetroArchManagedConfig$resolvePath$documentId$1":I
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .end local v0    # "$this$resolvePath_u24lambda_u2410":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v1    # "$i$a$-runCatching-RetroArchManagedConfig$resolvePath$documentId$1":I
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

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v0, v2

    :cond_0
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_1

    return-object v2

    .line 65
    .local v0, "documentId":Ljava/lang/String;
    :cond_1
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    .line 66
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".documents"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    move-object v6, v0

    goto :goto_1

    .line 67
    :cond_2
    const-string v3, "com.android.externalstorage.documents"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 68
    const/16 v1, 0x3a

    const-string v3, ""

    invoke-static {v0, v1, v3}, Lkotlin/text/StringsKt;->substringBefore(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 69
    .local v6, "volume":Ljava/lang/String;
    invoke-static {v0, v1, v3}, Lkotlin/text/StringsKt;->substringAfter(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 70
    .local v1, "relative":Ljava/lang/String;
    const-string v3, "primary"

    invoke-static {v6, v3, v5}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_7

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_2

    .line 71
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/storage/emulated/0/"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v6, v1

    .line 74
    .end local v1    # "relative":Ljava/lang/String;
    .end local v6    # "volume":Ljava/lang/String;
    :goto_1
    const/4 v10, 0x4

    const/4 v11, 0x0

    const/16 v7, 0x5c

    const/16 v8, 0x2f

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 65
    nop

    .line 75
    .local v1, "path":Ljava/lang/String;
    const/16 v3, 0x2f

    const/4 v6, 0x2

    invoke-static {v1, v3, v2, v6, v2}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 78
    .local v3, "fileName":Ljava/lang/String;
    const-string v6, "pixelnavigator"

    invoke-static {v3, v6, v5}, Lkotlin/text/StringsKt;->startsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    .line 79
    .local v6, "isManagedConfig":Z
    const-string v7, "/retroarch.cfg"

    invoke-static {v1, v7, v5}, Lkotlin/text/StringsKt;->endsWith(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    .line 80
    .local v7, "isLegacyDefault":Z
    if-nez v6, :cond_4

    if-nez v7, :cond_4

    return-object v2

    .line 81
    :cond_4
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    return-object v1

    .line 82
    :cond_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "/Android/data/"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, "/"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 83
    .local v4, "expectedDirectory":Ljava/lang/String;
    move-object v8, v1

    .line 87
    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 83
    .local v9, "$i$a$-takeIf-RetroArchManagedConfig$resolvePath$1":I
    move-object v10, v8

    check-cast v10, Ljava/lang/CharSequence;

    move-object v11, v4

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v5

    .end local v8    # "it":Ljava/lang/String;
    .end local v9    # "$i$a$-takeIf-RetroArchManagedConfig$resolvePath$1":I
    if-eqz v5, :cond_6

    move-object v2, v1

    :cond_6
    return-object v2

    .line 70
    .end local v3    # "fileName":Ljava/lang/String;
    .end local v4    # "expectedDirectory":Ljava/lang/String;
    .end local v7    # "isLegacyDefault":Z
    .local v1, "relative":Ljava/lang/String;
    .local v6, "volume":Ljava/lang/String;
    :cond_7
    :goto_2
    return-object v2

    .line 73
    .end local v1    # "relative":Ljava/lang/String;
    .end local v6    # "volume":Ljava/lang/String;
    :cond_8
    return-object v2
.end method


# virtual methods
.method public final authorizeAndWrite-BWLJW6A(Landroid/content/Context;Landroid/net/Uri;ZLjava/lang/String;)Ljava/lang/Object;
    .locals 32
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "enabled"    # Z
    .param p4, "targetPackage"    # Ljava/lang/String;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    const-string v4, "\n"

    const-string v0, "context"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetPackage"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

    move-object v5, v0

    .local v5, "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    const/4 v6, 0x0

    .line 29
    .local v6, "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    invoke-direct {v5, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->resolvePath(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v0, :cond_8

    .line 30
    move-object v7, v0

    .line 32
    .local v7, "path":Ljava/lang/String;
    const/4 v8, 0x3

    .line 33
    .local v8, "flags":I
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v5

    .line 87
    .local v0, "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    const/4 v9, 0x0

    .line 33
    .local v9, "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    invoke-virtual {v10, v2, v8}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V

    .end local v0    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v9    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v9, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    const/16 v9, 0x2000

    const/4 v10, 0x0

    if-eqz v0, :cond_1

    sget-object v11, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v12, Ljava/io/InputStreamReader;

    invoke-direct {v12, v0, v11}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v12, Ljava/io/Reader;

    instance-of v0, v12, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v12, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v12, v9}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v12, v0

    :goto_1
    check-cast v12, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    move-object v0, v12

    check-cast v0, Ljava/io/BufferedReader;

    .line 87
    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v11, 0x0

    .line 34
    .local v11, "$i$a$-use-RetroArchManagedConfig$authorizeAndWrite$1$existing$1":I
    move-object v13, v0

    check-cast v13, Ljava/io/Reader;

    invoke-static {v13}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v11    # "$i$a$-use-RetroArchManagedConfig$authorizeAndWrite$1$existing$1":I
    :try_start_4
    invoke-static {v12, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v4, v0

    .end local v5    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v6    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .end local v7    # "path":Ljava/lang/String;
    .end local v8    # "flags":I
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "enabled":Z
    .end local p4    # "targetPackage":Ljava/lang/String;
    :try_start_5
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .restart local v5    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v6    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .restart local v7    # "path":Ljava/lang/String;
    .restart local v8    # "flags":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "enabled":Z
    .restart local p4    # "targetPackage":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v9, v0

    :try_start_6
    invoke-static {v12, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "enabled":Z
    .end local p4    # "targetPackage":Ljava/lang/String;
    throw v9

    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "enabled":Z
    .restart local p4    # "targetPackage":Ljava/lang/String;
    :cond_1
    move-object v13, v10

    :goto_2
    if-nez v13, :cond_2

    const-string v13, ""

    :cond_2
    move-object v11, v13

    .line 36
    .local v11, "existing":Ljava/lang/String;
    const/4 v0, 0x3

    new-array v0, v0, [Lkotlin/Pair;

    const-string v12, "network_cmd_enable"

    invoke-static/range {p3 .. p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    const/4 v13, 0x0

    aput-object v12, v0, v13

    .line 37
    const-string v12, "network_cmd_port"

    const-string v13, "55355"

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    const/4 v13, 0x1

    aput-object v12, v0, v13

    .line 36
    nop

    .line 38
    const-string v12, "config_save_on_exit"

    const-string v13, "true"

    invoke-static {v12, v13}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    const/4 v13, 0x2

    aput-object v12, v0, v13

    .line 36
    nop

    .line 35
    invoke-static {v0}, Lkotlin/collections/MapsKt;->linkedMapOf([Lkotlin/Pair;)Ljava/util/LinkedHashMap;

    move-result-object v0

    move-object v12, v0

    .line 40
    .local v12, "replacements":Ljava/util/LinkedHashMap;
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast v0, Ljava/util/Set;

    move-object v13, v0

    .line 41
    .local v13, "seen":Ljava/util/Set;
    move-object v0, v11

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object v0

    new-instance v14, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;

    invoke-direct {v14, v12, v13}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig$$ExternalSyntheticLambda0;-><init>(Ljava/util/LinkedHashMap;Ljava/util/Set;)V

    invoke-static {v0, v14}, Lkotlin/sequences/SequencesKt;->map(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v0

    .line 47
    invoke-static {v0}, Lkotlin/sequences/SequencesKt;->toMutableList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v0

    .line 41
    move-object v14, v0

    .line 48
    .local v14, "updated":Ljava/util/List;
    move-object v0, v12

    check-cast v0, Ljava/util/Map;

    .local v0, "$this$filterKeys$iv":Ljava/util/Map;
    const/4 v15, 0x0

    .line 88
    .local v15, "$i$f$filterKeys":I
    new-instance v16, Ljava/util/LinkedHashMap;

    invoke-direct/range {v16 .. v16}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v17, v16

    .line 89
    .local v17, "result$iv":Ljava/util/LinkedHashMap;
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_4

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Ljava/util/Map$Entry;

    .line 90
    .local v18, "entry$iv":Ljava/util/Map$Entry;
    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/String;

    move-object/from16 v20, v19

    .local v20, "it":Ljava/lang/String;
    const/16 v19, 0x0

    .line 48
    .local v19, "$i$a$-filterKeys-RetroArchManagedConfig$authorizeAndWrite$1$2":I
    move-object/from16 v10, v20

    .end local v20    # "it":Ljava/lang/String;
    .local v10, "it":Ljava/lang/String;
    invoke-interface {v13, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v20

    .line 90
    .end local v10    # "it":Ljava/lang/String;
    .end local v19    # "$i$a$-filterKeys-RetroArchManagedConfig$authorizeAndWrite$1$2":I
    if-nez v20, :cond_3

    .line 91
    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-interface/range {v18 .. v18}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v20, v0

    move-object/from16 v0, v17

    .end local v17    # "result$iv":Ljava/util/LinkedHashMap;
    .local v0, "result$iv":Ljava/util/LinkedHashMap;
    .local v20, "$this$filterKeys$iv":Ljava/util/Map;
    invoke-virtual {v0, v10, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v17, v0

    move-object/from16 v0, v20

    const/16 v9, 0x2000

    const/4 v10, 0x0

    goto :goto_3

    .line 90
    .end local v20    # "$this$filterKeys$iv":Ljava/util/Map;
    .local v0, "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v17    # "result$iv":Ljava/util/LinkedHashMap;
    :cond_3
    move-object/from16 v20, v0

    move-object/from16 v0, v17

    .end local v17    # "result$iv":Ljava/util/LinkedHashMap;
    .local v0, "result$iv":Ljava/util/LinkedHashMap;
    .restart local v20    # "$this$filterKeys$iv":Ljava/util/Map;
    move-object/from16 v0, v20

    const/16 v9, 0x2000

    const/4 v10, 0x0

    goto :goto_3

    .line 94
    .end local v18    # "entry$iv":Ljava/util/Map$Entry;
    .end local v20    # "$this$filterKeys$iv":Ljava/util/Map;
    .local v0, "$this$filterKeys$iv":Ljava/util/Map;
    .restart local v17    # "result$iv":Ljava/util/LinkedHashMap;
    :cond_4
    move-object/from16 v20, v0

    move-object/from16 v0, v17

    .end local v17    # "result$iv":Ljava/util/LinkedHashMap;
    .local v0, "result$iv":Ljava/util/LinkedHashMap;
    .restart local v20    # "$this$filterKeys$iv":Ljava/util/Map;
    move-object v9, v0

    check-cast v9, Ljava/util/Map;

    .line 48
    .end local v0    # "result$iv":Ljava/util/LinkedHashMap;
    .end local v15    # "$i$f$filterKeys":I
    .end local v20    # "$this$filterKeys$iv":Ljava/util/Map;
    move-object v0, v9

    .local v0, "$this$forEach$iv":Ljava/util/Map;
    const/4 v9, 0x0

    .line 95
    .local v9, "$i$f$forEach":I
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/util/Map$Entry;

    .local v15, "element$iv":Ljava/util/Map$Entry;
    const/16 v16, 0x0

    .line 48
    .local v16, "$i$a$-forEach-RetroArchManagedConfig$authorizeAndWrite$1$3":I
    invoke-interface {v15}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    move-object/from16 v18, v17

    .local v18, "key":Ljava/lang/String;
    invoke-interface {v15}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    move-object/from16 v20, v17

    move-object/from16 v17, v0

    .end local v0    # "$this$forEach$iv":Ljava/util/Map;
    .local v17, "$this$forEach$iv":Ljava/util/Map;
    .local v20, "value":Ljava/lang/String;
    move-object v0, v14

    check-cast v0, Ljava/util/Collection;

    move-object/from16 v21, v5

    .end local v5    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .local v21, "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v22, v6

    move-object/from16 v6, v18

    .end local v18    # "key":Ljava/lang/String;
    .local v6, "key":Ljava/lang/String;
    .local v22, "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v18, v6

    .end local v6    # "key":Ljava/lang/String;
    .restart local v18    # "key":Ljava/lang/String;
    const-string v6, " = \""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v6, v20

    .end local v20    # "value":Ljava/lang/String;
    .local v6, "value":Ljava/lang/String;
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v20, v6

    .end local v6    # "value":Ljava/lang/String;
    .restart local v20    # "value":Ljava/lang/String;
    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 95
    .end local v16    # "$i$a$-forEach-RetroArchManagedConfig$authorizeAndWrite$1$3":I
    .end local v18    # "key":Ljava/lang/String;
    .end local v20    # "value":Ljava/lang/String;
    move-object/from16 v0, v17

    move-object/from16 v5, v21

    move/from16 v6, v22

    .end local v15    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_4

    .line 96
    .end local v17    # "$this$forEach$iv":Ljava/util/Map;
    .end local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .restart local v0    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v5    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .local v6, "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    :cond_5
    move-object/from16 v17, v0

    move-object/from16 v21, v5

    move/from16 v22, v6

    .line 49
    .end local v0    # "$this$forEach$iv":Ljava/util/Map;
    .end local v5    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v6    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .end local v9    # "$i$f$forEach":I
    .restart local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v5, "wt"

    invoke-virtual {v0, v2, v5}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    if-eqz v0, :cond_7

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/OutputStreamWriter;

    invoke-direct {v6, v0, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Writer;

    instance-of v0, v6, Ljava/io/BufferedWriter;

    if-eqz v0, :cond_6

    check-cast v6, Ljava/io/BufferedWriter;

    goto :goto_5

    :cond_6
    new-instance v0, Ljava/io/BufferedWriter;

    const/16 v5, 0x2000

    invoke-direct {v0, v6, v5}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    move-object v6, v0

    :goto_5
    check-cast v6, Ljava/io/Closeable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    move-object v0, v6

    check-cast v0, Ljava/io/BufferedWriter;

    .local v0, "it":Ljava/io/BufferedWriter;
    const/4 v5, 0x0

    .line 50
    .local v5, "$i$a$-use-RetroArchManagedConfig$authorizeAndWrite$1$4":I
    move-object/from16 v23, v14

    check-cast v23, Ljava/lang/Iterable;

    move-object/from16 v24, v4

    check-cast v24, Ljava/lang/CharSequence;

    move-object/from16 v26, v4

    check-cast v26, Ljava/lang/CharSequence;

    const/16 v30, 0x3a

    const/16 v31, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v23 .. v31}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 51
    nop

    .end local v0    # "it":Ljava/io/BufferedWriter;
    .end local v5    # "$i$a$-use-RetroArchManagedConfig$authorizeAndWrite$1$4":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 49
    const/4 v0, 0x0

    :try_start_8
    invoke-static {v6, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 52
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "retroarch_managed_config_uri.v2."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "toString(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v4, v5}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->setText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    nop

    .line 28
    .end local v7    # "path":Ljava/lang/String;
    .end local v8    # "flags":I
    .end local v11    # "existing":Ljava/lang/String;
    .end local v12    # "replacements":Ljava/util/LinkedHashMap;
    .end local v13    # "seen":Ljava/util/Set;
    .end local v14    # "updated":Ljava/util/List;
    .end local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    invoke-static {v7}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_6

    .line 49
    .restart local v7    # "path":Ljava/lang/String;
    .restart local v8    # "flags":I
    .restart local v11    # "existing":Ljava/lang/String;
    .restart local v12    # "replacements":Ljava/util/LinkedHashMap;
    .restart local v13    # "seen":Ljava/util/Set;
    .restart local v14    # "updated":Ljava/util/List;
    .restart local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    :catchall_3
    move-exception v0

    move-object v4, v0

    .end local v7    # "path":Ljava/lang/String;
    .end local v8    # "flags":I
    .end local v11    # "existing":Ljava/lang/String;
    .end local v12    # "replacements":Ljava/util/LinkedHashMap;
    .end local v13    # "seen":Ljava/util/Set;
    .end local v14    # "updated":Ljava/util/List;
    .end local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "enabled":Z
    .end local p4    # "targetPackage":Ljava/lang/String;
    :try_start_9
    throw v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .restart local v7    # "path":Ljava/lang/String;
    .restart local v8    # "flags":I
    .restart local v11    # "existing":Ljava/lang/String;
    .restart local v12    # "replacements":Ljava/util/LinkedHashMap;
    .restart local v13    # "seen":Ljava/util/Set;
    .restart local v14    # "updated":Ljava/util/List;
    .restart local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "enabled":Z
    .restart local p4    # "targetPackage":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v5, v0

    :try_start_a
    invoke-static {v6, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "enabled":Z
    .end local p4    # "targetPackage":Ljava/lang/String;
    throw v5

    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "enabled":Z
    .restart local p4    # "targetPackage":Ljava/lang/String;
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 51
    const-string v4, "RetroArch did not allow the managed configuration to be written"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "enabled":Z
    .end local p4    # "targetPackage":Ljava/lang/String;
    throw v0

    .line 29
    .end local v7    # "path":Ljava/lang/String;
    .end local v8    # "flags":I
    .end local v11    # "existing":Ljava/lang/String;
    .end local v12    # "replacements":Ljava/util/LinkedHashMap;
    .end local v13    # "seen":Ljava/util/Set;
    .end local v14    # "updated":Ljava/util/List;
    .end local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .local v5, "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v6    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "enabled":Z
    .restart local p4    # "targetPackage":Ljava/lang/String;
    :cond_8
    move-object/from16 v21, v5

    move/from16 v22, v6

    .end local v5    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v6    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .restart local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 30
    const-string v4, "Choose RetroArch on the left side of the picker, then save pixelnavigator.cfg"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "enabled":Z
    .end local p4    # "targetPackage":Ljava/lang/String;
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 28
    .end local v21    # "$this$authorizeAndWrite_BWLJW6A_u24lambda_u247":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v22    # "$i$a$-runCatching-RetroArchManagedConfig$authorizeAndWrite$1":I
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "enabled":Z
    .restart local p4    # "targetPackage":Ljava/lang/String;
    :catchall_5
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    :goto_6
    return-object v0
.end method

.method public final initialUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2
    .param p1, "targetPackage"    # Ljava/lang/String;

    const-string v0, "targetPackage"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".documents"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->internalRootPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 17
    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildTreeDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "buildDocumentUri(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    return-object v0
.end method

.method public final path(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "targetPackage"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetPackage"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    sget-object v0, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "retroarch_managed_config_uri.v2."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, p1, v1, v2}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 24
    .local v0, "raw":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 25
    :cond_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "parse(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, p2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->resolvePath(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public final write-0E7RQCE(Landroid/content/Context;ZLjava/lang/String;)Ljava/lang/Object;
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "enabled"    # Z
    .param p3, "targetPackage"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "targetPackage"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;

    .local v0, "$this$write_0E7RQCE_u24lambda_u249":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    const/4 v1, 0x0

    .line 57
    .local v1, "$i$a$-runCatching-RetroArchManagedConfig$write$1":I
    sget-object v2, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->INSTANCE:Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "retroarch_managed_config_uri.v2."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v2, p1, v3, v4}, Lcom/chimeragaming/pixelnavigator/PixelNavigatorSettings;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 58
    .local v2, "raw":Ljava/lang/String;
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 59
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 60
    .local v3, "uri":Landroid/net/Uri;
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v3, p2, p3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;->authorizeAndWrite-BWLJW6A(Landroid/content/Context;Landroid/net/Uri;ZLjava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    check-cast v4, Ljava/lang/String;

    .line 56
    .end local v0    # "$this$write_0E7RQCE_u24lambda_u249":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v1    # "$i$a$-runCatching-RetroArchManagedConfig$write$1":I
    .end local v2    # "raw":Ljava/lang/String;
    .end local v3    # "uri":Landroid/net/Uri;
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    .line 87
    .restart local v0    # "$this$write_0E7RQCE_u24lambda_u249":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .restart local v1    # "$i$a$-runCatching-RetroArchManagedConfig$write$1":I
    .restart local v2    # "raw":Ljava/lang/String;
    :cond_0
    const/4 v3, 0x0

    .line 58
    .local v3, "$i$a$-require-RetroArchManagedConfig$write$1$1":I
    const-string v4, "Authorize RetroArch configuration first"

    .end local v3    # "$i$a$-require-RetroArchManagedConfig$write$1$1":I
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "enabled":Z
    .end local p3    # "targetPackage":Ljava/lang/String;
    throw v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    .end local v0    # "$this$write_0E7RQCE_u24lambda_u249":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchManagedConfig;
    .end local v1    # "$i$a$-runCatching-RetroArchManagedConfig$write$1":I
    .end local v2    # "raw":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "enabled":Z
    .restart local p3    # "targetPackage":Ljava/lang/String;
    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 61
    :goto_0
    return-object v0
.end method
