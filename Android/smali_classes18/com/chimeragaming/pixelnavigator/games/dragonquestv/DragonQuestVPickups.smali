.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;
.super Ljava/lang/Object;
.source "DragonQuestVPickups.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;
    }
.end annotation


# static fields
.field static final CAST:I = 0x843b30

.field static final CONTEXT:I = 0x843930

.field static final COUNTS:I = 0x843b10

.field static final STRIDE:I = 0x70

.field static final TABLE:I = 0x84be70


# instance fields
.field actorCount:I

.field identity:Ljava/lang/String;

.field pickupCount:I

.field scene:I

.field slots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->identity:Ljava/lang/String;

    return-void
.end method

.method static actors([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result p0

    if-ltz p0, :cond_0

    const/16 v0, 0x12c

    if-gt p0, v0, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native cast count"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static half([BI)I
    .locals 1

    .line 16
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method

.method static pickups([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->half([BI)I

    move-result p0

    if-ltz p0, :cond_0

    const/16 v0, 0x40

    if-gt p0, v0, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native pickup count"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static word([BI)I
    .locals 0

    .line 15
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result p0

    return p0
.end method


# virtual methods
.method discover(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    const v0, 0x843b10

    const/16 v1, 0x8

    invoke-interface {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->read(II)[B

    move-result-object v2

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->actors([B)I

    move-result v3

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickups([B)I

    move-result v4

    .line 23
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 24
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v3, :cond_0

    mul-int/lit8 v9, v8, 0x70

    const v10, 0x843b30

    add-int/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sub-int v9, v3, v8

    const/16 v10, 0x92

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    mul-int/lit8 v9, v9, 0x70

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit16 v8, v8, 0x92

    goto :goto_0

    .line 25
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v0, 0x72b694

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    new-array v8, v0, [I

    move v9, v7

    :goto_1
    if-ge v9, v0, :cond_1

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    aput v10, v1, v9

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    aput v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    invoke-interface {p1, v1, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->readMany([I[I)[[B

    move-result-object p1

    .line 27
    array-length v0, p1

    add-int/lit8 v0, v0, -0x2

    aget-object v0, p1, v0

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_8

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget-object v0, p1, v0

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v0

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v0, v1, :cond_8

    .line 28
    new-array v0, v4, [Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;

    .line 29
    move v1, v7

    :goto_2
    if-ge v1, v3, :cond_5

    div-int/lit16 v2, v1, 0x92

    aget-object v2, p1, v2

    rem-int/lit16 v5, v1, 0x92

    mul-int/lit8 v5, v5, 0x70

    add-int/lit8 v6, v5, 0x5e

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->half([BI)I

    move-result v6

    add-int/lit8 v5, v5, 0x54

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v2

    .line 30
    if-ltz v6, :cond_4

    if-lt v6, v4, :cond_2

    goto :goto_3

    :cond_2
    if-ltz v2, :cond_3

    const v5, 0xffff

    if-gt v2, v5, :cond_3

    aget-object v5, v0, v6

    if-nez v5, :cond_3

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;

    invoke-direct {v5, v1, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;-><init>(III)V

    aput-object v5, v0, v6

    goto :goto_3

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native pickup cast identity"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 29
    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 32
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_4
    if-ge v7, v4, :cond_7

    aget-object v1, v0, v7

    if-eqz v1, :cond_6

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 33
    :cond_7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    iget p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->scene:I

    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->nativeIdentity:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->identity:Ljava/lang/String;

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->actorCount:I

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickupCount:I

    .line 34
    return-void

    .line 27
    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native pickup discovery changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public invalidate()V
    .locals 1

    .line 20
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    return-void
.end method

.method public read(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)Ljava/util/List;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->scene:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->identity:Ljava/lang/String;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->nativeIdentity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->discover(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;)V

    .line 44
    :cond_1
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->requests()[[I

    move-result-object v2

    const/4 v3, 0x0

    aget-object v4, v2, v3

    const/4 v5, 0x1

    aget-object v2, v2, v5

    move-object/from16 v6, p1

    invoke-interface {v6, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->readMany([I[I)[[B

    move-result-object v2

    .line 45
    aget-object v4, v2, v3

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->actors([B)I

    move-result v4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->actorCount:I

    if-ne v4, v6, :cond_8

    aget-object v4, v2, v3

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickups([B)I

    move-result v4

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickupCount:I

    if-ne v4, v6, :cond_8

    aget-object v4, v2, v3

    array-length v6, v2

    const/4 v7, 0x2

    sub-int/2addr v6, v7

    aget-object v6, v2, v6

    invoke-static {v4, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-eqz v4, :cond_8

    array-length v4, v2

    sub-int/2addr v4, v5

    aget-object v4, v2, v4

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v4

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v4, v6, :cond_8

    .line 46
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickupCount:I

    if-nez v6, :cond_2

    const/4 v6, 0x0

    goto :goto_0

    :cond_2
    aget-object v6, v2, v5

    move v5, v7

    .line 47
    :goto_0
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;

    add-int/lit8 v9, v5, 0x1

    aget-object v5, v2, v5

    const/16 v10, 0x54

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v10

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->source:I

    if-ne v10, v11, :cond_6

    const/16 v10, 0x5e

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->half([BI)I

    move-result v10

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->index:I

    if-ne v10, v11, :cond_6

    .line 48
    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->index:I

    const/16 v11, 0x8

    mul-int/2addr v10, v11

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->half([BI)I

    move-result v12

    const v13, 0xffff

    and-int v15, v12, v13

    add-int/lit8 v12, v10, 0x2

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->half([BI)I

    move-result v16

    add-int/lit8 v12, v10, 0x4

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->half([BI)I

    move-result v17

    add-int/lit8 v10, v10, 0x6

    aget-byte v10, v6, v10

    and-int/lit16 v10, v10, 0xff

    .line 49
    const/16 v12, 0x2800

    if-ge v15, v12, :cond_5

    invoke-virtual {v1, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->isClaimed(I)Z

    move-result v12

    if-eqz v12, :cond_3

    goto :goto_2

    .line 50
    :cond_3
    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v20

    const/4 v12, 0x4

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v21

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->word([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v22

    .line 51
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v11, 0x49742400    # 1000000.0f

    cmpl-float v5, v5, v11

    if-gtz v5, :cond_4

    invoke-static/range {v21 .. v21}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v11

    if-gtz v5, :cond_4

    invoke-static/range {v22 .. v22}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpl-float v5, v5, v11

    if-gtz v5, :cond_4

    .line 52
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->source:I

    move-object v14, v5

    move/from16 v18, v10

    move/from16 v19, v8

    invoke-direct/range {v14 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;-><init>(IIIIIFFF)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    goto :goto_2

    .line 51
    :cond_4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native pickup position"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 47
    :cond_5
    :goto_2
    move v5, v9

    goto/16 :goto_1

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->invalidate()V

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native pickup actor changed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 54
    :cond_7
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 45
    :cond_8
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->invalidate()V

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native pickup layout changed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public ready(I)Z
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->scene:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public requests()[[I
    .locals 9

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    if-eqz v0, :cond_3

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, 0x3

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickupCount:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    add-int/2addr v0, v1

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 38
    const v4, 0x843b10

    aput v4, v1, v2

    const/16 v5, 0x8

    aput v5, v0, v2

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickupCount:I

    if-lez v2, :cond_1

    const v2, 0x84be70

    aput v2, v1, v3

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->pickupCount:I

    mul-int/2addr v2, v5

    aput v2, v0, v3

    const/4 v3, 0x2

    .line 39
    :cond_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;->slots:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Slot;->slot:I

    const/16 v7, 0x70

    mul-int/2addr v6, v7

    const v8, 0x843b30

    add-int/2addr v6, v8

    aput v6, v1, v3

    add-int/lit8 v6, v3, 0x1

    aput v7, v0, v3

    move v3, v6

    goto :goto_1

    .line 40
    :cond_2
    aput v4, v1, v3

    add-int/lit8 v2, v3, 0x1

    aput v5, v0, v3

    const v3, 0x72b694

    aput v3, v1, v2

    const/4 v3, 0x4

    aput v3, v0, v2

    filled-new-array {v1, v0}, [[I

    move-result-object v0

    return-object v0

    .line 36
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Native pickup layout not ready"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
