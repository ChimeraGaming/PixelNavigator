.class public final Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;
.super Ljava/lang/Object;
.source "PokemonLiveContract.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;",
        "",
        "saveBlockPointer",
        "",
        "flagsOffset",
        "flags",
        "",
        "<init>",
        "(JJ[I)V",
        "getSaveBlockPointer",
        "()J",
        "getFlagsOffset",
        "getFlags",
        "()[I",
        "reader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "component1",
        "component2",
        "component3",
        "copy",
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
.field private final flags:[I

.field private final flagsOffset:J

.field private final saveBlockPointer:J


# direct methods
.method public constructor <init>(JJ[I)V
    .locals 1
    .param p1, "saveBlockPointer"    # J
    .param p3, "flagsOffset"    # J
    .param p5, "flags"    # [I

    const-string v0, "flags"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    .line 33
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    .line 34
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    .line 31
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;JJ[IILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p6, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_2

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    :cond_2
    move-object v5, p5

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->copy(JJ[I)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    return-wide v0
.end method

.method public final component3()[I
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    return-object v0
.end method

.method public final copy(JJ[I)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;
    .locals 7

    const-string v0, "flags"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    move-object v1, v0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;-><init>(JJ[I)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getFlags()[I
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    return-object v0
.end method

.method public final getFlagsOffset()J
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    return-wide v0
.end method

.method public final getSaveBlockPointer()J
    .locals 2

    .line 32
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final reader(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;
    .locals 12
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;

    .line 37
    nop

    .line 38
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    .line 39
    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    .line 36
    nop

    .line 40
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    .line 36
    const/16 v10, 0x28

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v1, v0

    move-object v2, p1

    invoke-direct/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3BadgeReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJI[ILjava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 41
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->saveBlockPointer:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flagsOffset:J

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonBadgeContract;->flags:[I

    invoke-static {v4}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PokemonBadgeContract(saveBlockPointer="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flagsOffset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flags="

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
