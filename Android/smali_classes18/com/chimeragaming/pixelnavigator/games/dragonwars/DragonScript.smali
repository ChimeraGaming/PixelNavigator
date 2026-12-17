.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;
.super Ljava/lang/Object;
.source "DragonScript.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;,
        Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;
    }
.end annotation


# static fields
.field static final ARITY:[I


# instance fields
.field final bank:I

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

.field public final memory:[I

.field public final nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

.field final nodes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;",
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

.field pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

.field final prg:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    const/16 v0, 0x74

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->ARITY:[I

    return-void

    :array_0
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
        0x2
        0x2
        0x0
        0x2
        0x1
        0x1
        0x1
        0x0
        0x0
        0x1
        0x1
        0x1
        0x2
        0x0
        0x0
        0x0
        0x2
        0x2
        0x2
        0x1
        0x1
        0x2
        0x0
        0x0
        0x2
        0x0
        0x2
        0x0
        0x0
        0x2
        0x2
        0x0
        0x4
        -0x1
        -0x1
        0x4
        -0x1
        0x1
        0x0
        0x4
        0x1
        0x1
        0x1
        0x0
        0x0
        0x0
        0x1
        0x0
        0x0
        0x1
        0x1
        0x2
        0x0
        0x1
        0x0
        0x2
        0x0
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
        0x1
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x1
        -0x1
        -0x1
        -0x1
        0x1
        0x0
        0x1
        0x0
        0x0
        0x2
        0x2
        0x0
        0x0
        0x0
        0x1
        0x0
        0x1
        0x2
        0x0
        0x1
        0x0
        0x8
        0x2
        0x0
        0x2
        0x1
        0x1
        0x0
        0x1
        0x1
        0x1
        0x0
        0x0
        0x0
        0x1
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>([B[B[BIIIIILjava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BIIIII",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->calls:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->path:Ljava/util/List;

    .line 10
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    const/16 v0, 0xf

    if-ge p4, v0, :cond_0

    const/16 v0, 0xa

    goto :goto_0

    :cond_0
    const/16 v0, 0xb

    :goto_0
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;-><init>([B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    invoke-virtual {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->load([B[B)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->memory:[I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->bank(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 p2, 0x6a29

    aput p5, p1, p2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 p2, 0x6a2a

    aput p6, p1, p2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 p2, 0x6a2b

    aput p4, p1, p2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 p2, 0x6a2c

    aput p7, p1, p2

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 p2, 0xa2

    aput p8, p1, p2

    if-nez p9, :cond_1

    new-instance p9, Ljava/util/HashMap;

    invoke-direct {p9}, Ljava/util/HashMap;-><init>()V

    :cond_1
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nodes:Ljava/util/Map;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$$ExternalSyntheticLambda0;-><init>()V

    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->hook:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic$Hook;

    return-void
.end method

.method static synthetic lambda$new$0(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;)Z
    .locals 2

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->pc:I

    const v1, 0xf733

    if-eq v0, v1, :cond_1

    const v1, 0xf774

    if-eq v0, v1, :cond_1

    const v1, 0xf786

    if-eq v0, v1, :cond_1

    const v1, 0xf79b

    if-eq v0, v1, :cond_1

    const v1, 0xf7ad

    if-eq v0, v1, :cond_1

    const v1, 0xf7bf

    if-eq v0, v1, :cond_1

    const v1, 0xf7d1

    if-eq v0, v1, :cond_1

    const v1, 0xe0fa

    if-eq v0, v1, :cond_1

    const v1, 0xe429

    if-eq v0, v1, :cond_1

    const v1, 0xe641

    if-eq v0, v1, :cond_1

    const v1, 0xed7f

    if-eq v0, v1, :cond_1

    const v1, 0xed95

    if-eq v0, v1, :cond_1

    const v1, 0xe622

    if-eq v0, v1, :cond_1

    const v1, 0xf236

    if-eq v0, v1, :cond_1

    const v1, 0xe57d

    if-eq v0, v1, :cond_1

    const v1, 0xf7fa

    if-eq v0, v1, :cond_1

    const v1, 0xf5ef

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->ret()V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method helper(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;)V
    .locals 3

    .line 16
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->opcode:I

    mul-int/lit8 v0, v0, 0x2

    const v1, 0x3cd4b

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    aget-byte v1, v1, v0

    and-int/lit16 v1, v1, 0xff

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    add-int/lit8 v0, v0, 0x1

    aget-byte v0, v2, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-virtual {v1, v2, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->handler(III)V

    return-void
.end method

.method public next()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;
    .locals 22

    .line 18
    move-object/from16 v0, p0

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x400

    if-ge v4, v5, :cond_e

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->cursor:I

    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    move-result-object v5

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->opcode:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->next:I

    iput v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->cursor:I

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->path:Ljava/util/List;

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_1

    :cond_0
    move v7, v3

    :goto_1
    const/16 v8, 0x8

    if-gt v7, v8, :cond_d

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->args:[I

    const/16 v8, 0xff

    if-ne v6, v8, :cond_1

    return-object v1

    :cond_1
    const/4 v9, 0x5

    if-ge v6, v9, :cond_2

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    aget v11, v7, v3

    invoke-static {v8, v9, v10, v6, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeText;->text([B[IIII)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    const-string v1, "text"

    invoke-virtual {v0, v1, v6, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 19
    :cond_2
    const-string v10, "portrait"

    const-string v11, "interaction"

    const/16 v12, 0x600

    const/16 v13, 0x540

    const/16 v14, 0x520

    const-string v15, ""

    const/4 v9, 0x1

    packed-switch v6, :pswitch_data_0

    .line 36
    :pswitch_0
    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->helper(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;)V

    goto/16 :goto_a

    .line 34
    :pswitch_1
    const-string v1, "blocked"

    invoke-virtual {v0, v1, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 33
    :pswitch_2
    aget v1, v7, v3

    mul-int/lit8 v1, v1, 0x10

    const v2, 0x18ee0

    add-int/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    aget-byte v3, v3, v1

    and-int/2addr v3, v8

    aput v3, v2, v14

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    add-int/2addr v1, v9

    aget-byte v1, v3, v1

    and-int/2addr v1, v8

    aput v1, v2, v13

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v1, v1, v14

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v2, v2, v13

    filled-new-array {v1, v2}, [I

    move-result-object v1

    invoke-virtual {v0, v10, v15, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 32
    :pswitch_3
    invoke-virtual {v0, v11, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 30
    :pswitch_4
    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->helper(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;)V

    goto/16 :goto_a

    .line 29
    :pswitch_5
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v10, 0xbe

    aget v11, v7, v3

    aput v11, v8, v10

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    invoke-virtual {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->bank(I)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    const/16 v10, 0x41

    if-ne v6, v10, :cond_3

    const v10, 0xd5f6

    goto :goto_2

    :cond_3
    const v10, 0xd90b

    :goto_2
    move/from16 v17, v10

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v8

    invoke-virtual/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->execute(IIIII)V

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v8, v8, v12

    and-int/2addr v8, v9

    const/16 v10, 0x53

    if-ne v6, v10, :cond_4

    move v6, v9

    goto :goto_3

    :cond_4
    move v6, v3

    :goto_3
    if-ne v8, v6, :cond_5

    goto :goto_4

    :cond_5
    move v9, v3

    :goto_4
    if-nez v9, :cond_6

    const-string v1, "requiresItem"

    invoke-virtual {v0, v1, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    :cond_6
    invoke-virtual {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->helper(Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;)V

    goto/16 :goto_a

    .line 28
    :pswitch_6
    const-string v1, "item"

    invoke-virtual {v0, v1, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 27
    :pswitch_7
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v2, v7, v3

    aput v2, v1, v14

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v2, v7, v9

    aput v2, v1, v13

    invoke-virtual {v0, v10, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 31
    :pswitch_8
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v8, 0xbb

    aget v7, v7, v3

    aput v7, v6, v8

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    invoke-virtual {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->bank(I)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v17, 0xad30

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v16, v6

    invoke-virtual/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->execute(IIIII)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v7, 0x6008

    aget v6, v6, v7

    if-lez v6, :cond_c

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v6, v6, v7

    const/16 v8, 0x32

    if-gt v6, v8, :cond_c

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v1, v1, v7

    mul-int/lit8 v1, v1, 0x4

    new-array v2, v1, [I

    :goto_5
    if-ge v3, v1, :cond_7

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    add-int/lit16 v6, v3, 0x6010

    aget v4, v4, v6

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_7
    const-string v1, "loot"

    invoke-virtual {v0, v1, v15, v5, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 26
    :pswitch_9
    invoke-virtual {v0, v11, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 25
    :pswitch_a
    invoke-virtual {v7}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    move v2, v3

    :goto_6
    aget v4, v1, v3

    if-ge v2, v4, :cond_8

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    invoke-virtual {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->bank(I)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nativeLogic:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;

    mul-int/lit8 v6, v2, 0x3

    add-int/2addr v6, v9

    aget v18, v1, v6

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v17, 0xd4ae

    const/16 v19, 0x0

    move-object/from16 v16, v4

    invoke-virtual/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonNativeLogic;->execute(IIIII)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    const/16 v7, 0xb2

    aget v4, v4, v7

    aput v4, v1, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_8
    const-string v2, "battle"

    invoke-virtual {v0, v2, v15, v5, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 24
    :pswitch_b
    const-string v1, "choice"

    const-string v2, "Choose in the game."

    invoke-virtual {v0, v1, v2, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 23
    :pswitch_c
    const-string v1, "travel"

    invoke-virtual {v0, v1, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 22
    :pswitch_d
    const-string v1, "payment"

    invoke-virtual {v0, v1, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 21
    :pswitch_e
    const-string v1, "partyEffect"

    invoke-virtual {v0, v1, v15, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 20
    :pswitch_f
    const-string v1, "chance"

    const-string v2, "A native random condition changes this interaction."

    invoke-virtual {v0, v1, v2, v5, v7}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object v1

    return-object v1

    .line 35
    :pswitch_10
    goto :goto_a

    .line 19
    :pswitch_11
    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    aget v5, v5, v3

    goto :goto_7

    :pswitch_12
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    return-object v1

    :cond_9
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_7

    :pswitch_13
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->calls:Ljava/util/ArrayDeque;

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->cursor:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    aget v5, v5, v3

    :goto_7
    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->cursor:I

    goto :goto_a

    :pswitch_14
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->memory:[I

    aget v7, v7, v12

    and-int/2addr v7, v9

    if-eqz v7, :cond_a

    move v7, v9

    goto :goto_8

    :cond_a
    move v7, v3

    :goto_8
    const/4 v8, 0x5

    if-ne v6, v8, :cond_b

    goto :goto_9

    :cond_b
    move v9, v3

    :goto_9
    if-ne v7, v9, :cond_c

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    aget v5, v5, v3

    goto :goto_7

    .line 18
    :cond_c
    :goto_a
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Original event loop bound"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 38
    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Original event instruction bound"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_14
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_10
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_10
        :pswitch_0
        :pswitch_f
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_e
        :pswitch_e
        :pswitch_0
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_0
        :pswitch_e
        :pswitch_d
        :pswitch_0
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_0
        :pswitch_a
        :pswitch_10
        :pswitch_0
        :pswitch_c
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_0
        :pswitch_10
        :pswitch_10
        :pswitch_7
        :pswitch_10
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_10
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_0
        :pswitch_10
        :pswitch_5
        :pswitch_0
        :pswitch_0
        :pswitch_7
        :pswitch_7
        :pswitch_3
        :pswitch_10
        :pswitch_3
        :pswitch_0
        :pswitch_10
        :pswitch_3
        :pswitch_d
        :pswitch_9
        :pswitch_0
        :pswitch_9
        :pswitch_9
        :pswitch_3
        :pswitch_9
        :pswitch_0
        :pswitch_9
        :pswitch_6
        :pswitch_9
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_10
        :pswitch_10
        :pswitch_10
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_3
        :pswitch_1
    .end packed-switch
.end method

.method public node(I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;
    .locals 17

    .line 12
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nodes:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->read(I)I

    move-result v3

    const/16 v1, 0xff

    const/4 v2, 0x0

    if-ne v3, v1, :cond_1

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    add-int/lit8 v4, p1, 0x1

    new-array v5, v2, [I

    new-array v6, v2, [I

    move-object v1, v7

    move/from16 v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;-><init>(III[I[I)V

    :goto_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->nodes:Ljava/util/Map;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v7

    :cond_1
    const/16 v1, 0x74

    if-ge v3, v1, :cond_14

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->ARITY:[I

    aget v1, v1, v3

    const/4 v4, 0x5

    const/16 v5, 0x27

    if-ne v3, v5, :cond_2

    move v1, v4

    :cond_2
    const/16 v6, 0x9

    const/16 v7, 0x28

    if-ne v3, v7, :cond_3

    move v1, v6

    :cond_3
    const/16 v8, 0x50

    const/4 v9, 0x6

    const/4 v10, 0x3

    const/16 v11, 0x4f

    const/16 v12, 0x4e

    const/16 v13, 0x2a

    const/4 v14, 0x1

    if-eq v3, v13, :cond_4

    if-eq v3, v12, :cond_4

    if-eq v3, v11, :cond_4

    if-ne v3, v8, :cond_5

    :cond_4
    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->read(I)I

    move-result v1

    if-lt v1, v14, :cond_13

    const/4 v15, 0x4

    if-gt v1, v15, :cond_13

    mul-int/2addr v1, v10

    add-int/2addr v1, v14

    add-int/2addr v1, v9

    :cond_5
    new-array v15, v1, [I

    move v14, v2

    :goto_1
    if-ge v14, v1, :cond_6

    add-int/lit8 v16, p1, 0x1

    add-int v10, v16, v14

    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->read(I)I

    move-result v10

    aput v10, v15, v14

    add-int/lit8 v14, v14, 0x1

    const/4 v10, 0x3

    goto :goto_1

    :cond_6
    if-eq v3, v4, :cond_c

    if-eq v3, v9, :cond_c

    const/4 v4, 0x7

    if-eq v3, v4, :cond_c

    if-ne v3, v6, :cond_7

    goto :goto_5

    :cond_7
    if-eq v3, v5, :cond_b

    if-ne v3, v7, :cond_8

    goto :goto_3

    :cond_8
    if-eq v3, v13, :cond_a

    if-eq v3, v12, :cond_a

    if-eq v3, v11, :cond_a

    if-ne v3, v8, :cond_9

    goto :goto_2

    :cond_9
    new-array v4, v2, [I

    goto :goto_4

    :cond_a
    :goto_2
    const/4 v4, 0x3

    new-array v6, v4, [I

    goto :goto_6

    :cond_b
    :goto_3
    add-int/lit8 v4, v1, -0x1

    div-int/lit8 v4, v4, 0x2

    new-array v4, v4, [I

    :goto_4
    move-object v6, v4

    goto :goto_6

    :cond_c
    :goto_5
    const/4 v4, 0x1

    new-array v6, v4, [I

    aget v9, v15, v2

    aget v4, v15, v4

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v9

    aput v4, v6, v2

    :goto_6
    if-eq v3, v5, :cond_d

    if-ne v3, v7, :cond_e

    :cond_d
    move v4, v2

    :goto_7
    array-length v5, v6

    if-ge v4, v5, :cond_e

    mul-int/lit8 v5, v4, 0x2

    add-int/lit8 v7, v5, 0x1

    aget v7, v15, v7

    add-int/lit8 v5, v5, 0x2

    aget v5, v15, v5

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v5, v7

    aput v5, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_e
    if-eq v3, v13, :cond_f

    if-eq v3, v12, :cond_f

    if-eq v3, v11, :cond_f

    if-ne v3, v8, :cond_10

    :cond_f
    move v4, v2

    :goto_8
    const/4 v5, 0x3

    if-ge v4, v5, :cond_10

    add-int/lit8 v7, v1, -0x6

    mul-int/lit8 v8, v4, 0x2

    add-int/2addr v7, v8

    aget v7, v15, v7

    add-int/lit8 v9, v1, -0x5

    add-int/2addr v9, v8

    aget v8, v15, v9

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v7, v8

    aput v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_10
    array-length v4, v6

    :goto_9
    if-ge v2, v4, :cond_12

    aget v5, v6, v2

    const v7, 0x8000

    if-lt v5, v7, :cond_11

    const v7, 0xc000

    if-ge v5, v7, :cond_11

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Original branch bound"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_12
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    add-int/lit8 v2, p1, 0x1

    add-int v4, v2, v1

    move-object v1, v7

    move/from16 v2, p1

    move-object v5, v15

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;-><init>(III[I[I)V

    goto/16 :goto_0

    :cond_13
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Native encounter groups"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_14
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Original event opcode"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public outcomes(I)I
    .locals 13

    .line 39
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    move v2, p1

    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v3

    const/16 v4, 0x2000

    if-ge v3, v4, :cond_a

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->remove()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->node(I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    move-result-object v3

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->address:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->opcode:I

    const/16 v5, 0xff

    if-eq v4, v5, :cond_0

    const/16 v5, 0x8

    if-ne v4, v5, :cond_2

    goto :goto_0

    :cond_2
    const/16 v5, 0x26

    if-eq v4, v5, :cond_9

    const/16 v5, 0x2d

    if-ne v4, v5, :cond_3

    goto :goto_2

    :cond_3
    const/16 v5, 0x38

    if-eq v4, v5, :cond_4

    const/16 v5, 0x3f

    if-eq v4, v5, :cond_4

    const/16 v5, 0x40

    if-eq v4, v5, :cond_4

    const/16 v5, 0x67

    if-ne v4, v5, :cond_5

    :cond_4
    or-int/lit8 v2, v2, 0x1

    :cond_5
    const/16 v5, 0x50

    const/16 v6, 0x4f

    const/16 v7, 0x4e

    const/16 v8, 0x2a

    if-eq v4, v8, :cond_6

    if-eq v4, v7, :cond_6

    if-eq v4, v6, :cond_6

    if-ne v4, v5, :cond_7

    :cond_6
    or-int/lit8 v2, v2, 0x2

    :cond_7
    iget-object v9, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    array-length v10, v9

    move v11, p1

    :goto_1
    if-ge v11, v10, :cond_8

    aget v12, v9, v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_8
    const/16 v9, 0x9

    if-eq v4, v9, :cond_0

    const/16 v9, 0x27

    if-eq v4, v9, :cond_0

    const/16 v9, 0x28

    if-eq v4, v9, :cond_0

    if-eq v4, v8, :cond_0

    if-eq v4, v7, :cond_0

    if-eq v4, v6, :cond_0

    if-eq v4, v5, :cond_0

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->next:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    :goto_2
    or-int/lit8 v2, v2, 0x4

    goto/16 :goto_0

    :cond_a
    return v2
.end method

.method read(I)I
    .locals 3

    .line 11
    const v0, 0x8000

    if-lt p1, v0, :cond_0

    const v1, 0xc000

    if-ge p1, v1, :cond_0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->prg:[B

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->bank:I

    mul-int/lit16 v2, v2, 0x4000

    add-int/2addr v2, p1

    sub-int/2addr v2, v0

    aget-byte p1, v1, v2

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Original area address"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method result(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;
    .locals 1

    .line 13
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;[I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    return-object v0
.end method

.method public resume(I)V
    .locals 3

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->node:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v2, "choice"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    if-ltz p1, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    array-length v1, v1

    if-ge p1, v1, :cond_1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Node;->branches:[I

    aget p1, v0, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->cursor:I

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native choice"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v0, "text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;->kind:Ljava/lang/String;

    const-string v0, "portrait"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Choose this action in the game"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_0
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    return-void
.end method

.method public run(I)Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;
    .locals 0

    .line 14
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->cursor:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->calls:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->pending:Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript;->next()Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonScript$Result;

    move-result-object p1

    return-object p1
.end method

.method word([I)I
    .locals 2

    .line 17
    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method
