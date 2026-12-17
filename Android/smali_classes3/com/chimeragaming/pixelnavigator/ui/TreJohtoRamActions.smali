.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;
.super Ljava/lang/Object;
.source "TreJohtoRamActions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;
    }
.end annotation


# static fields
.field private static final ALL_STATUS:I = 0xa

.field private static final BAG:J = 0x203addcL

.field private static final BURN:I = 0x7

.field private static final COUNT:J = 0x202516dL

.field private static final FREEZE:I = 0x8

.field private static final FULL_RESTORE:I = 0x2

.field private static final HEAL:I = 0x1

.field private static final ITEMS:J = 0x8c834f0L

.field private static final MAX_REVIVE:I = 0x4

.field private static final ORDERS:[[I

.field private static final PARALYSIS:I = 0x6

.field private static final PARTY:J = 0x2025170L

.field private static final POISON:I = 0x5

.field private static final REVIVE:I = 0x3

.field private static final SAVE2:J = 0x3005250L

.field private static final SLEEP:I = 0x9


# instance fields
.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;


# direct methods
.method static constructor <clinit>()V
    .locals 28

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

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->ORDERS:[[I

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
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$1;

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;

    .line 30
    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;

    return-void
.end method

.method private static add([BII)V
    .locals 2

    .line 132
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->slot([BI)I

    move-result v0

    .line 133
    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result p1

    xor-int/2addr p1, p2

    const/16 v1, 0x3e7

    if-ge p1, v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    xor-int/2addr p1, p2

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    return-void

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Item stack is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 134
    :cond_1
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->slot([BI)I

    move-result v0

    if-ltz v0, :cond_2

    .line 135
    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    add-int/lit8 v0, v0, 0x2

    xor-int/lit8 p1, p2, 0x1

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 136
    return-void

    .line 134
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag pocket is full."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static canUseOnParty(I)Z
    .locals 0

    .line 100
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->medicine(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private commit(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 167
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "Game state changed. Try again."

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    array-length v1, v1

    invoke-direct {p0, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 168
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 169
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 170
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->changed()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x0

    :goto_1
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    array-length v4, v4

    if-ge v3, v4, :cond_2

    .line 171
    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    aget-byte v4, v4, v3

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    aget-byte v5, v5, v3

    if-ne v4, v5, :cond_3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 172
    :cond_3
    add-int/lit8 v4, v3, 0x1

    :goto_2
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    array-length v5, v5

    if-ge v4, v5, :cond_4

    sub-int v5, v4, v3

    const/16 v6, 0x20

    if-ge v5, v6, :cond_4

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    aget-byte v5, v5, v4

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    aget-byte v6, v6, v4

    if-eq v5, v6, :cond_4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 173
    :cond_4
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;

    invoke-direct {v5, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;II)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    move v3, v4

    goto :goto_1

    .line 175
    :cond_5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 176
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;

    .line 177
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->before:[B

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->at:J

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->before:[B

    array-length v6, v6

    invoke-direct {p0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 178
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->at:J

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->after:[B

    invoke-interface {v3, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;->write(J[B)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->after:[B

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->after:[B

    array-length v1, v1

    invoke-direct {p0, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v3, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 180
    goto :goto_3

    .line 179
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game RAM update changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 177
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 182
    :cond_8
    nop

    .line 183
    return-void

    .line 180
    :catch_0
    move-exception v0

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;

    .line 181
    :try_start_1
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->after:[B

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->at:J

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->after:[B

    array-length v5, v5

    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v3

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Write;->before:[B

    invoke-interface {v2, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;->write(J[B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    .line 182
    :catch_1
    move-exception v1

    :cond_9
    :goto_5
    goto :goto_4

    :cond_a
    throw v0
.end method

.method private static decrypt([BI)[B
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v2

    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v5

    xor-long/2addr v5, v2

    .line 150
    const/16 v7, 0x30

    new-array v8, v7, [B

    new-array v9, v7, [B

    .line 151
    move v10, v1

    move v11, v10

    :goto_0
    if-ge v10, v7, :cond_0

    add-int/lit8 v12, v10, 0x20

    invoke-static {v0, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v12

    xor-long/2addr v12, v5

    invoke-static {v8, v10, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BIJ)V

    const-wide/32 v14, 0xffff

    move-object/from16 v16, v8

    and-long v7, v12, v14

    long-to-int v7, v7

    const/16 v8, 0x10

    ushr-long/2addr v12, v8

    and-long/2addr v12, v14

    long-to-int v8, v12

    add-int/2addr v7, v8

    add-int/2addr v11, v7

    add-int/lit8 v10, v10, 0x4

    move-object/from16 v8, v16

    const/16 v7, 0x30

    goto :goto_0

    .line 152
    :cond_0
    move-object/from16 v16, v8

    const v5, 0xffff

    and-int/2addr v5, v11

    const/16 v6, 0x1c

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v0

    if-ne v5, v0, :cond_3

    .line 153
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->ORDERS:[[I

    const-wide/16 v5, 0x18

    rem-long/2addr v2, v5

    long-to-int v2, v2

    aget-object v0, v0, v2

    .line 154
    move v2, v1

    :goto_1
    if-ge v2, v4, :cond_1

    mul-int/lit8 v3, v2, 0xc

    aget v5, v0, v2

    const/16 v6, 0xc

    mul-int/2addr v5, v6

    move-object/from16 v7, v16

    invoke-static {v7, v3, v9, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 155
    :cond_1
    invoke-static {v9, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v0

    move/from16 v1, p1

    if-ne v0, v1, :cond_2

    .line 156
    return-object v9

    .line 155
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party species changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party checksum changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static encrypt([B[B)V
    .locals 11

    .line 159
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v1

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v4

    xor-long/2addr v4, v1

    .line 160
    move v6, v0

    move v7, v6

    :goto_0
    const/16 v8, 0x30

    if-ge v6, v8, :cond_0

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v8

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x2

    goto :goto_0

    .line 161
    :cond_0
    const v6, 0xffff

    and-int/2addr v6, v7

    const/16 v7, 0x1c

    invoke-static {p0, v7, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 162
    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->ORDERS:[[I

    const-wide/16 v7, 0x18

    rem-long/2addr v1, v7

    long-to-int v1, v1

    aget-object v1, v6, v1

    .line 163
    move v2, v0

    :goto_1
    if-ge v2, v3, :cond_2

    move v6, v0

    :goto_2
    const/16 v7, 0xc

    if-ge v6, v7, :cond_1

    .line 164
    mul-int/lit8 v8, v2, 0xc

    add-int/lit8 v8, v8, 0x20

    add-int/2addr v8, v6

    aget v9, v1, v2

    mul-int/2addr v9, v7

    add-int/2addr v9, v6

    invoke-static {p1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v9

    xor-long/2addr v9, v4

    invoke-static {p0, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BIJ)V

    .line 163
    add-int/lit8 v6, v6, 0x4

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 165
    :cond_2
    return-void
.end method

.method private guard()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 40
    const-wide/32 v0, 0x80001c4

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8c834f0

    cmp-long v0, v3, v5

    const-string v3, "This TRE cartridge layout is unavailable."

    if-nez v0, :cond_1

    .line 41
    const-wide/32 v4, 0x8c835a0

    const/16 v0, 0x2c

    invoke-direct {p0, v4, v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v4

    const-wide/32 v5, 0x8c8464c

    invoke-direct {p0, v5, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v0

    .line 42
    const-string v5, "Master Ball"

    const/16 v6, 0xe

    invoke-static {v4, v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v4

    if-ne v4, v2, :cond_0

    .line 43
    invoke-static {v0, v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Rare Candy"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v0

    const/16 v1, 0x65

    if-ne v0, v1, :cond_0

    .line 45
    return-void

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 40
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static half([BI)I
    .locals 1

    .line 34
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static half([BII)V
    .locals 1

    .line 36
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private itemPocket(I)I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    const/4 v0, 0x1

    if-lt p1, v0, :cond_5

    const/16 v1, 0x399

    if-gt p1, v1, :cond_5

    .line 48
    int-to-long v1, p1

    const-wide/16 v3, 0x2c

    mul-long/2addr v1, v3

    const-wide/32 v3, 0x8c834f0

    add-long/2addr v1, v3

    const/16 v3, 0x2c

    invoke-direct {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v1

    const/16 v2, 0x1a

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v2

    sub-int/2addr v2, v0

    .line 49
    const/16 v3, 0xe

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v4

    .line 51
    const/16 v5, 0xc5

    const/16 v6, 0x14

    const/4 v7, 0x5

    const/4 v8, 0x0

    if-ne p1, v5, :cond_0

    const/16 v5, 0xc4

    if-ne v4, v5, :cond_0

    if-ne v2, v7, :cond_0

    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v9

    const-wide/32 v11, 0x8c7abe9

    cmp-long v5, v9, v11

    if-eqz v5, :cond_1

    :cond_0
    const/16 v5, 0xea

    if-ne p1, v5, :cond_2

    const/16 v5, 0xe6

    if-ne v4, v5, :cond_2

    if-ne v2, v7, :cond_2

    .line 52
    invoke-static {v1, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v5

    const-wide/32 v9, 0x8c7b114

    cmp-long v5, v5, v9

    if-nez v5, :cond_2

    :cond_1
    goto :goto_0

    :cond_2
    move v0, v8

    .line 53
    :goto_0
    if-eq v4, p1, :cond_3

    if-eqz v0, :cond_4

    :cond_3
    if-ltz v2, :cond_4

    const/4 p1, 0x7

    if-gt v2, p1, :cond_4

    invoke-static {v1, v8, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 55
    return v2

    .line 54
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown native item."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 47
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown item."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static medicine(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;
    .locals 12

    .line 69
    const/16 v0, 0xa

    const/16 v1, 0xff

    const/16 v2, 0x3c

    const/16 v3, 0x14

    const/4 v4, 0x0

    const/4 v5, 0x1

    sparse-switch p0, :sswitch_data_0

    .line 97
    const/4 p0, 0x0

    return-object p0

    .line 96
    :sswitch_0
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v10, 0x4

    const/16 v11, 0x9

    const-string v7, "Lum Berry"

    const/4 v8, 0x0

    const/16 v9, 0xa

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 95
    :sswitch_1
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v4, 0x4

    const/4 v5, 0x1

    const-string v1, "Oran Berry"

    const/16 v2, 0xa

    const/4 v3, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 94
    :sswitch_2
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v10, 0x4

    const/4 v11, 0x6

    const-string v7, "Aspear Berry"

    const/4 v8, 0x0

    const/16 v9, 0x8

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 93
    :sswitch_3
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v4, 0x4

    const/4 v5, 0x5

    const-string v1, "Rawst Berry"

    const/4 v2, 0x0

    const/4 v3, 0x7

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 92
    :sswitch_4
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v10, 0x4

    const/4 v11, 0x4

    const-string v7, "Pecha Berry"

    const/4 v8, 0x0

    const/4 v9, 0x5

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 91
    :sswitch_5
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v4, 0x4

    const/4 v5, 0x3

    const-string v1, "Chesto Berry"

    const/4 v2, 0x0

    const/16 v3, 0x9

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 90
    :sswitch_6
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v10, 0x4

    const/4 v11, 0x2

    const-string v7, "Cheri Berry"

    const/4 v8, 0x0

    const/4 v9, 0x6

    move-object v6, p0

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 89
    :sswitch_7
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v1, "Lava Cookie"

    invoke-direct {p0, v1, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 88
    :sswitch_8
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const/4 v9, 0x0

    const/4 v10, -0x1

    const-string v6, "Sweet Heart"

    const/16 v7, 0x14

    const/4 v8, 0x1

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-object p0

    .line 87
    :sswitch_9
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Berry Juice"

    invoke-direct {p0, v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 86
    :sswitch_a
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v1, "Full Heal"

    invoke-direct {p0, v1, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 85
    :sswitch_b
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Awakening"

    const/16 v1, 0x9

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 84
    :sswitch_c
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Ice Heal"

    const/16 v1, 0x8

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 83
    :sswitch_d
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Burn Heal"

    const/4 v1, 0x7

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 82
    :sswitch_e
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Paralyze Heal"

    const/4 v1, 0x6

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 81
    :sswitch_f
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Antidote"

    const/4 v1, 0x5

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 80
    :sswitch_10
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Moomoo Milk"

    const/16 v1, 0x64

    invoke-direct {p0, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 79
    :sswitch_11
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Lemonade"

    const/16 v1, 0x50

    invoke-direct {p0, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 78
    :sswitch_12
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Soda Pop"

    invoke-direct {p0, v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 77
    :sswitch_13
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Fresh Water"

    const/16 v1, 0x32

    invoke-direct {p0, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 76
    :sswitch_14
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Max Revive"

    const/4 v1, 0x4

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 75
    :sswitch_15
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Revive"

    const/4 v1, 0x3

    invoke-direct {p0, v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 74
    :sswitch_16
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Full Restore"

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 73
    :sswitch_17
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Max Potion"

    invoke-direct {p0, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 72
    :sswitch_18
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Hyper potion"

    const/16 v1, 0xc8

    invoke-direct {p0, v0, v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 71
    :sswitch_19
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Super Potion"

    invoke-direct {p0, v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    .line 70
    :sswitch_1a
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    const-string v0, "Potion"

    invoke-direct {p0, v0, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;II)V

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x1c -> :sswitch_1a
        0x1d -> :sswitch_19
        0x1e -> :sswitch_18
        0x1f -> :sswitch_17
        0x20 -> :sswitch_16
        0x21 -> :sswitch_15
        0x22 -> :sswitch_14
        0x23 -> :sswitch_13
        0x24 -> :sswitch_12
        0x25 -> :sswitch_11
        0x26 -> :sswitch_10
        0x2b -> :sswitch_f
        0x2c -> :sswitch_e
        0x2d -> :sswitch_d
        0x2e -> :sswitch_c
        0x2f -> :sswitch_b
        0x30 -> :sswitch_a
        0x35 -> :sswitch_9
        0x37 -> :sswitch_8
        0x3b -> :sswitch_7
        0x20c -> :sswitch_6
        0x20d -> :sswitch_5
        0x20e -> :sswitch_4
        0x20f -> :sswitch_3
        0x210 -> :sswitch_2
        0x212 -> :sswitch_1
        0x214 -> :sswitch_0
    .end sparse-switch
.end method

.method private static ram(JJ)Z
    .locals 2

    .line 38
    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    add-long/2addr p0, p2

    const-wide/32 p2, 0x2040000

    cmp-long p0, p0, p2

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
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

    .line 32
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;->read(JI)[B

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

.method private static remove([BIII)V
    .locals 3

    .line 124
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->slot([BI)I

    move-result p1

    if-ltz p1, :cond_2

    .line 125
    add-int/lit8 v0, p1, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v1

    xor-int/2addr v1, p3

    .line 126
    const/4 v2, 0x1

    if-lt p2, v2, :cond_1

    if-gt p2, v1, :cond_1

    .line 127
    if-ge p2, v1, :cond_0

    sub-int/2addr v1, p2

    xor-int p1, v1, p3

    invoke-static {p0, v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    return-void

    .line 128
    :cond_0
    add-int/lit8 p2, p1, 0x4

    array-length v0, p0

    sub-int/2addr v0, p1

    add-int/lit8 v0, v0, -0x4

    invoke-static {p0, p2, p0, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    array-length p1, p0

    add-int/lit8 p1, p1, -0x4

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x2

    invoke-static {p0, p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 130
    return-void

    .line 126
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Bag quantity changed."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 124
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Item is no longer in Bag."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static selected([BILcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 138
    const-string v0, "Party changed."

    if-eqz p2, :cond_1

    iget-boolean v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->identityAvailable:Z

    if-eqz v1, :cond_1

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ltz v1, :cond_1

    iget v1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ge v1, p1, :cond_1

    .line 140
    iget p1, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    mul-int/lit8 p1, p1, 0x64

    add-int/lit8 v1, p1, 0x64

    invoke-static {p0, p1, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    .line 141
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v1

    iget-wide v3, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v1

    iget-wide v3, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    const/16 v1, 0x54

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne v1, v2, :cond_0

    .line 142
    const/16 v1, 0x50

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v1

    iget v3, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    int-to-long v3, v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    .line 143
    const/16 v1, 0x56

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-ne v1, v2, :cond_0

    const/16 v1, 0x58

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v1

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ne v1, v2, :cond_0

    iget p2, p2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    .line 144
    const-string v1, "STANDARD_ENCRYPTED"

    const-string v2, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {p0, v1, v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 146
    return p1

    .line 145
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 139
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static slot([BI)I
    .locals 2

    .line 122
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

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

.method private static u([BI)I
    .locals 0

    .line 33
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private verifiedMedicine(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 102
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->medicine(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    move-result-object v0

    .line 103
    const-string v1, "Use this item in the game\'s Bag on the lower screen."

    if-eqz v0, :cond_3

    .line 104
    int-to-long v2, p1

    const-wide/16 v4, 0x2c

    mul-long/2addr v2, v4

    const-wide/32 v4, 0x8c834f0

    add-long/2addr v2, v4

    const/16 v4, 0x2c

    invoke-direct {p0, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v2

    .line 105
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->itemPocket(I)I

    move-result p1

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->pocket:I

    if-ne p1, v3, :cond_2

    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->name:Ljava/lang/String;

    const/4 v3, 0x0

    const/16 v4, 0xe

    invoke-static {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 106
    const/16 p1, 0x1c

    invoke-static {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v3

    const-wide/32 v5, 0x8136165

    cmp-long p1, v3, v5

    if-nez p1, :cond_2

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->amount:I

    const/16 v3, 0x13

    if-lez p1, :cond_0

    .line 107
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result p1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->amount:I

    if-ne p1, v4, :cond_2

    :cond_0
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->effectCode:I

    if-ltz p1, :cond_1

    .line 108
    const/16 p1, 0x12

    invoke-static {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result p1

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->effectCode:I

    if-ne p1, v4, :cond_2

    .line 109
    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result p1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->amount:I

    if-ne p1, v2, :cond_2

    .line 111
    :cond_1
    return-object v0

    .line 110
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 103
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static word([BI)J
    .locals 4

    .line 35
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static word([BIJ)V
    .locals 4

    .line 37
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
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    monitor-enter p0

    .line 185
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->guard()V

    .line 186
    const-wide/32 v5, 0x3003719

    const/4 v7, 0x1

    invoke-direct {v1, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v8

    const/4 v9, 0x0

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v8

    const/4 v10, 0x2

    and-int/2addr v8, v10

    if-nez v8, :cond_31

    .line 188
    const-wide/32 v11, 0x202516d

    invoke-direct {v1, v11, v12, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v8

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v8

    if-lt v8, v7, :cond_30

    const/4 v13, 0x6

    if-gt v8, v13, :cond_30

    .line 189
    new-instance v14, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;

    mul-int/lit8 v15, v8, 0x64

    const-wide/32 v11, 0x2025170

    invoke-direct {v1, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v15

    invoke-direct {v14, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;-><init>(J[B)V

    .line 190
    const-wide/32 v11, 0x3005250

    const/4 v15, 0x4

    invoke-direct {v1, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v5

    const-wide/32 v11, 0x203addc

    const/16 v6, 0x40

    invoke-direct {v1, v11, v12, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v10

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v11

    .line 191
    const-wide/16 v6, 0xb0

    invoke-static {v11, v12, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->ram(JJ)Z

    move-result v6

    if-eqz v6, :cond_2f

    .line 192
    const-wide/16 v6, 0xac

    add-long/2addr v11, v6

    invoke-direct {v1, v11, v12, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v6

    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v7

    .line 193
    const/16 v15, 0x8

    new-array v13, v15, [Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    move-object/from16 v16, v6

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v15, :cond_4

    .line 195
    mul-int/lit8 v15, v6, 0x8

    move-wide/from16 v17, v11

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BI)J

    move-result-wide v11

    move-object/from16 v19, v5

    add-int/lit8 v5, v15, 0x4

    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v5

    .line 196
    move/from16 v20, v7

    const/4 v7, 0x1

    if-lt v5, v7, :cond_3

    const/16 v7, 0x400

    if-gt v5, v7, :cond_3

    int-to-long v3, v5

    const-wide/16 v21, 0x4

    mul-long v3, v3, v21

    invoke-static {v11, v12, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->ram(JJ)Z

    move-result v7

    if-eqz v7, :cond_3

    add-int/lit8 v7, v15, 0x6

    invoke-static {v10, v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v7

    if-nez v7, :cond_3

    add-int/lit8 v15, v15, 0x7

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v7

    if-nez v7, :cond_3

    .line 198
    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_2

    aget-object v15, v13, v7

    move-object/from16 v21, v14

    iget-wide v14, v15, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->at:J

    move-object/from16 v22, v10

    aget-object v10, v13, v7

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    array-length v10, v10

    move/from16 v23, v8

    move-object/from16 v24, v9

    int-to-long v8, v10

    add-long/2addr v14, v8

    cmp-long v8, v11, v14

    if-gez v8, :cond_1

    aget-object v8, v13, v7

    iget-wide v8, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->at:J

    add-long v14, v11, v3

    cmp-long v8, v8, v14

    if-ltz v8, :cond_0

    goto :goto_2

    .line 199
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Bag pockets overlap."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 198
    :cond_1
    :goto_2
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v14, v21

    move-object/from16 v10, v22

    move/from16 v8, v23

    move-object/from16 v9, v24

    goto :goto_1

    .line 200
    :cond_2
    move/from16 v23, v8

    move-object/from16 v24, v9

    move-object/from16 v22, v10

    move-object/from16 v21, v14

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;

    mul-int/lit8 v5, v5, 0x4

    invoke-direct {v1, v11, v12, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v4

    invoke-direct {v3, v11, v12, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;-><init>(J[B)V

    aput-object v3, v13, v6

    aget-object v3, v13, v6

    move-object/from16 v4, v24

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    add-int/lit8 v6, v6, 0x1

    move/from16 v3, p3

    move-object v9, v4

    move-wide/from16 v11, v17

    move-object/from16 v5, v19

    move/from16 v7, v20

    move-object/from16 v14, v21

    move-object/from16 v10, v22

    move/from16 v8, v23

    const/16 v15, 0x8

    move/from16 v4, p4

    goto/16 :goto_0

    .line 197
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Bag pocket changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 202
    :cond_4
    move-object/from16 v19, v5

    move/from16 v20, v7

    move/from16 v23, v8

    move-object v4, v9

    move-object/from16 v22, v10

    move-wide/from16 v17, v11

    move-object/from16 v21, v14

    if-nez v2, :cond_5

    const/4 v3, -0x1

    move v5, v3

    move-object/from16 v3, v21

    move/from16 v6, v23

    goto :goto_3

    :cond_5
    move-object/from16 v3, v21

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    move/from16 v6, v23

    invoke-static {v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->selected([BILcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I

    move-result v5

    .line 203
    :goto_3
    const-string v7, "switch"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/16 v8, 0x64

    if-eqz v7, :cond_9

    .line 204
    if-ltz v5, :cond_8

    move/from16 v7, p4

    if-ltz v7, :cond_8

    if-ge v7, v6, :cond_8

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-eq v7, v2, :cond_8

    .line 205
    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    mul-int/lit8 v9, v7, 0x64

    const/4 v10, 0x1

    add-int/2addr v7, v10

    mul-int/2addr v7, v8

    invoke-static {v2, v9, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    .line 206
    const/4 v7, 0x0

    aget-byte v11, v2, v7

    if-nez v11, :cond_7

    aget-byte v7, v2, v10

    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Party changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 207
    :cond_7
    :goto_4
    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    iget-object v10, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    invoke-static {v7, v5, v10, v9, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 208
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    const/4 v7, 0x0

    invoke-static {v2, v7, v3, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 209
    move/from16 v9, p3

    const/4 v10, 0x0

    goto/16 :goto_e

    .line 204
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Choose a different Pok\u00e9mon."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 209
    :cond_9
    move/from16 v7, p4

    const-string v9, "toss"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    .line 210
    move/from16 v9, p3

    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->itemPocket(I)I

    move-result v2

    const/4 v3, 0x6

    if-ge v2, v3, :cond_b

    .line 211
    aget-object v3, v13, v2

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    invoke-static {v3, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->slot([BI)I

    move-result v3

    .line 212
    if-ltz v3, :cond_a

    aget-object v5, v13, v2

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    const/4 v8, 0x2

    add-int/2addr v3, v8

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v3

    xor-int v3, v3, v20

    move/from16 v5, p5

    if-ne v5, v3, :cond_a

    .line 213
    aget-object v2, v13, v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    move/from16 v10, v20

    invoke-static {v2, v9, v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->remove([BIII)V

    .line 214
    const/4 v10, 0x0

    goto/16 :goto_e

    .line 212
    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Bag changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 210
    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "This item cannot be tossed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 214
    :cond_c
    move/from16 v9, p3

    move/from16 v10, v20

    const-string v7, "give"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_20

    const-string v7, "take"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_d

    goto/16 :goto_b

    .line 230
    :cond_d
    const-string v7, "use"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1f

    .line 231
    if-ltz v5, :cond_1e

    iget-boolean v7, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v7, :cond_1e

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v8, 0x1

    if-lt v7, v8, :cond_1e

    .line 233
    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->verifiedMedicine(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    move-result-object v7

    .line 234
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->status:I

    .line 235
    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v12, 0x3

    if-eq v11, v12, :cond_1a

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v12, 0x4

    if-ne v11, v12, :cond_e

    goto/16 :goto_8

    .line 239
    :cond_e
    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/16 v12, 0xff

    const/4 v14, 0x1

    if-eq v11, v14, :cond_16

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v14, 0x2

    if-ne v11, v14, :cond_f

    goto :goto_6

    .line 247
    :cond_f
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v11, 0x5

    if-ne v2, v11, :cond_10

    const/16 v12, 0x88

    goto :goto_5

    :cond_10
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v11, 0x6

    if-ne v2, v11, :cond_11

    const/16 v12, 0x40

    goto :goto_5

    .line 248
    :cond_11
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v11, 0x7

    if-ne v2, v11, :cond_12

    const/16 v12, 0x10

    goto :goto_5

    :cond_12
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/16 v14, 0x8

    if-ne v2, v14, :cond_13

    const/16 v12, 0x20

    goto :goto_5

    .line 249
    :cond_13
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/16 v14, 0x9

    if-ne v2, v14, :cond_14

    move v12, v11

    .line 250
    :cond_14
    :goto_5
    and-int v2, v8, v12

    if-eqz v2, :cond_15

    .line 251
    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    add-int/lit8 v5, v5, 0x50

    not-int v3, v12

    and-int/2addr v3, v8

    int-to-long v11, v3

    invoke-static {v2, v5, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BIJ)V

    goto :goto_a

    .line 250
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 240
    :cond_16
    :goto_6
    iget v11, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-eqz v11, :cond_19

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ne v11, v14, :cond_17

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v14, 0x2

    if-ne v11, v14, :cond_19

    and-int/2addr v8, v12

    if-eqz v8, :cond_19

    .line 243
    :cond_17
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    add-int/lit8 v11, v5, 0x56

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->amount:I

    if-ne v14, v12, :cond_18

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    goto :goto_7

    .line 244
    :cond_18
    iget v12, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->amount:I

    add-int/2addr v2, v14

    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 243
    :goto_7
    invoke-static {v8, v11, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 245
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v8, 0x2

    if-ne v2, v8, :cond_1c

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    add-int/lit8 v5, v5, 0x50

    const-wide/16 v11, 0x0

    invoke-static {v2, v5, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->word([BIJ)V

    goto :goto_a

    .line 242
    :cond_19
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 236
    :cond_1a
    :goto_8
    iget v8, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-nez v8, :cond_1d

    .line 237
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    add-int/lit8 v5, v5, 0x56

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    const/4 v11, 0x4

    if-ne v8, v11, :cond_1b

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    goto :goto_9

    .line 238
    :cond_1b
    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    const/4 v8, 0x2

    div-int/2addr v2, v8

    const/4 v8, 0x1

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 237
    :goto_9
    invoke-static {v3, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 253
    :cond_1c
    :goto_a
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->pocket:I

    aget-object v2, v13, v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    const/4 v3, 0x1

    invoke-static {v2, v9, v3, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->remove([BIII)V

    .line 254
    const/4 v10, 0x0

    goto/16 :goto_e

    .line 236
    :cond_1d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It has no effect."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 232
    :cond_1e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Choose a Pok\u00e9mon that can use this item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 254
    :cond_1f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Use this item in the game\'s Bag on the lower screen."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 215
    :cond_20
    :goto_b
    if-ltz v5, :cond_2e

    iget-boolean v7, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v7, :cond_2e

    .line 216
    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    add-int/lit8 v11, v5, 0x64

    invoke-static {v7, v5, v11}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->decrypt([BI)[B

    move-result-object v11

    .line 217
    const/4 v12, 0x2

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BI)I

    move-result v14

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-ne v14, v2, :cond_2d

    .line 218
    const-string v2, "give"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 219
    invoke-direct {v1, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->itemPocket(I)I

    move-result v2

    const/4 v12, 0x2

    if-eq v2, v12, :cond_24

    const/4 v12, 0x6

    if-ge v2, v12, :cond_24

    .line 220
    aget-object v12, v13, v2

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->before:[B

    invoke-static {v12, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->slot([BI)I

    move-result v12

    if-ltz v12, :cond_23

    .line 221
    aget-object v2, v13, v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    const/4 v12, 0x1

    invoke-static {v2, v9, v12, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->remove([BIII)V

    .line 222
    if-eqz v14, :cond_22

    invoke-direct {v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->itemPocket(I)I

    move-result v2

    const/4 v12, 0x6

    if-ge v2, v12, :cond_21

    aget-object v2, v13, v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    invoke-static {v2, v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->add([BII)V

    goto :goto_c

    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Use the game for that held item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 223
    :cond_22
    :goto_c
    const/4 v2, 0x2

    invoke-static {v11, v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 224
    const/4 v10, 0x0

    goto :goto_d

    .line 220
    :cond_23
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Item is no longer in Bag."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 219
    :cond_24
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "This item cannot be held."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 225
    :cond_25
    if-eqz v14, :cond_2c

    .line 226
    invoke-direct {v1, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->itemPocket(I)I

    move-result v2

    const/4 v12, 0x6

    if-ge v2, v12, :cond_2b

    .line 227
    aget-object v2, v13, v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    invoke-static {v2, v14, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->add([BII)V

    const/4 v2, 0x2

    const/4 v10, 0x0

    invoke-static {v11, v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->half([BII)V

    .line 229
    :goto_d
    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->encrypt([B[B)V

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Change;->after:[B

    invoke-static {v7, v10, v2, v5, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 230
    nop

    .line 255
    :goto_e
    const-wide/32 v2, 0x3003719

    const/4 v5, 0x1

    invoke-direct {v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v2

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v2

    const/4 v3, 0x2

    and-int/2addr v2, v3

    if-nez v2, :cond_2a

    const-wide/32 v2, 0x202516d

    invoke-direct {v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v2

    invoke-static {v2, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->u([BI)I

    move-result v2

    if-ne v2, v6, :cond_2a

    const-wide/32 v2, 0x3005250

    const/4 v5, 0x4

    invoke-direct {v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v2

    move-object/from16 v3, v19

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 256
    const-wide/32 v2, 0x203addc

    const/16 v5, 0x40

    invoke-direct {v1, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v2

    move-object/from16 v3, v22

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2a

    move-wide/from16 v11, v17

    const/4 v2, 0x4

    invoke-direct {v1, v11, v12, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->read(JI)[B

    move-result-object v2

    move-object/from16 v3, v16

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 258
    invoke-direct {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->commit(Ljava/util/List;)V

    .line 259
    const-string v2, "switch"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    const-string v0, "Party order changed."

    goto :goto_f

    :cond_26
    const-string v2, "toss"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    const-string v0, "Item tossed."

    goto :goto_f

    .line 260
    :cond_27
    const-string v2, "give"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const-string v0, "Item given."

    goto :goto_f

    :cond_28
    const-string v2, "take"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    const-string v0, "Item taken."

    goto :goto_f

    .line 261
    :cond_29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static/range {p3 .. p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->medicine(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;

    move-result-object v2

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " used."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 259
    :goto_f
    monitor-exit p0

    return-object v0

    .line 257
    :cond_2a
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Game state changed. Try again."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 226
    :cond_2b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Use the game for that held item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 225
    :cond_2c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "It holds no item."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 217
    :cond_2d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Held item changed."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 215
    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Choose a Pok\u00e9mon."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 191
    :cond_2f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for Bag."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 188
    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for Party."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 187
    :cond_31
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Companion actions are unavailable during battle."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 184
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public close()V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Memory;->close()V

    return-void
.end method
