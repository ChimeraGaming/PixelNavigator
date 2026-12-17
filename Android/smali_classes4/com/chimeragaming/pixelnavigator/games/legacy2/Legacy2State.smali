.class public final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;
.super Ljava/lang/Object;
.source "Legacy2State.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;
    }
.end annotation


# instance fields
.field private final client:Ljava/lang/Object;

.field private final original:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field private final pair:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private paused:Z

.field private prefetch:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final read:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->prefetch:Ljava/util/Map;

    .line 21
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->client:Ljava/lang/Object;

    .line 22
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v2, Ljava/lang/Object;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->pair:Ljava/lang/reflect/Constructor;

    .line 23
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/util/List;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v1}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "readBatch"

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->read:Ljava/lang/reflect/Method;

    .line 24
    return-void
.end method

.method private batch(Ljava/util/List;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->read:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->client:Ljava/lang/Object;

    const-wide/16 v2, 0x64

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public static decode(JJ[BLjava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ[B",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;)",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;"
        }
    .end annotation

    .line 138
    move-wide/from16 v0, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const/16 v4, 0x124

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v4

    .line 139
    const/4 v6, 0x1

    if-lt v4, v6, :cond_1b

    const/16 v7, 0x80

    if-le v4, v7, :cond_0

    goto/16 :goto_8

    .line 140
    :cond_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 141
    nop

    .line 142
    const/4 v8, 0x0

    move v9, v8

    const/4 v10, 0x0

    :goto_0
    if-ge v9, v4, :cond_19

    .line 143
    mul-int/lit8 v11, v9, 0x4

    add-int/lit16 v11, v11, 0x128

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v13

    .line 144
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [B

    .line 145
    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->ram(J)Z

    move-result v12

    if-eqz v12, :cond_17

    const/16 v12, 0x190

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v12

    if-nez v12, :cond_1

    move/from16 v26, v4

    move v2, v8

    move/from16 v25, v9

    goto/16 :goto_6

    .line 146
    :cond_1
    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v15

    .line 147
    const-wide/32 v17, 0x8025be0

    cmp-long v12, v15, v17

    const/16 v5, 0x14

    const/16 v8, 0x10

    if-nez v12, :cond_7

    .line 148
    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v15

    .line 149
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v23

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v3, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    .line 150
    const/16 v6, 0xc

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->half([BI)I

    move-result v6

    const/16 v19, 0x20

    mul-int/lit8 v6, v6, 0x20

    move/from16 v25, v9

    int-to-long v8, v6

    const-wide/32 v26, 0x6010000

    add-long v8, v8, v26

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 151
    const-wide/32 v8, 0x3000e20

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    const-wide/32 v26, 0x87fd104

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 152
    if-eqz v12, :cond_2

    array-length v2, v12

    move/from16 v26, v4

    const/16 v4, 0x28

    if-lt v2, v4, :cond_3

    const/16 v2, 0x10

    invoke-static {v12, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v4

    if-nez v4, :cond_3

    const/4 v2, 0x0

    goto/16 :goto_6

    :cond_2
    move/from16 v26, v4

    .line 153
    :cond_3
    const/16 v2, 0x8

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v2, 0x200

    invoke-static {v6, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v12, :cond_6

    array-length v2, v12

    const/16 v4, 0x28

    if-lt v2, v4, :cond_6

    .line 154
    const/4 v2, 0x4

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v2, 0x400

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 155
    :cond_4
    const/4 v2, 0x0

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->half([BI)I

    move-result v4

    const/16 v12, 0x10

    sub-int/2addr v4, v12

    const/4 v12, 0x2

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->half([BI)I

    move-result v5

    const/16 v12, 0x8

    sub-int/2addr v5, v12

    invoke-static {v8, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v8

    and-int/lit16 v2, v8, 0xff

    const/4 v8, 0x4

    mul-int/2addr v2, v8

    invoke-static {v9, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v2

    shr-int/lit8 v2, v2, 0xe

    add-int/2addr v5, v2

    .line 156
    const/16 v2, -0x80

    if-lt v4, v2, :cond_5

    if-lt v5, v2, :cond_5

    const/16 v2, 0x2000

    if-gt v4, v2, :cond_5

    if-gt v5, v2, :cond_5

    .line 157
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    int-to-float v4, v4

    int-to-float v5, v5

    const/4 v8, 0x4

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v8

    int-to-float v8, v8

    const/16 v22, 0x0

    const/16 v19, 0x0

    move-object v12, v2

    move/from16 v17, v4

    move/from16 v18, v5

    move-object/from16 v20, v6

    move/from16 v21, v8

    invoke-direct/range {v12 .. v22}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ[BFLcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$1;)V

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto/16 :goto_6

    .line 156
    :cond_5
    const/4 v2, 0x0

    goto/16 :goto_6

    .line 154
    :cond_6
    :goto_1
    const/4 v0, 0x0

    return-object v0

    .line 160
    :cond_7
    move/from16 v26, v4

    move/from16 v25, v9

    const-wide/32 v8, 0x8025720

    cmp-long v2, v15, v8

    const/16 v4, 0x24

    const/16 v6, 0x1c

    const/16 v8, 0x18

    const/high16 v9, 0x46000000    # 8192.0f

    const/16 v12, 0x100

    const/high16 v27, -0x3d000000    # -128.0f

    if-nez v2, :cond_c

    .line 161
    const/16 v2, 0xc

    aget-byte v2, v11, v2

    and-int/lit16 v2, v2, 0xff

    if-nez v2, :cond_8

    const/4 v2, 0x0

    goto/16 :goto_6

    .line 162
    :cond_8
    const/16 v2, 0x28

    invoke-static {v11, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 163
    if-eqz v2, :cond_b

    array-length v11, v2

    const/16 v15, 0x30

    if-lt v11, v15, :cond_b

    const/4 v11, 0x0

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v15

    if-eqz v15, :cond_b

    const/16 v15, 0x10

    invoke-static {v2, v15}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v15

    if-nez v15, :cond_9

    move v2, v11

    goto/16 :goto_6

    .line 164
    :cond_9
    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v15

    .line 165
    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v5

    int-to-float v5, v5

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v6

    int-to-float v6, v6

    .line 166
    const/16 v8, 0x20

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v8

    float-to-int v11, v5

    sub-int/2addr v8, v11

    invoke-static {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v2

    float-to-int v4, v6

    sub-int/2addr v2, v4

    .line 167
    invoke-static/range {v15 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v4

    if-eqz v4, :cond_a

    cmpl-float v4, v5, v27

    if-ltz v4, :cond_a

    cmpl-float v4, v6, v27

    if-ltz v4, :cond_a

    cmpg-float v4, v5, v9

    if-gtz v4, :cond_a

    cmpg-float v4, v6, v9

    if-gtz v4, :cond_a

    if-lez v8, :cond_a

    if-gt v8, v12, :cond_a

    if-lez v2, :cond_a

    if-gt v2, v12, :cond_a

    .line 168
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    const/16 v19, 0x0

    move-object v12, v2

    move/from16 v17, v5

    move/from16 v18, v6

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ)V

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    goto/16 :goto_6

    .line 167
    :cond_a
    const/4 v2, 0x0

    goto/16 :goto_6

    .line 163
    :cond_b
    const/4 v2, 0x0

    goto/16 :goto_6

    .line 173
    :cond_c
    const/4 v2, 0x0

    const-wide/32 v28, 0x8025974

    cmp-long v18, v15, v28

    const-wide/32 v28, 0x8024230

    if-eqz v18, :cond_15

    const-wide/32 v30, 0x8024ee4

    cmp-long v18, v15, v30

    if-eqz v18, :cond_15

    cmp-long v18, v15, v28

    if-eqz v18, :cond_15

    const-wide/32 v30, 0x85c0814

    cmp-long v18, v0, v30

    if-nez v18, :cond_d

    const-wide/32 v30, 0x8025e5c

    cmp-long v22, v15, v30

    if-eqz v22, :cond_15

    const-wide/32 v30, 0x8025fb8

    cmp-long v22, v15, v30

    if-nez v22, :cond_d

    goto/16 :goto_5

    .line 187
    :cond_d
    if-nez v18, :cond_e

    cmp-long v4, v13, p2

    if-eqz v4, :cond_e

    goto/16 :goto_6

    .line 188
    :cond_e
    const/16 v4, 0x3c

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v4

    .line 189
    const/16 v6, 0x158

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v6

    int-to-float v6, v6

    const/high16 v8, 0x43800000    # 256.0f

    div-float/2addr v6, v8

    const/16 v12, 0x15c

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v12

    int-to-float v12, v12

    div-float v18, v12, v8

    .line 190
    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v8

    if-eqz v8, :cond_18

    cmpg-float v8, v6, v27

    if-ltz v8, :cond_18

    cmpg-float v8, v18, v27

    if-ltz v8, :cond_18

    cmpl-float v8, v6, v9

    if-gtz v8, :cond_18

    cmpl-float v8, v18, v9

    if-lez v8, :cond_f

    goto/16 :goto_6

    .line 191
    :cond_f
    nop

    .line 192
    const-wide/32 v8, 0x80252a4

    cmp-long v8, v15, v8

    if-nez v8, :cond_13

    .line 193
    const/16 v8, 0x180

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    .line 194
    const/16 v9, 0x8

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v9

    if-nez v9, :cond_10

    const/4 v0, 0x0

    return-object v0

    .line 195
    :cond_10
    const/4 v9, 0x4

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v8

    const/16 v9, 0x188

    invoke-static {v11, v9}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v9

    .line 196
    if-lez v8, :cond_12

    const v11, 0x989680

    if-gt v8, v11, :cond_12

    if-ltz v9, :cond_12

    if-le v9, v8, :cond_11

    goto :goto_2

    :cond_11
    move/from16 v23, v8

    move/from16 v22, v9

    goto :goto_3

    :cond_12
    :goto_2
    const/4 v0, 0x0

    return-object v0

    .line 192
    :cond_13
    const/4 v8, -0x1

    move/from16 v23, v2

    move/from16 v22, v8

    .line 198
    :goto_3
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    cmp-long v9, v13, p2

    if-nez v9, :cond_14

    const/16 v19, 0x1

    goto :goto_4

    :cond_14
    move/from16 v19, v2

    :goto_4
    const/high16 v21, 0x7fc00000    # Float.NaN

    const/16 v24, 0x0

    const/16 v20, 0x0

    move-object v12, v8

    move-wide v15, v4

    move/from16 v17, v6

    invoke-direct/range {v12 .. v24}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ[BFIILcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$1;)V

    .line 199
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    iget-boolean v4, v8, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;->player:Z

    if-eqz v4, :cond_18

    move-object v10, v8

    goto :goto_6

    .line 177
    :cond_15
    :goto_5
    cmp-long v9, v15, v28

    if-eqz v9, :cond_16

    const/16 v9, 0x10

    invoke-static {v11, v9}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v9

    if-nez v9, :cond_16

    goto :goto_6

    .line 178
    :cond_16
    invoke-static {v11, v5}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v15

    .line 179
    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v5

    invoke-static {v11, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v6

    .line 180
    const/16 v8, 0x20

    invoke-static {v11, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v8

    sub-int/2addr v8, v5

    invoke-static {v11, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v4

    sub-int/2addr v4, v6

    .line 181
    invoke-static/range {v15 .. v16}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v9

    if-eqz v9, :cond_18

    const/16 v9, -0x80

    if-lt v5, v9, :cond_18

    if-lt v6, v9, :cond_18

    const/16 v9, 0x2000

    if-gt v5, v9, :cond_18

    if-gt v6, v9, :cond_18

    if-lez v8, :cond_18

    if-gt v8, v12, :cond_18

    if-lez v4, :cond_18

    if-gt v4, v12, :cond_18

    .line 182
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    int-to-float v5, v5

    int-to-float v6, v6

    const/16 v19, 0x0

    move-object v12, v4

    move/from16 v17, v5

    move/from16 v18, v6

    invoke-direct/range {v12 .. v19}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;-><init>(JJFFZ)V

    invoke-interface {v7, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 145
    :cond_17
    move/from16 v26, v4

    move v2, v8

    move/from16 v25, v9

    .line 142
    :cond_18
    :goto_6
    add-int/lit8 v9, v25, 0x1

    move v8, v2

    move/from16 v4, v26

    const/4 v6, 0x1

    move-object/from16 v2, p4

    goto/16 :goto_0

    .line 202
    :cond_19
    if-nez v10, :cond_1a

    const/4 v5, 0x0

    goto :goto_7

    :cond_1a
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    invoke-direct {v5, v0, v1, v10, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;-><init>(JLcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;Ljava/util/List;)V

    :goto_7
    return-object v5

    .line 139
    :cond_1b
    :goto_8
    const/4 v0, 0x0

    return-object v0
.end method

.method private static half([BI)I
    .locals 1

    .line 211
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static integer([BI)I
    .locals 2

    .line 207
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static ram(J)Z
    .locals 2

    .line 204
    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x203fe70

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    const-wide/16 v0, 0x3

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private request(Ljava/util/List;JI)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;JI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->pair:Ljava/lang/reflect/Constructor;

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    return-void
.end method

.method private reuse(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JI)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;JI)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 35
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-interface {p2, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [B

    .line 37
    if-eqz p4, :cond_0

    array-length p4, p4

    if-lt p4, p7, :cond_0

    return-void

    .line 38
    :cond_0
    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    .line 39
    invoke-static {p3, p7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result p4

    if-eqz p4, :cond_1

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 40
    :cond_1
    invoke-direct {p0, p1, p5, p6, p7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 41
    :goto_0
    return-void
.end method

.method private static rom(J)Z
    .locals 2

    .line 205
    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0x8800000

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    const-wide/16 v0, 0x3

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static unsigned([BI)J
    .locals 2

    .line 210
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result p0

    int-to-long p0, p0

    const-wide v0, 0xffffffffL

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static valid([BI)Z
    .locals 0

    .line 32
    if-eqz p0, :cond_0

    array-length p0, p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public isPaused()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->paused:Z

    return v0
.end method

.method public read()Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;
    .locals 31

    .line 43
    move-object/from16 v9, p0

    const/4 v0, 0x0

    iput-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->paused:Z

    .line 45
    const/4 v10, 0x0

    :try_start_0
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 46
    const/16 v1, 0x1e

    const-wide/32 v2, 0x80000a0

    invoke-direct {v9, v11, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 47
    const/16 v4, 0x340

    const-wide/32 v5, 0x3001000

    invoke-direct {v9, v11, v5, v6, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 48
    const-wide/32 v7, 0x3001fa8

    const/4 v12, 0x4

    invoke-direct {v9, v11, v7, v8, v12}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 51
    iget-object v13, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->prefetch:Ljava/util/Map;

    invoke-interface {v13}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_0

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    move-object/from16 v17, v13

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-direct {v9, v11, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    move-object/from16 v13, v17

    const/4 v12, 0x4

    goto :goto_0

    .line 52
    :cond_0
    invoke-direct {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v12

    .line 53
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v12, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v12, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v13, v3

    check-cast v13, [B

    .line 54
    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-static {v13, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_27

    new-instance v1, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/16 v14, 0x10

    invoke-direct {v1, v2, v0, v14, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v3, "DBZLGCYGOKU2ALFE"

    .line 55
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27

    const/16 v1, 0x12

    aget-byte v1, v2, v1

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0x96

    if-ne v1, v3, :cond_27

    const/16 v1, 0x1c

    aget-byte v1, v2, v1

    if-eqz v1, :cond_1

    goto/16 :goto_11

    .line 57
    :cond_1
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v12, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 58
    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v3

    if-nez v3, :cond_2

    return-object v10

    .line 60
    :cond_2
    const/16 v2, 0xe0

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v17

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v19

    .line 61
    const/16 v1, 0x124

    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v15

    .line 64
    const-wide/32 v1, 0x8673804

    cmp-long v1, v17, v1

    const/16 v2, 0x44

    const/16 v3, 0x254

    const-wide/32 v4, 0x30010e0

    const/4 v6, 0x1

    if-nez v1, :cond_4

    if-nez v15, :cond_4

    const-wide/16 v21, 0x0

    cmp-long v1, v19, v21

    if-nez v1, :cond_4

    .line 65
    invoke-interface {v11}, Ljava/util/List;->clear()V

    invoke-direct {v9, v11, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    const/4 v1, 0x4

    invoke-direct {v9, v11, v7, v8, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 66
    invoke-direct {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 67
    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_3

    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v7

    cmp-long v3, v7, v17

    if-nez v3, :cond_3

    .line 68
    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v1

    cmp-long v1, v1, v21

    if-nez v1, :cond_3

    move v0, v6

    goto :goto_1

    :cond_3
    nop

    :goto_1
    iput-boolean v0, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->paused:Z

    .line 69
    return-object v10

    .line 71
    :cond_4
    invoke-static/range {v17 .. v18}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-static/range {v19 .. v20}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->ram(J)Z

    move-result v1

    if-eqz v1, :cond_26

    if-lt v15, v6, :cond_26

    const/16 v1, 0x80

    if-le v15, v1, :cond_5

    goto/16 :goto_10

    .line 72
    :cond_5
    invoke-interface {v11}, Ljava/util/List;->clear()V

    .line 73
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    invoke-direct {v9, v11, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 75
    const/4 v6, 0x4

    invoke-direct {v9, v11, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 76
    move v6, v0

    :goto_2
    const/16 v14, 0x190

    if-ge v6, v15, :cond_7

    .line 77
    mul-int/lit8 v10, v6, 0x4

    add-int/lit16 v10, v10, 0x128

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v7

    .line 78
    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->ram(J)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-direct {v9, v11, v7, v8, v14}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 76
    :cond_6
    add-int/lit8 v6, v6, 0x1

    const-wide/32 v7, 0x3001fa8

    const/4 v10, 0x0

    const/16 v14, 0x10

    goto :goto_2

    .line 80
    :cond_7
    invoke-direct {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v10

    .line 81
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v10, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 82
    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v5

    cmp-long v3, v5, v17

    if-nez v3, :cond_25

    .line 83
    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v2

    if-ne v2, v15, :cond_25

    .line 84
    const-wide/32 v2, 0x3001fa8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v10, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 85
    const-wide/32 v2, 0x3001fa8

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v2

    cmp-long v2, v2, v19

    if-eqz v2, :cond_8

    goto/16 :goto_f

    .line 86
    :cond_8
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 87
    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v5

    const-wide/32 v7, 0x8025604

    cmp-long v3, v5, v7

    if-eqz v3, :cond_9

    const-wide/32 v5, 0x85c0814

    cmp-long v3, v17, v5

    if-nez v3, :cond_24

    .line 88
    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v2

    const-wide/32 v5, 0x8025f28

    cmp-long v2, v2, v5

    if-eqz v2, :cond_9

    goto/16 :goto_e

    .line 89
    :cond_9
    move v2, v0

    :goto_3
    if-ge v2, v15, :cond_b

    .line 90
    mul-int/lit8 v3, v2, 0x4

    add-int/lit16 v5, v3, 0x128

    invoke-static {v13, v5}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v5

    add-int/lit8 v3, v3, 0x48

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v7

    cmp-long v3, v5, v7

    if-eqz v3, :cond_a

    const/4 v1, 0x0

    return-object v1

    .line 89
    :cond_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 91
    :cond_b
    invoke-interface {v11}, Ljava/util/List;->clear()V

    .line 92
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 93
    nop

    .line 94
    move v6, v0

    move/from16 v16, v6

    :goto_4
    const/16 v7, 0x8

    if-ge v6, v15, :cond_1a

    .line 95
    mul-int/lit8 v2, v6, 0x4

    add-int/lit16 v2, v2, 0x128

    invoke-static {v13, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, [B

    .line 96
    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v2

    const-wide/32 v23, 0x80252a4

    cmp-long v2, v2, v23

    if-nez v2, :cond_f

    .line 99
    const/16 v2, 0x180

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v2

    .line 100
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v4

    if-eqz v4, :cond_e

    const-wide/32 v23, 0x87ffff8

    cmp-long v4, v2, v23

    if-lez v4, :cond_c

    goto :goto_5

    .line 101
    :cond_c
    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-interface {v10, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 102
    :cond_d
    invoke-direct {v9, v11, v2, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    goto :goto_6

    .line 100
    :cond_e
    :goto_5
    const/4 v1, 0x0

    return-object v1

    .line 104
    :cond_f
    :goto_6
    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v0

    const/16 v4, 0x28

    const/16 v3, 0xc

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v24

    const-wide/32 v26, 0x8025720

    cmp-long v0, v24, v26

    if-nez v0, :cond_11

    aget-byte v0, v5, v3

    and-int/lit16 v0, v0, 0xff

    if-lez v0, :cond_11

    .line 105
    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v24

    .line 106
    invoke-static/range {v24 .. v25}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->ram(J)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0x30

    move-object v2, v1

    move-object/from16 v1, p0

    move-object v14, v2

    move-object v2, v11

    move-object v3, v10

    move-object v4, v12

    move-object/from16 v28, v5

    move-object v5, v8

    move/from16 v29, v6

    move/from16 v27, v15

    const/16 v21, 0x1

    move v15, v7

    move-wide/from16 v6, v24

    move-object/from16 v30, v8

    move v8, v0

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->reuse(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JI)V

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_10
    move-object v14, v1

    move-object/from16 v28, v5

    move/from16 v29, v6

    move-object/from16 v30, v8

    move/from16 v27, v15

    const/16 v21, 0x1

    move v15, v7

    goto :goto_7

    .line 104
    :cond_11
    move-object v14, v1

    move-object/from16 v28, v5

    move/from16 v29, v6

    move-object/from16 v30, v8

    move/from16 v27, v15

    const/16 v21, 0x1

    move v15, v7

    .line 108
    :goto_7
    move-object/from16 v2, v28

    const/16 v0, 0x190

    invoke-static {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v8, 0x0

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8025be0

    cmp-long v1, v3, v5

    if-nez v1, :cond_18

    .line 109
    const/16 v1, 0x14

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v3

    const/16 v1, 0x10

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->unsigned([BI)J

    move-result-wide v6

    .line 110
    const/16 v1, 0xc

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->half([BI)I

    move-result v5

    .line 111
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->ram(J)Z

    move-result v1

    if-eqz v1, :cond_17

    const/16 v1, 0x3f0

    if-le v5, v1, :cond_12

    move/from16 v22, v8

    const/16 v0, 0x10

    goto/16 :goto_a

    .line 112
    :cond_12
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 113
    if-eqz v1, :cond_13

    array-length v2, v1

    const/16 v0, 0x28

    if-lt v2, v0, :cond_13

    const/16 v0, 0x10

    invoke-static {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->integer([BI)I

    move-result v1

    if-nez v1, :cond_14

    move/from16 v22, v8

    goto/16 :goto_a

    :cond_13
    const/16 v0, 0x10

    .line 114
    :cond_14
    nop

    .line 115
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-interface {v10, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 116
    :cond_15
    invoke-direct {v9, v11, v3, v4, v15}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    .line 117
    :goto_8
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    const/16 v15, 0x30

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v3, v10

    move-object v4, v12

    move/from16 v16, v5

    move-object/from16 v5, v30

    move/from16 v22, v8

    move v8, v15

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->reuse(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JI)V

    goto :goto_9

    :cond_16
    move/from16 v16, v5

    move/from16 v22, v8

    .line 118
    :goto_9
    mul-int/lit8 v5, v16, 0x20

    int-to-long v1, v5

    const-wide/32 v3, 0x6010000

    add-long v6, v1, v3

    const/16 v8, 0x200

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v3, v10

    move-object v4, v12

    move-object/from16 v5, v30

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->reuse(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JI)V

    move/from16 v16, v21

    goto :goto_a

    .line 111
    :cond_17
    move/from16 v22, v8

    const/16 v0, 0x10

    goto :goto_a

    .line 108
    :cond_18
    move/from16 v22, v8

    const/16 v0, 0x10

    goto :goto_a

    :cond_19
    const/16 v0, 0x10

    const/16 v22, 0x0

    .line 94
    :goto_a
    add-int/lit8 v6, v29, 0x1

    move-object v1, v14

    move/from16 v0, v22

    move/from16 v15, v27

    move-object/from16 v8, v30

    const/16 v14, 0x190

    goto/16 :goto_4

    .line 121
    :cond_1a
    move-object v14, v1

    move v15, v7

    move-object/from16 v30, v8

    const/16 v0, 0x400

    const-wide/32 v6, 0x87fd104

    if-eqz v16, :cond_1c

    .line 122
    const-wide/32 v21, 0x3000e20

    const/4 v8, 0x4

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v3, v10

    move-object v4, v12

    move-object/from16 v5, v30

    move-wide/from16 v23, v6

    move-wide/from16 v6, v21

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->reuse(Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;JI)V

    .line 123
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-interface {v10, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-wide/from16 v1, v23

    goto :goto_b

    .line 124
    :cond_1b
    move-wide/from16 v1, v23

    invoke-direct {v9, v11, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->request(Ljava/util/List;JI)V

    goto :goto_b

    .line 121
    :cond_1c
    move-wide v1, v6

    .line 126
    :goto_b
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_20

    .line 127
    invoke-direct {v9, v11}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->batch(Ljava/util/List;)Ljava/util/Map;

    move-result-object v3

    .line 128
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1d
    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 129
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->rom(J)Z

    move-result v6

    if-eqz v6, :cond_1d

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v7, v1

    if-nez v7, :cond_1e

    move v7, v0

    goto :goto_d

    :cond_1e
    move v7, v15

    :goto_d
    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->valid([BI)Z

    move-result v6

    if-eqz v6, :cond_1d

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->original:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    .line 130
    :cond_1f
    invoke-interface {v10, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 132
    :cond_20
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v10, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_22

    array-length v1, v1

    const/16 v2, 0x30

    if-ge v1, v2, :cond_21

    :cond_22
    const/4 v1, 0x0

    return-object v1

    .line 133
    :cond_23
    move-object/from16 v0, v30

    iput-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->prefetch:Ljava/util/Map;

    .line 134
    move-object/from16 v21, v13

    move-object/from16 v22, v10

    invoke-static/range {v17 .. v22}, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;->decode(JJ[BLjava/util/Map;)Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 88
    :cond_24
    :goto_e
    const/4 v1, 0x0

    return-object v1

    .line 85
    :cond_25
    :goto_f
    const/4 v1, 0x0

    return-object v1

    .line 71
    :cond_26
    :goto_10
    const/4 v1, 0x0

    return-object v1

    .line 56
    :cond_27
    :goto_11
    const/4 v1, 0x0

    return-object v1

    .line 135
    :catch_0
    move-exception v0

    const/4 v1, 0x0

    return-object v1
.end method
