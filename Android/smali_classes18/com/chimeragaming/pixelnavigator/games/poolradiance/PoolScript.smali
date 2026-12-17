.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;
.super Ljava/lang/Object;
.source "PoolScript.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;,
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;,
        Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;
    }
.end annotation


# instance fields
.field final calls:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field cursor:I

.field final entry:I

.field eq:Z

.field ge:Z

.field final high:I

.field final low:I

.field public final memory:[I

.field public final nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

.field final nodes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;",
            ">;"
        }
    .end annotation
.end field

.field public final path:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

.field final prg:[B

.field random:Z

.field final region:I


# direct methods
.method public constructor <init>([B[B[BILjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BI",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->path:Ljava/util/List;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->cursor:I

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->calls:Ljava/util/ArrayDeque;

    .line 13
    if-eqz p1, :cond_1

    array-length v0, p1

    const/high16 v1, 0x80000

    if-ne v0, v1, :cond_1

    if-ltz p4, :cond_1

    const/16 v0, 0x1e

    if-ge p4, v0, :cond_1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->region:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v0, 0x7f34b

    add-int/2addr v0, p4

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result p1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v1, 0x7fbd6

    add-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->low:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    add-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->high:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v0, 0x76ea3

    add-int/2addr v0, p4

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result p1

    mul-int/lit16 p1, p1, 0x100

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->entry:I

    if-nez p5, :cond_0

    new-instance p5, Ljava/util/HashMap;

    invoke-direct {p5}, Ljava/util/HashMap;-><init>()V

    :cond_0
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nodes:Ljava/util/Map;

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    invoke-direct {p1, p5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;-><init>([B)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    invoke-virtual {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->load([B[B)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->memory:[I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 p2, 0x6b

    aput p4, p1, p2

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Native regional program"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static u([BI)I
    .locals 0

    .line 14
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method


# virtual methods
.method compare(II)V
    .locals 3

    .line 19
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    if-lt p1, p2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    return-void
.end method

.method public nativeCell()V
    .locals 12

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v1, 0x600

    aget v0, v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v2, 0x601

    aget v1, v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v3, 0x602

    aget v2, v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v4, 0x6c

    aget v3, v3, v4

    const/16 v4, 0xf

    if-gt v0, v4, :cond_7

    if-gt v1, v4, :cond_7

    const/4 v5, 0x3

    if-gt v2, v5, :cond_7

    const/16 v6, 0x20

    if-le v3, v6, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v7, 0x790ab

    add-int/2addr v7, v3

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v6

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v8, 0x790cc

    add-int/2addr v3, v8

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v3

    const/16 v7, 0xa0

    if-lt v3, v7, :cond_7

    const/16 v8, 0xbc

    if-le v3, v8, :cond_1

    goto :goto_2

    :cond_1
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v9, 0x7fbd6

    add-int/2addr v6, v9

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v6

    mul-int/lit16 v6, v6, 0x2000

    sub-int/2addr v3, v7

    mul-int/lit16 v3, v3, 0x100

    add-int/2addr v6, v3

    mul-int/lit8 v3, v1, 0x10

    add-int/2addr v3, v0

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x2

    if-nez v2, :cond_2

    move v11, v7

    goto :goto_0

    :cond_2
    if-ne v2, v10, :cond_3

    move v11, v8

    goto :goto_0

    :cond_3
    move v11, v9

    :goto_0
    add-int/2addr v1, v11

    and-int/2addr v1, v4

    mul-int/lit8 v1, v1, 0x10

    if-ne v2, v8, :cond_4

    move v7, v8

    goto :goto_1

    :cond_4
    if-ne v2, v5, :cond_5

    goto :goto_1

    :cond_5
    move v7, v9

    :goto_1
    add-int/2addr v0, v7

    and-int/2addr v0, v4

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    div-int/lit8 v7, v2, 0x2

    mul-int/lit16 v7, v7, 0x100

    add-int/2addr v7, v6

    add-int/2addr v7, v3

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v5

    rem-int/2addr v2, v10

    if-nez v2, :cond_6

    const/4 v9, 0x4

    :cond_6
    shr-int v2, v5, v9

    and-int/2addr v2, v4

    const/16 v4, 0x603

    aput v2, v0, v4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    add-int/lit16 v6, v6, 0x200

    add-int/2addr v3, v6

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v2

    const/16 v3, 0x604

    aput v2, v0, v3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    add-int/2addr v6, v1

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v1

    const/16 v2, 0x609

    aput v1, v0, v2

    :cond_7
    :goto_2
    return-void
.end method

.method public next(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;
    .locals 19

    .line 25
    move-object/from16 v6, p0

    move/from16 v0, p1

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->cursor:I

    const v2, 0x8000

    const/4 v3, 0x0

    if-lt v1, v2, :cond_26

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->cursor:I

    const v2, 0xc000

    if-lt v1, v2, :cond_0

    goto/16 :goto_19

    :cond_0
    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->cursor:I

    iget-object v2, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->calls:Ljava/util/ArrayDeque;

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 26
    const/4 v5, 0x0

    move v7, v5

    :goto_0
    const/16 v8, 0x1388

    if-ge v7, v8, :cond_25

    invoke-virtual {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v8

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->path:Ljava/util/List;

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->address:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->address:I

    int-to-long v9, v9

    const/16 v11, 0x500

    :goto_1
    const/16 v12, 0x510

    const-wide/16 v13, 0x1f

    if-ge v11, v12, :cond_1

    mul-long/2addr v9, v13

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v12, v12, v11

    int-to-long v12, v12

    add-long/2addr v9, v12

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_1
    const/16 v11, 0x7138

    :goto_2
    const/16 v12, 0x713c

    if-ge v11, v12, :cond_2

    mul-long/2addr v9, v13

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v12, v12, v11

    int-to-long v13, v12

    add-long/2addr v9, v13

    add-int/lit8 v11, v11, 0x1

    const-wide/16 v13, 0x1f

    goto :goto_2

    :cond_2
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_3

    :cond_3
    move v11, v5

    :goto_3
    const/16 v12, 0x8

    if-lt v11, v12, :cond_4

    return-object v3

    :cond_4
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    add-int/lit8 v11, v11, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    iget-object v10, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    array-length v11, v10

    new-array v13, v11, [I

    move v14, v5

    :goto_4
    if-ge v14, v11, :cond_5

    aget-object v15, v10, v14

    invoke-virtual {v6, v15}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->value(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v15

    aput v15, v13, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 27
    :cond_5
    const v16, 0xffff

    const/16 v17, 0x87

    const/16 v18, 0x89

    const/16 v11, 0xff

    const/16 v12, 0x80

    const/4 v15, 0x2

    const/4 v14, 0x1

    packed-switch v9, :pswitch_data_0

    .line 59
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Native opcode requires audit "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 57
    :pswitch_0
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "partyChoice"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 58
    :pswitch_1
    return-object v3

    .line 56
    :pswitch_2
    aget v8, v13, v5

    if-ge v8, v12, :cond_6

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v9, 0x6d

    aget v10, v13, v5

    aput v10, v8, v9

    :cond_6
    aget v8, v13, v14

    if-ge v8, v12, :cond_24

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v9, 0x70

    aget v10, v13, v14

    aput v10, v8, v9

    goto/16 :goto_18

    .line 55
    :pswitch_3
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    invoke-direct {v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;-><init>()V

    aget-object v9, v10, v15

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    iput v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    aget-object v9, v10, v14

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v9

    aget v10, v13, v15

    add-int/2addr v9, v10

    and-int v9, v9, v16

    iput v9, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    aget v9, v13, v5

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto/16 :goto_18

    .line 54
    :pswitch_4
    const/16 v8, 0x2f

    if-ne v9, v8, :cond_7

    aget v8, v13, v5

    aget v9, v13, v14

    and-int/2addr v8, v9

    goto :goto_5

    :cond_7
    aget v8, v13, v5

    aget v9, v13, v14

    or-int/2addr v8, v9

    :goto_5
    and-int/2addr v8, v11

    aget-object v9, v10, v15

    invoke-virtual {v6, v9, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    if-nez v8, :cond_8

    move v8, v14

    goto :goto_6

    :cond_8
    move v8, v5

    :goto_6
    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    aget-object v8, v10, v14

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->start:I

    and-int/2addr v8, v11

    aget-object v9, v10, v14

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->end:I

    add-int/2addr v8, v9

    aget-object v9, v10, v14

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->start:I

    sub-int/2addr v8, v9

    const/16 v9, 0x100

    if-lt v8, v9, :cond_9

    goto :goto_7

    :cond_9
    move v14, v5

    :goto_7
    iput-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    goto/16 :goto_18

    .line 53
    :pswitch_5
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "hazard"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 52
    :pswitch_6
    aget-object v9, v10, v5

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v9

    const v10, 0x8018

    if-ne v9, v10, :cond_a

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeCell()V

    goto/16 :goto_18

    :cond_a
    const v10, 0x801e

    if-eq v9, v10, :cond_d

    const v10, 0x802d

    if-ne v9, v10, :cond_b

    goto :goto_8

    :cond_b
    const v8, 0xc003

    if-eq v9, v8, :cond_24

    const v8, 0xc00f

    if-eq v9, v8, :cond_24

    const v8, 0xc01e

    if-eq v9, v8, :cond_24

    const v8, 0xc012

    if-eq v9, v8, :cond_24

    const v8, 0xc015

    if-eq v9, v8, :cond_24

    const v8, 0xc018

    if-eq v9, v8, :cond_24

    const v8, 0xc01b

    if-ne v9, v8, :cond_c

    goto/16 :goto_18

    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Native call requires audit "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v9}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    :goto_8
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "nativeTravel"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 51
    :pswitch_7
    array-length v0, v10

    sub-int/2addr v0, v15

    new-array v7, v0, [Ljava/lang/String;

    :goto_9
    if-ge v5, v0, :cond_e

    add-int/lit8 v1, v5, 0x2

    aget-object v1, v10, v1

    invoke-virtual {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->text(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    :cond_e
    const-string v1, "choice"

    const-string v2, ""

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    move-object v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 50
    :pswitch_8
    aget-object v8, v10, v15

    aget-object v9, v10, v5

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v9

    aget v10, v13, v14

    add-int/2addr v9, v10

    and-int v9, v9, v16

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v9

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto/16 :goto_18

    .line 49
    :pswitch_9
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "nativeConversation"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 48
    :pswitch_a
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "resourceChange"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 47
    :pswitch_b
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "nativeLoot"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 46
    :pswitch_c
    aget v8, v13, v5

    aget v11, v13, v14

    if-ge v8, v11, :cond_24

    const/16 v8, 0x26

    if-ne v9, v8, :cond_f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    :cond_f
    aget v1, v13, v5

    add-int/2addr v1, v15

    aget-object v1, v10, v1

    invoke-virtual {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v1

    goto/16 :goto_18

    .line 45
    :pswitch_d
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "battle"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 44
    :pswitch_e
    aget v8, v13, v5

    if-ge v8, v12, :cond_24

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v9, 0x6c

    aget v10, v13, v5

    aput v10, v8, v9

    goto/16 :goto_18

    .line 43
    :pswitch_f
    const-string v2, ""

    new-array v5, v5, [Ljava/lang/String;

    const-string v1, "region"

    move-object/from16 v0, p0

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 42
    :pswitch_10
    aget-object v8, v10, v14

    aget-object v9, v10, v5

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v9

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto/16 :goto_18

    .line 41
    :pswitch_11
    const/16 v8, 0xc

    move v9, v8

    :goto_a
    const/16 v10, 0x10

    if-ge v9, v10, :cond_10

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    mul-int/lit8 v11, v9, 0x75

    add-int/lit16 v11, v11, 0x6001

    aput v5, v10, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_a

    :cond_10
    :goto_b
    const/16 v9, 0x20

    if-ge v8, v9, :cond_24

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    mul-int/lit8 v10, v8, 0x16

    add-int/lit16 v10, v10, 0x6ccd

    aput v5, v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_b

    .line 40
    :pswitch_12
    const/16 v10, 0x16

    if-ne v9, v10, :cond_11

    iget-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    goto :goto_d

    :cond_11
    const/16 v10, 0x17

    if-ne v9, v10, :cond_13

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    if-nez v9, :cond_12

    :goto_c
    goto :goto_d

    :cond_12
    move v14, v5

    goto :goto_d

    :cond_13
    const/16 v10, 0x18

    if-ne v9, v10, :cond_14

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    if-nez v9, :cond_12

    goto :goto_c

    :cond_14
    const/16 v10, 0x19

    if-ne v9, v10, :cond_15

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    if-eqz v9, :cond_12

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    if-nez v9, :cond_12

    goto :goto_c

    :cond_15
    const/16 v10, 0x1a

    if-ne v9, v10, :cond_17

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    if-eqz v9, :cond_16

    iget-boolean v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    if-eqz v9, :cond_12

    :cond_16
    goto :goto_c

    :cond_17
    iget-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    :goto_d
    if-nez v14, :cond_24

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    invoke-virtual {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v1

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    goto/16 :goto_18

    .line 39
    :pswitch_13
    aget v8, v13, v5

    aget v9, v13, v14

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->compare(II)V

    iget-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    if-eqz v8, :cond_24

    aget v8, v13, v15

    const/4 v9, 0x3

    aget v9, v13, v9

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->compare(II)V

    goto/16 :goto_18

    .line 38
    :pswitch_14
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    return-object v3

    :cond_18
    invoke-virtual {v2}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto/16 :goto_18

    .line 37
    :pswitch_15
    aget-object v9, v10, v5

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->text(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_24

    const-string v1, "text"

    new-array v5, v5, [Ljava/lang/String;

    move-object/from16 v0, p0

    move-object v2, v9

    move-object v3, v8

    move-object v4, v13

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object v0

    return-object v0

    .line 36
    :pswitch_16
    goto/16 :goto_18

    .line 35
    :pswitch_17
    aget v8, v13, v5

    if-ge v8, v12, :cond_19

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v13, v5

    sub-int/2addr v9, v14

    and-int/2addr v9, v11

    aput v9, v8, v17

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aput v5, v8, v18

    goto/16 :goto_18

    :cond_19
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v8, v8, v17

    if-ge v8, v12, :cond_24

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aput v11, v8, v17

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v9, 0x8d

    aput v5, v8, v9

    goto/16 :goto_18

    .line 34
    :pswitch_18
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v8, v8, v18

    if-lez v8, :cond_1a

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v8, v18

    sub-int/2addr v9, v14

    aput v9, v8, v18

    :cond_1a
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v9, v18

    or-int/2addr v9, v12

    const/16 v10, 0x8d

    aput v9, v8, v10

    goto/16 :goto_18

    .line 33
    :pswitch_19
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v13, v5

    sub-int/2addr v9, v14

    and-int/2addr v9, v11

    const/16 v10, 0x88

    aput v9, v8, v10

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v13, v14

    if-lt v9, v12, :cond_1b

    invoke-static {v0, v15}, Ljava/lang/Math;->min(II)I

    move-result v9

    goto :goto_e

    :cond_1b
    aget v9, v13, v14

    :goto_e
    aput v9, v8, v18

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v13, v15

    sub-int/2addr v9, v14

    and-int/2addr v9, v11

    aput v9, v8, v17

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v9, v9, v18

    or-int/2addr v9, v12

    const/16 v10, 0x8d

    aput v9, v8, v10

    goto/16 :goto_18

    .line 32
    :pswitch_1a
    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    const/16 v11, 0x34

    if-ne v9, v11, :cond_1c

    move v11, v14

    goto :goto_f

    :cond_1c
    move v11, v5

    :goto_f
    iput-boolean v11, v10, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->skipClockDisplay:Z

    iget-object v10, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->region:I

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->address:I

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v13, 0x76ec1

    add-int/2addr v13, v9

    invoke-static {v12, v13}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v12

    iget-object v13, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v16, 0x76eff

    add-int v9, v9, v16

    invoke-static {v13, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result v9

    const/16 v13, 0x8

    shl-int/2addr v9, v13

    or-int/2addr v9, v12

    invoke-virtual {v10, v11, v8, v9, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->handler(IIII)V

    iget-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->random:Z

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;

    iget-boolean v9, v9, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolNativeLogic;->randomRead:Z

    or-int/2addr v8, v9

    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->random:Z

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v9, 0xac

    aget v8, v8, v9

    and-int/2addr v8, v15

    if-eqz v8, :cond_1d

    move v8, v14

    goto :goto_10

    :cond_1d
    move v8, v5

    :goto_10
    iput-boolean v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->eq:Z

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget v8, v8, v9

    and-int/2addr v8, v14

    if-eqz v8, :cond_1e

    goto :goto_11

    :cond_1e
    move v14, v5

    :goto_11
    iput-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->ge:Z

    goto/16 :goto_18

    .line 31
    :pswitch_1b
    aget-object v8, v10, v5

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    and-int/2addr v8, v12

    if-eqz v8, :cond_20

    aget-object v8, v10, v5

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v8

    aget-object v9, v10, v14

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v9

    move v10, v5

    :goto_12
    const/16 v11, 0x100

    if-ge v10, v11, :cond_24

    add-int v11, v8, v10

    invoke-virtual {v6, v11}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v11

    iget-object v12, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    add-int v13, v9, v10

    aput v11, v12, v13

    const/16 v12, 0xb5

    if-ne v11, v12, :cond_1f

    goto/16 :goto_18

    :cond_1f
    add-int/lit8 v10, v10, 0x1

    goto :goto_12

    :cond_20
    aget-object v8, v10, v14

    aget v9, v13, v5

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto/16 :goto_18

    .line 30
    :pswitch_1c
    iput-boolean v14, v6, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->random:Z

    aget-object v8, v10, v14

    aget v9, v13, v5

    invoke-static {v9, v0}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto/16 :goto_18

    .line 29
    :pswitch_1d
    aget-object v8, v10, v15

    aget v9, v13, v5

    and-int/2addr v9, v11

    aget v10, v13, v14

    and-int/2addr v10, v11

    mul-int/2addr v9, v10

    goto :goto_14

    :pswitch_1e
    aget-object v8, v10, v15

    aget v9, v13, v14

    and-int/2addr v9, v11

    if-nez v9, :cond_21

    goto :goto_13

    :cond_21
    aget v9, v13, v5

    aget v10, v13, v14

    and-int/2addr v10, v11

    div-int v16, v9, v10

    :goto_13
    move/from16 v9, v16

    goto :goto_14

    :pswitch_1f
    aget-object v8, v10, v15

    aget v9, v13, v14

    aget v10, v13, v5

    sub-int/2addr v9, v10

    goto :goto_14

    :pswitch_20
    aget-object v8, v10, v15

    aget v9, v13, v5

    aget v10, v13, v14

    add-int/2addr v9, v10

    :goto_14
    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto :goto_18

    .line 28
    :pswitch_21
    aget-object v8, v10, v5

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    and-int/2addr v8, v12

    if-eqz v8, :cond_23

    aget-object v8, v10, v5

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v8

    aget-object v9, v10, v14

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v9

    move v10, v5

    :goto_15
    const/16 v11, 0x100

    if-ge v10, v11, :cond_22

    add-int v12, v8, v10

    invoke-virtual {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v13

    add-int v14, v9, v10

    invoke-virtual {v6, v14}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v14

    if-ne v13, v14, :cond_22

    invoke-virtual {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v12

    const/16 v13, 0xb5

    if-eq v12, v13, :cond_22

    add-int/lit8 v10, v10, 0x1

    goto :goto_15

    :cond_22
    add-int/2addr v8, v10

    invoke-virtual {v6, v8}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v8

    add-int/2addr v9, v10

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v9

    goto :goto_16

    :cond_23
    aget v8, v13, v5

    aget v9, v13, v14

    :goto_16
    invoke-virtual {v6, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->compare(II)V

    goto :goto_18

    .line 27
    :pswitch_22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    aget-object v1, v10, v5

    goto :goto_17

    :pswitch_23
    aget-object v1, v10, v5

    :goto_17
    invoke-virtual {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v1

    .line 26
    :cond_24
    :goto_18
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 27
    :pswitch_24
    return-object v3

    .line 61
    :cond_25
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Original script instruction bound"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_26
    :goto_19
    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_16
        :pswitch_15
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_16
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_1a
        :pswitch_1a
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_1a
        :pswitch_1a
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_9
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_16
        :pswitch_1a
        :pswitch_16
        :pswitch_1a
        :pswitch_3
        :pswitch_1a
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_16
        :pswitch_1a
        :pswitch_16
        :pswitch_16
    .end packed-switch
.end method

.method public node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;
    .locals 8

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nodes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const v0, 0x8000

    if-lt p1, v0, :cond_b

    const v0, 0xc000

    if-ge p1, v0, :cond_b

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;-><init>()V

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->address:I

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v2, 0x3e

    if-ge p1, v2, :cond_a

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v2, 0x3c

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge p1, v2, :cond_1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v2, 0x7f043

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    add-int/2addr v5, v2

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result p1

    goto :goto_0

    :cond_1
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    if-ne p1, v2, :cond_2

    move p1, v4

    goto :goto_0

    :cond_2
    move p1, v3

    :goto_0
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v5, 0x15

    if-eq v2, v5, :cond_4

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v6, 0x25

    if-eq v2, v6, :cond_4

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v6, 0x26

    if-eq v2, v6, :cond_4

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v6, 0x2b

    if-ne v2, v6, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    goto :goto_2

    :cond_4
    :goto_1
    move v2, v4

    :goto_2
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_6

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    if-ne p1, v5, :cond_5

    const/4 p1, 0x3

    goto :goto_3

    :cond_5
    const/4 p1, 0x2

    :cond_6
    :goto_3
    move v5, v3

    :goto_4
    if-ge v5, p1, :cond_7

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->parameter(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    move-result-object v1

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->end:I

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move v1, v7

    goto :goto_4

    :cond_7
    if-eqz v2, :cond_9

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->value(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result p1

    if-ltz p1, :cond_8

    const/16 v2, 0x20

    if-ge p1, v2, :cond_8

    move v2, v3

    :goto_5
    if-ge v2, p1, :cond_9

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->parameter(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    move-result-object v1

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->end:I

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    move v1, v4

    goto :goto_5

    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original variable arguments"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_9
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    new-array p1, v3, [Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    invoke-interface {v6, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->nodes:Ljava/util/Map;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->address:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original opcode"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original instruction address"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public parameter(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;
    .locals 5

    .line 17
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;-><init>()V

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->start:I

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    if-nez p1, :cond_0

    add-int/lit8 p1, v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->value:I

    goto/16 :goto_4

    :cond_0
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/4 v2, 0x2

    if-ne p1, v2, :cond_1

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result p1

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr p1, v3

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->value:I

    :goto_0
    add-int/lit8 p1, v1, 0x2

    goto :goto_4

    :cond_1
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/4 v3, 0x1

    if-eq p1, v3, :cond_7

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/4 v3, 0x3

    if-eq p1, v3, :cond_7

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/16 v3, 0x80

    if-le p1, v3, :cond_2

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/16 v4, 0x100

    if-ge p1, v4, :cond_2

    goto :goto_3

    :cond_2
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    if-ne p1, v3, :cond_6

    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v2, 0x0

    :goto_1
    const/16 v3, 0x800

    if-ge v2, v3, :cond_4

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v1

    const/16 v4, 0xb5

    if-ne v1, v4, :cond_3

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->text:[B

    move p1, v3

    goto :goto_2

    :cond_3
    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v2, v2, 0x1

    move v1, v3

    goto :goto_1

    :cond_4
    move p1, v1

    :goto_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->text:[B

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original text bound"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original typed argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_3
    invoke-virtual {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result p1

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v3

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr p1, v3

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    goto :goto_0

    :goto_4
    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->end:I

    return-object v0
.end method

.method read(I)I
    .locals 3

    .line 14
    const v0, 0xffff

    and-int/2addr p1, v0

    const v0, 0xc000

    if-lt p1, v0, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v2, 0x7c000

    add-int/2addr p1, v2

    sub-int/2addr p1, v0

    invoke-static {v1, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result p1

    return p1

    :cond_0
    const v0, 0x8000

    if-lt p1, v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->prg:[B

    const v1, 0xa000

    if-ge p1, v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->low:I

    goto :goto_0

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->high:I

    :goto_0
    mul-int/lit16 v1, v1, 0x2000

    and-int/lit16 p1, p1, 0x1fff

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->u([BI)I

    move-result p1

    return p1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    aget p1, v0, p1

    return p1
.end method

.method result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;[I[Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;
    .locals 8

    .line 22
    iget v0, p3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->next:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->cursor:I

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    iget v4, p3, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->address:I

    iget-boolean v7, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->random:Z

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;-><init>(Ljava/lang/String;Ljava/lang/String;I[I[Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    return-object p1
.end method

.method public resume(I)V
    .locals 4

    .line 23
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->source:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;

    move-result-object v0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->opcode:I

    const/16 v2, 0x2b

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    if-ltz p1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x2

    if-ge p1, v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    invoke-direct {v1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;-><init>()V

    const/4 v2, 0x1

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Node;->parameters:[Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;

    aget-object v0, v0, v3

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v0

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    invoke-virtual {p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Original choice"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const/16 p1, 0x27

    if-ne v1, p1, :cond_3

    :goto_0
    const/4 p1, 0x7

    if-ge v3, p1, :cond_2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    mul-int/lit8 v0, v3, 0x2

    add-int/lit16 v1, v0, 0x725a

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->values:[I

    aget v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    aput v2, p1, v1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    add-int/lit16 v0, v0, 0x725b

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->values:[I

    aget v1, v1, v3

    ushr-int/lit8 v1, v1, 0x8

    and-int/lit16 v1, v1, 0xff

    aput v1, p1, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;->values:[I

    aget p1, v1, p1

    and-int/lit16 p1, p1, 0xff

    const/16 v1, 0x7268

    aput p1, v0, v1

    goto :goto_1

    :cond_3
    const/16 p1, 0x11

    if-eq v1, p1, :cond_5

    const/16 p1, 0x12

    if-ne v1, p1, :cond_4

    goto :goto_1

    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original action cannot be predicted"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    :goto_1
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    return-void

    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "No original event to resume"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public run(II)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;
    .locals 2

    .line 24
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->entry:I

    mul-int/lit8 v1, p1, 0x4

    add-int/2addr v0, v1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->cursor:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->pending:Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    const/16 v0, 0x7144

    const/4 v1, 0x0

    aput v1, p1, v0

    :cond_0
    invoke-virtual {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->next(I)Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Result;

    move-result-object p1

    return-object p1
.end method

.method target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I
    .locals 1

    .line 15
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    if-ltz v0, :cond_0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->start:I

    add-int/lit8 p1, p1, 0x1

    :goto_0
    return p1
.end method

.method text(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)Ljava/lang/String;
    .locals 5

    .line 21
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->text:[B

    const/4 v1, 0x0

    if-nez v0, :cond_2

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result p1

    move v2, v1

    :goto_0
    const/16 v3, 0x800

    if-ge v2, v3, :cond_1

    add-int v3, p1, v2

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v3

    const/16 v4, 0xb5

    if-ne v3, v4, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    array-length v2, v0

    :goto_2
    if-ge v1, v2, :cond_5

    aget-byte v3, v0, v1

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x20

    if-lt v3, v4, :cond_3

    const/16 v4, 0x7f

    if-ge v3, v4, :cond_3

    int-to-char v3, v3

    goto :goto_3

    :cond_3
    const/16 v4, 0xb6

    if-ne v3, v4, :cond_4

    const/16 v3, 0xa

    :goto_3
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method value(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I
    .locals 3

    .line 15
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    if-eqz v0, :cond_3

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/16 v1, 0x80

    if-ne v0, v1, :cond_1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->start:I

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_1
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result v0

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->address:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->read(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    add-int/2addr v0, p1

    return v0

    :cond_3
    :goto_1
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->value:I

    return p1
.end method

.method write(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;I)V
    .locals 3

    .line 16
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->target(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;)I

    move-result v0

    if-ltz v0, :cond_1

    const v1, 0x8000

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    and-int/lit16 v2, p2, 0xff

    aput v2, v1, v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript$Param;->type:I

    const/4 v1, 0x2

    if-lt p1, v1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolScript;->memory:[I

    add-int/lit8 v0, v0, 0x1

    and-int/lit16 v0, v0, 0x7fff

    ushr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    aput p2, p1, v0

    :cond_0
    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Original script write bounds"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
