.class public final Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
.super Ljava/lang/Object;
.source "RetroArchSaveFolderStore.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRetroArchSaveFolderStore.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RetroArchSaveFolderStore.kt\ncom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,72:1\n1#2:73\n1557#3:74\n1628#3,3:75\n827#3:78\n855#3,2:79\n1971#3,5:81\n1755#3,3:86\n774#3:89\n865#3,2:90\n1977#3,2:92\n1755#3,3:94\n774#3:97\n865#3,2:98\n1979#3,6:100\n1755#3,3:106\n1755#3,3:109\n*S KotlinDebug\n*F\n+ 1 RetroArchSaveFolderStore.kt\ncom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore\n*L\n51#1:74\n51#1:75,3\n53#1:78\n53#1:79,2\n54#1:81,5\n58#1:86,3\n60#1:89\n60#1:90,2\n54#1:92,2\n58#1:94,3\n60#1:97\n60#1:98,2\n54#1:100,6\n65#1:106,3\n66#1:109,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0012B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005J\u001e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u0018\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u000f\u001a\u00020\u0010J\u000c\u0010\u0011\u001a\u00020\u0005*\u00020\u0005H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;",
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
        "findExisting",
        "Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;",
        "game",
        "Lcom/chimeragaming/pixelnavigator/GameProfile;",
        "normalized",
        "SaveFile",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

.field private static final PREFS:Ljava/lang/String; = "pixelnavigator_retroarch_save_folders"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final normalized(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "$this$normalized"    # Ljava/lang/String;

    .line 70
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toLowerCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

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


# virtual methods
.method public final findExisting(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .locals 36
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

    invoke-virtual {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->uri(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v4, 0x0

    if-nez v0, :cond_0

    return-object v4

    :cond_0
    move-object v5, v0

    .line 26
    .local v5, "tree":Landroid/net/Uri;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    .line 73
    .local v0, "$this$findExisting_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
    const/4 v6, 0x0

    .line 26
    .local v6, "$i$a$-runCatching-RetroArchSaveFolderStore$findExisting$rootId$1":I
    invoke-static {v5}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v7

    .end local v0    # "$this$findExisting_u24lambda_u240":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
    .end local v6    # "$i$a$-runCatching-RetroArchSaveFolderStore$findExisting$rootId$1":I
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

    if-eqz v6, :cond_1

    move-object v0, v4

    :cond_1
    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2

    return-object v4

    :cond_2
    move-object v6, v0

    .line 27
    .local v6, "rootId":Ljava/lang/String;
    invoke-static {v5, v6}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    .line 29
    .local v13, "children":Landroid/net/Uri;
    const/4 v0, 0x3

    new-array v9, v0, [Ljava/lang/String;

    const/4 v14, 0x0

    const-string v0, "document_id"

    aput-object v0, v9, v14

    .line 30
    const/4 v15, 0x1

    const-string v12, "_display_name"

    aput-object v12, v9, v15

    .line 29
    nop

    .line 31
    const/4 v11, 0x2

    const-string v10, "mime_type"

    aput-object v10, v9, v11

    .line 29
    nop

    .line 28
    nop

    .line 33
    .local v9, "projection":[Ljava/lang/String;
    const/16 v8, 0x2e

    :try_start_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, v1

    check-cast v7, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    move-object/from16 v16, v7

    .local v16, "$this$findExisting_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
    const/16 v17, 0x0

    .line 34
    .local v17, "$i$a$-runCatching-RetroArchSaveFolderStore$findExisting$saves$1":I
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move v4, v8

    move-object v8, v13

    move-object v4, v10

    move-object/from16 v10, v20

    move v15, v11

    move-object/from16 v11, v18

    move-object v14, v12

    move-object/from16 v12, v19

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    if-eqz v7, :cond_6

    check-cast v7, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    :try_start_2
    move-object v8, v7

    check-cast v8, Landroid/database/Cursor;

    .local v8, "cursor":Landroid/database/Cursor;
    const/4 v10, 0x0

    .line 35
    .local v10, "$i$a$-use-RetroArchSaveFolderStore$findExisting$saves$1$1":I
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 36
    .local v0, "idIndex":I
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    .line 37
    .local v11, "nameIndex":I
    invoke-interface {v8, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 38
    .local v4, "typeIndex":I
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v12

    move-object v14, v12

    .local v14, "$this$findExisting_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    const/16 v19, 0x0

    .line 39
    .local v19, "$i$a$-buildList-RetroArchSaveFolderStore$findExisting$saves$1$1$1":I
    :goto_1
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v21

    if-eqz v21, :cond_5

    .line 40
    invoke-interface {v8, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v22, v4

    .end local v4    # "typeIndex":I
    .local v22, "typeIndex":I
    const-string v4, "vnd.android.document/directory"

    invoke-static {v15, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 41
    invoke-interface {v8, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 42
    .local v4, "name":Ljava/lang/String;
    move-object/from16 v23, v6

    const/4 v15, 0x2

    .end local v6    # "rootId":Ljava/lang/String;
    .local v23, "rootId":Ljava/lang/String;
    :try_start_3
    new-array v6, v15, [Ljava/lang/String;

    const-string v15, "sav"

    const/16 v18, 0x0

    aput-object v15, v6, v18

    const-string v15, "srm"

    const/16 v20, 0x1

    aput-object v15, v6, v20

    invoke-static {v6}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v15, ""
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v24, v9

    const/16 v9, 0x2e

    .end local v9    # "projection":[Ljava/lang/String;
    .local v24, "projection":[Ljava/lang/String;
    :try_start_4
    invoke-static {v4, v9, v15}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v15

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v15, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v15, "toLowerCase(...)"

    invoke-static {v9, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v6, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 43
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 44
    .local v6, "document":Landroid/net/Uri;
    new-instance v9, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v9, v4, v6}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-interface {v14, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move/from16 v4, v22

    move-object/from16 v6, v23

    move-object/from16 v9, v24

    const/4 v15, 0x2

    goto :goto_1

    .line 42
    .end local v6    # "document":Landroid/net/Uri;
    :cond_3
    move/from16 v4, v22

    move-object/from16 v6, v23

    move-object/from16 v9, v24

    const/4 v15, 0x2

    goto :goto_1

    .line 34
    .end local v0    # "idIndex":I
    .end local v4    # "name":Ljava/lang/String;
    .end local v8    # "cursor":Landroid/database/Cursor;
    .end local v10    # "$i$a$-use-RetroArchSaveFolderStore$findExisting$saves$1$1":I
    .end local v11    # "nameIndex":I
    .end local v14    # "$this$findExisting_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    .end local v19    # "$i$a$-buildList-RetroArchSaveFolderStore$findExisting$saves$1$1$1":I
    .end local v22    # "typeIndex":I
    .end local v24    # "projection":[Ljava/lang/String;
    .restart local v9    # "projection":[Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v24, v9

    move-object v4, v0

    .end local v9    # "projection":[Ljava/lang/String;
    .restart local v24    # "projection":[Ljava/lang/String;
    goto :goto_2

    .line 40
    .end local v23    # "rootId":Ljava/lang/String;
    .end local v24    # "projection":[Ljava/lang/String;
    .restart local v0    # "idIndex":I
    .local v6, "rootId":Ljava/lang/String;
    .restart local v8    # "cursor":Landroid/database/Cursor;
    .restart local v9    # "projection":[Ljava/lang/String;
    .restart local v10    # "$i$a$-use-RetroArchSaveFolderStore$findExisting$saves$1$1":I
    .restart local v11    # "nameIndex":I
    .restart local v14    # "$this$findExisting_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    .restart local v19    # "$i$a$-buildList-RetroArchSaveFolderStore$findExisting$saves$1$1$1":I
    .restart local v22    # "typeIndex":I
    :cond_4
    move-object/from16 v23, v6

    move-object/from16 v24, v9

    .end local v6    # "rootId":Ljava/lang/String;
    .end local v9    # "projection":[Ljava/lang/String;
    .restart local v23    # "rootId":Ljava/lang/String;
    .restart local v24    # "projection":[Ljava/lang/String;
    move/from16 v4, v22

    const/4 v15, 0x2

    goto :goto_1

    .line 46
    .end local v22    # "typeIndex":I
    .end local v23    # "rootId":Ljava/lang/String;
    .end local v24    # "projection":[Ljava/lang/String;
    .local v4, "typeIndex":I
    .restart local v6    # "rootId":Ljava/lang/String;
    .restart local v9    # "projection":[Ljava/lang/String;
    :cond_5
    move/from16 v22, v4

    move-object/from16 v23, v6

    move-object/from16 v24, v9

    .line 38
    .end local v4    # "typeIndex":I
    .end local v6    # "rootId":Ljava/lang/String;
    .end local v9    # "projection":[Ljava/lang/String;
    .end local v14    # "$this$findExisting_u24lambda_u243_u24lambda_u242_u24lambda_u241":Ljava/util/List;
    .end local v19    # "$i$a$-buildList-RetroArchSaveFolderStore$findExisting$saves$1$1$1":I
    .restart local v22    # "typeIndex":I
    .restart local v23    # "rootId":Ljava/lang/String;
    .restart local v24    # "projection":[Ljava/lang/String;
    invoke-static {v12}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 46
    nop

    .line 34
    .end local v0    # "idIndex":I
    .end local v8    # "cursor":Landroid/database/Cursor;
    .end local v10    # "$i$a$-use-RetroArchSaveFolderStore$findExisting$saves$1$1":I
    .end local v11    # "nameIndex":I
    .end local v22    # "typeIndex":I
    const/4 v6, 0x0

    :try_start_5
    invoke-static {v7, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v4, v0

    goto :goto_2

    .end local v23    # "rootId":Ljava/lang/String;
    .end local v24    # "projection":[Ljava/lang/String;
    .restart local v6    # "rootId":Ljava/lang/String;
    .restart local v9    # "projection":[Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object/from16 v23, v6

    move-object/from16 v24, v9

    move-object v4, v0

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v6    # "rootId":Ljava/lang/String;
    .end local v9    # "projection":[Ljava/lang/String;
    .end local v13    # "children":Landroid/net/Uri;
    .end local v16    # "$this$findExisting_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
    .end local v17    # "$i$a$-runCatching-RetroArchSaveFolderStore$findExisting$saves$1":I
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    :goto_2
    :try_start_6
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .restart local v5    # "tree":Landroid/net/Uri;
    .restart local v13    # "children":Landroid/net/Uri;
    .restart local v16    # "$this$findExisting_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
    .restart local v17    # "$i$a$-runCatching-RetroArchSaveFolderStore$findExisting$saves$1":I
    .restart local v23    # "rootId":Ljava/lang/String;
    .restart local v24    # "projection":[Ljava/lang/String;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    :catchall_4
    move-exception v0

    move-object v6, v0

    :try_start_7
    invoke-static {v7, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v13    # "children":Landroid/net/Uri;
    .end local v23    # "rootId":Ljava/lang/String;
    .end local v24    # "projection":[Ljava/lang/String;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    throw v6

    .restart local v5    # "tree":Landroid/net/Uri;
    .restart local v6    # "rootId":Ljava/lang/String;
    .restart local v9    # "projection":[Ljava/lang/String;
    .restart local v13    # "children":Landroid/net/Uri;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "game":Lcom/chimeragaming/pixelnavigator/GameProfile;
    :cond_6
    move-object/from16 v23, v6

    move-object/from16 v24, v9

    .end local v6    # "rootId":Ljava/lang/String;
    .end local v9    # "projection":[Ljava/lang/String;
    .restart local v23    # "rootId":Ljava/lang/String;
    .restart local v24    # "projection":[Ljava/lang/String;
    const/4 v4, 0x0

    .line 47
    :goto_3
    if-nez v4, :cond_7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 33
    .end local v16    # "$this$findExisting_u24lambda_u243":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;
    .end local v17    # "$i$a$-runCatching-RetroArchSaveFolderStore$findExisting$saves$1":I
    :cond_7
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    goto :goto_4

    .end local v23    # "rootId":Ljava/lang/String;
    .end local v24    # "projection":[Ljava/lang/String;
    .restart local v6    # "rootId":Ljava/lang/String;
    .restart local v9    # "projection":[Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object/from16 v23, v6

    move-object/from16 v24, v9

    .end local v6    # "rootId":Ljava/lang/String;
    .end local v9    # "projection":[Ljava/lang/String;
    .restart local v23    # "rootId":Ljava/lang/String;
    .restart local v24    # "projection":[Ljava/lang/String;
    :goto_4
    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 48
    :goto_5
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    move-object v0, v4

    :cond_8
    check-cast v0, Ljava/util/List;

    .line 33
    nop

    .line 49
    .local v0, "saves":Ljava/util/List;
    sget-object v4, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/GameRomStore;

    invoke-virtual {v4, v2, v3}, Lcom/chimeragaming/pixelnavigator/library/GameRomStore;->path(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/GameProfile;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x2f

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static {v4, v6, v8, v7, v8}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x2e

    invoke-static {v4, v6, v8, v7, v8}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 50
    .local v4, "currentBase":Ljava/lang/String;
    sget-object v6, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog;->entry(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;

    move-result-object v6

    if-eqz v6, :cond_9

    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/GameRomDownloadCatalog$Entry;->getSupersededFileNames()Ljava/util/List;

    move-result-object v6

    goto :goto_6

    :cond_9
    const/4 v6, 0x0

    :goto_6
    if-nez v6, :cond_a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    :cond_a
    check-cast v6, Ljava/lang/Iterable;

    .line 51
    nop

    .local v6, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 74
    .local v7, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v6, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v6

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 75
    .local v10, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 76
    .local v12, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v12

    check-cast v14, Ljava/lang/String;

    .local v14, "it":Ljava/lang/String;
    const/4 v15, 0x0

    .line 51
    .local v15, "$i$a$-map-RetroArchSaveFolderStore$findExisting$oldBases$1":I
    sget-object v1, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    const/16 v2, 0x2e

    const/4 v3, 0x2

    const/4 v5, 0x0

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .local v16, "tree":Landroid/net/Uri;
    .local v17, "$this$map$iv":Ljava/lang/Iterable;
    invoke-static {v14, v2, v5, v3, v5}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 76
    .end local v14    # "it":Ljava/lang/String;
    .end local v15    # "$i$a$-map-RetroArchSaveFolderStore$findExisting$oldBases$1":I
    invoke-interface {v8, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    goto :goto_7

    .line 77
    .end local v12    # "item$iv$iv":Ljava/lang/Object;
    .end local v16    # "tree":Landroid/net/Uri;
    .end local v17    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v5    # "tree":Landroid/net/Uri;
    .restart local v6    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_b
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    .end local v5    # "tree":Landroid/net/Uri;
    .end local v6    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapTo":I
    .restart local v16    # "tree":Landroid/net/Uri;
    .restart local v17    # "$this$map$iv":Ljava/lang/Iterable;
    move-object v1, v8

    check-cast v1, Ljava/util/List;

    .line 74
    nop

    .line 51
    .end local v7    # "$i$f$map":I
    .end local v17    # "$this$map$iv":Ljava/lang/Iterable;
    nop

    .line 50
    nop

    .line 63
    .local v1, "oldBases":Ljava/util/List;
    nop

    .line 52
    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    .line 53
    nop

    .local v2, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 78
    .local v3, "$i$f$filterNot":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 79
    .local v7, "$i$f$filterNotTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;

    .local v10, "it":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    const/4 v11, 0x0

    .line 53
    .local v11, "$i$a$-filterNot-RetroArchSaveFolderStore$findExisting$1":I
    sget-object v12, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual {v10}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;->getName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v17, v2

    move/from16 v19, v3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/16 v15, 0x2e

    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filterNot":I
    .local v17, "$this$filterNot$iv":Ljava/lang/Iterable;
    .local v19, "$i$f$filterNot":I
    invoke-static {v14, v15, v3, v2, v3}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    invoke-direct {v12, v14}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    .line 79
    .end local v10    # "it":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .end local v11    # "$i$a$-filterNot-RetroArchSaveFolderStore$findExisting$1":I
    if-nez v2, :cond_c

    invoke-interface {v5, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_c
    move-object/from16 v2, v17

    move/from16 v3, v19

    goto :goto_8

    .line 80
    .end local v9    # "element$iv$iv":Ljava/lang/Object;
    .end local v17    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$filterNot":I
    .restart local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$filterNot":I
    :cond_d
    move-object/from16 v17, v2

    move/from16 v19, v3

    .end local v2    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filterNot":I
    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterNotTo":I
    .restart local v17    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .restart local v19    # "$i$f$filterNot":I
    move-object v2, v5

    check-cast v2, Ljava/util/List;

    .line 78
    nop

    .line 53
    .end local v17    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$filterNot":I
    check-cast v2, Ljava/lang/Iterable;

    .line 54
    nop

    .local v2, "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 81
    .local v3, "$i$f$maxByOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 82
    .local v5, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_e

    move-object/from16 v22, v0

    move-object/from16 v28, v4

    const/4 v6, 0x0

    goto/16 :goto_1b

    .line 83
    :cond_e
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 84
    .local v6, "maxElem$iv":Ljava/lang/Object;
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_f

    move-object/from16 v22, v0

    move-object/from16 v28, v4

    goto/16 :goto_1b

    .line 85
    :cond_f
    move-object v8, v6

    check-cast v8, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;

    .local v8, "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    const/4 v9, 0x0

    .line 55
    .local v9, "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    sget-object v10, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;->getName()Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x2e

    const/4 v14, 0x2

    const/4 v15, 0x0

    invoke-static {v11, v12, v15, v14, v15}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 56
    .local v10, "base":Ljava/lang/String;
    nop

    .line 57
    invoke-interface {v1, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_10

    move-object/from16 v22, v0

    move-object/from16 v26, v2

    move/from16 v27, v3

    move-object/from16 v28, v4

    move-object/from16 v30, v6

    const/16 v2, 0x2710

    goto/16 :goto_10

    .line 58
    :cond_10
    move-object v11, v1

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 86
    .local v15, "$i$f$any":I
    instance-of v12, v11, Ljava/util/Collection;

    if-eqz v12, :cond_11

    move-object v12, v11

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_11

    move-object/from16 v26, v2

    move/from16 v27, v3

    move-object/from16 v28, v4

    const/4 v2, 0x0

    goto :goto_c

    .line 87
    :cond_11
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_15

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    .local v19, "element$iv":Ljava/lang/Object;
    move-object/from16 v22, v19

    check-cast v22, Ljava/lang/String;

    .local v22, "it":Ljava/lang/String;
    const/16 v25, 0x0

    .line 58
    .local v25, "$i$a$-any-RetroArchSaveFolderStore$findExisting$2$1":I
    move-object v14, v10

    check-cast v14, Ljava/lang/CharSequence;

    move-object/from16 v7, v22

    check-cast v7, Ljava/lang/CharSequence;

    move-object/from16 v26, v2

    move/from16 v27, v3

    move-object/from16 v28, v4

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .end local v2    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$maxByOrNull":I
    .end local v4    # "currentBase":Ljava/lang/String;
    .local v26, "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .local v27, "$i$f$maxByOrNull":I
    .local v28, "currentBase":Ljava/lang/String;
    invoke-static {v14, v7, v3, v2, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_13

    move-object/from16 v7, v22

    check-cast v7, Ljava/lang/CharSequence;

    move-object v14, v10

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v7, v14, v3, v2, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12

    goto :goto_a

    :cond_12
    const/4 v2, 0x0

    goto :goto_b

    :cond_13
    :goto_a
    const/4 v2, 0x1

    .line 87
    .end local v22    # "it":Ljava/lang/String;
    .end local v25    # "$i$a$-any-RetroArchSaveFolderStore$findExisting$2$1":I
    :goto_b
    if-eqz v2, :cond_14

    const/4 v2, 0x1

    goto :goto_c

    :cond_14
    move-object/from16 v2, v26

    move/from16 v3, v27

    move-object/from16 v4, v28

    goto :goto_9

    .line 88
    .end local v19    # "element$iv":Ljava/lang/Object;
    .end local v26    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$maxByOrNull":I
    .end local v28    # "currentBase":Ljava/lang/String;
    .restart local v2    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$maxByOrNull":I
    .restart local v4    # "currentBase":Ljava/lang/String;
    :cond_15
    move-object/from16 v26, v2

    move/from16 v27, v3

    move-object/from16 v28, v4

    .end local v2    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$maxByOrNull":I
    .end local v4    # "currentBase":Ljava/lang/String;
    .restart local v26    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .restart local v27    # "$i$f$maxByOrNull":I
    .restart local v28    # "currentBase":Ljava/lang/String;
    const/4 v2, 0x0

    .line 58
    .end local v11    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v15    # "$i$f$any":I
    :goto_c
    if-eqz v2, :cond_16

    move-object/from16 v22, v0

    move-object/from16 v30, v6

    const/16 v2, 0x1388

    goto/16 :goto_10

    .line 59
    :cond_16
    sget-object v2, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v29, v2

    check-cast v29, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    new-array v3, v2, [C

    const/16 v2, 0x20

    const/4 v4, 0x0

    aput-char v2, v3, v4

    const/16 v33, 0x6

    const/16 v34, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v30, v3

    invoke-static/range {v29 .. v34}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 60
    nop

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 89
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v2

    .local v7, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 90
    .local v11, "$i$f$filterTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_d
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/lang/String;

    .local v15, "it":Ljava/lang/String;
    const/16 v19, 0x0

    .line 60
    .local v19, "$i$a$-filter-RetroArchSaveFolderStore$findExisting$2$2":I
    move-object/from16 v22, v0

    .end local v0    # "saves":Ljava/util/List;
    .local v22, "saves":Ljava/util/List;
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v0

    move-object/from16 v25, v2

    const/4 v2, 0x2

    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v25, "$this$filter$iv":Ljava/lang/Iterable;
    if-le v0, v2, :cond_17

    move-object v0, v10

    check-cast v0, Ljava/lang/CharSequence;

    move/from16 v29, v3

    .end local v3    # "$i$f$filter":I
    .local v29, "$i$f$filter":I
    move-object v3, v15

    check-cast v3, Ljava/lang/CharSequence;

    move-object/from16 v30, v6

    move-object/from16 v31, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    .end local v6    # "maxElem$iv":Ljava/lang/Object;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v30, "maxElem$iv":Ljava/lang/Object;
    .local v31, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    invoke-static {v0, v3, v6, v2, v7}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_e

    .end local v29    # "$i$f$filter":I
    .end local v30    # "maxElem$iv":Ljava/lang/Object;
    .end local v31    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$filter":I
    .restart local v6    # "maxElem$iv":Ljava/lang/Object;
    .restart local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_17
    move/from16 v29, v3

    move-object/from16 v30, v6

    move-object/from16 v31, v7

    .end local v3    # "$i$f$filter":I
    .end local v6    # "maxElem$iv":Ljava/lang/Object;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v29    # "$i$f$filter":I
    .restart local v30    # "maxElem$iv":Ljava/lang/Object;
    .restart local v31    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_18
    const/4 v0, 0x0

    .line 90
    .end local v15    # "it":Ljava/lang/String;
    .end local v19    # "$i$a$-filter-RetroArchSaveFolderStore$findExisting$2$2":I
    :goto_e
    if-eqz v0, :cond_19

    invoke-interface {v4, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_19
    move-object/from16 v0, v22

    move-object/from16 v2, v25

    move/from16 v3, v29

    move-object/from16 v6, v30

    move-object/from16 v7, v31

    goto :goto_d

    .line 91
    .end local v14    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "saves":Ljava/util/List;
    .end local v25    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$filter":I
    .end local v30    # "maxElem$iv":Ljava/lang/Object;
    .end local v31    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v0    # "saves":Ljava/util/List;
    .restart local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$filter":I
    .restart local v6    # "maxElem$iv":Ljava/lang/Object;
    .restart local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_1a
    move-object/from16 v22, v0

    move-object/from16 v25, v2

    move/from16 v29, v3

    move-object/from16 v30, v6

    move-object/from16 v31, v7

    .end local v0    # "saves":Ljava/util/List;
    .end local v2    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$filter":I
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "maxElem$iv":Ljava/lang/Object;
    .end local v7    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$filterTo":I
    .restart local v22    # "saves":Ljava/util/List;
    .restart local v25    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v29    # "$i$f$filter":I
    .restart local v30    # "maxElem$iv":Ljava/lang/Object;
    move-object v0, v4

    check-cast v0, Ljava/util/List;

    .line 89
    nop

    .end local v25    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$filter":I
    check-cast v0, Ljava/lang/Iterable;

    .line 60
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 73
    nop

    .local v3, "p0":Ljava/lang/String;
    const/4 v4, 0x0

    .local v4, "$i$a$-sumOfInt-RetroArchSaveFolderStore$findExisting$2$3":I
    const/4 v6, 0x0

    .line 60
    .local v6, "$i$f$findExisting$lambda$9$stub_for_inlining$8":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    .end local v3    # "p0":Ljava/lang/String;
    .end local v4    # "$i$a$-sumOfInt-RetroArchSaveFolderStore$findExisting$2$3":I
    .end local v6    # "$i$f$findExisting$lambda$9$stub_for_inlining$8":I
    add-int/2addr v2, v3

    goto :goto_f

    .line 61
    :cond_1b
    :goto_10
    nop

    .line 85
    .end local v8    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .end local v9    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .end local v10    # "base":Ljava/lang/String;
    move v0, v2

    move-object/from16 v6, v30

    .line 92
    .end local v30    # "maxElem$iv":Ljava/lang/Object;
    .local v0, "maxValue$iv":I
    .local v6, "maxElem$iv":Ljava/lang/Object;
    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 93
    .local v2, "e$iv":Ljava/lang/Object;
    move-object v3, v2

    check-cast v3, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;

    .local v3, "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    const/4 v4, 0x0

    .line 55
    .local v4, "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    sget-object v7, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;->getName()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x2e

    const/4 v10, 0x2

    const/4 v11, 0x0

    invoke-static {v8, v9, v11, v10, v11}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 56
    .local v7, "base":Ljava/lang/String;
    nop

    .line 57
    invoke-interface {v1, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c

    move-object/from16 v19, v3

    move/from16 v25, v4

    move-object/from16 v29, v6

    move-object/from16 v32, v7

    const/16 v4, 0x2710

    goto/16 :goto_19

    .line 58
    :cond_1c
    move-object v8, v1

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 94
    .local v9, "$i$f$any":I
    instance-of v10, v8, Ljava/util/Collection;

    if-eqz v10, :cond_1d

    move-object v10, v8

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1d

    move-object/from16 v19, v3

    move/from16 v25, v4

    move-object/from16 v29, v6

    const/4 v3, 0x0

    goto :goto_15

    .line 95
    :cond_1d
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_12
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_21

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .local v12, "it":Ljava/lang/String;
    const/4 v14, 0x0

    .line 58
    .local v14, "$i$a$-any-RetroArchSaveFolderStore$findExisting$2$1":I
    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    move-object/from16 v19, v3

    .end local v3    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .local v19, "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    move-object v3, v12

    check-cast v3, Ljava/lang/CharSequence;

    move/from16 v25, v4

    move-object/from16 v29, v6

    move-object/from16 v30, v8

    const/4 v4, 0x2

    const/4 v6, 0x0

    const/4 v8, 0x0

    .end local v4    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .end local v6    # "maxElem$iv":Ljava/lang/Object;
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .local v25, "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .local v29, "maxElem$iv":Ljava/lang/Object;
    .local v30, "$this$any$iv":Ljava/lang/Iterable;
    invoke-static {v15, v3, v6, v4, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1f

    move-object v3, v12

    check-cast v3, Ljava/lang/CharSequence;

    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    invoke-static {v3, v15, v6, v4, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_13

    :cond_1e
    const/4 v3, 0x0

    goto :goto_14

    :cond_1f
    :goto_13
    const/4 v3, 0x1

    .line 95
    .end local v12    # "it":Ljava/lang/String;
    .end local v14    # "$i$a$-any-RetroArchSaveFolderStore$findExisting$2$1":I
    :goto_14
    if-eqz v3, :cond_20

    const/4 v3, 0x1

    goto :goto_15

    :cond_20
    move-object/from16 v3, v19

    move/from16 v4, v25

    move-object/from16 v6, v29

    move-object/from16 v8, v30

    goto :goto_12

    .line 96
    .end local v11    # "element$iv":Ljava/lang/Object;
    .end local v19    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .end local v25    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .end local v29    # "maxElem$iv":Ljava/lang/Object;
    .end local v30    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v3    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .restart local v4    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .restart local v6    # "maxElem$iv":Ljava/lang/Object;
    .restart local v8    # "$this$any$iv":Ljava/lang/Iterable;
    :cond_21
    move-object/from16 v19, v3

    move/from16 v25, v4

    move-object/from16 v29, v6

    move-object/from16 v30, v8

    .end local v3    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .end local v4    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .end local v6    # "maxElem$iv":Ljava/lang/Object;
    .end local v8    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v19    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .restart local v25    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .restart local v29    # "maxElem$iv":Ljava/lang/Object;
    .restart local v30    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 58
    .end local v9    # "$i$f$any":I
    .end local v30    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_15
    if-eqz v3, :cond_22

    move-object/from16 v32, v7

    const/16 v4, 0x1388

    goto/16 :goto_19

    .line 59
    :cond_22
    sget-object v3, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v30, v3

    check-cast v30, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    new-array v4, v3, [C

    const/16 v3, 0x20

    const/4 v6, 0x0

    aput-char v3, v4, v6

    const/16 v34, 0x6

    const/16 v35, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object/from16 v31, v4

    invoke-static/range {v30 .. v35}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .line 60
    nop

    .local v3, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 97
    .local v4, "$i$f$filter":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .local v8, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 98
    .local v9, "$i$f$filterTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_16
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_26

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .restart local v12    # "it":Ljava/lang/String;
    const/4 v14, 0x0

    .line 60
    .local v14, "$i$a$-filter-RetroArchSaveFolderStore$findExisting$2$2":I
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v15

    move-object/from16 v30, v3

    const/4 v3, 0x2

    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v30, "$this$filter$iv":Ljava/lang/Iterable;
    if-le v15, v3, :cond_23

    move-object v15, v7

    check-cast v15, Ljava/lang/CharSequence;

    move/from16 v31, v4

    .end local v4    # "$i$f$filter":I
    .local v31, "$i$f$filter":I
    move-object v4, v12

    check-cast v4, Ljava/lang/CharSequence;

    move-object/from16 v32, v7

    move-object/from16 v33, v8

    const/4 v7, 0x0

    const/4 v8, 0x0

    .end local v7    # "base":Ljava/lang/String;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v32, "base":Ljava/lang/String;
    .local v33, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    invoke-static {v15, v4, v7, v3, v8}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_24

    const/4 v3, 0x1

    goto :goto_17

    .end local v31    # "$i$f$filter":I
    .end local v32    # "base":Ljava/lang/String;
    .end local v33    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$filter":I
    .restart local v7    # "base":Ljava/lang/String;
    .restart local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_23
    move/from16 v31, v4

    move-object/from16 v32, v7

    move-object/from16 v33, v8

    .end local v4    # "$i$f$filter":I
    .end local v7    # "base":Ljava/lang/String;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v31    # "$i$f$filter":I
    .restart local v32    # "base":Ljava/lang/String;
    .restart local v33    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_24
    const/4 v3, 0x0

    .line 98
    .end local v12    # "it":Ljava/lang/String;
    .end local v14    # "$i$a$-filter-RetroArchSaveFolderStore$findExisting$2$2":I
    :goto_17
    if-eqz v3, :cond_25

    invoke-interface {v6, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_25
    move-object/from16 v3, v30

    move/from16 v4, v31

    move-object/from16 v7, v32

    move-object/from16 v8, v33

    goto :goto_16

    .line 99
    .end local v11    # "element$iv$iv":Ljava/lang/Object;
    .end local v30    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v31    # "$i$f$filter":I
    .end local v32    # "base":Ljava/lang/String;
    .end local v33    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v4    # "$i$f$filter":I
    .restart local v7    # "base":Ljava/lang/String;
    .restart local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_26
    move-object/from16 v30, v3

    move/from16 v31, v4

    move-object/from16 v32, v7

    move-object/from16 v33, v8

    .end local v3    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filter":I
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "base":Ljava/lang/String;
    .end local v8    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filterTo":I
    .restart local v30    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v31    # "$i$f$filter":I
    .restart local v32    # "base":Ljava/lang/String;
    move-object v3, v6

    check-cast v3, Ljava/util/List;

    .line 97
    nop

    .end local v30    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v31    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 60
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_27

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 73
    nop

    .local v6, "p0":Ljava/lang/String;
    const/4 v7, 0x0

    .local v7, "$i$a$-sumOfInt-RetroArchSaveFolderStore$findExisting$2$3":I
    const/4 v8, 0x0

    .line 60
    .local v8, "$i$f$findExisting$lambda$9$stub_for_inlining$8":I
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    .end local v6    # "p0":Ljava/lang/String;
    .end local v7    # "$i$a$-sumOfInt-RetroArchSaveFolderStore$findExisting$2$3":I
    .end local v8    # "$i$f$findExisting$lambda$9$stub_for_inlining$8":I
    add-int/2addr v4, v6

    goto :goto_18

    .line 61
    :cond_27
    :goto_19
    nop

    .line 93
    .end local v19    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .end local v25    # "$i$a$-maxByOrNull-RetroArchSaveFolderStore$findExisting$2":I
    .end local v32    # "base":Ljava/lang/String;
    move v3, v4

    .line 100
    .local v3, "v$iv":I
    if-ge v0, v3, :cond_28

    .line 101
    move-object v4, v2

    .line 102
    .end local v29    # "maxElem$iv":Ljava/lang/Object;
    .local v4, "maxElem$iv":Ljava/lang/Object;
    move v0, v3

    move-object v6, v4

    goto :goto_1a

    .line 100
    .end local v4    # "maxElem$iv":Ljava/lang/Object;
    .restart local v29    # "maxElem$iv":Ljava/lang/Object;
    :cond_28
    move-object/from16 v6, v29

    .line 104
    .end local v2    # "e$iv":Ljava/lang/Object;
    .end local v3    # "v$iv":I
    .end local v29    # "maxElem$iv":Ljava/lang/Object;
    .local v6, "maxElem$iv":Ljava/lang/Object;
    :goto_1a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_38

    .line 105
    nop

    .line 54
    .end local v0    # "maxValue$iv":I
    .end local v5    # "iterator$iv":Ljava/util/Iterator;
    .end local v6    # "maxElem$iv":Ljava/lang/Object;
    .end local v26    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .end local v27    # "$i$f$maxByOrNull":I
    :goto_1b
    check-cast v6, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;

    .line 63
    if-eqz v6, :cond_36

    .line 52
    nop

    .line 63
    move-object v0, v6

    .local v0, "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    const/4 v2, 0x0

    .line 64
    .local v2, "$i$a$-takeIf-RetroArchSaveFolderStore$findExisting$3":I
    sget-object v3, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    const/16 v7, 0x2e

    const/4 v8, 0x0

    invoke-static {v4, v7, v8, v5, v8}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 65
    .local v3, "base":Ljava/lang/String;
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_35

    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 106
    .local v5, "$i$f$any":I
    instance-of v7, v4, Ljava/util/Collection;

    if-eqz v7, :cond_29

    move-object v7, v4

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_29

    move-object/from16 v19, v1

    const/4 v1, 0x0

    goto :goto_1f

    .line 107
    :cond_29
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    .local v9, "it":Ljava/lang/String;
    const/4 v10, 0x0

    .line 65
    .local v10, "$i$a$-any-RetroArchSaveFolderStore$findExisting$3$1":I
    move-object v11, v3

    check-cast v11, Ljava/lang/CharSequence;

    move-object v12, v9

    check-cast v12, Ljava/lang/CharSequence;

    move-object/from16 v19, v1

    const/4 v1, 0x0

    const/4 v14, 0x2

    const/4 v15, 0x0

    .end local v1    # "oldBases":Ljava/util/List;
    .local v19, "oldBases":Ljava/util/List;
    invoke-static {v11, v12, v15, v14, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2b

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    move-object v12, v3

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v11, v12, v15, v14, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2a

    goto :goto_1d

    :cond_2a
    const/4 v1, 0x0

    goto :goto_1e

    :cond_2b
    :goto_1d
    const/4 v1, 0x1

    .line 107
    .end local v9    # "it":Ljava/lang/String;
    .end local v10    # "$i$a$-any-RetroArchSaveFolderStore$findExisting$3$1":I
    :goto_1e
    if-eqz v1, :cond_2c

    const/4 v1, 0x1

    goto :goto_1f

    :cond_2c
    move-object/from16 v1, v19

    goto :goto_1c

    .line 108
    .end local v8    # "element$iv":Ljava/lang/Object;
    .end local v19    # "oldBases":Ljava/util/List;
    .restart local v1    # "oldBases":Ljava/util/List;
    :cond_2d
    move-object/from16 v19, v1

    .end local v1    # "oldBases":Ljava/util/List;
    .restart local v19    # "oldBases":Ljava/util/List;
    const/4 v1, 0x0

    .line 65
    .end local v4    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$any":I
    :goto_1f
    if-nez v1, :cond_34

    .line 66
    sget-object v1, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->INSTANCE:Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;

    invoke-virtual/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/GameProfile;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/lang/CharSequence;

    const/4 v1, 0x1

    new-array v8, v1, [C

    const/16 v4, 0x20

    const/4 v5, 0x0

    aput-char v4, v8, v5

    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .restart local v4    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 109
    .restart local v5    # "$i$f$any":I
    instance-of v7, v4, Ljava/util/Collection;

    if-eqz v7, :cond_2e

    move-object v7, v4

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2e

    const/4 v1, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x0

    goto :goto_22

    .line 110
    :cond_2e
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_20
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_32

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .restart local v8    # "element$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    .restart local v9    # "it":Ljava/lang/String;
    const/4 v10, 0x0

    .line 66
    .local v10, "$i$a$-any-RetroArchSaveFolderStore$findExisting$3$2":I
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x2

    if-le v11, v12, :cond_2f

    move-object v11, v3

    check-cast v11, Ljava/lang/CharSequence;

    move-object v14, v9

    check-cast v14, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v15, 0x0

    invoke-static {v11, v14, v15, v12, v1}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_30

    const/16 v18, 0x1

    goto :goto_21

    :cond_2f
    const/4 v1, 0x0

    const/4 v15, 0x0

    :cond_30
    move/from16 v18, v15

    .line 110
    .end local v9    # "it":Ljava/lang/String;
    .end local v10    # "$i$a$-any-RetroArchSaveFolderStore$findExisting$3$2":I
    :goto_21
    if-eqz v18, :cond_31

    const/16 v18, 0x1

    goto :goto_22

    :cond_31
    const/4 v1, 0x1

    goto :goto_20

    .line 111
    .end local v8    # "element$iv":Ljava/lang/Object;
    :cond_32
    const/4 v1, 0x0

    const/4 v15, 0x0

    move/from16 v18, v15

    .line 66
    .end local v4    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$any":I
    :goto_22
    if-eqz v18, :cond_33

    goto :goto_23

    :cond_33
    move v14, v15

    goto :goto_24

    .line 65
    :cond_34
    const/4 v1, 0x0

    goto :goto_23

    .end local v19    # "oldBases":Ljava/util/List;
    .restart local v1    # "oldBases":Ljava/util/List;
    :cond_35
    move-object/from16 v19, v1

    const/4 v1, 0x0

    .line 66
    .end local v1    # "oldBases":Ljava/util/List;
    .restart local v19    # "oldBases":Ljava/util/List;
    :goto_23
    const/4 v14, 0x1

    .line 63
    .end local v0    # "save":Lcom/chimeragaming/pixelnavigator/library/RetroArchSaveFolderStore$SaveFile;
    .end local v2    # "$i$a$-takeIf-RetroArchSaveFolderStore$findExisting$3":I
    .end local v3    # "base":Ljava/lang/String;
    :goto_24
    if-eqz v14, :cond_37

    move-object v4, v6

    goto :goto_25

    .end local v19    # "oldBases":Ljava/util/List;
    .restart local v1    # "oldBases":Ljava/util/List;
    :cond_36
    move-object/from16 v19, v1

    const/4 v1, 0x0

    .end local v1    # "oldBases":Ljava/util/List;
    .restart local v19    # "oldBases":Ljava/util/List;
    :cond_37
    move-object v4, v1

    .line 52
    :goto_25
    return-object v4

    .line 104
    .end local v19    # "oldBases":Ljava/util/List;
    .local v0, "maxValue$iv":I
    .restart local v1    # "oldBases":Ljava/util/List;
    .local v5, "iterator$iv":Ljava/util/Iterator;
    .restart local v6    # "maxElem$iv":Ljava/lang/Object;
    .restart local v26    # "$this$maxByOrNull$iv":Ljava/lang/Iterable;
    .restart local v27    # "$i$f$maxByOrNull":I
    :cond_38
    move-object/from16 v19, v1

    const/4 v1, 0x0

    const/16 v4, 0x20

    const/16 v7, 0x2e

    const/4 v12, 0x2

    const/4 v15, 0x0

    .end local v1    # "oldBases":Ljava/util/List;
    .restart local v19    # "oldBases":Ljava/util/List;
    move-object/from16 v1, v19

    goto/16 :goto_11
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
    const-string v0, "pixelnavigator_retroarch_save_folders"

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
    const-string v0, "pixelnavigator_retroarch_save_folders"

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

    .line 73
    .local v0, "p0":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "$i$f$uri$stub_for_inlining":I
    const/4 v2, 0x0

    .line 17
    .local v2, "$i$a$-let-RetroArchSaveFolderStore$uri$1":I
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .end local v0    # "p0":Ljava/lang/String;
    .end local v1    # "$i$f$uri$stub_for_inlining":I
    .end local v2    # "$i$a$-let-RetroArchSaveFolderStore$uri$1":I
    :cond_0
    return-object v1
.end method
