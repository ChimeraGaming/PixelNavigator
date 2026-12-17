.class final Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;
.super Ljava/lang/Object;
.source "NationalDexCaughtReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DexHeader"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J;\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u001dH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000c\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;",
        "",
        "version",
        "",
        "pokedexOffset",
        "",
        "seenOffset",
        "secondSeenOffset",
        "dexCount",
        "<init>",
        "(IJJJI)V",
        "getVersion",
        "()I",
        "getPokedexOffset",
        "()J",
        "getSeenOffset",
        "getSecondSeenOffset",
        "getDexCount",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final dexCount:I

.field private final pokedexOffset:J

.field private final secondSeenOffset:J

.field private final seenOffset:J

.field private final version:I


# direct methods
.method public constructor <init>(IJJJI)V
    .locals 0
    .param p1, "version"    # I
    .param p2, "pokedexOffset"    # J
    .param p4, "seenOffset"    # J
    .param p6, "secondSeenOffset"    # J
    .param p8, "dexCount"    # I

    .line 194
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    .line 196
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    .line 197
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    .line 198
    iput-wide p6, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    .line 199
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    .line 194
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;IJJJIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;
    .locals 9

    move-object v0, p0

    and-int/lit8 v1, p9, 0x1

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    and-int/lit8 v2, p9, 0x2

    if-eqz v2, :cond_1

    iget-wide v2, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    goto :goto_1

    :cond_1
    move-wide v2, p2

    :goto_1
    and-int/lit8 v4, p9, 0x4

    if-eqz v4, :cond_2

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    goto :goto_2

    :cond_2
    move-wide v4, p4

    :goto_2
    and-int/lit8 v6, p9, 0x8

    if-eqz v6, :cond_3

    iget-wide v6, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    goto :goto_3

    :cond_3
    move-wide v6, p6

    :goto_3
    and-int/lit8 v8, p9, 0x10

    if-eqz v8, :cond_4

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    goto :goto_4

    :cond_4
    move/from16 v8, p8

    :goto_4
    move p1, v1

    move-wide p2, v2

    move-wide p4, v4

    move-wide p6, v6

    move/from16 p8, v8

    invoke-virtual/range {p0 .. p8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->copy(IJJJI)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    return v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    return-wide v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    return v0
.end method

.method public final copy(IJJJI)Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;
    .locals 10

    new-instance v9, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    move-object v0, v9

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;-><init>(IJJJI)V

    return-object v9
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDexCount()I
    .locals 1

    .line 199
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    return v0
.end method

.method public final getPokedexOffset()J
    .locals 2

    .line 196
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    return-wide v0
.end method

.method public final getSecondSeenOffset()J
    .locals 2

    .line 198
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    return-wide v0
.end method

.method public final getSeenOffset()J
    .locals 2

    .line 197
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    return-wide v0
.end method

.method public final getVersion()I
    .locals 1

    .line 195
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->version:I

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->pokedexOffset:J

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->seenOffset:J

    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->secondSeenOffset:J

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtReader$DexHeader;->dexCount:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DexHeader(version="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", pokedexOffset="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", seenOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secondSeenOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dexCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
