.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;
.super Ljava/lang/Object;
.source "MonomythRamData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;,
        Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;
    }
.end annotation


# static fields
.field private static final BAG:J = 0x203c18cL

.field private static final COUNTS:[I

.field private static final ITEMS:J = 0x89f15ccL

.field private static final OFFSETS:[I


# instance fields
.field private final batch:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;

.field private final items:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;",
            ">;"
        }
    .end annotation
.end field

.field private pockets:[Ljava/lang/String;

.field private final reader:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;

.field private registered:[I

.field private final rom:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;"
        }
    .end annotation
.end field

.field private verified:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->COUNTS:[I

    .line 16
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->OFFSETS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x32
        0x32
        0x32
        0x32
        0x3b
        0x3d
        0x28
        0x1e
    .end array-data

    :array_1
    .array-data 4
        0x49c
        0x564
        0x6f4
        0x62c
        0x85c
        0x948
        0x7bc
        0xa3c
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;)V
    .locals 1

    .line 26
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;)V

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;)V
    .locals 4

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->registered:[I

    .line 20
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->items:Ljava/util/Map;

    .line 21
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x80

    invoke-direct {v0, p0, v3, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom:Ljava/util/Map;

    .line 27
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->reader:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->batch:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;

    return-void
.end method

.method public static behavior(Ljava/lang/Object;II)I
    .locals 18

    .line 124
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$$ExternalSyntheticLambda0;

    move-object/from16 v2, p0

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;)V

    .line 125
    const/16 v2, 0x1c

    const-wide/32 v3, 0x2038210

    invoke-interface {v0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v5

    const-wide/32 v6, 0x203823c

    const/16 v8, 0xc

    invoke-interface {v0, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v6

    if-eqz v5, :cond_b

    if-nez v6, :cond_0

    goto/16 :goto_4

    .line 126
    :cond_0
    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v8

    long-to-int v8, v8

    const/4 v9, 0x4

    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v9

    long-to-int v9, v9

    add-int/lit8 v10, p1, 0x7

    add-int/lit8 v11, p2, 0x7

    const/16 v12, 0x8

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v12

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v14

    .line 127
    const/16 v6, 0xf

    if-lt v8, v6, :cond_a

    const/16 v2, 0x400

    if-gt v8, v2, :cond_a

    if-lt v9, v6, :cond_a

    if-gt v9, v2, :cond_a

    if-ltz v10, :cond_a

    if-ltz v11, :cond_a

    if-ge v10, v8, :cond_a

    if-ge v11, v9, :cond_a

    int-to-long v3, v8

    const-wide/16 v16, 0x2

    mul-long v3, v3, v16

    int-to-long v1, v9

    mul-long/2addr v3, v1

    invoke-static {v12, v13, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->ram(JJ)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom(J)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 128
    :cond_1
    mul-int/2addr v11, v8

    add-int/2addr v11, v10

    int-to-long v1, v11

    mul-long v1, v1, v16

    add-long/2addr v12, v1

    const/4 v1, 0x2

    invoke-interface {v0, v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v2

    const/16 v3, 0x18

    invoke-interface {v0, v14, v15, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v3

    if-eqz v2, :cond_9

    if-nez v3, :cond_2

    goto :goto_2

    .line 129
    :cond_2
    invoke-static {v2, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v2

    and-int/lit16 v2, v2, 0x3ff

    const/16 v4, 0x200

    const/16 v8, 0x10

    const/16 v9, 0x14

    if-ge v2, v4, :cond_3

    move v4, v8

    goto :goto_0

    :cond_3
    move v4, v9

    :goto_0
    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom(J)Z

    move-result v10

    if-nez v10, :cond_4

    const/4 v6, -0x1

    return v6

    .line 130
    :cond_4
    const/4 v6, -0x1

    invoke-interface {v0, v3, v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v3

    if-nez v3, :cond_5

    return v6

    :cond_5
    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom(J)Z

    move-result v8

    if-nez v8, :cond_6

    return v6

    .line 131
    :cond_6
    and-int/lit16 v2, v2, 0x1ff

    int-to-long v8, v2

    mul-long v8, v8, v16

    add-long/2addr v3, v8

    invoke-interface {v0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v1

    if-eqz v1, :cond_8

    const/16 v2, 0x1c

    const-wide/32 v3, 0x2038210

    invoke-interface {v0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object v0

    invoke-static {v5, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_1

    :cond_7
    invoke-static {v1, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit16 v0, v0, 0xff

    return v0

    :cond_8
    :goto_1
    const/4 v1, -0x1

    return v1

    .line 128
    :cond_9
    :goto_2
    const/4 v1, -0x1

    return v1

    .line 127
    :cond_a
    :goto_3
    const/4 v1, -0x1

    return v1

    .line 125
    :cond_b
    :goto_4
    const/4 v1, -0x1

    return v1

    .line 132
    :catch_0
    move-exception v0

    const/4 v1, -0x1

    return v1
.end method

.method private bytes(JI)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    const-wide/32 v0, 0x8000000

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    if-lez p3, :cond_0

    const v0, 0xffff

    if-gt p3, v0, :cond_0

    int-to-long v0, p3

    add-long/2addr v0, p1

    const-wide/32 v2, 0xa000000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 38
    :goto_0
    const/16 v1, 0x10

    shl-long v1, p1, v1

    int-to-long v3, p3

    or-long/2addr v1, v3

    .line 39
    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom:Ljava/util/Map;

    monitor-enter v3

    :try_start_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_1

    monitor-exit v3

    return-object v4

    :cond_1
    monitor-exit v3

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 40
    :cond_2
    :goto_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->reader:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;

    invoke-interface {v3, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;->read(JI)[B

    move-result-object p1

    .line 41
    if-eqz p1, :cond_4

    array-length p2, p1

    if-ne p2, p3, :cond_4

    .line 42
    if-eqz v0, :cond_3

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom:Ljava/util/Map;

    monitor-enter p2

    :try_start_1
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom:Ljava/util/Map;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p2

    goto :goto_2

    :catchall_1
    move-exception p1

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    .line 43
    :cond_3
    :goto_2
    return-object p1

    .line 41
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Incomplete Monomyth frame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static description([B)Ljava/lang/String;
    .locals 8

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_5

    aget-byte v4, p0, v3

    and-int/lit16 v5, v4, 0xff

    const/16 v6, 0xff

    if-ne v5, v6, :cond_0

    goto :goto_3

    :cond_0
    const/16 v6, 0xfe

    if-eq v5, v6, :cond_3

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    const/16 v6, 0xfc

    if-eq v5, v6, :cond_5

    const/16 v6, 0xfd

    if-ne v5, v6, :cond_2

    goto :goto_3

    :cond_2
    const/4 v5, 0x2

    new-array v6, v5, [B

    aput-byte v4, v6, v2

    const/4 v4, -0x1

    const/4 v7, 0x1

    aput-byte v4, v6, v7

    invoke-static {v6, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    :goto_1
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, " +"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 144
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private identity()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->verified:Z

    if-nez v0, :cond_2

    const-wide/32 v0, 0x80000ac

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v0

    new-array v1, v2, [B

    fill-array-data v1, :array_0

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 47
    const-wide/32 v0, 0x8056d3a

    const/16 v2, 0x10

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v0

    .line 48
    new-array v1, v2, [B

    fill-array-data v1, :array_1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->verified:Z

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Monomyth native record format changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 46
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Waiting for Monomyth v1.0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 49
    :cond_2
    :goto_0
    return-void

    :array_0
    .array-data 1
        0x4dt
        0x4ft
        0x4et
        0x45t
    .end array-data

    :array_1
    .array-data 1
        0x62t
        0x68t
        0x23t
        0x68t
        -0x2et
        0x20t
        -0x40t
        0x0t
        0x58t
        0x40t
        0x7t
        0x21t
        -0x38t
        0x41t
        0x15t
        0x18t
    .end array-data
.end method

.method public static inBattle(Ljava/lang/Object;)Z
    .locals 4

    .line 114
    const-wide/32 v0, 0x2020601

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_0
    invoke-static {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->nativeRead(Ljava/lang/Object;JI)[B

    move-result-object p0

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    return v2

    :catch_0
    move-exception p0

    return v3
.end method

.method public static isCaught(Ljava/lang/Object;I)Z
    .locals 10

    .line 117
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lt p1, v1, :cond_5

    const/16 v2, 0x194

    if-le p1, v2, :cond_0

    goto :goto_1

    .line 118
    :cond_0
    sub-int/2addr p1, v1

    int-to-long v2, p1

    const-wide/16 v4, 0x2

    mul-long/2addr v2, v4

    const-wide/32 v4, 0x84f484a

    add-long/2addr v2, v4

    const/4 p1, 0x2

    :try_start_0
    invoke-static {p0, v2, v3, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->nativeRead(Ljava/lang/Object;JI)[B

    move-result-object p1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result p1

    if-lt p1, v1, :cond_4

    const/16 v2, 0x169

    if-le p1, v2, :cond_1

    goto :goto_0

    .line 119
    :cond_1
    const/4 v2, 0x4

    const-wide/32 v3, 0x3001240

    invoke-static {p0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->nativeRead(Ljava/lang/Object;JI)[B

    move-result-object v5

    invoke-static {v5, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v6

    const-wide/16 v8, 0x385a

    invoke-static {v6, v7, v8, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->ram(JJ)Z

    move-result v8

    if-nez v8, :cond_2

    return v0

    .line 120
    :cond_2
    const-wide/16 v8, 0x3827

    add-long/2addr v6, v8

    sub-int/2addr p1, v1

    div-int/lit8 v8, p1, 0x8

    int-to-long v8, v8

    add-long/2addr v6, v8

    invoke-static {p0, v6, v7, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->nativeRead(Ljava/lang/Object;JI)[B

    move-result-object v6

    invoke-static {p0, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->nativeRead(Ljava/lang/Object;JI)[B

    move-result-object p0

    invoke-static {v5, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-static {v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit8 p1, p1, 0x7

    shl-int p1, v1, p1

    and-int/2addr p0, p1

    if-eqz p0, :cond_3

    move v0, v1

    :cond_3
    return v0

    .line 118
    :cond_4
    :goto_0
    return v0

    .line 121
    :catch_0
    move-exception p0

    return v0

    .line 117
    :cond_5
    :goto_1
    return v0
.end method

.method private item(I)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->identity()V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_3

    const/16 v1, 0x1be

    if-gt p1, v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->items:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;

    if-eqz v1, :cond_0

    return-object v1

    .line 91
    :cond_0
    int-to-long v1, p1

    const-wide/16 v3, 0x20

    mul-long/2addr v3, v1

    const-wide/32 v5, 0x89f15cc

    add-long/2addr v3, v5

    const/16 v5, 0x20

    invoke-direct {p0, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v3

    const/16 v4, 0xe

    const/4 v5, 0x6

    invoke-static {v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x3

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v7

    ushr-int/lit8 v6, v7, 0x3

    const/16 v7, 0x1c

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v7

    .line 92
    const/16 v3, 0x85

    const/16 v9, 0x8

    if-lt p1, v3, :cond_1

    const/16 v3, 0xc1

    if-gt p1, v3, :cond_1

    const-wide/16 v3, 0x1c

    mul-long/2addr v1, v3

    const-wide/32 v3, 0x89f8f5c

    add-long/2addr v1, v3

    invoke-direct {p0, v1, v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    const/4 v4, 0x0

    invoke-static {v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/32 v2, 0x8aa24c8

    invoke-direct {p0, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 93
    :cond_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    if-lt v6, v0, :cond_2

    if-gt v6, v9, :cond_2

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom(J)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 94
    const/16 v0, 0xc0

    invoke-direct {p0, v7, v8, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->description([B)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;

    invoke-direct {v1, v4, v6, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->items:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 93
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Invalid Monomyth item metadata"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown Monomyth item"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$behavior$0(Ljava/lang/Object;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method private static nativeRead(Ljava/lang/Object;JI)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "read"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_0

    array-length p1, p0

    if-ne p1, p3, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Incomplete native state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static ram(JJ)Z
    .locals 2

    .line 141
    const-wide/32 v0, 0x2000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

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

.method private static rom(J)Z
    .locals 2

    .line 142
    const-wide/32 v0, 0x8000000

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    const-wide/32 v0, 0xa000000

    cmp-long p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private slices([J[I)[[B
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->batch:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->batch:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;

    invoke-interface {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$BatchReader;->read([J[I)[[B

    move-result-object v0

    goto :goto_1

    .line 31
    :cond_0
    array-length v0, p1

    new-array v2, v0, [[B

    move v3, v1

    :goto_0
    if-ge v3, v0, :cond_1

    aget-wide v4, p1, v3

    aget v6, p2, v3

    invoke-direct {p0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v2

    .line 32
    :goto_1
    const-string v2, "Incomplete Monomyth frame"

    if-eqz v0, :cond_4

    array-length v3, v0

    array-length p1, p1

    if-ne v3, p1, :cond_4

    .line 33
    nop

    :goto_2
    array-length p1, v0

    if-ge v1, p1, :cond_3

    aget-object p1, v0, v1

    if-eqz p1, :cond_2

    aget-object p1, v0, v1

    array-length p1, p1

    aget v3, p2, v1

    if-ne p1, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 34
    :cond_3
    return-object v0

    .line 32
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static text([BII)Ljava/lang/String;
    .locals 7

    .line 136
    const/16 v0, 0x8

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    .line 137
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt p2, v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    move v5, v3

    :goto_1
    if-eqz v4, :cond_2

    if-ge v5, v0, :cond_2

    add-int v4, p1, v5

    aget-byte v4, p0, v4

    aget-byte v6, v1, v5

    if-ne v4, v6, :cond_1

    move v4, v2

    goto :goto_2

    :cond_1
    move v4, v3

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 138
    :cond_2
    if-eqz v4, :cond_4

    add-int/2addr p1, v0

    sub-int/2addr p2, v0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Pok\u00e9block"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_3

    const-string p0, ""

    :cond_3
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 139
    :cond_4
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :array_0
    .array-data 1
        0x55t
        0x56t
        -0x7t
        0x19t
        -0x7t
        0x1at
        -0x7t
        0x1bt
    .end array-data
.end method

.method private static u([BI)I
    .locals 0

    .line 143
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 145
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public bag()Ljava/util/List;
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->identity()V

    const/4 v1, 0x2

    new-array v2, v1, [J

    fill-array-data v2, :array_0

    const/16 v3, 0x8

    const/16 v4, 0x40

    filled-new-array {v3, v4}, [I

    move-result-object v5

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->slices([J[I)[[B

    move-result-object v2

    const/4 v5, 0x0

    aget-object v6, v2, v5

    const/4 v7, 0x1

    aget-object v2, v2, v7

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v8

    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v11

    .line 52
    const-wide/16 v13, 0x3c10

    invoke-static {v8, v9, v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->ram(JJ)Z

    move-result v13

    if-eqz v13, :cond_11

    const-wide/16 v13, 0x44

    invoke-static {v11, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->ram(JJ)Z

    move-result v13

    if-eqz v13, :cond_11

    .line 53
    const-wide/16 v13, 0x40

    add-long/2addr v11, v13

    const-wide/16 v13, 0x49a

    add-long/2addr v13, v8

    const-wide/16 v15, 0x3b58

    add-long/2addr v15, v8

    const/4 v4, 0x3

    new-array v3, v4, [J

    aput-wide v11, v3, v5

    aput-wide v13, v3, v7

    aput-wide v15, v3, v1

    const/16 v4, 0x67e

    const/16 v1, 0xe

    filled-new-array {v10, v4, v1}, [I

    move-result-object v7

    invoke-direct {v0, v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->slices([J[I)[[B

    move-result-object v3

    .line 54
    aget-object v7, v3, v5

    const/16 v18, 0x1

    aget-object v1, v3, v18

    const/16 v17, 0x2

    aget-object v3, v3, v17

    const/16 v10, 0x61a

    invoke-static {v1, v10, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v10

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v19

    .line 55
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->pockets:[Ljava/lang/String;

    if-nez v4, :cond_1

    const/16 v4, 0x8

    new-array v5, v4, [Ljava/lang/String;

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->pockets:[Ljava/lang/String;

    const-wide/32 v4, 0x8a9de64

    move-object/from16 v20, v3

    const/16 v3, 0x20

    invoke-direct {v0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v4

    const/4 v5, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v5, v3, :cond_2

    mul-int/lit8 v3, v5, 0x4

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->rom(J)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->pockets:[Ljava/lang/String;

    move-object/from16 v23, v4

    const/16 v4, 0x20

    invoke-direct {v0, v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    add-int/lit8 v5, v5, 0x1

    move v3, v4

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v4, v23

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid Monomyth pocket labels"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    move-object/from16 v20, v3

    :cond_2
    move-object/from16 v21, v6

    move-object/from16 v22, v7

    .line 56
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 57
    const/4 v4, 0x0

    :goto_1
    const/16 v6, 0x8

    if-ge v4, v6, :cond_c

    .line 58
    mul-int/lit8 v6, v4, 0x8

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v23

    const/4 v7, 0x4

    add-int/2addr v6, v7

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v6

    long-to-int v6, v6

    .line 59
    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->OFFSETS:[I

    aget v7, v7, v4

    move/from16 v25, v6

    int-to-long v5, v7

    add-long/2addr v5, v8

    cmp-long v5, v23, v5

    if-nez v5, :cond_b

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->COUNTS:[I

    aget v5, v5, v4

    move/from16 v6, v25

    if-ne v6, v5, :cond_b

    .line 60
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->OFFSETS:[I

    aget v5, v5, v4

    add-int/lit16 v5, v5, -0x49a

    sget-object v7, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->OFFSETS:[I

    aget v7, v7, v4

    add-int/lit16 v7, v7, -0x49a

    mul-int/lit8 v23, v6, 0x4

    add-int v7, v7, v23

    invoke-static {v1, v5, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;

    move-wide/from16 v23, v8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->pockets:[Ljava/lang/String;

    aget-object v8, v8, v4

    invoke-direct {v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;-><init>(Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    const/4 v8, 0x0

    :goto_2
    if-ge v8, v6, :cond_a

    .line 62
    mul-int/lit8 v9, v8, 0x4

    move/from16 v25, v6

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v6

    const/16 v17, 0x2

    add-int/lit8 v9, v9, 0x2

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v9

    xor-int v9, v9, v19

    .line 63
    if-nez v6, :cond_4

    if-nez v9, :cond_3

    move-object/from16 v28, v1

    move-object/from16 v27, v3

    move-object/from16 v26, v5

    move-object/from16 v29, v7

    goto :goto_6

    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Incomplete Monomyth bag"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 64
    :cond_4
    move-object/from16 v26, v5

    const/16 v5, 0x1be

    if-gt v6, v5, :cond_9

    const/4 v5, 0x1

    if-lt v9, v5, :cond_9

    const/16 v5, 0x270f

    if-gt v9, v5, :cond_9

    .line 65
    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->item(I)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;

    move-result-object v5

    move-object/from16 v27, v3

    const/4 v3, 0x0

    :goto_3
    move-object/from16 v28, v1

    const/16 v1, 0x32

    if-ge v3, v1, :cond_6

    mul-int/lit8 v1, v3, 0x2

    invoke-static {v10, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v1

    if-ne v1, v6, :cond_5

    const/4 v1, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, v28

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    .line 66
    :goto_4
    if-eqz v1, :cond_7

    const/16 v1, 0x8

    goto :goto_5

    :cond_7
    iget v1, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->pocket:I

    :goto_5
    add-int/lit8 v3, v4, 0x1

    if-ne v1, v3, :cond_8

    .line 67
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;

    move-object/from16 v29, v7

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->name:Ljava/lang/String;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->description:Ljava/lang/String;

    invoke-direct {v3, v6, v9, v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    :goto_6
    add-int/lit8 v8, v8, 0x1

    move/from16 v6, v25

    move-object/from16 v5, v26

    move-object/from16 v3, v27

    move-object/from16 v1, v28

    move-object/from16 v7, v29

    goto :goto_2

    .line 66
    :cond_8
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Monomyth item pocket changed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 64
    :cond_9
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid Monomyth bag item"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 57
    :cond_a
    move-object/from16 v28, v1

    move-object/from16 v27, v3

    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v8, v23

    goto/16 :goto_1

    .line 59
    :cond_b
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Monomyth pocket layout changed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 70
    :cond_c
    move-object/from16 v28, v1

    move-object/from16 v27, v3

    const/4 v1, 0x5

    new-array v1, v1, [J

    const-wide/32 v3, 0x3001240

    const/4 v5, 0x0

    aput-wide v3, v1, v5

    const-wide/32 v3, 0x203c18c

    const/4 v6, 0x1

    aput-wide v3, v1, v6

    const/4 v3, 0x2

    aput-wide v11, v1, v3

    const/4 v3, 0x3

    aput-wide v13, v1, v3

    const/4 v3, 0x4

    aput-wide v15, v1, v3

    const/16 v4, 0xe

    const/16 v7, 0x67e

    const/16 v8, 0x8

    const/16 v9, 0x40

    filled-new-array {v8, v9, v3, v7, v4}, [I

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->slices([J[I)[[B

    move-result-object v1

    .line 71
    aget-object v3, v1, v5

    move-object/from16 v4, v21

    invoke-static {v4, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_10

    aget-object v3, v1, v6

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 v2, 0x2

    aget-object v3, v1, v2

    move-object/from16 v2, v22

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 v2, 0x3

    aget-object v2, v1, v2

    move-object/from16 v3, v28

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 v2, 0x4

    aget-object v1, v1, v2

    move-object/from16 v2, v20

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 72
    const/16 v1, 0x8

    new-array v4, v1, [I

    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v3

    aput v3, v4, v5

    move v7, v6

    :goto_7
    if-ge v7, v1, :cond_d

    add-int/lit8 v1, v7, -0x1

    const/4 v3, 0x2

    mul-int/2addr v1, v3

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v1

    aput v1, v4, v7

    add-int/lit8 v7, v7, 0x1

    const/16 v1, 0x8

    goto :goto_7

    .line 73
    :cond_d
    nop

    :goto_8
    const/16 v1, 0x8

    if-ge v5, v1, :cond_f

    aget v2, v4, v5

    const/16 v3, 0x1be

    if-gt v2, v3, :cond_e

    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid Monomyth registered item"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_f
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->registered:[I

    .line 74
    return-object v27

    .line 71
    :cond_10
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Monomyth bag changed during read"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 52
    :cond_11
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Waiting for Monomyth save data"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :array_0
    .array-data 8
        0x3001240
        0x203c18c
    .end array-data
.end method

.method public details(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 97
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->identity()V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/4 v3, 0x1

    if-lt v2, v3, :cond_b

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const/16 v4, 0x194

    if-le v2, v4, :cond_0

    goto/16 :goto_4

    :cond_0
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    int-to-long v5, v2

    const-wide/16 v7, 0x18

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x84f6dbc

    add-long/2addr v5, v7

    const/16 v2, 0x18

    invoke-direct {v0, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v2

    .line 98
    const/4 v5, 0x6

    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v5

    const/4 v6, 0x7

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v7

    const/16 v8, 0xc

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v8

    const/16 v9, 0x9

    invoke-static {v2, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v9

    .line 99
    const/16 v10, 0x12

    if-gt v5, v10, :cond_a

    if-gt v7, v10, :cond_a

    const/4 v11, 0x4

    if-le v8, v11, :cond_1

    goto/16 :goto_3

    .line 100
    :cond_1
    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    iput v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    iput v8, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    .line 101
    int-to-long v7, v8

    const-wide/16 v12, 0x194

    mul-long/2addr v7, v12

    const-wide/32 v12, 0x84f65d8

    add-long/2addr v7, v12

    invoke-direct {v0, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v4

    .line 102
    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    mul-int/2addr v5, v11

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v7

    long-to-int v5, v7

    iput v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    add-int/2addr v5, v3

    const/16 v3, 0x64

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    mul-int/2addr v3, v11

    invoke-static {v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v3

    long-to-int v3, v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    .line 103
    const/16 v3, 0xff

    const/4 v4, 0x0

    if-ne v9, v3, :cond_2

    :goto_0
    goto :goto_1

    :cond_2
    const/16 v3, 0xfe

    if-ne v9, v3, :cond_3

    goto :goto_0

    :cond_3
    if-nez v9, :cond_5

    :cond_4
    move v3, v4

    goto :goto_1

    :cond_5
    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    const-wide/16 v12, 0xff

    and-long/2addr v7, v12

    int-to-long v12, v9

    cmp-long v5, v7, v12

    if-gez v5, :cond_4

    goto :goto_0

    :goto_1
    iput v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    .line 104
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    const-wide/16 v7, 0xd

    const/4 v5, 0x3

    const/16 v9, 0xd

    if-ltz v3, :cond_6

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    if-ge v3, v5, :cond_6

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    add-int/lit8 v3, v3, 0x14

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v2

    const/16 v3, 0xd4

    if-ge v2, v3, :cond_6

    iput v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    int-to-long v2, v2

    mul-long/2addr v2, v7

    const-wide/32 v12, 0x84ee603

    add-long/2addr v2, v12

    invoke-direct {v0, v2, v3, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v2

    invoke-static {v2, v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityName:Ljava/lang/String;

    .line 105
    :cond_6
    move v2, v4

    :goto_2
    if-ge v2, v11, :cond_9

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v3, v3, v2

    if-lez v3, :cond_8

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v3, v3, v2

    const/16 v12, 0x2a8

    if-ge v3, v12, :cond_8

    .line 106
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveNames:[Ljava/lang/String;

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v12, v12, v2

    int-to-long v12, v12

    mul-long/2addr v12, v7

    const-wide/32 v14, 0x84e9d23

    add-long/2addr v12, v14

    invoke-direct {v0, v12, v13, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v12

    invoke-static {v12, v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v3, v2

    .line 107
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    aget v3, v3, v2

    int-to-long v12, v3

    const-wide/16 v14, 0x10

    mul-long/2addr v12, v14

    const-wide/32 v14, 0x84f17e0

    add-long/2addr v12, v14

    const/16 v3, 0x10

    invoke-direct {v0, v12, v13, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v3

    const/4 v12, 0x5

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v13

    invoke-static {v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v3

    .line 108
    if-lez v13, :cond_7

    const/16 v14, 0x40

    if-gt v13, v14, :cond_7

    iget-object v14, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    aget v15, v15, v2

    mul-int/2addr v15, v13

    div-int/2addr v15, v12

    add-int/2addr v13, v15

    aput v13, v14, v2

    .line 109
    :cond_7
    if-gt v3, v10, :cond_8

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveTypes:[Ljava/lang/String;

    int-to-long v13, v3

    const-wide/16 v15, 0x7

    mul-long/2addr v13, v15

    const-wide/32 v15, 0x84ec5f8

    add-long/2addr v13, v15

    invoke-direct {v0, v13, v14, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v3

    invoke-static {v3, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v12, v2

    .line 105
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 111
    :cond_9
    return-void

    .line 99
    :cond_a
    :goto_3
    return-void

    .line 97
    :cond_b
    :goto_4
    return-void
.end method

.method public itemName(I)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 88
    if-nez p1, :cond_0

    const-string p1, "None"

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->item(I)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;

    move-result-object p1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Info;->name:Ljava/lang/String;

    :goto_0
    return-object p1
.end method

.method public partyContext()Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    const-wide/32 v0, 0x3001240

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v5

    const/4 v7, 0x4

    invoke-static {v3, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->word([BI)J

    move-result-wide v7

    .line 83
    const-wide/16 v9, 0x19ea

    invoke-static {v5, v6, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->ram(JJ)Z

    move-result v9

    if-eqz v9, :cond_3

    const-wide/16 v9, 0x16

    invoke-static {v7, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->ram(JJ)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 84
    const-wide/16 v9, 0x19e9

    add-long/2addr v5, v9

    const/4 v9, 0x2

    new-array v9, v9, [J

    aput-wide v7, v9, v4

    const/4 v7, 0x1

    aput-wide v5, v9, v7

    const/16 v5, 0x16

    filled-new-array {v5, v7}, [I

    move-result-object v5

    invoke-direct {p0, v9, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->slices([J[I)[[B

    move-result-object v5

    .line 85
    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->bytes(JI)[B

    move-result-object v0

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 86
    aget-object v0, v5, v4

    invoke-static {v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->text([BII)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;

    aget-object v3, v5, v4

    const/16 v6, 0x15

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v3

    and-int/lit8 v3, v3, 0x10

    if-eqz v3, :cond_0

    aget-object v3, v5, v7

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    move v7, v4

    :goto_0
    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    aget-object v3, v5, v4

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->half([BI)I

    move-result v3

    aget-object v4, v5, v4

    invoke-static {v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->u([BI)I

    move-result v2

    invoke-direct {v1, v7, v0, v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$PartyContext;-><init>(ZLjava/lang/String;II)V

    return-object v1

    .line 85
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Native trainer data changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 83
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Waiting for native trainer data"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public registeredItems()[I
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData;->registered:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    return-object v0
.end method
