.class final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;
.super Ljava/lang/Object;
.source "EmeraldRoguePokemonCodec.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Decoded"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0010\u0012\n\u0002\u0008\u000e\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000eJ2\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0014J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0019\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;",
        "",
        "personality",
        "",
        "trainerId",
        "logical",
        "",
        "",
        "<init>",
        "(JJ[[B)V",
        "getPersonality",
        "()J",
        "getTrainerId",
        "getLogical",
        "()[[B",
        "[[B",
        "component1",
        "component2",
        "component3",
        "copy",
        "(JJ[[B)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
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
.field private final logical:[[B

.field private final personality:J

.field private final trainerId:J


# direct methods
.method public constructor <init>(JJ[[B)V
    .locals 1
    .param p1, "personality"    # J
    .param p3, "trainerId"    # J
    .param p5, "logical"    # [[B

    const-string v0, "logical"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    .line 83
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    .line 84
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    .line 81
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;JJ[[BILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    :cond_2
    move-object v5, p5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->copy(JJ[[B)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    return-wide v0
.end method

.method public final component3()[[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    return-object v0
.end method

.method public final copy(JJ[[B)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;
    .locals 7

    const-string v0, "logical"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;

    move-object v1, v0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;-><init>(JJ[[B)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getLogical()[[B
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    return-object v0
.end method

.method public final getPersonality()J
    .locals 2

    .line 82
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    return-wide v0
.end method

.method public final getTrainerId()J
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->personality:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->trainerId:J

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Decoded;->logical:[[B

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Decoded(personality="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", trainerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", logical="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
