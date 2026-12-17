.class public final Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;
.super Ljava/lang/Object;
.source "GameSaveStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nGameSaveStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 GameSaveStore.kt\ncom/chimeragaming/pixelnavigator/library/GameSaveStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,61:1\n1#2:62\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\"\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0016B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\u0005J+\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u0018\u0010\u0012\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u000fH\u0002R\u0014\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;",
        "",
        "<init>",
        "()V",
        "requiredFileName",
        "",
        "context",
        "Landroid/content/Context;",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "extension",
        "rename",
        "Lkotlin/Result;",
        "Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;",
        "source",
        "Landroid/net/Uri;",
        "rename-0E7RQCE",
        "(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/net/Uri;)Ljava/lang/Object;",
        "displayName",
        "uri",
        "SUPPORTED_SAVE_EXTENSIONS",
        "",
        "RenameResult",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;

.field private static final SUPPORTED_SAVE_EXTENSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;

    .line 59
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "sav"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "srm"

    aput-object v2, v0, v1

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->SUPPORTED_SAVE_EXTENSIONS:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    .line 53
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "file"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getName(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 54
    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v0, 0x1

    new-array v4, v0, [Ljava/lang/String;

    const-string v0, "_display_name"

    const/4 v8, 0x0

    aput-object v0, v4, v8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p2

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    check-cast v0, Ljava/io/Closeable;

    :try_start_0
    move-object v3, v0

    check-cast v3, Landroid/database/Cursor;

    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 55
    .local v4, "$i$a$-use-GameSaveStore$displayName$1":I
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_2
    move-object v5, v2

    .line 54
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v4    # "$i$a$-use-GameSaveStore$displayName$1":I
    :goto_1
    invoke-static {v0, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v5, :cond_5

    goto :goto_2

    :catchall_0
    move-exception v1

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 56
    :cond_3
    :goto_2
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_3

    :cond_4
    move-object v1, v0

    :goto_3
    const/16 v0, 0x2f

    const/4 v3, 0x2

    invoke-static {v1, v0, v2, v3, v2}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 54
    :cond_5
    return-object v5
.end method

.method public static synthetic requiredFileName$default(Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 18
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const-string p3, "sav"

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->requiredFileName(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final rename-0E7RQCE(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Landroid/net/Uri;)Ljava/lang/Object;
    .locals 10
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;
    .param p3, "source"    # Landroid/net/Uri;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "game"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "source"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;

    .local v0, "$this$rename_0E7RQCE_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;
    const/4 v1, 0x0

    .line 29
    .local v1, "$i$a$-runCatching-GameSaveStore$rename$1":I
    invoke-direct {v0, p1, p3}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 30
    .local v2, "oldName":Ljava/lang/String;
    const-string v3, ""

    const/16 v4, 0x2e

    invoke-static {v2, v4, v3}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "toLowerCase(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    .local v3, "extension":Ljava/lang/String;
    sget-object v4, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->SUPPORTED_SAVE_EXTENSIONS:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 34
    invoke-virtual {v0, p1, p2, v3}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->requiredFileName(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 35
    .local v4, "newName":Ljava/lang/String;
    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;

    const/4 v6, 0x1

    invoke-direct {v5, v2, v4, v6}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    goto/16 :goto_2

    .line 37
    :cond_0
    invoke-virtual {p3}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    packed-switch v6, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v6, "file"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 39
    new-instance v5, Ljava/io/File;

    invoke-virtual {p3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 40
    .local v5, "sourceFile":Ljava/io/File;
    new-instance v6, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-direct {v6, v7, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    .local v6, "targetFile":Ljava/io/File;
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_2

    .line 42
    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_1

    .end local v5    # "sourceFile":Ljava/io/File;
    .end local v6    # "targetFile":Ljava/io/File;
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_1

    .line 62
    .restart local v5    # "sourceFile":Ljava/io/File;
    .restart local v6    # "targetFile":Ljava/io/File;
    :cond_1
    const/4 v7, 0x0

    .line 42
    .local v7, "$i$a$-check-GameSaveStore$rename$1$3":I
    const-string v8, "Android could not rename the save file"

    .end local v7    # "$i$a$-check-GameSaveStore$rename$1$3":I
    new-instance v7, Ljava/lang/IllegalStateException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p3    # "source":Landroid/net/Uri;
    throw v7

    .line 62
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p3    # "source":Landroid/net/Uri;
    :cond_2
    const/4 v7, 0x0

    .line 41
    .local v7, "$i$a$-require-GameSaveStore$rename$1$2":I
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " already exists"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .end local v7    # "$i$a$-require-GameSaveStore$rename$1$2":I
    new-instance v7, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p3    # "source":Landroid/net/Uri;
    throw v7

    .line 40
    .end local v6    # "targetFile":Ljava/io/File;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p3    # "source":Landroid/net/Uri;
    :cond_3
    new-instance v6, Ljava/lang/IllegalStateException;

    const-string v7, "Save folder is unavailable"

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p3    # "source":Landroid/net/Uri;
    throw v6

    .line 39
    .end local v5    # "sourceFile":Ljava/io/File;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p3    # "source":Landroid/net/Uri;
    :cond_4
    const-string v5, "Required value was null."

    new-instance v6, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p3    # "source":Landroid/net/Uri;
    throw v6

    .line 45
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p3    # "source":Landroid/net/Uri;
    :cond_5
    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, p3, v4}, Landroid/provider/DocumentsContract;->renameDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 49
    :goto_1
    new-instance v5, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v4, v6}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 28
    .end local v0    # "$this$rename_0E7RQCE_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;
    .end local v1    # "$i$a$-runCatching-GameSaveStore$rename$1":I
    .end local v2    # "oldName":Ljava/lang/String;
    .end local v3    # "extension":Ljava/lang/String;
    .end local v4    # "newName":Ljava/lang/String;
    :goto_2
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_3

    .line 45
    .restart local v0    # "$this$rename_0E7RQCE_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;
    .restart local v1    # "$i$a$-runCatching-GameSaveStore$rename$1":I
    .restart local v2    # "oldName":Ljava/lang/String;
    .restart local v3    # "extension":Ljava/lang/String;
    .restart local v4    # "newName":Ljava/lang/String;
    :cond_6
    new-instance v5, Ljava/lang/IllegalStateException;

    .line 46
    const-string v6, "The selected folder did not allow the save to be renamed"

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p3    # "source":Landroid/net/Uri;
    throw v5

    .line 31
    .end local v4    # "newName":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p3    # "source":Landroid/net/Uri;
    :cond_7
    const/4 v4, 0x0

    .line 32
    .local v4, "$i$a$-require-GameSaveStore$rename$1$1":I
    const-string v5, "Select a .sav or .srm file"

    .line 31
    .end local v4    # "$i$a$-require-GameSaveStore$rename$1$1":I
    new-instance v4, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .end local p3    # "source":Landroid/net/Uri;
    throw v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .end local v0    # "$this$rename_0E7RQCE_u24lambda_u246":Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;
    .end local v1    # "$i$a$-runCatching-GameSaveStore$rename$1":I
    .end local v2    # "oldName":Ljava/lang/String;
    .end local v3    # "extension":Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    .restart local p3    # "source":Landroid/net/Uri;
    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 50
    :goto_3
    return-object v0

    :pswitch_data_0
    .packed-switch 0x2ff57c
        :pswitch_0
    .end packed-switch
.end method

.method public final requiredFileName(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "game"    # Lcom/chimeragaming/pixelnavigator/GameProfile;
    .param p3, "extension"    # Ljava/lang/String;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "game"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "extension"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    sget-object v0, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomStore;

    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->path(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)Ljava/lang/String;

    move-result-object v0

    .line 20
    .local v0, "romPath":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 21
    .local v1, "romName":Ljava/lang/String;
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 22
    const/16 v2, 0x2e

    invoke-static {v1, v2, v1}, Lkotlin/text/StringsKt;->substringBeforeLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 23
    .local v2, "baseName":Ljava/lang/String;
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 24
    sget-object v3, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;->SUPPORTED_SAVE_EXTENSIONS:Ljava/util/Set;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toLowerCase(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 25
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 62
    :cond_0
    const/4 v3, 0x0

    .line 24
    .local v3, "$i$a$-require-GameSaveStore$requiredFileName$3":I
    nop

    .end local v3    # "$i$a$-require-GameSaveStore$requiredFileName$3":I
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Select a .sav or .srm file"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 62
    :cond_1
    const/4 v3, 0x0

    .line 23
    .local v3, "$i$a$-require-GameSaveStore$requiredFileName$2":I
    nop

    .end local v3    # "$i$a$-require-GameSaveStore$requiredFileName$2":I
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "The selected ROM has no usable filename"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 62
    .end local v2    # "baseName":Ljava/lang/String;
    :cond_2
    const/4 v2, 0x0

    .line 21
    .local v2, "$i$a$-require-GameSaveStore$requiredFileName$1":I
    nop

    .end local v2    # "$i$a$-require-GameSaveStore$requiredFileName$1":I
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Select this game\'s ROM first"

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
