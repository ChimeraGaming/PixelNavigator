.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;
.super Ljava/lang/Object;
.source "FinalFantasyVIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;,
        Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;
    }
.end annotation


# static fields
.field private static final ENTRY_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private static final PART_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private volatile fallbackReason:Ljava/lang/String;

.field private final tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 146
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->PART_ORDER:Ljava/util/Comparator;

    .line 147
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->ENTRY_ORDER:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    nop

    .line 16
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;-><init>([B)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    goto :goto_0

    :catch_0
    move-exception p1

    const-string p1, "Unsupported field actor tables"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->fallbackReason:Ljava/lang/String;

    const/4 v0, 0x0

    .line 18
    :goto_0
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    .line 19
    return-void
.end method

.method static synthetic access$000([BI)I
    .locals 0

    .line 10
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result p0

    return p0
.end method

.method private static applyPriority(Ljava/util/List;I)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;",
            ">;I)V"
        }
    .end annotation

    .line 131
    if-nez p1, :cond_0

    return-void

    .line 132
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-lez p1, :cond_3

    .line 133
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    .line 134
    add-int/lit8 v1, p1, -0x1

    :goto_1
    if-ltz v1, :cond_2

    .line 135
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    .line 136
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    and-int/lit16 v3, v3, 0xc00

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    and-int/lit16 v4, v4, 0xc00

    if-ge v3, v4, :cond_1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v4, 0xf

    if-gt v3, v4, :cond_1

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    sub-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-gt v3, v4, :cond_1

    .line 137
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    const v4, 0xf3ff

    and-int/2addr v3, v4

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    and-int/lit16 v4, v4, 0xc00

    or-int/2addr v3, v4

    iput v3, v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    .line 134
    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 132
    :cond_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 140
    :cond_3
    return-void
.end method

.method private extend(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Ljava/util/List;I)Ljava/util/List;
    .locals 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;"
        }
    .end annotation

    .line 38
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->saveData:[B

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeActorContext:[B

    .line 39
    const/16 v1, 0x7101

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v1

    ushr-int/lit8 v1, v1, 0x5

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    mul-int/lit8 v1, v1, 0x2

    const v3, 0x4e6701

    add-int/2addr v1, v3

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->byteAt(I)I

    move-result v1

    .line 40
    const/16 v2, 0x27d8

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v9

    const/16 v2, 0x312c

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v10

    const/16 v0, 0xdd

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v11

    .line 41
    const/4 v12, 0x1

    if-ne v1, v12, :cond_29

    const/4 v13, 0x3

    if-gt v9, v13, :cond_29

    if-gt v10, v12, :cond_29

    const/16 v14, 0x30

    if-gt v11, v14, :cond_29

    and-int/lit8 v0, v11, 0x1

    if-nez v0, :cond_29

    .line 42
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 43
    const/16 v0, 0x5c

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v16

    const/16 v4, 0x60

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v0

    const/16 v17, 0x20

    add-int/lit8 v18, v0, 0x20

    const/16 v0, 0x7f

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v0

    int-to-short v3, v0

    .line 44
    new-array v2, v14, [Z

    .line 45
    const/16 v19, 0x0

    move/from16 v1, v19

    :goto_0
    const/16 v13, 0x80

    if-ge v1, v11, :cond_13

    .line 46
    add-int/lit16 v0, v1, 0x803

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v0

    .line 47
    const/16 v14, 0x7b0

    if-ne v0, v14, :cond_0

    move/from16 v27, v1

    move-object/from16 v26, v2

    move/from16 v23, v3

    move v1, v4

    move-object v7, v5

    move/from16 v29, v10

    move/from16 v28, v11

    move-object v4, v15

    goto/16 :goto_9

    .line 48
    :cond_0
    if-ltz v0, :cond_12

    if-ge v0, v14, :cond_12

    rem-int/lit8 v14, v0, 0x29

    if-nez v14, :cond_12

    div-int/lit8 v14, v0, 0x29

    aget-boolean v22, v2, v14

    if-nez v22, :cond_12

    .line 49
    aput-boolean v12, v2, v14

    .line 50
    add-int/lit16 v14, v0, 0x867

    .line 51
    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v12

    and-int/2addr v12, v13

    if-nez v12, :cond_1

    move/from16 v27, v1

    move-object/from16 v26, v2

    move/from16 v23, v3

    move v1, v4

    move-object v7, v5

    move/from16 v29, v10

    move/from16 v28, v11

    move-object v4, v15

    goto/16 :goto_9

    .line 52
    :cond_1
    add-int/lit8 v12, v14, 0x1

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v23

    and-int/lit8 v23, v23, 0x60

    .line 53
    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v4

    and-int/lit16 v4, v4, 0xe0

    if-eq v4, v13, :cond_11

    add-int/lit8 v4, v14, 0x25

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v13

    and-int/lit16 v13, v13, 0xc0

    if-nez v13, :cond_11

    add-int/lit8 v13, v14, 0x15

    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v13

    move-object/from16 v26, v2

    const/16 v2, 0x80

    and-int/2addr v13, v2

    if-nez v13, :cond_11

    .line 54
    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v2

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_2

    move/from16 v2, v19

    goto :goto_1

    :cond_2
    move/from16 v2, v23

    .line 55
    :goto_1
    if-eqz v2, :cond_4

    const/16 v4, 0x40

    if-ne v2, v4, :cond_3

    goto :goto_2

    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 56
    :cond_4
    :goto_2
    add-int/lit8 v4, v14, 0x28

    invoke-static {v8, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v4

    and-int/lit8 v4, v4, -0x2

    .line 57
    const/16 v13, 0x30

    if-ge v4, v13, :cond_10

    add-int/lit16 v13, v4, 0x10f7

    invoke-static {v8, v13}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v13

    if-ne v13, v0, :cond_10

    .line 58
    add-int/lit8 v0, v14, 0x3

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v0

    sub-int v0, v0, v16

    int-to-short v13, v0

    add-int/lit8 v0, v14, 0x6

    invoke-static {v8, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v23

    sub-int v23, v23, v18

    move/from16 v27, v0

    sub-int v0, v23, v3

    int-to-short v0, v0

    move/from16 v23, v3

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v28, 0x4e674a

    add-int v4, v4, v28

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->half(I)I

    move-result v3

    const/16 v4, 0xff

    and-int/2addr v3, v4

    .line 59
    div-int/lit8 v28, v1, 0x2

    rsub-int/lit8 v28, v28, 0x18

    const/16 v20, 0x4

    mul-int/lit8 v4, v28, 0x4

    .line 60
    move/from16 v28, v11

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 62
    if-nez v2, :cond_7

    .line 63
    add-int/lit8 v2, v14, 0xf

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v2

    add-int/lit8 v12, v14, 0x8

    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v12

    .line 64
    const/16 v7, 0x80

    if-ge v2, v7, :cond_6

    .line 65
    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v20, 0x2d398

    move/from16 v25, v1

    add-int v1, v2, v20

    invoke-virtual {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->byteAt(I)I

    move-result v1

    add-int/lit8 v7, v14, 0x19

    invoke-static {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v7

    or-int/2addr v1, v7

    shl-int/lit8 v1, v1, 0x8

    or-int v7, v3, v1

    .line 66
    add-int/lit8 v3, v3, 0x2

    const/16 v1, 0xff

    and-int/2addr v3, v1

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v20, 0x2d418

    add-int v2, v2, v20

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->byteAt(I)I

    move-result v1

    add-int/lit8 v14, v14, 0x1a

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v2

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x8

    or-int v14, v3, v1

    .line 67
    sub-int v20, v0, v12

    add-int/lit8 v3, v20, -0x10

    move/from16 v2, v27

    move-object/from16 v0, p0

    move/from16 v27, v25

    const/16 v25, 0xff

    move v1, v4

    move/from16 v29, v10

    move v10, v2

    move v2, v13

    move-object/from16 v31, v15

    move v15, v4

    move v4, v7

    move-object v7, v5

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    add-int/lit16 v1, v15, 0x2710

    move-object/from16 v0, p0

    move/from16 v3, v20

    move v4, v14

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v0

    const/16 v1, 0x60

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v2

    sub-int/2addr v0, v2

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    sub-int v0, v0, v23

    sub-int/2addr v0, v12

    int-to-short v0, v0

    .line 70
    const/16 v1, -0x10

    if-lt v13, v1, :cond_5

    const/16 v2, 0xef

    if-gt v13, v2, :cond_5

    if-lt v0, v1, :cond_5

    if-gt v0, v2, :cond_5

    const/4 v0, 0x1

    goto :goto_3

    :cond_5
    move/from16 v0, v19

    .line 71
    :goto_3
    const/16 v1, 0x60

    const/16 v2, 0xff

    goto/16 :goto_7

    .line 64
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 72
    :cond_7
    move-object v7, v5

    move/from16 v29, v10

    move-object/from16 v31, v15

    move/from16 v10, v27

    move/from16 v27, v1

    move v15, v4

    add-int/lit8 v1, v14, 0x18

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v1

    .line 73
    const/4 v2, 0x4

    if-ge v1, v2, :cond_f

    .line 74
    add-int/lit8 v2, v14, 0xa

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v2

    if-eqz v2, :cond_8

    const/4 v2, 0x3

    goto :goto_4

    :cond_8
    const/4 v2, 0x6

    :goto_4
    add-int/2addr v2, v14

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x2

    shl-int/lit8 v4, v1, 0x3

    and-int/lit8 v5, v2, 0x6

    add-int v20, v4, v5

    .line 75
    add-int/lit8 v14, v14, 0x1a

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0xe

    const/4 v5, 0x1

    if-ne v1, v5, :cond_9

    const/16 v1, 0x60

    goto :goto_5

    :cond_9
    move/from16 v1, v17

    :goto_5
    or-int/2addr v1, v4

    shl-int/lit8 v1, v1, 0x8

    or-int v4, v3, v1

    .line 76
    invoke-static {v8, v12}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v1

    const/16 v3, 0x80

    and-int/2addr v1, v3

    if-eqz v1, :cond_a

    add-int/lit8 v1, v0, -0x1e

    ushr-int/lit8 v2, v2, 0x1

    const/4 v3, 0x1

    and-int/2addr v2, v3

    add-int v3, v1, v2

    move v12, v0

    move-object/from16 v0, p0

    move v1, v15

    move v2, v13

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    move v12, v0

    .line 77
    :goto_6
    add-int/lit8 v1, v15, 0x1

    add-int/lit8 v14, v13, -0x8

    add-int/lit8 v25, v12, -0x18

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v2, 0x4e677a

    add-int v2, v20, v2

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->half(I)I

    move-result v4

    move-object/from16 v0, p0

    move v2, v14

    move/from16 v3, v25

    move v5, v9

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    add-int/lit8 v1, v15, 0x2

    add-int/lit8 v32, v13, 0x8

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v2, 0x4e679a

    add-int v2, v20, v2

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->half(I)I

    move-result v4

    move-object/from16 v0, p0

    move/from16 v2, v32

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    add-int/lit16 v15, v15, 0x2710

    add-int/lit8 v12, v12, -0x8

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v1, 0x4e67ba

    add-int v1, v20, v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->half(I)I

    move-result v4

    move-object/from16 v0, p0

    move v1, v15

    move v2, v14

    move v3, v12

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    const/4 v0, 0x1

    add-int/lit8 v1, v15, 0x1

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    const v2, 0x4e67da

    add-int v2, v20, v2

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->half(I)I

    move-result v4

    move-object/from16 v0, p0

    move/from16 v2, v32

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v0

    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v0

    const/16 v1, 0x60

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v2

    sub-int/2addr v0, v2

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    sub-int v0, v0, v23

    int-to-short v0, v0

    .line 82
    const/16 v2, -0x20

    if-lt v13, v2, :cond_b

    const/16 v2, 0x11f

    if-gt v13, v2, :cond_b

    if-ltz v0, :cond_b

    const/16 v2, 0xff

    if-gt v0, v2, :cond_c

    const/4 v0, 0x1

    goto :goto_7

    :cond_b
    const/16 v2, 0xff

    :cond_c
    move/from16 v0, v19

    .line 84
    :goto_7
    move-object/from16 v4, v31

    invoke-interface {v4, v11}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 85
    if-eqz v0, :cond_e

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    add-int/lit8 v5, v5, 0x1f

    and-int/2addr v5, v2

    const/16 v10, 0xef

    if-eq v5, v10, :cond_d

    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->copy()Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 45
    :cond_e
    :goto_9
    add-int/lit8 v0, v27, 0x2

    move-object v15, v4

    move-object v5, v7

    move/from16 v3, v23

    move-object/from16 v2, v26

    move/from16 v11, v28

    move/from16 v10, v29

    const/4 v12, 0x1

    const/4 v13, 0x3

    const/16 v14, 0x30

    move-object/from16 v7, p1

    move v4, v1

    move v1, v0

    goto/16 :goto_0

    .line 73
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 57
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 53
    :cond_11
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 48
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 87
    :cond_13
    move-object v7, v5

    move/from16 v29, v10

    move v3, v13

    move-object v4, v15

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->PART_ORDER:Ljava/util/Comparator;

    invoke-static {v4, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->PART_ORDER:Ljava/util/Comparator;

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 88
    move/from16 v0, v29

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->applyPriority(Ljava/util/List;I)V

    invoke-static {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->applyPriority(Ljava/util/List;I)V

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Z

    .line 90
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    .line 91
    nop

    .line 92
    move/from16 v9, v19

    :goto_b
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v10

    if-ge v9, v10, :cond_15

    .line 93
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    .line 94
    aget-boolean v11, v1, v9

    if-nez v11, :cond_14

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->matches(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)Z

    move-result v11

    if-eqz v11, :cond_14

    iget v8, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->key:I

    const/4 v10, 0x1

    aput-boolean v10, v1, v9

    goto :goto_c

    :cond_14
    const/4 v10, 0x1

    .line 92
    add-int/lit8 v9, v9, 0x1

    goto :goto_b

    :cond_15
    const/4 v10, 0x1

    const/high16 v8, -0x80000000

    .line 96
    :goto_c
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    invoke-direct {v9, v5, v8}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;I)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    goto :goto_a

    .line 98
    :cond_16
    const/4 v10, 0x1

    move/from16 v2, v19

    :goto_d
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_19

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->visible(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)Z

    move-result v5

    if-eqz v5, :cond_18

    aget-boolean v5, v1, v2

    if-eqz v5, :cond_17

    goto :goto_e

    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    :cond_18
    :goto_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 99
    :cond_19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 100
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v22, v3

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    .line 101
    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->visible(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)Z

    move-result v4

    if-eqz v4, :cond_1a

    move-object/from16 v15, p1

    move/from16 v4, p3

    goto/16 :goto_11

    .line 102
    :cond_1a
    nop

    .line 103
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->matches(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)Z

    move-result v5

    if-eqz v5, :cond_1b

    move v4, v10

    goto :goto_10

    :cond_1c
    move/from16 v4, v19

    .line 104
    :goto_10
    if-nez v4, :cond_1e

    move/from16 v4, p3

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->graphicsAvailable(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;I)Z

    move-result v5

    if-nez v5, :cond_1d

    move-object/from16 v15, p1

    goto :goto_11

    .line 105
    :cond_1d
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    add-int/lit8 v13, v22, 0x1

    iget v7, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr0:I

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr1:I

    iget v11, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    iget v14, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    move-object/from16 v15, p1

    iget v10, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraX:I

    iget v8, v15, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->cameraY:I

    const/16 v28, 0x10

    const/16 v29, 0x10

    move-object/from16 v21, v5

    move/from16 v23, v7

    move/from16 v24, v9

    move/from16 v25, v11

    move/from16 v26, v12

    move/from16 v27, v14

    move/from16 v30, v10

    move/from16 v31, v8

    invoke-direct/range {v21 .. v31}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;-><init>(IIIIIIIIII)V

    .line 106
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->key:I

    invoke-direct {v7, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;-><init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;I)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    move/from16 v22, v13

    const/4 v10, 0x1

    goto :goto_f

    .line 104
    :cond_1e
    move-object/from16 v15, p1

    move/from16 v4, p3

    .line 100
    :goto_11
    const/4 v10, 0x1

    goto :goto_f

    .line 108
    :cond_1f
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    return-object p2

    .line 109
    :cond_20
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->ENTRY_ORDER:Ljava/util/Comparator;

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 110
    new-instance v2, Ljava/util/ArrayList;

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    add-int/2addr v3, v4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 111
    move/from16 v3, v19

    :goto_12
    const/4 v4, 0x4

    if-ge v3, v4, :cond_28

    .line 112
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_21
    :goto_13
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_22

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->priority:I

    if-ne v9, v3, :cond_21

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 113
    :cond_22
    nop

    .line 114
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, -0x1

    move/from16 v9, v19

    :goto_14
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_26

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    iget-object v11, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->priority:I

    if-ne v11, v3, :cond_25

    .line 115
    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    const/high16 v12, -0x80000000

    if-eq v11, v12, :cond_24

    .line 116
    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    if-lt v11, v8, :cond_23

    iget v8, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    .line 117
    :goto_15
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v11

    if-ge v9, v11, :cond_24

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    if-ge v11, v13, :cond_24

    add-int/lit8 v11, v9, 0x1

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v9, v11

    goto :goto_15

    .line 116
    :cond_23
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 119
    :cond_24
    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 114
    :cond_25
    const/high16 v12, -0x80000000

    :goto_16
    goto :goto_14

    :cond_26
    const/high16 v12, -0x80000000

    .line 121
    :goto_17
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    if-ge v9, v7, :cond_27

    add-int/lit8 v7, v9, 0x1

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v9, v7

    goto :goto_17

    .line 111
    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_12

    .line 123
    :cond_28
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 41
    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method private static graphicsAvailable(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;I)Z
    .locals 2

    .line 143
    and-int/lit8 p1, p1, 0x40

    const/4 v0, 0x2

    const/16 v1, 0x20

    if-eqz p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    and-int/lit16 p0, p0, 0x3ff

    add-int/2addr p0, p1

    add-int/2addr p0, v0

    mul-int/2addr p0, v1

    const p1, 0x8000

    if-gt p0, p1, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method static synthetic lambda$static$0(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)I
    .locals 0

    .line 146
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->key:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->key:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$static$1(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;)I
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->priority:I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->priority:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Entry;->key:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    :goto_0
    return v0
.end method

.method private static matches(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)Z
    .locals 2

    .line 142
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->screenX:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->screenY:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->attr0:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr0:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->attr1:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr1:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->attr2:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    if-ne v0, p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->width:I

    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;->height:I

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private part(IIIII)Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;
    .locals 8

    .line 127
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    mul-int/lit8 p5, p5, 0x4

    const v1, 0x4e66f1    # 7.200097E-39f

    add-int/2addr p5, v1

    ushr-int/lit8 v1, p4, 0xc

    and-int/lit8 v1, v1, 0x3

    add-int/2addr p5, v1

    invoke-virtual {v0, p5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->byteAt(I)I

    move-result p5

    .line 128
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    and-int/lit16 v4, p3, 0xff

    and-int/lit16 v0, p2, 0x1ff

    or-int/lit16 v0, v0, 0x4000

    ushr-int/lit8 v1, p4, 0xe

    shl-int/lit8 v1, v1, 0xc

    or-int v5, v0, v1

    and-int/lit16 v0, p4, 0x1f0

    shl-int/lit8 v0, v0, 0x1

    and-int/lit8 v1, p4, 0xf

    or-int/2addr v0, v1

    ushr-int/lit8 p4, p4, 0x9

    and-int/lit8 p4, p4, 0x7

    shl-int/lit8 p4, p4, 0xc

    or-int/2addr p4, v0

    shl-int/lit8 p5, p5, 0xa

    or-int v6, p4, p5

    move-object v0, v7

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;-><init>(IIIIII)V

    return-object v7
.end method

.method private static u16([BI)I
    .locals 1

    .line 145
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u8([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u8([BI)I
    .locals 0

    .line 144
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static visible(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;)Z
    .locals 2

    .line 141
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    const/16 v1, 0xf0

    if-ge v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    add-int/lit8 v0, v0, 0x10

    if-lez v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    const/16 v1, 0xa0

    if-ge v0, v1, :cond_0

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    add-int/lit8 p0, p0, 0x10

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Actor;",
            ">;"
        }
    .end annotation

    .line 25
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->fieldActors:Ljava/util/List;

    .line 26
    :goto_0
    if-eqz p1, :cond_1

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-eqz v1, :cond_1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIWorldGraphics;->actors(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 27
    :cond_1
    if-eqz p1, :cond_9

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    if-nez v1, :cond_2

    goto :goto_4

    .line 28
    :cond_2
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->fallbackReason:Ljava/lang/String;

    .line 29
    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->field:Z

    if-eqz v1, :cond_8

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->world:Z

    if-nez v1, :cond_8

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->transitioning:Z

    if-nez v1, :cond_8

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->menu:Z

    if-nez v1, :cond_8

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->battle:Z

    if-nez v1, :cond_8

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->title:Z

    if-eqz v1, :cond_3

    goto :goto_3

    .line 30
    :cond_3
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->saveData:[B

    array-length v1, v1

    const/16 v2, 0x1130

    if-lt v1, v2, :cond_7

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->nativeActorContext:[B

    array-length v1, v1

    const/16 v2, 0x7120

    if-lt v1, v2, :cond_7

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    array-length v1, v1

    const/16 v2, 0x60

    if-lt v1, v2, :cond_7

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->vramObj:[B

    array-length v1, v1

    const v2, 0x8000

    if-eq v1, v2, :cond_4

    goto :goto_2

    .line 31
    :cond_4
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;->io:[B

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->u16([BI)I

    move-result v1

    .line 32
    and-int/lit16 v2, v1, 0x1000

    if-eqz v2, :cond_6

    and-int/lit16 v2, v1, 0x80

    if-eqz v2, :cond_5

    goto :goto_1

    .line 33
    :cond_5
    :try_start_0
    invoke-direct {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->extend(Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIState$Snapshot;Ljava/util/List;I)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 34
    :catch_0
    move-exception p1

    const-string p1, "Unsupported field actor state"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->fallbackReason:Ljava/lang/String;

    return-object v0

    .line 32
    :cond_6
    :goto_1
    return-object v0

    .line 30
    :cond_7
    :goto_2
    return-object v0

    .line 29
    :cond_8
    :goto_3
    return-object v0

    .line 27
    :cond_9
    :goto_4
    return-object v0
.end method

.method public fallbackReason()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->fallbackReason:Ljava/lang/String;

    return-object v0
.end method

.method public isSupported()Z
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->tables:Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
