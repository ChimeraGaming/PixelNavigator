.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;
.super Ljava/lang/Object;
.source "Bof3NativeBattle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;
    }
.end annotation


# static fields
.field private static final ACTOR_STATS:I = 0x74

.field private static final ACTOR_STRIDE:I = 0x140

.field public static final ENEMY_ACTORS:J = 0x1eb630L

.field public static final ENEMY_STATS:J = 0x1eb6a4L

.field private static final ENEMY_STRIDE:I = 0x118

.field private static final NAMES:[Ljava/lang/String;

.field public static final PARTY_ACTORS:J = 0x145e90L

.field public static final PARTY_COUNT:J = 0x146254L

.field public static final SCENE_MODE:J = 0x143b90L

.field public static volatile snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 20
    const-string v5, "Momo"

    const-string v6, "Peco"

    const-string v0, "Ryu"

    const-string v1, "Nina"

    const-string v2, "Garr"

    const-string v3, "Teepo"

    const-string v4, "Rei"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000([BI)I
    .locals 0

    .line 14
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->s32([BI)I

    move-result p0

    return p0
.end method

.method static synthetic access$100([BI)I
    .locals 0

    .line 14
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result p0

    return p0
.end method

.method private static ascii([BII)Ljava/lang/String;
    .locals 6

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 177
    move v1, p1

    :goto_0
    add-int v2, p1, p2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_2

    aget-byte v2, p0, v1

    if-eqz v2, :cond_2

    .line 178
    aget-byte v2, p0, v1

    const/16 v4, 0xff

    and-int/2addr v2, v4

    .line 179
    const/16 v5, 0x20

    if-ne v2, v4, :cond_0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 180
    :cond_0
    if-lt v2, v5, :cond_1

    const/16 v4, 0x7f

    if-ge v2, v4, :cond_1

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 177
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 181
    :cond_1
    return-object v3

    .line 183
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 184
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move-object v3, p0

    :goto_2
    return-object v3
.end method

.method public static experienceEach(II)I
    .locals 4

    .line 141
    if-lez p1, :cond_0

    const-wide/16 v0, 0x0

    int-to-long v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    int-to-long p0, p1

    add-long/2addr v0, p0

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    div-long/2addr v0, p0

    long-to-int p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static inBattle([B)Z
    .locals 3

    .line 119
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result p0

    const/4 v1, 0x5

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static party([BI)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;",
            ">;"
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 124
    if-eqz p0, :cond_6

    array-length v1, p0

    const/16 v2, 0x3c0

    if-ne v1, v2, :cond_6

    const/4 v1, 0x1

    if-lt p1, v1, :cond_6

    const/4 v2, 0x3

    if-le p1, v2, :cond_0

    goto :goto_2

    .line 125
    :cond_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 126
    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_5

    .line 127
    mul-int/lit16 v4, v3, 0x140

    .line 128
    aget-byte v5, p0, v4

    and-int/2addr v5, v1

    if-nez v5, :cond_1

    goto :goto_1

    .line 129
    :cond_1
    add-int/lit8 v4, v4, 0x74

    .line 130
    add-int/lit8 v5, v4, 0x5

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v4, 0x6

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    .line 131
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->NAMES:[Ljava/lang/String;

    array-length v7, v7

    if-ge v5, v7, :cond_4

    if-lt v6, v1, :cond_4

    const/16 v7, 0x63

    if-gt v6, v7, :cond_4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_1

    .line 132
    :cond_2
    const/4 v7, 0x5

    invoke-static {p0, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->ascii([BII)Ljava/lang/String;

    move-result-object v4

    .line 133
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->NAMES:[Ljava/lang/String;

    aget-object v7, v7, v5

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    .line 134
    :cond_3
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->NAMES:[Ljava/lang/String;

    aget-object v5, v7, v5

    invoke-direct {v4, v3, v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;-><init>(ILjava/lang/String;I)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 136
    :cond_5
    return-object v0

    .line 124
    :cond_6
    :goto_2
    return-object v0
.end method

.method public static read(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 33

    .line 30
    move-object/from16 v1, p0

    const-string v2, "readBatch"

    const/4 v3, 0x0

    :try_start_0
    const-string v4, "kotlin.Pair"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-class v5, Ljava/lang/Object;

    const-class v6, Ljava/lang/Object;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    .line 31
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/util/List;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v6, v7}, [Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 32
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 33
    const-wide/32 v7, 0x143b90

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v9, v11}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/32 v11, 0x3b800

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v13, 0xc

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v14}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 34
    const-wide/32 v14, 0x143f00

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v13, 0x4

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v14}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    const-wide/32 v14, 0x146888

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v14, 0x1430

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v14}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 36
    const-wide/32 v14, 0x144e88

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v14, 0x120

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v14}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    const-wide/32 v14, 0x146870

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v14, 0x1

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    const-wide/32 v16, 0x15933b

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    const-wide/32 v16, 0x1492e8

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v15, 0x12

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    const-wide/32 v16, 0x143e6c

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 41
    const-wide/16 v16, 0x2bc

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    sget-wide v16, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->randomAddress:J

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v9, v15}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    const-wide/32 v16, 0x145e90

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v15, 0x3c0

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v14}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->bankAddresses()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    const/16 v15, 0x40

    if-eqz v14, :cond_0

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    int-to-long v13, v14

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v4, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v13, 0x4

    const/16 v15, 0x3c0

    goto :goto_0

    .line 45
    :cond_0
    const-wide/16 v13, 0xfa

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    filled-new-array {v6, v9}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 46
    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->update(Ljava/util/Map;)V

    .line 47
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->inBattle([B)Z

    move-result v6

    if-nez v6, :cond_1

    sput-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    return-object v3

    .line 48
    :cond_1
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 49
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 50
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    const-wide/32 v9, 0x1462f0

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v18, 0x4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v9}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v9, 0x3c0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v3, v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    const-wide/32 v9, 0x1eb630

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/16 v9, 0x690

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v3, v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    const-wide/32 v19, 0x14632c

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v10, 0x4

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v3, v9}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    const-wide/32 v9, 0x143f00

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v9, 0x4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v3, v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    const/4 v3, 0x3

    new-array v9, v3, [J

    .line 57
    if-eqz v5, :cond_4

    array-length v10, v5

    const/16 v7, 0xc

    if-ne v10, v7, :cond_4

    .line 58
    const/4 v7, 0x0

    :goto_1
    if-ge v7, v3, :cond_3

    .line 59
    mul-int/lit8 v8, v7, 0x4

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->s32([BI)I

    move-result v8

    int-to-long v13, v8

    const-wide v25, 0xffffffffL

    and-long v13, v13, v25

    .line 60
    const-wide/16 v25, 0xc

    cmp-long v8, v13, v25

    if-ltz v8, :cond_2

    const-wide/32 v25, 0x80000

    cmp-long v8, v13, v25

    if-gez v8, :cond_2

    add-long/2addr v13, v11

    aput-wide v13, v9, v7

    aget-wide v13, v9, v7

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v8, v10}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    :cond_2
    add-int/lit8 v7, v7, 0x1

    const-wide/16 v13, 0xfa

    goto :goto_1

    .line 62
    :cond_3
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/16 v8, 0xc

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    :cond_4
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-class v7, Ljava/util/List;

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v7, v8}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v4, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 65
    const-wide/16 v7, 0xfa

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v6, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 66
    const-wide/32 v6, 0x143b90

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->inBattle([B)Z

    move-result v2

    if-nez v2, :cond_5

    const/4 v1, 0x0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    return-object v1

    .line 67
    :cond_5
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 68
    const-wide/32 v6, 0x1eb630

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 69
    const-wide/32 v6, 0x1462f0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 70
    if-eqz v2, :cond_16

    array-length v7, v2

    const/16 v8, 0x3c0

    if-ne v7, v8, :cond_16

    if-eqz v4, :cond_16

    array-length v7, v4

    const/16 v8, 0x690

    if-ne v7, v8, :cond_16

    if-eqz v6, :cond_16

    array-length v7, v6

    const/4 v10, 0x4

    if-eq v7, v10, :cond_6

    goto/16 :goto_b

    .line 72
    :cond_6
    new-array v7, v8, [B

    .line 73
    const/4 v8, 0x0

    :goto_2
    const/4 v10, 0x6

    if-ge v8, v10, :cond_7

    mul-int/lit16 v10, v8, 0x118

    add-int/lit8 v13, v10, 0x74

    const/16 v14, 0xa4

    invoke-static {v4, v13, v7, v10, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 75
    :cond_7
    const-string v8, "com.chimeragaming.pixelnavigator.games.breathoffireiii."

    .line 76
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "BreathOfFireIIILivePartyMember"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v13

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v14, v15, v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 77
    invoke-virtual {v13, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 78
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 79
    const/4 v14, 0x0

    aget-byte v15, v6, v14

    and-int/lit16 v14, v15, 0xff

    invoke-static {v2, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->party([BI)Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;

    .line 80
    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->slot:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v12, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->name:Ljava/lang/String;

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Member;->level:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v11, v12, v15}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-wide/32 v11, 0x3b800

    goto :goto_3

    .line 81
    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v11, "BreathOfFireIIILiveEnemy"

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sget-object v21, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v22, Ljava/lang/String;

    sget-object v23, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v24, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v25, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v26, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v27, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v28, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v29, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v30, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v31, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v32, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v21 .. v32}, [Ljava/lang/Class;

    move-result-object v11

    .line 82
    invoke-virtual {v3, v11}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 84
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 85
    const/4 v12, 0x0

    :goto_4
    if-ge v12, v10, :cond_c

    .line 86
    mul-int/lit16 v14, v12, 0x118

    .line 87
    aget-byte v15, v4, v14

    const/16 v17, 0x1

    and-int/lit8 v15, v15, 0x1

    if-nez v15, :cond_9

    goto/16 :goto_5

    .line 88
    :cond_9
    const/16 v15, 0x8

    invoke-static {v7, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->ascii([BII)Ljava/lang/String;

    move-result-object v22

    .line 89
    add-int/lit8 v15, v14, 0x20

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v15

    add-int/lit8 v10, v14, 0x2c

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    .line 90
    if-eqz v22, :cond_b

    if-eqz v15, :cond_b

    if-eqz v10, :cond_b

    if-le v15, v10, :cond_a

    goto :goto_5

    .line 91
    :cond_a
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    add-int/lit8 v10, v14, 0x22

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    add-int/lit8 v10, v14, 0x2e

    .line 92
    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    add-int/lit8 v10, v14, 0x30

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    add-int/lit8 v10, v14, 0x32

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    add-int/lit8 v10, v14, 0x34

    .line 93
    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    add-int/lit8 v10, v14, 0x36

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    add-int/lit8 v10, v14, 0x24

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    add-int/lit8 v14, v14, 0x28

    .line 94
    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    filled-new-array/range {v21 .. v32}, [Ljava/lang/Object;

    move-result-object v10

    .line 91
    invoke-virtual {v3, v10}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    :cond_b
    :goto_5
    add-int/lit8 v12, v12, 0x1

    const/4 v10, 0x6

    goto/16 :goto_4

    .line 96
    :cond_c
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v1, 0x0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    return-object v1

    .line 97
    :cond_d
    const-wide/32 v14, 0x143f00

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 98
    if-eqz v3, :cond_15

    array-length v10, v3

    const/4 v12, 0x4

    if-eq v10, v12, :cond_e

    goto/16 :goto_a

    .line 99
    :cond_e
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 100
    const-wide/32 v14, 0x3b800

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    invoke-static {v5, v12}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 101
    const/4 v5, 0x0

    :goto_6
    const/4 v12, 0x3

    if-ge v5, v12, :cond_11

    aget-wide v14, v9, v5

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [B

    if-eqz v14, :cond_f

    array-length v15, v14

    const/16 v12, 0x40

    if-ne v15, v12, :cond_10

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_f
    const/16 v12, 0x40

    :cond_10
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 102
    :cond_11
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    const/4 v9, 0x0

    aget-byte v6, v6, v9

    and-int/lit16 v6, v6, 0xff

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->party([BI)Ljava/util/List;

    move-result-object v24

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v25

    move-object/from16 v21, v5

    move-object/from16 v22, v2

    move-object/from16 v23, v7

    move-object/from16 v26, v10

    invoke-direct/range {v21 .. v26}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;-><init>([B[BLjava/util/List;ILjava/util/List;)V

    .line 103
    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 104
    if-eqz v1, :cond_12

    array-length v2, v1

    const/4 v3, 0x4

    if-ne v2, v3, :cond_12

    const/4 v14, 0x0

    invoke-static {v1, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->s32([BI)I

    move-result v1

    invoke-static {v14, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_8

    :cond_12
    const/4 v14, 0x0

    move v1, v14

    .line 105
    :goto_8
    move v10, v14

    :goto_9
    const/4 v2, 0x6

    if-ge v10, v2, :cond_14

    mul-int/lit16 v3, v10, 0x118

    aget-byte v6, v4, v3

    const/4 v9, 0x1

    and-int/2addr v6, v9

    if-eqz v6, :cond_13

    add-int/lit8 v6, v3, 0x20

    invoke-static {v7, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v6

    if-lez v6, :cond_13

    .line 106
    add-int/lit8 v3, v3, 0x12

    invoke-static {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v3

    add-int/2addr v1, v3

    .line 105
    :cond_13
    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    .line 107
    :cond_14
    iput v1, v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;->totalExperience:I

    .line 108
    sput-object v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    .line 109
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "BreathOfFireIIILiveBattle"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Ljava/util/List;

    const-class v3, Ljava/util/List;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    .line 110
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    filled-new-array {v11, v13}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 109
    return-object v1

    .line 98
    :cond_15
    :goto_a
    const/4 v1, 0x0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    return-object v1

    .line 71
    :cond_16
    :goto_b
    const/4 v1, 0x0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 111
    :catch_0
    move-exception v0

    goto :goto_c

    :catch_1
    move-exception v0

    .line 112
    :goto_c
    const/4 v1, 0x0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->snapshot:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle$Snapshot;

    .line 113
    return-object v1
.end method

.method private static s32([BI)I
    .locals 1

    .line 169
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeBattle;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 172
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method
