.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;
.super Ljava/lang/Object;
.source "WizardryBattle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;,
        Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;
    }
.end annotation


# instance fields
.field public final groups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;",
            ">;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->groups:Ljava/util/List;

    return-void
.end method

.method public static decode(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;
    .locals 16

    .line 16
    move-object/from16 v0, p0

    const/16 v1, 0x28

    invoke-interface {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v1

    const/16 v2, 0x1e

    new-array v3, v2, [B

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x0

    if-ge v5, v2, :cond_1

    add-int/lit16 v7, v5, 0x110

    invoke-interface {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v7

    if-gez v7, :cond_0

    return-object v6

    :cond_0
    int-to-byte v6, v7

    aput-byte v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->engaged(I[B)Z

    move-result v1

    if-nez v1, :cond_2

    return-object v6

    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 17
    const/4 v2, 0x0

    :goto_1
    const/4 v3, 0x4

    if-ge v2, v3, :cond_10

    .line 18
    add-int/lit16 v3, v2, 0x7ac5

    invoke-interface {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v9

    add-int/lit16 v3, v2, 0x7ad2

    invoke-interface {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v8

    add-int/lit16 v3, v2, 0x238

    invoke-interface {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v3

    if-ltz v9, :cond_f

    const/16 v5, 0x9

    if-le v9, v5, :cond_3

    goto/16 :goto_8

    :cond_3
    if-nez v9, :cond_4

    goto/16 :goto_7

    :cond_4
    if-ltz v8, :cond_f

    const/16 v7, 0x64

    if-gt v8, v7, :cond_f

    if-ltz v3, :cond_f

    const/4 v7, 0x1

    if-le v3, v7, :cond_5

    goto/16 :goto_8

    .line 19
    :cond_5
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v5, :cond_b

    mul-int/lit8 v13, v2, 0x9

    add-int/2addr v13, v12

    add-int/lit16 v14, v13, 0x7bba

    invoke-interface {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v14

    if-gez v14, :cond_6

    return-object v6

    :cond_6
    const/4 v15, 0x5

    if-lt v14, v15, :cond_7

    goto :goto_3

    :cond_7
    add-int/lit16 v14, v13, 0x7be4

    invoke-interface {v0, v14}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v14

    add-int/lit16 v15, v13, 0x7c0e

    invoke-interface {v0, v15}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v15

    add-int/lit16 v4, v13, 0x7c38

    invoke-interface {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v4

    add-int/lit16 v13, v13, 0x7c62

    invoke-interface {v0, v13}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;->byteAt(I)I

    move-result v13

    if-ltz v14, :cond_a

    if-ltz v15, :cond_a

    if-ltz v4, :cond_a

    if-gez v13, :cond_8

    goto :goto_4

    :cond_8
    mul-int/lit16 v15, v15, 0x100

    add-int/2addr v14, v15

    mul-int/lit16 v13, v13, 0x100

    add-int/2addr v4, v13

    if-lt v4, v7, :cond_a

    const/16 v13, 0x7fff

    if-gt v4, v13, :cond_a

    if-lt v14, v7, :cond_a

    if-le v14, v4, :cond_9

    goto :goto_4

    :cond_9
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_a
    :goto_4
    return-object v6

    .line 20
    :cond_b
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v4

    if-eq v4, v9, :cond_c

    return-object v6

    :cond_c
    new-array v4, v9, [I

    new-array v12, v9, [I

    const/4 v5, 0x0

    :goto_5
    if-ge v5, v9, :cond_d

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    aput v13, v4, v5

    invoke-interface {v11, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    aput v13, v12, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_d
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;

    if-ne v3, v7, :cond_e

    move v10, v7

    goto :goto_6

    :cond_e
    const/4 v10, 0x0

    :goto_6
    move-object v7, v5

    move-object v11, v4

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;-><init>(IIZ[I[I)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 17
    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    .line 18
    :cond_f
    :goto_8
    return-object v6

    .line 21
    :cond_10
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;
    .locals 2

    .line 23
    if-eqz p0, :cond_1

    array-length v0, p0

    const/16 v1, 0x800

    if-ne v0, v1, :cond_1

    if-eqz p1, :cond_1

    array-length v0, p1

    const/16 v1, 0x2000

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$$ExternalSyntheticLambda0;-><init>([B[B)V

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->decode(Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Memory;)Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static engaged(I[B)Z
    .locals 5

    .line 13
    const/4 v0, 0x3

    const/4 v1, 0x0

    if-lt p0, v0, :cond_2

    const/16 v0, 0x1e

    if-gt p0, v0, :cond_2

    if-eqz p1, :cond_2

    array-length v0, p1

    if-ge v0, p0, :cond_0

    goto :goto_1

    :cond_0
    move v0, v1

    :goto_0
    add-int/lit8 v2, v0, 0x2

    if-ge v2, p0, :cond_2

    aget-byte v3, p1, v0

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x57

    if-ne v3, v4, :cond_1

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x58

    if-ne v3, v4, :cond_1

    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x59

    if-ne v2, v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method public static engaged([B)Z
    .locals 3

    .line 14
    if-eqz p0, :cond_0

    array-length v0, p0

    const/16 v1, 0x800

    if-ne v0, v1, :cond_0

    const/16 v0, 0x28

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x110

    const/16 v2, 0x12e

    invoke-static {p0, v1, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;->engaged(I[B)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static synthetic lambda$decode$0([B[BI)I
    .locals 1

    .line 23
    const/16 v0, 0x800

    if-ge p2, v0, :cond_0

    aget-byte p0, p0, p2

    :goto_0
    and-int/lit16 p0, p0, 0xff

    goto :goto_1

    :cond_0
    const/16 p0, 0x6000

    if-lt p2, p0, :cond_1

    const v0, 0x8000

    if-ge p2, v0, :cond_1

    sub-int/2addr p2, p0

    aget-byte p0, p1, p2

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    :goto_1
    return p0
.end method
