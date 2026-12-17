.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;
    }
.end annotation


# static fields
.field private static final ENTRY_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static final PART_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private volatile fallbackReason:Ljava/lang/String;

.field private final tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 111
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->PART_ORDER:Ljava/util/Comparator;

    .line 112
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda2;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->ENTRY_ORDER:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    nop

    .line 15
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "Unsupported field tables"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->fallbackReason:Ljava/lang/String;

    const/4 v0, 0x0

    .line 16
    :goto_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    .line 17
    return-void
.end method

.method private augment(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Ljava/util/List;II)Ljava/util/List;
    .locals 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;II)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;"
        }
    .end annotation

    .line 34
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p4

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;

    invoke-direct {v10, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;I)V

    .line 39
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundStyle:I

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->selectedActor:I

    move-object v4, v11

    move-object v9, v10

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;[BIILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;)V

    .line 40
    const/4 v4, -0x1

    invoke-direct {v0, v11, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->parts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;I)Ljava/util/List;

    move-result-object v5

    .line 41
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->PART_ORDER:Ljava/util/Comparator;

    invoke-static {v5, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 42
    mul-int/lit8 v6, v2, 0x10

    new-array v11, v6, [Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    .line 43
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/16 v12, 0x10

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->slot:I

    if-ge v8, v2, :cond_0

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->slot:I

    mul-int/2addr v8, v12

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->part:I

    add-int/2addr v8, v9

    aput-object v7, v11, v8

    goto :goto_0

    .line 44
    :cond_1
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    new-array v6, v6, [Z

    .line 45
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/16 v16, 0x1

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    .line 46
    iget-boolean v9, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->player:Z

    if-nez v9, :cond_4

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    if-lt v9, v4, :cond_4

    iget v4, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    .line 47
    nop

    .line 48
    const/4 v15, 0x0

    :goto_2
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-ge v15, v9, :cond_3

    aget-boolean v9, v6, v15

    if-nez v9, :cond_2

    .line 49
    invoke-interface {v5, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    .line 50
    iget v14, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr0:I

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr0:I

    if-ne v14, v12, :cond_2

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr1:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr1:I

    if-ne v12, v14, :cond_2

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr2:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr2:I

    if-ne v12, v14, :cond_2

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenX:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->x:I

    if-ne v12, v14, :cond_2

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenY:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->y:I

    if-ne v12, v14, :cond_2

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->sortKey:I

    aput-boolean v16, v6, v15

    goto :goto_3

    .line 48
    :cond_2
    add-int/lit8 v15, v15, 0x1

    const/16 v12, 0x10

    goto :goto_2

    :cond_3
    const/high16 v14, -0x80000000

    .line 52
    :goto_3
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    invoke-direct {v9, v8, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;I)V

    invoke-interface {v13, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    const/16 v12, 0x10

    goto :goto_1

    .line 46
    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Unsupported OAM order"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 54
    :cond_5
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    invoke-virtual {v4}, [B->clone()Ljava/lang/Object;

    move-result-object v4

    move-object v12, v4

    check-cast v12, [B

    const/16 v14, 0x884

    invoke-static {v12, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v17

    const/16 v9, 0x886

    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v18

    .line 55
    const/16 v4, 0xfa2

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signedHalf([BI)I

    move-result v19

    const/16 v4, 0xfa4

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->signedHalf([BI)I

    move-result v20

    .line 56
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 57
    const/4 v7, 0x0

    const/16 v21, 0x0

    :goto_4
    if-ge v7, v2, :cond_10

    .line 58
    mul-int/lit8 v4, v7, 0x14

    add-int/lit16 v4, v4, 0x1368

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v5

    and-int/lit16 v5, v5, 0x3fff

    const/4 v6, 0x2

    add-int/2addr v4, v6

    invoke-static {v12, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0x3fff

    .line 59
    ushr-int/lit8 v5, v5, 0x3

    add-int/lit16 v5, v5, -0x110

    mul-int/lit8 v22, v19, 0x2

    sub-int v5, v5, v22

    and-int/lit8 v5, v5, -0x2

    ushr-int/lit8 v4, v4, 0x3

    add-int/lit16 v4, v4, -0xa4

    mul-int/lit8 v22, v20, 0x2

    sub-int v4, v4, v22

    and-int/lit8 v4, v4, -0x2

    .line 60
    and-int/lit8 v22, v17, 0x1

    or-int v5, v5, v22

    and-int/lit8 v22, v18, 0x1

    or-int v4, v4, v22

    .line 61
    invoke-static {v12, v14, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->putHalf([BII)V

    invoke-static {v12, v9, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->putHalf([BII)V

    .line 62
    invoke-static {v5, v6}, Ljava/lang/Math;->floorDiv(II)I

    move-result v5

    add-int/lit8 v5, v5, 0x18

    add-int v22, v5, v19

    invoke-static {v4, v6}, Ljava/lang/Math;->floorDiv(II)I

    move-result v4

    const/16 v23, 0x8

    add-int/lit8 v4, v4, 0x8

    add-int v24, v4, v20

    .line 63
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundStyle:I

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->selectedActor:I

    move/from16 v26, v4

    move-object v4, v6

    move-object v14, v6

    const/4 v15, 0x4

    move-object v6, v12

    move v15, v7

    move/from16 v7, v26

    move-object v2, v8

    move v8, v9

    const/16 v25, 0x886

    move-object v9, v10

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;[BIILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;)V

    .line 64
    invoke-direct {v0, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->parts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move/from16 v5, v21

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    .line 65
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->slot:I

    const/16 v8, 0x10

    mul-int/2addr v7, v8

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->part:I

    add-int/2addr v7, v9

    aget-object v7, v11, v7

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->part:I

    const/4 v14, 0x4

    if-ge v9, v14, :cond_7

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr1:I

    ushr-int/lit8 v9, v9, 0xe

    and-int/lit8 v9, v9, 0x3

    if-eqz v9, :cond_6

    goto :goto_6

    :cond_6
    move/from16 v9, v23

    goto :goto_7

    :cond_7
    :goto_6
    move v9, v8

    .line 66
    :goto_7
    if-eqz v7, :cond_e

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->x:I

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->y:I

    invoke-static {v14, v7, v9, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->intersectsViewport(IIII)Z

    move-result v7

    if-eqz v7, :cond_8

    move-object/from16 v21, v4

    move-object/from16 v26, v10

    move-object/from16 v38, v11

    goto/16 :goto_b

    .line 67
    :cond_8
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->x:I

    add-int v7, v22, v7

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraX:I

    sub-int/2addr v7, v14

    iget v14, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->y:I

    add-int v14, v24, v14

    iget v8, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraY:I

    sub-int v8, v14, v8

    .line 68
    invoke-static {v7, v8, v9, v9}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->intersectsViewport(IIII)Z

    move-result v14

    if-eqz v14, :cond_9

    move-object/from16 v21, v4

    move-object/from16 v26, v10

    move-object/from16 v38, v11

    goto/16 :goto_b

    .line 69
    :cond_9
    nop

    .line 70
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_8
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_b

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v0, v21

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    move-object/from16 v21, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenX:I

    move-object/from16 v26, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenY:I

    move-object/from16 v38, v11

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenWidth:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenHeight:I

    move/from16 v27, v7

    move/from16 v28, v8

    move/from16 v29, v9

    move/from16 v30, v9

    move/from16 v31, v4

    move/from16 v32, v10

    move/from16 v33, v11

    move/from16 v34, v0

    invoke-static/range {v27 .. v34}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->intersects(IIIIIIII)Z

    move-result v0

    if-eqz v0, :cond_a

    move/from16 v0, v16

    goto :goto_9

    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v4, v21

    move-object/from16 v10, v26

    move-object/from16 v11, v38

    goto :goto_8

    :cond_b
    move-object/from16 v21, v4

    move-object/from16 v26, v10

    move-object/from16 v38, v11

    const/4 v0, 0x0

    .line 71
    :goto_9
    if-eqz v0, :cond_c

    goto :goto_b

    .line 72
    :cond_c
    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr0:I

    const v4, 0xff00

    and-int/2addr v0, v4

    and-int/lit16 v4, v8, 0xff

    or-int v29, v0, v4

    iget v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr1:I

    const v4, 0xfe00

    and-int/2addr v0, v4

    and-int/lit16 v4, v7, 0x1ff

    or-int v30, v0, v4

    .line 73
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    add-int/lit8 v4, v5, 0x1

    add-int/lit16 v5, v5, 0x80

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr2:I

    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraX:I

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraY:I

    move-object/from16 v27, v0

    move/from16 v28, v5

    move/from16 v31, v10

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v34, v9

    move/from16 v35, v9

    move/from16 v36, v11

    move/from16 v37, v14

    invoke-direct/range {v27 .. v37}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;-><init>(IIIIIIIIII)V

    .line 74
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->graphicsAvailable(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;I)Z

    move-result v5

    if-nez v5, :cond_d

    goto :goto_a

    .line 75
    :cond_d
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->sortKey:I

    invoke-direct {v5, v0, v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;I)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    nop

    .line 64
    :goto_a
    move-object/from16 v0, p0

    move v5, v4

    goto :goto_c

    .line 66
    :cond_e
    move-object/from16 v21, v4

    move-object/from16 v26, v10

    move-object/from16 v38, v11

    .line 64
    :goto_b
    move-object/from16 v0, p0

    :goto_c
    move-object/from16 v4, v21

    move-object/from16 v10, v26

    move-object/from16 v11, v38

    goto/16 :goto_5

    .line 57
    :cond_f
    move-object/from16 v26, v10

    move-object/from16 v38, v11

    add-int/lit8 v7, v15, 0x1

    move-object/from16 v0, p0

    move-object v8, v2

    move/from16 v21, v5

    move/from16 v9, v25

    const/16 v14, 0x884

    move/from16 v2, p3

    goto/16 :goto_4

    .line 78
    :cond_10
    move-object v2, v8

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    return-object p2

    .line 79
    :cond_11
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->ENTRY_ORDER:Ljava/util/Comparator;

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 80
    const/4 v3, 0x0

    :goto_d
    const/4 v4, 0x4

    if-ge v3, v4, :cond_19

    .line 81
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 82
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_12
    :goto_e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    if-ne v8, v3, :cond_12

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 83
    :cond_13
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const v7, 0x7fffffff

    const/4 v8, 0x0

    :goto_f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    if-ne v10, v3, :cond_16

    .line 84
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    const/high16 v11, -0x80000000

    if-eq v10, v11, :cond_15

    .line 85
    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    if-gt v10, v7, :cond_14

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    .line 86
    :goto_10
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    if-ge v8, v10, :cond_15

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    if-le v10, v12, :cond_15

    add-int/lit8 v10, v8, 0x1

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v8, v10

    goto :goto_10

    .line 85
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Incoherent native actor order"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_15
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 83
    :cond_16
    const/high16 v11, -0x80000000

    :goto_11
    goto :goto_f

    :cond_17
    const/high16 v11, -0x80000000

    .line 90
    :goto_12
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    if-ge v8, v6, :cond_18

    add-int/lit8 v6, v8, 0x1

    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v8, v6

    goto :goto_12

    .line 80
    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_d

    .line 92
    :cond_19
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 93
    const/4 v15, 0x0

    :goto_13
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v15, v3, :cond_1a

    .line 94
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    .line 95
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iget v6, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr0:I

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr1:I

    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->attr2:I

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenX:I

    iget v10, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->screenY:I

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraX:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->cameraY:I

    move-object v4, v14

    move v5, v15

    move-object/from16 p3, v0

    move-object v0, v14

    move v14, v3

    invoke-direct/range {v4 .. v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;-><init>(IIIIIIIIII)V

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p3

    goto :goto_13

    .line 97
    :cond_1a
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static graphicsAvailable(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;I)Z
    .locals 4

    .line 105
    and-int/lit8 p1, p1, 0x40

    const/16 v0, 0x20

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    div-int/lit8 p1, p1, 0x8

    goto :goto_0

    :cond_0
    move p1, v0

    .line 106
    :goto_0
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->tile:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->height:I

    div-int/lit8 v2, v2, 0x8

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    mul-int/2addr v2, p1

    add-int/2addr v1, v2

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->width:I

    div-int/lit8 p0, p0, 0x8

    add-int/2addr v1, p0

    mul-int/2addr v1, v0

    const p0, 0x8000

    if-gt v1, p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    return v3
.end method

.method private static intersects(IIIIIIII)Z
    .locals 0

    .line 109
    add-int/2addr p6, p4

    if-ge p0, p6, :cond_0

    add-int/2addr p0, p2

    if-ge p4, p0, :cond_0

    add-int/2addr p7, p5

    if-ge p1, p7, :cond_0

    add-int/2addr p1, p3

    if-ge p5, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static intersectsViewport(IIII)Z
    .locals 8

    .line 108
    const/16 v6, 0xf0

    const/16 v7, 0xa0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-static/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->intersects(IIIIIIII)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$static$1(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;)I
    .locals 2

    .line 111
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr2:I

    ushr-int/lit8 v0, v0, 0xa

    and-int/lit8 v0, v0, 0x3

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->attr2:I

    ushr-int/lit8 v1, v1, 0xa

    and-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->sortKey:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->sortKey:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method static synthetic lambda$static$2(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;)I
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;->priority:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private parts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;I)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;",
            "I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;",
            ">;"
        }
    .end annotation

    .line 100
    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;->standardParts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;IZ)Ljava/util/List;

    move-result-object v1

    .line 101
    if-ltz p2, :cond_0

    const/4 v2, 0x2

    if-ge p2, v2, :cond_3

    :cond_0
    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeSpecialActors;->parts(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;Z)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;

    if-ltz p2, :cond_2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Part;->slot:I

    if-ne v2, p2, :cond_1

    :cond_2
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 102
    :cond_3
    return-object v1
.end method

.method private static putHalf([BII)V
    .locals 1

    .line 110
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    ushr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method


# virtual methods
.method public actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;",
            ">;"
        }
    .end annotation

    .line 21
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->fieldActors:Ljava/util/List;

    .line 22
    :goto_0
    if-eqz p1, :cond_b

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    if-nez v1, :cond_1

    goto/16 :goto_5

    .line 23
    :cond_1
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->fallbackReason:Ljava/lang/String;

    .line 24
    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->field:Z

    if-eqz v1, :cond_a

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->world:Z

    if-nez v1, :cond_a

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->transitioning:Z

    if-nez v1, :cond_a

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    const/4 v2, 0x5

    if-lt v1, v2, :cond_a

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    const/16 v2, 0x223

    if-ge v1, v2, :cond_a

    iget-wide v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->rendererBase:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_2

    goto/16 :goto_4

    .line 25
    :cond_2
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    const/16 v2, 0x16b

    if-ne v1, v2, :cond_3

    const-string p1, "Alternate field actor renderer"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->fallbackReason:Ljava/lang/String;

    return-object v0

    .line 26
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    array-length v1, v1

    const/16 v2, 0x1e0c

    if-ne v1, v2, :cond_9

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    array-length v1, v1

    const/16 v2, 0x60

    if-lt v1, v2, :cond_9

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->vramObj:[B

    array-length v1, v1

    const v2, 0x8000

    if-eq v1, v2, :cond_4

    goto :goto_3

    .line 27
    :cond_4
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->io:[B

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v1

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    const/16 v3, 0x8f1

    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    .line 28
    and-int/lit16 v3, v1, 0x1000

    if-eqz v3, :cond_8

    and-int/lit16 v3, v1, 0x80

    if-nez v3, :cond_8

    if-nez v2, :cond_5

    goto :goto_2

    .line 29
    :cond_5
    const/16 v3, 0x1c

    if-gt v2, v3, :cond_7

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundStyle:I

    if-ltz v3, :cond_7

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->backgroundStyle:I

    const/16 v4, 0xc

    if-ge v3, v4, :cond_7

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->priorityStyle:I

    if-ltz v3, :cond_7

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->priorityStyle:I

    if-ge v3, v4, :cond_7

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->saveData:[B

    .line 30
    const/16 v4, 0x1010

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result v3

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->mapId:I

    if-eq v3, v4, :cond_6

    goto :goto_1

    .line 31
    :cond_6
    :try_start_0
    invoke-direct {p0, p1, v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->augment(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;Ljava/util/List;II)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const-string p1, "Unsupported field actor data"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->fallbackReason:Ljava/lang/String;

    return-object v0

    .line 30
    :cond_7
    :goto_1
    const-string p1, "Unsupported field renderer state"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->fallbackReason:Ljava/lang/String;

    return-object v0

    .line 28
    :cond_8
    :goto_2
    return-object v0

    .line 26
    :cond_9
    :goto_3
    return-object v0

    .line 24
    :cond_a
    :goto_4
    return-object v0

    .line 22
    :cond_b
    :goto_5
    return-object v0
.end method

.method public fallbackReason()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->fallbackReason:Ljava/lang/String;

    return-object v0
.end method

.method public isSupported()Z
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$augment$0$com-chimeragaming-pixelnavigator-games-finalfantasyv-FinalFantasyVActorGraphics(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;IZIII[B)I
    .locals 11

    .line 35
    move-object v0, p0

    move-object v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    if-eqz p3, :cond_0

    const v3, 0x129758

    goto :goto_0

    :cond_0
    const v3, 0x12a018

    :goto_0
    mul-int/lit8 v4, p4, 0x4

    add-int/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;->word(I)I

    move-result v4

    .line 36
    if-eqz p3, :cond_1

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->priorityStyle:I

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move v10, p2

    invoke-static/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeUpperPriority;->apply(III[BLcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;II)I

    move-result v1

    goto :goto_1

    .line 37
    :cond_1
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Snapshot;->priorityStyle:I

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move v10, p2

    invoke-static/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeLowerPriority;->apply(III[BLcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;II)I

    move-result v1

    .line 36
    :goto_1
    return v1
.end method
