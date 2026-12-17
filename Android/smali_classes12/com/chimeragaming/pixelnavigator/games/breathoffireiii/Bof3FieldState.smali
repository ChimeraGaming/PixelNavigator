.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;
.super Ljava/lang/Object;
.source "Bof3FieldState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;
    }
.end annotation


# static fields
.field public static final AREA:J = 0x143f00L

.field public static final CAMERA:J = 0x1492e8L

.field public static final CLOCK:J = 0x143e6cL

.field public static final FLAGS:J = 0x144e88L

.field public static final OBJECTS:J = 0x146888L

.field public static final RANDOM_HANDLER:J = 0x2bcL

.field public static volatile frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

.field public static volatile randomAddress:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 13
    const-wide/32 v0, 0x85ec

    sput-wide v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->randomAddress:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bankAddresses()Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 17
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    if-nez v1, :cond_0

    return-object v0

    .line 18
    :cond_0
    const/4 v2, 0x0

    :goto_0
    add-int/lit8 v3, v2, 0x60

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    array-length v4, v4

    if-gt v3, v4, :cond_3

    .line 19
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    aget-byte v3, v3, v2

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_1

    goto :goto_1

    .line 20
    :cond_1
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    add-int/lit8 v4, v2, 0x4c

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v3

    int-to-long v3, v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    add-int/lit8 v8, v2, 0x54

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v7

    int-to-long v7, v7

    and-long/2addr v5, v7

    .line 21
    const-wide v7, 0x8003b800L

    cmp-long v7, v3, v7

    if-ltz v7, :cond_2

    const-wide v7, 0x800d3800L

    cmp-long v9, v3, v7

    if-gez v9, :cond_2

    cmp-long v9, v5, v3

    if-ltz v9, :cond_2

    cmp-long v5, v5, v7

    if-gez v5, :cond_2

    const-wide/32 v5, 0x1fffff

    and-long/2addr v3, v5

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 18
    :cond_2
    :goto_1
    add-int/lit16 v2, v2, 0x98

    goto :goto_0

    .line 23
    :cond_3
    return-object v0
.end method

.method static half([BI)I
    .locals 1

    .line 45
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static update(Ljava/util/Map;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)V"
        }
    .end annotation

    .line 26
    const-wide/32 v0, 0x143b90

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 27
    const-wide/32 v1, 0x143f00

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const-wide/32 v2, 0x146888

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, [B

    const-wide/32 v2, 0x144e88

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, [B

    .line 29
    if-eqz v0, :cond_e

    array-length v2, v0

    const/4 v10, 0x2

    if-ne v2, v10, :cond_e

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v3

    const/4 v11, 0x4

    if-eq v3, v10, :cond_0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v3

    if-eq v3, v11, :cond_0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v0

    const/4 v3, 0x6

    if-ne v0, v3, :cond_e

    :cond_0
    if-eqz v1, :cond_e

    array-length v0, v1

    if-ne v0, v11, :cond_e

    if-eqz v6, :cond_e

    array-length v0, v6

    const/16 v3, 0x1430

    if-ne v0, v3, :cond_e

    if-eqz v7, :cond_e

    array-length v0, v7

    const/16 v3, 0x120

    if-eq v0, v3, :cond_1

    goto/16 :goto_3

    .line 31
    :cond_1
    const-wide/32 v3, 0x146870

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 32
    const-wide/32 v3, 0x145e90

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, [B

    .line 33
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v4

    const/4 v3, 0x3

    aget-byte v1, v1, v3

    and-int/lit16 v5, v1, 0xff

    if-nez v0, :cond_2

    move v8, v2

    goto :goto_0

    :cond_2
    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    move v8, v0

    :goto_0
    move-object v3, v12

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;-><init>(II[B[BI[B)V

    .line 34
    const-wide/32 v0, 0x1492e8

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const-wide/32 v3, 0x143e6c

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 35
    if-eqz v0, :cond_3

    array-length v3, v0

    const/16 v4, 0x12

    if-ne v3, v4, :cond_3

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->camera:[B

    .line 36
    :cond_3
    if-eqz v1, :cond_4

    array-length v0, v1

    if-ne v0, v11, :cond_4

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v0

    iput v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->clock:I

    .line 37
    :cond_4
    const-wide/32 v0, 0x15933b

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 38
    const/4 v1, 0x1

    if-eqz v0, :cond_5

    array-length v3, v0

    if-ne v3, v10, :cond_5

    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    iput v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->geometryValue:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    iput v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->geometryToggle:I

    .line 39
    :cond_5
    const-wide/16 v3, 0x2bc

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 40
    const-wide/16 v3, 0x0

    if-eqz v0, :cond_9

    array-length v5, v0

    if-ne v5, v11, :cond_9

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v0

    int-to-long v5, v0

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    const-wide v7, 0xbfc06228L

    cmp-long v0, v5, v7

    if-nez v0, :cond_6

    const-wide/32 v5, 0x85ec

    goto :goto_1

    :cond_6
    const-wide v7, 0xbfc02200L

    cmp-long v0, v5, v7

    if-nez v0, :cond_7

    const-wide/32 v5, 0x9010

    goto :goto_1

    :cond_7
    const-wide v7, 0xbfc07430L

    cmp-long v0, v5, v7

    if-nez v0, :cond_8

    const-wide/32 v5, 0x9290

    goto :goto_1

    :cond_8
    const-wide v7, 0xbfc4db10L

    cmp-long v0, v5, v7

    if-nez v0, :cond_9

    const-wide/32 v5, 0x8890

    goto :goto_1

    .line 41
    :cond_9
    move-wide v5, v3

    :goto_1
    cmp-long v0, v5, v3

    if-eqz v0, :cond_b

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-eqz v0, :cond_a

    array-length v3, v0

    if-ne v3, v11, :cond_a

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->word([BI)I

    move-result v0

    iput v0, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->randomSeed:I

    iput-boolean v1, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->randomValid:Z

    :cond_a
    sput-wide v5, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->randomAddress:J

    .line 42
    :cond_b
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Number;

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, [B

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    const-wide/32 v3, 0x3b800

    cmp-long v3, v1, v3

    if-ltz v3, :cond_c

    const-wide/32 v3, 0xd3800

    cmp-long v3, v1, v3

    if-gez v3, :cond_c

    array-length v3, v0

    const/16 v4, 0x40

    if-ne v3, v4, :cond_c

    iget-object v3, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->bankHeaders:Ljava/util/Map;

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-interface {v3, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 43
    :cond_d
    sput-object v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    .line 44
    return-void

    .line 30
    :cond_e
    :goto_3
    const/4 p0, 0x0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;

    return-void
.end method

.method public static visible(ILcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;)Z
    .locals 5

    .line 48
    and-int/lit16 v0, p0, 0xff

    shr-int/lit8 p0, p0, 0x8

    const/16 v1, 0xff

    and-int/2addr p0, v1

    .line 49
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x40

    if-ne p0, v4, :cond_1

    and-int/lit8 p0, v0, 0x1

    if-eqz p0, :cond_0

    move v2, v3

    :cond_0
    return v2

    .line 50
    :cond_1
    if-ge p0, v4, :cond_6

    .line 51
    if-nez p1, :cond_3

    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_2

    move v2, v3

    :cond_2
    return v2

    .line 52
    :cond_3
    and-int/lit8 v1, p0, 0x1f

    mul-int/lit8 v1, v1, 0x8

    shr-int/lit8 v4, v0, 0x3

    add-int/2addr v1, v4

    .line 53
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->flags:[B

    aget-byte p1, p1, v1

    and-int/lit8 v0, v0, 0x7

    shr-int/2addr p1, v0

    and-int/2addr p1, v3

    if-eqz p1, :cond_4

    move p1, v3

    goto :goto_0

    :cond_4
    move p1, v2

    :goto_0
    and-int/lit8 p0, p0, 0x20

    if-eqz p0, :cond_5

    move v2, v3

    :cond_5
    xor-int p0, p1, v2

    return p0

    .line 55
    :cond_6
    const/16 v4, 0xfb

    if-ne p0, v4, :cond_8

    and-int/lit8 p0, v0, 0x1

    if-nez p0, :cond_7

    move v2, v3

    :cond_7
    return v2

    .line 56
    :cond_8
    const/16 v4, 0xfc

    if-ne p0, v4, :cond_a

    and-int/lit8 p0, v0, 0x1

    if-eqz p0, :cond_9

    move v2, v3

    :cond_9
    return v2

    .line 57
    :cond_a
    const/16 v4, 0xfd

    if-ne p0, v4, :cond_d

    if-eqz p1, :cond_b

    iget p0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->entry:I

    if-eq v0, p0, :cond_c

    :cond_b
    move v2, v3

    :cond_c
    return v2

    .line 58
    :cond_d
    const/16 v4, 0xfa

    if-ne p0, v4, :cond_f

    if-eqz p1, :cond_e

    iget p0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->phase:I

    if-ne v0, p0, :cond_e

    move v2, v3

    :cond_e
    return v2

    .line 59
    :cond_f
    const/16 v4, 0xfe

    if-ne p0, v4, :cond_11

    if-eqz p1, :cond_10

    iget p0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->geometryValue:I

    if-ne v0, p0, :cond_10

    move v2, v3

    :cond_10
    return v2

    .line 60
    :cond_11
    if-ne p0, v1, :cond_13

    if-eqz p1, :cond_12

    iget p0, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->geometryToggle:I

    and-int/lit8 p1, v0, 0x1

    xor-int/2addr p0, p1

    if-eqz p0, :cond_12

    move v2, v3

    :cond_12
    return v2

    .line 61
    :cond_13
    return v2
.end method

.method static word([BI)I
    .locals 1

    .line 46
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method
