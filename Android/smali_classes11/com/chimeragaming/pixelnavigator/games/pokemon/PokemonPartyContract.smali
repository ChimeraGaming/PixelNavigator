.class public final Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;
.super Ljava/lang/Object;
.source "PokemonLiveContract.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u0015J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0008H\u00c6\u0003J1\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0006H\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006!"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;",
        "",
        "countAddress",
        "",
        "partyAddress",
        "slotSize",
        "",
        "format",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;",
        "<init>",
        "(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)V",
        "getCountAddress",
        "()J",
        "getPartyAddress",
        "getSlotSize",
        "()I",
        "getFormat",
        "()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;",
        "reader",
        "Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final countAddress:J

.field private final format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

.field private final partyAddress:J

.field private final slotSize:I


# direct methods
.method public constructor <init>(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)V
    .locals 1
    .param p1, "countAddress"    # J
    .param p3, "partyAddress"    # J
    .param p5, "slotSize"    # I
    .param p6, "format"    # Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    const-string v0, "format"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    .line 18
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    .line 19
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    .line 20
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 16
    return-void
.end method

.method public synthetic constructor <init>(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 7

    .line 16
    and-int/lit8 p7, p7, 0x8

    if-eqz p7, :cond_0

    .line 20
    sget-object p6, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->STANDARD_ENCRYPTED:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    move-object v6, p6

    goto :goto_0

    .line 16
    :cond_0
    move-object v6, p6

    :goto_0
    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;-><init>(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)V

    .line 21
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    :cond_2
    move v5, p5

    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    :cond_3
    move-object v6, p6

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->copy(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    return-wide v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    return-wide v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    return v0
.end method

.method public final component4()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    return-object v0
.end method

.method public final copy(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;
    .locals 8

    const-string v0, "format"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    move-object v1, v0

    move-wide v2, p1

    move-wide v4, p3

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;-><init>(JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCountAddress()J
    .locals 2

    .line 17
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    return-wide v0
.end method

.method public final getFormat()Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    return-object v0
.end method

.method public final getPartyAddress()J
    .locals 2

    .line 18
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    return-wide v0
.end method

.method public final getSlotSize()I
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final reader(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;
    .locals 12
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;

    .line 23
    nop

    .line 24
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    .line 25
    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    .line 26
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    .line 27
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    .line 22
    const/16 v10, 0x20

    const/4 v11, 0x0

    const/4 v9, 0x0

    move-object v1, v0

    move-object v2, p1

    invoke-direct/range {v1 .. v11}, Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;JJILcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 28
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->countAddress:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->partyAddress:J

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->slotSize:I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemon/PokemonPartyContract;->format:Lcom/chimeragaming/pixelnavigator/games/gba/Gen3PartyReader$Format;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "PokemonPartyContract(countAddress="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", partyAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", slotSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", format="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
