.class public final Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;
.super Ljava/lang/Object;
.source "CloverRamActions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;,
        Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;
    }
.end annotation


# static fields
.field private static final CAPACITY:[I

.field private static final COUNT:J = 0x2024029L

.field private static final ITEMS:J = 0x83db028L

.field private static final LAYOUT:J = 0x203988cL

.field private static final ORDERS:[[I

.field private static final PARTY:J = 0x2024284L


# instance fields
.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;


# direct methods
.method static constructor <clinit>()V
    .locals 28

    .line 14
    const/16 v0, 0x3a

    const/16 v1, 0x34

    const/16 v2, 0xbe

    const/16 v3, 0x1e

    const/16 v4, 0x1a

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->CAPACITY:[I

    .line 15
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x3

    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v4

    filled-new-array {v0, v1, v3, v2}, [I

    move-result-object v5

    filled-new-array {v0, v2, v1, v3}, [I

    move-result-object v6

    filled-new-array {v0, v2, v3, v1}, [I

    move-result-object v7

    filled-new-array {v0, v3, v1, v2}, [I

    move-result-object v8

    filled-new-array {v0, v3, v2, v1}, [I

    move-result-object v9

    filled-new-array {v1, v0, v2, v3}, [I

    move-result-object v10

    filled-new-array {v1, v0, v3, v2}, [I

    move-result-object v11

    filled-new-array {v1, v2, v0, v3}, [I

    move-result-object v12

    filled-new-array {v1, v2, v3, v0}, [I

    move-result-object v13

    filled-new-array {v1, v3, v0, v2}, [I

    move-result-object v14

    filled-new-array {v1, v3, v2, v0}, [I

    move-result-object v15

    filled-new-array {v2, v0, v1, v3}, [I

    move-result-object v16

    filled-new-array {v2, v0, v3, v1}, [I

    move-result-object v17

    filled-new-array {v2, v1, v0, v3}, [I

    move-result-object v18

    filled-new-array {v2, v1, v3, v0}, [I

    move-result-object v19

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v20

    filled-new-array {v2, v3, v1, v0}, [I

    move-result-object v21

    filled-new-array {v3, v0, v1, v2}, [I

    move-result-object v22

    filled-new-array {v3, v0, v2, v1}, [I

    move-result-object v23

    filled-new-array {v3, v1, v0, v2}, [I

    move-result-object v24

    filled-new-array {v3, v1, v2, v0}, [I

    move-result-object v25

    filled-new-array {v3, v2, v0, v1}, [I

    move-result-object v26

    filled-new-array {v3, v2, v1, v0}, [I

    move-result-object v27

    filled-new-array/range {v4 .. v27}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->ORDERS:[[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string p1, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 24
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v2, [B

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "write"

    invoke-virtual {p1, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "close"

    new-array v0, v0, [Ljava/lang/Class;

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 25
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$1;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;

    .line 26
    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;

    return-void
.end method

.method private static add([BII)V
    .locals 2

    .line 77
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->slot([BI)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result p1

    xor-int/2addr p1, p2

    const/16 v1, 0x3e7

    if-ge p1, v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    xor-int/2addr p1, p2

    :goto_0
    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "That item stack is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->slot([BI)I

    move-result v0

    if-ltz v0, :cond_2

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    add-int/lit8 v0, v0, 0x2

    xor-int/lit8 p1, p2, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "The Bag is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private bagAction(Ljava/lang/String;III)Ljava/lang/String;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-wide/32 v3, 0x2024029

    const/4 v5, 0x1

    invoke-direct {v0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->pocket(I)I

    move-result v6

    const/4 v7, 0x6

    if-gt v3, v7, :cond_12

    .line 136
    int-to-long v7, v2

    const-wide/16 v9, 0x2c

    mul-long/2addr v7, v9

    const-wide/32 v9, 0x83db028

    add-long/2addr v7, v9

    const/16 v9, 0x2c

    invoke-direct {v0, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v7

    const-wide/32 v8, 0x203988c

    const/16 v10, 0x28

    invoke-direct {v0, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x5

    new-array v14, v13, [Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    .line 137
    move v15, v4

    const/16 v16, 0x0

    :goto_0
    const-wide/32 v17, 0x2040000

    const-wide/32 v19, 0x2000000

    const-string v4, "Bag changed."

    if-ge v15, v13, :cond_5

    .line 138
    mul-int/lit8 v13, v15, 0x8

    move/from16 v21, v6

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v5

    add-int/lit8 v8, v13, 0x4

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v8

    .line 139
    sget-object v9, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->CAPACITY:[I

    aget v9, v9, v15

    if-ne v8, v9, :cond_4

    cmp-long v9, v5, v19

    if-ltz v9, :cond_4

    mul-int/lit8 v8, v8, 0x4

    move-object/from16 v22, v11

    int-to-long v10, v8

    add-long/2addr v10, v5

    cmp-long v10, v10, v17

    if-gtz v10, :cond_4

    add-int/lit8 v10, v13, 0x6

    move-object/from16 v11, v22

    invoke-static {v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v10

    if-nez v10, :cond_4

    add-int/lit8 v13, v13, 0x7

    invoke-static {v11, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v10

    if-nez v10, :cond_4

    .line 140
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    invoke-direct {v0, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v8

    invoke-direct {v10, v5, v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;-><init>(J[B)V

    aput-object v10, v14, v15

    aget-object v5, v14, v15

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    const/4 v5, 0x0

    :goto_1
    aget-object v6, v14, v15

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    array-length v6, v6

    if-ge v5, v6, :cond_3

    aget-object v6, v14, v15

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v6

    if-nez v6, :cond_2

    aget-object v6, v14, v15

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    add-int/lit8 v8, v5, 0x2

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v6

    if-eqz v16, :cond_1

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v6, :cond_0

    goto :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    move-object/from16 v16, v6

    :cond_2
    add-int/lit8 v5, v5, 0x4

    goto :goto_1

    .line 137
    :cond_3
    add-int/lit8 v15, v15, 0x1

    move/from16 v6, v21

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/32 v8, 0x203988c

    const/16 v10, 0x28

    const/4 v13, 0x5

    goto/16 :goto_0

    .line 139
    :cond_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Bag layout changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 143
    :cond_5
    move/from16 v21, v6

    if-eqz v16, :cond_11

    const/16 v5, 0x28

    const-wide/32 v8, 0x203988c

    invoke-direct {v0, v8, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v5

    invoke-static {v11, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 144
    aget-object v5, v14, v21

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->slot([BI)I

    move-result v5

    if-ltz v5, :cond_10

    .line 145
    const-string v6, "toss"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v8, "register"

    const/4 v9, 0x2

    if-eqz v6, :cond_8

    .line 146
    move/from16 v6, v21

    const/4 v10, 0x1

    if-eq v6, v10, :cond_7

    const/16 v10, 0x18

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v7

    if-nez v7, :cond_7

    .line 147
    aget-object v7, v14, v6

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    add-int/2addr v5, v9

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v5

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v7

    xor-int/2addr v5, v7

    move/from16 v7, p4

    if-ne v7, v5, :cond_6

    .line 148
    aget-object v4, v14, v6

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move/from16 v6, p3

    invoke-static {v4, v2, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->remove([BIII)V

    const/4 v5, 0x0

    goto/16 :goto_4

    .line 147
    :cond_6
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 146
    :cond_7
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "That item cannot be tossed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 149
    :cond_8
    move/from16 v6, v21

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 150
    const/4 v4, 0x1

    if-ne v6, v4, :cond_e

    .line 151
    const-wide/32 v4, 0x3005008

    const/4 v6, 0x4

    invoke-direct {v0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v6

    .line 152
    cmp-long v4, v6, v19

    if-ltz v4, :cond_d

    const-wide/16 v19, 0x1e00

    add-long v19, v6, v19

    cmp-long v4, v19, v17

    if-gtz v4, :cond_d

    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v10

    const-wide/16 v4, 0x1850

    add-long/2addr v4, v6

    cmp-long v4, v10, v4

    if-nez v4, :cond_d

    .line 153
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    const-wide/16 v10, 0x296

    add-long/2addr v6, v10

    invoke-direct {v0, v6, v7, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v5

    invoke-direct {v4, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;-><init>(J[B)V

    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v5

    .line 155
    if-eqz v5, :cond_a

    const/4 v6, 0x1

    aget-object v6, v14, v6

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->slot([BI)I

    move-result v6

    if-ltz v6, :cond_9

    goto :goto_3

    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Registered item changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 156
    :cond_a
    :goto_3
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    if-ne v5, v2, :cond_b

    const/4 v2, 0x0

    :cond_b
    const/4 v5, 0x0

    invoke-static {v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    .line 157
    nop

    .line 158
    :goto_4
    const/4 v2, 0x0

    invoke-direct {v0, v12, v3, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->commit(Ljava/util/List;ILcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;Z)V

    .line 159
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v1, "Registered item updated."

    goto :goto_5

    :cond_c
    const-string v1, "Tossed the items."

    :goto_5
    return-object v1

    .line 152
    :cond_d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Save layout changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 150
    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Only Key Items can be registered."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 157
    :cond_f
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "This Bag action is unavailable."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 144
    :cond_10
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Item is no longer in the Bag."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 143
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 135
    :cond_12
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private commit(Ljava/util/List;ILcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;Z)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;",
            ">;I",
            "Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->guard()V

    const-wide/32 v0, 0x2024029

    const/4 v2, 0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v0

    if-ne v0, p2, :cond_f

    .line 123
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v2, "Game state changed."

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->at:J

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    array-length v0, v0

    invoke-direct {p0, v4, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 124
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 125
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->changed()Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    .line 126
    :cond_3
    if-eqz p4, :cond_4

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;

    const/16 v4, 0x64

    invoke-direct {v3, v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;II)V

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 127
    :cond_4
    nop

    .line 128
    if-ne v0, p3, :cond_5

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/16 v4, 0x1c

    const/16 v5, 0x50

    invoke-static {v3, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-static {v6, v4, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v3, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_6

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;

    invoke-direct {v3, v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;II)V

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    move v5, v1

    .line 129
    :cond_6
    :goto_2
    nop

    :goto_3
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    array-length v3, v3

    if-ge v5, v3, :cond_2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    aget-byte v3, v3, v5

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    aget-byte v4, v4, v5

    if-ne v3, v4, :cond_7

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    add-int/lit8 v3, v5, 0x1

    :goto_4
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    array-length v4, v4

    if-ge v3, v4, :cond_8

    sub-int v4, v3, v5

    const/16 v6, 0x20

    if-ge v4, v6, :cond_8

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    aget-byte v4, v4, v3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    aget-byte v6, v6, v3

    if-eq v4, v6, :cond_8

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;

    invoke-direct {v4, v0, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;II)V

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v5, v3

    goto :goto_3

    .line 130
    :cond_9
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 131
    :try_start_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->guard()V

    iget-object p4, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->before:[B

    iget-wide v0, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->at:J

    iget-object v3, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->before:[B

    array-length v3, v3

    invoke-direct {p0, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {p4, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p4

    if-eqz p4, :cond_b

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;

    iget-wide v0, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->at:J

    iget-object v3, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->after:[B

    invoke-interface {p4, v0, v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;->write(J[B)V

    iget-object p4, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->after:[B

    iget-wide v0, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->at:J

    iget-object p3, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->after:[B

    array-length p3, p3

    invoke-direct {p0, v0, v1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object p3

    invoke-static {p4, p3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p3

    if-eqz p3, :cond_a

    goto :goto_5

    :cond_a
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "RAM update changed."

    invoke-direct {p2, p3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_6
    throw p2

    :cond_b
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 132
    :cond_c
    nop

    .line 133
    return-void

    .line 132
    :catch_0
    move-exception p2

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;

    iget-wide v0, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->at:J

    iget-object p4, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->after:[B

    array-length p4, p4

    invoke-direct {p0, v0, v1, p4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object p4

    iget-object v0, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->after:[B

    invoke-static {p4, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p4

    if-eqz p4, :cond_d

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;

    iget-wide v0, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->at:J

    iget-object p3, p3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Write;->before:[B

    invoke-interface {p4, v0, v1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;->write(J[B)V

    goto :goto_7

    :cond_e
    throw p2

    .line 122
    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Party changed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private effect(I)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    const/16 v0, 0xd

    if-lt p1, v0, :cond_1

    const/16 v1, 0x8e

    if-gt p1, v1, :cond_1

    .line 86
    sub-int/2addr p1, v0

    int-to-long v0, p1

    const-wide/16 v2, 0x4

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x82528bc

    add-long/2addr v0, v2

    const/4 p1, 0x4

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v0

    .line 87
    const-wide/32 v2, 0x8000000

    cmp-long p1, v0, v2

    if-ltz p1, :cond_0

    const-wide/16 v2, 0x7

    add-long/2addr v2, v0

    const-wide/32 v4, 0x9000000

    cmp-long p1, v2, v4

    if-gtz p1, :cond_0

    .line 88
    const/4 p1, 0x7

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object p1

    return-object p1

    .line 87
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Item effect unavailable."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 85
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This item has no party effect."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private guard()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    const-wide/32 v0, 0x80001bc

    const/16 v2, 0x14

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v0

    .line 36
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v2

    const-wide/32 v4, 0x8254784

    cmp-long v2, v2, v4

    if-nez v2, :cond_6

    const/16 v2, 0xc

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x83db028

    cmp-long v3, v3, v5

    if-nez v3, :cond_6

    const/16 v3, 0x10

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8f44698

    cmp-long v0, v3, v5

    if-nez v0, :cond_6

    .line 37
    const-wide/32 v3, 0x30030f4

    invoke-direct {p0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v2

    const/16 v4, 0x8

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v4

    .line 38
    const-wide/32 v6, 0x80565b5

    cmp-long v0, v2, v6

    const/4 v6, 0x1

    if-nez v0, :cond_0

    const-wide/32 v7, 0x8056a15

    cmp-long v0, v4, v7

    if-nez v0, :cond_0

    move v0, v6

    goto :goto_0

    :cond_0
    move v0, v1

    .line 39
    :goto_0
    const-wide/32 v7, 0x8137ee9

    cmp-long v7, v2, v7

    if-nez v7, :cond_1

    const-wide/32 v7, 0x813817d

    cmp-long v7, v4, v7

    if-nez v7, :cond_1

    move v7, v6

    goto :goto_1

    :cond_1
    move v7, v1

    .line 40
    :goto_1
    const-wide/32 v8, 0x8bff975

    cmp-long v8, v2, v8

    if-nez v8, :cond_2

    const-wide/32 v8, 0x8107efd

    cmp-long v8, v4, v8

    if-nez v8, :cond_2

    move v8, v6

    goto :goto_2

    :cond_2
    move v8, v1

    .line 41
    :goto_2
    const-wide/32 v9, 0x813ce01

    cmp-long v2, v2, v9

    if-nez v2, :cond_3

    const-wide/32 v2, 0x813ce1d

    cmp-long v2, v4, v2

    if-nez v2, :cond_3

    move v1, v6

    .line 42
    :cond_3
    if-nez v0, :cond_5

    if-nez v7, :cond_5

    if-nez v8, :cond_5

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Wait for a stable field or menu page."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 43
    :cond_5
    :goto_3
    return-void

    .line 36
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This Clover cartridge layout is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static half([BI)I
    .locals 1

    .line 30
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static half([BII)V
    .locals 1

    .line 32
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private static healingItem(I)Z
    .locals 1

    .line 82
    const/16 v0, 0xd

    if-lt p0, v0, :cond_0

    const/16 v0, 0x21

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x26

    if-eq p0, v0, :cond_2

    const/16 v0, 0x85

    if-lt p0, v0, :cond_1

    const/16 v0, 0x8e

    if-gt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private pocket(I)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    const-string v0, "Unknown item."

    const/4 v1, 0x1

    if-lt p1, v1, :cond_1

    const/16 v2, 0x3e8

    if-gt p1, v2, :cond_1

    int-to-long v2, p1

    const-wide/16 v4, 0x2c

    mul-long/2addr v2, v4

    const-wide/32 v4, 0x83db028

    add-long/2addr v2, v4

    const/16 v4, 0x2c

    invoke-direct {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v2

    .line 80
    const/16 v3, 0x1a

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v3

    sub-int/2addr v3, v1

    const/16 v1, 0xe

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v1

    if-ne v1, p1, :cond_0

    if-ltz v3, :cond_0

    const/4 p1, 0x5

    if-ge v3, p1, :cond_0

    return v3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 79
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static ppItem(I)Z
    .locals 1

    .line 83
    const/16 v0, 0x22

    if-lt p0, v0, :cond_0

    const/16 v0, 0x25

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x8a

    if-ne p0, v0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private read(JI)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;->read(JI)[B

    move-result-object p1

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Waiting for game RAM."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static remove([BII)V
    .locals 1

    .line 76
    const/4 v0, 0x1

    invoke-static {p0, p1, v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->remove([BIII)V

    return-void
.end method

.method private static remove([BIII)V
    .locals 3

    .line 75
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->slot([BI)I

    move-result p1

    if-ltz p1, :cond_2

    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v1

    xor-int/2addr v1, p3

    const/4 v2, 0x1

    if-lt p2, v2, :cond_1

    if-gt p2, v1, :cond_1

    if-ge p2, v1, :cond_0

    sub-int/2addr v1, p2

    xor-int p1, v1, p3

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    return-void

    :cond_0
    add-int/lit8 p2, p1, 0x4

    array-length v0, p0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x4

    invoke-static {p0, p2, p0, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x4

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x2

    invoke-static {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Item is no longer in the Bag."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static seal([B[B)V
    .locals 19

    .line 65
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v2

    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v5

    xor-long/2addr v5, v2

    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->ORDERS:[[I

    const-wide/16 v8, 0x18

    rem-long/2addr v2, v8

    long-to-int v2, v2

    aget-object v2, v7, v2

    .line 66
    move v3, v1

    move v7, v3

    :goto_0
    if-ge v3, v4, :cond_1

    move v8, v1

    :goto_1
    const/4 v9, 0x3

    if-ge v8, v9, :cond_0

    .line 67
    aget v9, v2, v3

    mul-int/lit8 v9, v9, 0xc

    mul-int/lit8 v10, v8, 0x4

    add-int/2addr v9, v10

    move-object/from16 v11, p1

    invoke-static {v11, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v12

    .line 68
    const-wide/32 v14, 0xffff

    move-object/from16 v16, v2

    and-long v1, v12, v14

    long-to-int v1, v1

    const/16 v2, 0x10

    ushr-long v17, v12, v2

    and-long v14, v17, v14

    long-to-int v2, v14

    add-int/2addr v1, v2

    add-int/2addr v7, v1

    .line 69
    mul-int/lit8 v1, v3, 0xc

    add-int/lit8 v1, v1, 0x20

    add-int/2addr v1, v10

    xor-long/2addr v12, v5

    invoke-static {v0, v1, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BIJ)V

    .line 66
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v16

    const/4 v1, 0x0

    goto :goto_1

    :cond_0
    move-object/from16 v11, p1

    move-object/from16 v16, v2

    add-int/lit8 v3, v3, 0x1

    const/4 v1, 0x0

    goto :goto_0

    .line 71
    :cond_1
    const v1, 0xffff

    and-int/2addr v1, v7

    const/16 v2, 0x1c

    invoke-static {v0, v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    .line 72
    return-void
.end method

.method private static secure([B)[B
    .locals 18

    .line 54
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v2

    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v5

    xor-long/2addr v5, v2

    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->ORDERS:[[I

    const-wide/16 v8, 0x18

    rem-long/2addr v2, v8

    long-to-int v2, v2

    aget-object v2, v7, v2

    .line 55
    const/16 v3, 0x30

    new-array v3, v3, [B

    .line 56
    move v7, v1

    move v8, v7

    :goto_0
    if-ge v7, v4, :cond_1

    move v9, v1

    :goto_1
    const/4 v10, 0x3

    if-ge v9, v10, :cond_0

    .line 57
    mul-int/lit8 v10, v7, 0xc

    add-int/lit8 v10, v10, 0x20

    mul-int/lit8 v11, v9, 0x4

    add-int/2addr v10, v11

    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v12

    xor-long/2addr v12, v5

    .line 58
    const-wide/32 v14, 0xffff

    move-wide/from16 v16, v5

    and-long v4, v12, v14

    long-to-int v4, v4

    const/16 v5, 0x10

    ushr-long v5, v12, v5

    and-long/2addr v5, v14

    long-to-int v5, v5

    add-int/2addr v4, v5

    add-int/2addr v8, v4

    .line 59
    aget v4, v2, v7

    mul-int/lit8 v4, v4, 0xc

    add-int/2addr v4, v11

    invoke-static {v3, v4, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BIJ)V

    .line 56
    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v5, v16

    const/4 v4, 0x4

    goto :goto_1

    :cond_0
    move-wide/from16 v16, v5

    add-int/lit8 v7, v7, 0x1

    const/4 v4, 0x4

    goto :goto_0

    .line 61
    :cond_1
    const v1, 0xffff

    and-int/2addr v1, v8

    const/16 v2, 0x1c

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v0

    if-ne v1, v0, :cond_2

    .line 62
    return-object v3

    .line 61
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party record changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static slot([BI)I
    .locals 2

    .line 74
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v1

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static swap([BIII)V
    .locals 5

    .line 73
    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    add-int v1, p1, v0

    aget-byte v2, p0, v1

    add-int v3, p2, v0

    aget-byte v4, p0, v3

    aput-byte v4, p0, v1

    aput-byte v2, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static u([BI)I
    .locals 0

    .line 29
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private use(IILcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;[B[Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;I)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    move/from16 v0, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/16 v5, 0x56

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v4

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/16 v7, 0x58

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v6

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/16 v8, 0x50

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v9

    long-to-int v7, v9

    .line 92
    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-ne v4, v9, :cond_1e

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ne v6, v9, :cond_1e

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    if-ne v7, v9, :cond_1e

    const/4 v9, 0x1

    if-lt v6, v9, :cond_1e

    if-gt v4, v6, :cond_1e

    .line 93
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->healingItem(I)Z

    move-result v10

    const-string v12, "Item effect unavailable."

    const-string v15, "It has no effect."

    const/4 v8, 0x5

    const/4 v5, 0x3

    const/4 v13, 0x2

    const/4 v14, 0x0

    const/4 v11, 0x4

    if-eqz v10, :cond_11

    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->ppItem(I)Z

    move-result v10

    if-nez v10, :cond_11

    .line 94
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->effect(I)[B

    move-result-object v0

    .line 95
    invoke-static {v0, v14}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v0, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v0, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    and-int/lit8 v1, v1, -0x45

    if-nez v1, :cond_10

    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    and-int/lit8 v1, v1, -0x40

    if-nez v1, :cond_10

    .line 96
    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    const/16 v3, 0x40

    and-int/2addr v1, v3

    if-eqz v1, :cond_0

    move v14, v9

    .line 97
    :cond_0
    if-eqz v14, :cond_1

    if-nez v4, :cond_2

    :cond_1
    if-nez v14, :cond_3

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 98
    :cond_3
    :goto_0
    nop

    .line 99
    invoke-static {v0, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    and-int/2addr v1, v11

    if-eqz v1, :cond_8

    const/4 v1, 0x6

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v1

    if-eqz v14, :cond_5

    const/16 v3, 0xff

    if-ne v1, v3, :cond_4

    goto :goto_1

    :cond_4
    div-int/lit8 v6, v6, 0x2

    invoke-static {v9, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    goto :goto_2

    :cond_5
    const/16 v3, 0xff

    if-ne v1, v3, :cond_6

    :goto_1
    goto :goto_2

    :cond_6
    const/16 v3, 0xfe

    if-ne v1, v3, :cond_7

    div-int/lit8 v1, v6, 0x4

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_7
    add-int/2addr v1, v4

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    goto :goto_2

    :cond_8
    move v6, v4

    .line 100
    :goto_2
    invoke-static {v0, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v0

    .line 101
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_9

    and-int/lit8 v1, v7, -0x8

    goto :goto_3

    :cond_9
    move v1, v7

    :goto_3
    and-int/lit8 v3, v0, 0x10

    if-eqz v3, :cond_a

    and-int/lit16 v1, v1, -0x89

    :cond_a
    and-int/lit8 v3, v0, 0x8

    if-eqz v3, :cond_b

    and-int/lit8 v1, v1, -0x11

    :cond_b
    and-int/lit8 v3, v0, 0x4

    if-eqz v3, :cond_c

    and-int/lit8 v1, v1, -0x21

    :cond_c
    and-int/2addr v0, v13

    if-eqz v0, :cond_d

    and-int/lit8 v1, v1, -0x41

    .line 102
    :cond_d
    if-ne v6, v4, :cond_f

    if-eq v1, v7, :cond_e

    goto :goto_4

    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_f
    :goto_4
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    const/16 v3, 0x56

    invoke-static {v0, v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    int-to-long v1, v1

    const-wide v3, 0xffffffffL

    and-long/2addr v1, v3

    const/16 v3, 0x50

    invoke-static {v0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BIJ)V

    .line 104
    move-object/from16 v5, p0

    goto/16 :goto_9

    .line 95
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 104
    :cond_11
    invoke-static/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->ppItem(I)Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 105
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->effect(I)[B

    move-result-object v2

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v6

    if-nez v6, :cond_1c

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v6

    if-nez v6, :cond_1c

    invoke-static {v2, v13}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v6

    if-nez v6, :cond_1c

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v6

    if-nez v6, :cond_1c

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v6

    if-nez v6, :cond_1c

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v6

    and-int/lit8 v6, v6, -0x19

    if-nez v6, :cond_1c

    .line 106
    if-eqz v4, :cond_1b

    if-ltz v0, :cond_1b

    if-gt v0, v5, :cond_1b

    .line 107
    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v4

    and-int/lit8 v4, v4, 0x10

    if-nez v4, :cond_12

    move v4, v9

    goto :goto_5

    :cond_12
    move v4, v14

    .line 108
    :goto_5
    move v6, v14

    :goto_6
    if-ge v14, v11, :cond_19

    .line 109
    if-nez v4, :cond_13

    if-eq v14, v0, :cond_13

    const/4 v8, 0x6

    const/16 v10, 0xff

    move-object/from16 v5, p0

    goto/16 :goto_8

    .line 110
    :cond_13
    mul-int/lit8 v7, v14, 0x2

    add-int/lit8 v10, v7, 0xc

    invoke-static {v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v10

    if-nez v10, :cond_14

    const/4 v8, 0x6

    const/16 v10, 0xff

    move-object/from16 v5, p0

    goto :goto_8

    .line 111
    :cond_14
    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v12, v12, v14

    const-string v13, "Moves changed."

    if-ne v10, v12, :cond_18

    add-int/lit8 v12, v14, 0x14

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v9

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v8, v8, v14

    if-ne v9, v8, :cond_18

    .line 112
    int-to-long v8, v10

    const-wide/16 v16, 0xc

    mul-long v8, v8, v16

    const-wide/32 v16, 0x8f44698

    add-long v8, v8, v16

    const/16 v10, 0xc

    move-object/from16 v5, p0

    invoke-direct {v5, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v8

    invoke-static {v8, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v8

    const/16 v9, 0x8

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v9

    shr-int v7, v9, v7

    const/4 v9, 0x3

    and-int/2addr v7, v9

    mul-int/2addr v7, v8

    const/4 v10, 0x5

    div-int/2addr v7, v10

    add-int/2addr v7, v8

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v9

    .line 113
    const/4 v10, 0x1

    if-lt v8, v10, :cond_17

    const/16 v10, 0x40

    if-gt v8, v10, :cond_17

    if-gt v9, v7, :cond_17

    .line 114
    const/4 v8, 0x6

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v13

    const/16 v10, 0xff

    if-ne v13, v10, :cond_15

    move v13, v7

    goto :goto_7

    :cond_15
    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v13

    :goto_7
    add-int/2addr v13, v9

    invoke-static {v7, v13}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 115
    if-eq v7, v9, :cond_16

    int-to-byte v6, v7

    aput-byte v6, v3, v12

    const/4 v6, 0x1

    .line 108
    :cond_16
    :goto_8
    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x3

    const/4 v8, 0x5

    const/4 v9, 0x1

    goto/16 :goto_6

    .line 113
    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v13}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 111
    :cond_18
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v13}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_19
    move-object/from16 v5, p0

    if-eqz v6, :cond_1a

    .line 118
    nop

    .line 119
    :goto_9
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->pocket(I)I

    move-result v0

    aget-object v0, p6, v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    move/from16 v1, p1

    move/from16 v2, p7

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->remove([BII)V

    .line 120
    return-void

    .line 117
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v15}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 106
    :cond_1b
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Choose a move."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 105
    :cond_1c
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v12}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 118
    :cond_1d
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Use this item in the game."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 92
    :cond_1e
    move-object/from16 v5, p0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static word([BI)J
    .locals 4

    .line 31
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static word([BIJ)V
    .locals 4

    .line 33
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x4

    if-ge v0, v1, :cond_0

    add-int v1, p1, v0

    mul-int/lit8 v2, v0, 0x8

    ushr-long v2, p2, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p0, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public declared-synchronized apply(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;III)Ljava/lang/String;
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move-object/from16 v4, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v1, p5

    monitor-enter p0

    .line 162
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->guard()V

    const-string v5, "register"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2a

    const-string v5, "toss"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_e

    .line 163
    :cond_0
    const-wide/32 v5, 0x2024029

    const/4 v7, 0x1

    invoke-direct {v9, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v10

    if-lt v10, v7, :cond_29

    const/4 v5, 0x6

    if-gt v10, v5, :cond_29

    if-eqz v4, :cond_29

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ltz v5, :cond_29

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ge v5, v10, :cond_29

    .line 164
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    int-to-long v11, v5

    const-wide/16 v13, 0x64

    mul-long/2addr v11, v13

    const-wide/32 v15, 0x2024284

    add-long/2addr v11, v15

    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    const/16 v5, 0x64

    invoke-direct {v9, v11, v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v7

    invoke-direct {v8, v11, v12, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;-><init>(J[B)V

    .line 165
    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v11

    iget-wide v13, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    cmp-long v7, v11, v13

    if-nez v7, :cond_28

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/4 v11, 0x4

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v12

    iget-wide v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    cmp-long v5, v12, v5

    if-nez v5, :cond_28

    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    const/16 v6, 0x54

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne v5, v6, :cond_28

    .line 166
    iget-object v5, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->secure([B)[B

    move-result-object v12

    .line 167
    const/4 v5, 0x0

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v6

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-ne v6, v5, :cond_27

    const/4 v5, 0x2

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v6

    iget v13, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-ne v6, v13, :cond_27

    .line 168
    iget-boolean v6, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-eqz v6, :cond_2

    const-string v6, "switch"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This action is not available for an Egg."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 169
    :cond_2
    :goto_0
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    const-string v6, "switch"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 171
    if-ltz v1, :cond_4

    if-ge v1, v10, :cond_4

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-eq v1, v2, :cond_4

    .line 172
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    int-to-long v3, v1

    const-wide/16 v5, 0x64

    mul-long/2addr v3, v5

    add-long/2addr v3, v15

    const/16 v1, 0x64

    invoke-direct {v9, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;-><init>(J[B)V

    .line 173
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->secure([B)[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v1

    if-eqz v1, :cond_3

    .line 174
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    iget-object v4, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    const/16 v5, 0x64

    invoke-static {v1, v3, v4, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 175
    iget-object v1, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-static {v1, v3, v4, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 176
    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    move-object/from16 v22, v8

    move/from16 v25, v10

    goto/16 :goto_b

    .line 173
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    :cond_4
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Choose another party member."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :cond_5
    const-string v6, "move"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v14, 0x3

    if-eqz v6, :cond_9

    .line 178
    if-ltz v3, :cond_8

    if-gt v3, v14, :cond_8

    if-ltz v1, :cond_8

    if-gt v1, v14, :cond_8

    if-eq v3, v1, :cond_8

    mul-int/lit8 v2, v3, 0x2

    add-int/lit8 v6, v2, 0xc

    invoke-static {v12, v6}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v15

    if-eqz v15, :cond_8

    mul-int/lit8 v15, v1, 0x2

    add-int/lit8 v7, v15, 0xc

    invoke-static {v12, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v18

    if-eqz v18, :cond_8

    .line 179
    const/4 v14, 0x0

    :goto_1
    if-ge v14, v11, :cond_7

    mul-int/lit8 v16, v14, 0x2

    add-int/lit8 v11, v16, 0xc

    invoke-static {v12, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v11

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v5, v5, v14

    if-ne v11, v5, :cond_6

    add-int/lit8 v5, v14, 0x14

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v5

    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    aget v11, v11, v14

    if-ne v5, v11, :cond_6

    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x2

    const/4 v11, 0x4

    goto :goto_1

    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Moves changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 180
    :cond_7
    const/4 v4, 0x2

    invoke-static {v12, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->swap([BIII)V

    add-int/lit8 v3, v3, 0x14

    add-int/lit8 v1, v1, 0x14

    const/4 v4, 0x1

    invoke-static {v12, v3, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->swap([BIII)V

    .line 181
    const/16 v1, 0x8

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v3

    shr-int v4, v3, v2

    const/4 v5, 0x3

    and-int/2addr v4, v5

    shr-int v6, v3, v15

    and-int/2addr v6, v5

    .line 182
    shl-int v7, v5, v2

    shl-int/2addr v5, v15

    or-int/2addr v5, v7

    not-int v5, v5

    and-int/2addr v3, v5

    shl-int/2addr v4, v15

    or-int/2addr v3, v4

    shl-int v2, v6, v2

    or-int/2addr v2, v3

    int-to-byte v2, v2

    aput-byte v2, v12, v1

    .line 183
    move-object/from16 v22, v8

    move/from16 v25, v10

    goto/16 :goto_b

    .line 178
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Choose two learned moves."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_9
    const-string v1, "give"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v11, 0x5

    const/16 v7, 0x28

    const-wide/32 v5, 0x203988c

    if-nez v1, :cond_13

    const-string v1, "take"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    move-object v11, v8

    goto/16 :goto_5

    .line 201
    :cond_a
    const-string v1, "use"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 202
    invoke-direct {v9, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v1

    new-array v5, v11, [Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    .line 203
    const/4 v6, 0x0

    const/16 v17, 0x0

    :goto_2
    if-ge v6, v11, :cond_10

    .line 204
    mul-int/lit8 v11, v6, 0x8

    move-object/from16 v22, v8

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v7

    add-int/lit8 v14, v11, 0x4

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v14

    .line 205
    sget-object v15, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->CAPACITY:[I

    aget v15, v15, v6

    if-ne v14, v15, :cond_f

    const-wide/32 v23, 0x2000000

    cmp-long v15, v7, v23

    if-ltz v15, :cond_f

    mul-int/lit8 v14, v14, 0x4

    int-to-long v3, v14

    add-long/2addr v3, v7

    const-wide/32 v19, 0x2040000

    cmp-long v3, v3, v19

    if-gtz v3, :cond_f

    add-int/lit8 v3, v11, 0x6

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v3

    if-nez v3, :cond_f

    add-int/lit8 v11, v11, 0x7

    invoke-static {v1, v11}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v3

    if-nez v3, :cond_f

    .line 206
    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    invoke-direct {v9, v7, v8, v14}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v4

    invoke-direct {v3, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;-><init>(J[B)V

    aput-object v3, v5, v6

    aget-object v3, v5, v6

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    const/4 v3, 0x0

    :goto_3
    aget-object v4, v5, v6

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    array-length v4, v4

    if-ge v3, v4, :cond_e

    aget-object v4, v5, v6

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v4

    if-nez v4, :cond_d

    aget-object v4, v5, v6

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    add-int/lit8 v7, v3, 0x2

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v4

    if-eqz v17, :cond_c

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v7, v4, :cond_b

    goto :goto_4

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bag changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    :goto_4
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    :cond_d
    add-int/lit8 v3, v3, 0x4

    goto :goto_3

    .line 203
    :cond_e
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v4, p2

    move/from16 v3, p4

    move-object/from16 v8, v22

    const/16 v7, 0x28

    const/4 v11, 0x5

    goto/16 :goto_2

    .line 205
    :cond_f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bag layout changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_10
    move-object/from16 v22, v8

    if-eqz v17, :cond_11

    const/16 v3, 0x28

    const-wide/32 v6, 0x203988c

    invoke-direct {v9, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 210
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v8

    move-object/from16 v1, p0

    move/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p2

    move-object v7, v5

    move-object/from16 v5, v22

    move-object v6, v12

    move-object/from16 v11, v22

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->use(IILcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;[B[Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;I)V

    .line 211
    move/from16 v25, v10

    move-object/from16 v22, v11

    goto/16 :goto_b

    .line 209
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bag changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 211
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This Clover action is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 183
    :cond_13
    move-object v11, v8

    .line 184
    :goto_5
    const/4 v1, 0x2

    invoke-static {v12, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v3

    .line 185
    const/16 v1, 0x84

    const/16 v4, 0x79

    if-lt v3, v4, :cond_14

    if-le v3, v1, :cond_15

    :cond_14
    if-lt v2, v4, :cond_16

    if-le v2, v1, :cond_15

    goto :goto_6

    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Use the game for Mail."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 186
    :cond_16
    :goto_6
    const/16 v1, 0x28

    const-wide/32 v4, 0x203988c

    invoke-direct {v9, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v6

    const/4 v1, 0x5

    new-array v4, v1, [Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    .line 187
    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_7
    if-ge v5, v1, :cond_1c

    .line 188
    mul-int/lit8 v8, v5, 0x8

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->word([BI)J

    move-result-wide v14

    add-int/lit8 v1, v8, 0x4

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v1

    .line 189
    sget-object v22, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->CAPACITY:[I

    move/from16 v25, v10

    aget v10, v22, v5

    if-ne v1, v10, :cond_1b

    const-wide/32 v23, 0x2000000

    cmp-long v10, v14, v23

    if-ltz v10, :cond_1b

    mul-int/lit8 v1, v1, 0x4

    move-object/from16 v22, v11

    int-to-long v10, v1

    add-long/2addr v10, v14

    const-wide/32 v20, 0x2040000

    cmp-long v10, v10, v20

    if-gtz v10, :cond_1b

    add-int/lit8 v10, v8, 0x6

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v10

    if-nez v10, :cond_1b

    add-int/lit8 v8, v8, 0x7

    invoke-static {v6, v8}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->u([BI)I

    move-result v8

    if-nez v8, :cond_1b

    .line 190
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;

    invoke-direct {v9, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v1

    invoke-direct {v8, v14, v15, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;-><init>(J[B)V

    aput-object v8, v4, v5

    aget-object v1, v4, v5

    invoke-interface {v13, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    const/4 v1, 0x0

    :goto_8
    aget-object v8, v4, v5

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    array-length v8, v8

    if-ge v1, v8, :cond_1a

    aget-object v8, v4, v5

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    invoke-static {v8, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v8

    if-nez v8, :cond_19

    aget-object v8, v4, v5

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->before:[B

    add-int/lit8 v10, v1, 0x2

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BI)I

    move-result v8

    if-eqz v7, :cond_18

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-ne v7, v8, :cond_17

    goto :goto_9

    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bag changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    :goto_9
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :cond_19
    add-int/lit8 v1, v1, 0x4

    goto :goto_8

    .line 187
    :cond_1a
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v11, v22

    move/from16 v10, v25

    const/4 v1, 0x5

    goto/16 :goto_7

    .line 189
    :cond_1b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bag layout changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    :cond_1c
    move/from16 v25, v10

    move-object/from16 v22, v11

    if-eqz v7, :cond_26

    const/16 v1, 0x28

    const-wide/32 v10, 0x203988c

    invoke-direct {v9, v10, v11, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v6, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_26

    .line 194
    const-string v1, "give"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 195
    invoke-direct {v9, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->pocket(I)I

    move-result v1

    const/4 v5, 0x1

    if-eq v1, v5, :cond_1e

    const/4 v5, 0x3

    if-eq v1, v5, :cond_1e

    .line 196
    aget-object v1, v4, v1

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->remove([BII)V

    if-eqz v3, :cond_1d

    invoke-direct {v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->pocket(I)I

    move-result v1

    aget-object v1, v4, v1

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-static {v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->add([BII)V

    :cond_1d
    const/4 v1, 0x2

    invoke-static {v12, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    .line 197
    goto :goto_a

    .line 195
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That item cannot be held."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 198
    :cond_1f
    if-eqz v3, :cond_25

    .line 199
    invoke-direct {v9, v3}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->pocket(I)I

    move-result v1

    aget-object v1, v4, v1

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v1, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->add([BII)V

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v12, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->half([BII)V

    .line 201
    :goto_a
    nop

    .line 212
    :goto_b
    const-string v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    move-object/from16 v1, v22

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;->after:[B

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->seal([B[B)V

    goto :goto_c

    :cond_20
    move-object/from16 v1, v22

    .line 213
    :goto_c
    const-string v2, "switch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    move/from16 v3, v25

    invoke-direct {v9, v13, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->commit(Ljava/util/List;ILcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Change;Z)V

    .line 214
    const-string v1, "switch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    const-string v0, "Party order changed."

    goto :goto_d

    :cond_21
    const-string v1, "move"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v0, "Moves switched."

    goto :goto_d

    :cond_22
    const-string v1, "give"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    const-string v0, "Item was given."

    goto :goto_d

    :cond_23
    const-string v1, "take"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "Item was taken."

    goto :goto_d

    :cond_24
    const-string v0, "Used the item."
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_d
    monitor-exit p0

    return-object v0

    .line 198
    :cond_25
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This Pok\u00e9mon holds no item."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 193
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bag changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_27
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :cond_28
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 163
    :cond_29
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 162
    :cond_2a
    :goto_e
    move/from16 v3, p4

    invoke-direct {v9, v0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->bagAction(Ljava/lang/String;III)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 161
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public close()V
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/CloverRamActions$Memory;->close()V

    return-void
.end method
