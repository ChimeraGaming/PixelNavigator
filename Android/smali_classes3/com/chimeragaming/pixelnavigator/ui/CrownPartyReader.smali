.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;
.super Ljava/lang/Object;
.source "CrownPartyReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;
    }
.end annotation


# static fields
.field private static final PARTY:J = 0x203b788L

.field private static final RECORD_SIZE:I = 0x24

.field private static final SLOTS:I = 0x9


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static half([BI)I
    .locals 1

    .line 84
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static synthetic lambda$read$0(Ljava/lang/reflect/Method;Ljava/lang/Object;JI)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public static read(Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->readRecords(Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;)Ljava/util/List;

    move-result-object p0

    .line 46
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 47
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;

    .line 49
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->species:I

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->shiny:Z

    invoke-direct {v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;-><init>(IZ)V

    .line 51
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;->name:Ljava/lang/String;

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;->nickname:Ljava/lang/String;

    .line 52
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    goto :goto_0

    .line 54
    :cond_1
    return-object v0
.end method

.method public static read(Ljava/lang/Object;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$PartyPokemon;",
            ">;"
        }
    .end annotation

    .line 37
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "read"

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 38
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$$ExternalSyntheticLambda0;-><init>(Ljava/lang/reflect/Method;Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->read(Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 39
    :catch_0
    move-exception p0

    .line 40
    const/4 p0, 0x0

    return-object p0
.end method

.method public static readRecords(Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;)Ljava/util/List;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    const-wide/32 v0, 0x203b788

    const/16 v2, 0x144

    move-object/from16 v3, p0

    invoke-interface {v3, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Memory;->read(JI)[B

    move-result-object v0

    .line 59
    const/4 v1, 0x0

    if-eqz v0, :cond_8

    array-length v3, v0

    if-eq v3, v2, :cond_0

    goto/16 :goto_5

    .line 60
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 64
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_7

    .line 65
    mul-int/lit8 v6, v5, 0x24

    .line 66
    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->word([BI)J

    move-result-wide v7

    .line 67
    add-int/lit8 v9, v6, 0x4

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->half([BI)I

    move-result v9

    and-int/lit16 v11, v9, 0x1ff

    .line 68
    if-nez v11, :cond_1

    goto/16 :goto_3

    .line 69
    :cond_1
    add-int/lit8 v9, v6, 0x6

    invoke-static {v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->half([BI)I

    move-result v13

    .line 70
    add-int/lit8 v9, v6, 0xe

    aget-byte v9, v0, v9

    and-int/lit16 v12, v9, 0xff

    .line 71
    const-wide/16 v9, 0x0

    cmp-long v14, v7, v9

    if-eqz v14, :cond_6

    const/16 v14, 0x3e7

    if-gt v13, v14, :cond_6

    const/4 v14, 0x1

    if-lt v12, v14, :cond_6

    const/16 v15, 0x64

    if-le v12, v15, :cond_2

    goto :goto_4

    .line 72
    :cond_2
    add-int/lit8 v15, v6, 0x12

    const/16 v3, 0xa

    invoke-static {v0, v15, v3}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v16

    .line 73
    if-nez v16, :cond_3

    return-object v1

    .line 74
    :cond_3
    add-int/lit8 v3, v6, 0x8

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->word([BI)J

    move-result-wide v17

    .line 75
    const/16 v3, 0x10

    ushr-long v19, v7, v3

    xor-long v19, v7, v19

    xor-long v19, v19, v17

    ushr-long v17, v17, v3

    xor-long v14, v19, v17

    long-to-int v14, v14

    const v15, 0xffff

    and-int/2addr v14, v15

    .line 77
    new-instance v15, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;

    add-int/lit8 v6, v6, 0xc

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->half([BI)I

    move-result v6

    .line 78
    const-wide/16 v17, 0x1

    and-long v7, v7, v17

    cmp-long v7, v7, v9

    if-nez v7, :cond_4

    const/16 v7, 0xfe

    goto :goto_1

    :cond_4
    move v7, v4

    :goto_1
    const/16 v8, 0x8

    if-ge v14, v8, :cond_5

    const/16 v17, 0x1

    goto :goto_2

    :cond_5
    move/from16 v17, v4

    :goto_2
    move-object v10, v15

    move v14, v6

    move-object v3, v15

    move v15, v7

    invoke-direct/range {v10 .. v17}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader$Record;-><init>(IIIIILjava/lang/String;Z)V

    .line 77
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    :goto_3
    add-int/lit8 v5, v5, 0x1

    const/16 v3, 0x9

    goto :goto_0

    .line 71
    :cond_6
    :goto_4
    return-object v1

    .line 80
    :cond_7
    return-object v2

    .line 59
    :cond_8
    :goto_5
    return-object v1
.end method

.method private static word([BI)J
    .locals 4

    .line 88
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownPartyReader;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
