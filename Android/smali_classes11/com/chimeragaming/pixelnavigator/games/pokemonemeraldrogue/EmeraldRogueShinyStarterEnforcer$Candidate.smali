.class final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;
.super Ljava/lang/Object;
.source "EmeraldRogueShinyStarterEnforcer.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0013\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;",
        "",
        "slot",
        "",
        "record",
        "",
        "snapshot",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;",
        "<init>",
        "(I[BLcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;)V",
        "getSlot",
        "()I",
        "getRecord",
        "()[B",
        "getSnapshot",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;",
        "component1",
        "component2",
        "component3",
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
.field private final record:[B

.field private final slot:I

.field private final snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;


# direct methods
.method public constructor <init>(I[BLcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;)V
    .locals 1
    .param p1, "slot"    # I
    .param p2, "record"    # [B
    .param p3, "snapshot"    # Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    const-string v0, "record"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "snapshot"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    .line 52
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    .line 53
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    .line 50
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;I[BLcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->copy(I[BLcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    return v0
.end method

.method public final component2()[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    return-object v0
.end method

.method public final component3()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    return-object v0
.end method

.method public final copy(I[BLcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;
    .locals 1

    const-string v0, "record"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "snapshot"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;-><init>(I[BLcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getRecord()[B
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    return-object v0
.end method

.method public final getSlot()I
    .locals 1

    .line 51
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    return v0
.end method

.method public final getSnapshot()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->slot:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->record:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueShinyStarterEnforcer$Candidate;->snapshot:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRoguePokemonCodec$Snapshot;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Candidate(slot="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", record="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", snapshot="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
