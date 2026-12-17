.class final Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;
.super Ljava/lang/Object;
.source "MonomythRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation


# instance fields
.field final changes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;",
            ">;"
        }
    .end annotation
.end field

.field final count:I

.field final free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

.field final key:I

.field final keyBytes:[B

.field final layout:[B

.field final party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

.field final pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

.field final pointers:[B

.field final registered:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

.field final registeredExtra:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

.field final save:J

.field final save2:J

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    const/16 v0, 0x8

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    .line 62
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$000(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)V

    const-wide/32 v1, 0x3001240

    invoke-static {p1, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pointers:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pointers:[B

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$200([BI)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pointers:[B

    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$200([BI)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save2:J

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    const/16 v1, 0x3c10

    invoke-static {v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$300(JI)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save2:J

    const/16 v1, 0x44

    invoke-static {v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$300(JI)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 63
    const-wide/32 v4, 0x2025905

    const/4 v1, 0x1

    invoke-static {p1, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$400([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    const/4 v4, 0x6

    const-string v5, "Party changed."

    if-gt v1, v4, :cond_5

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    const/16 v4, 0x64

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    mul-int/2addr v6, v4

    const-wide/32 v7, 0x2025908

    invoke-static {p1, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v6

    invoke-direct {v1, v7, v8, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;-><init>(J[B)V

    :goto_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v1, v2

    :goto_1
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    if-ge v1, v6, :cond_2

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    mul-int/lit8 v7, v1, 0x64

    add-int/lit8 v8, v7, 0x64

    invoke-static {v6, v7, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v6

    if-eqz v6, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 64
    :cond_2
    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save2:J

    const-wide/16 v7, 0x40

    add-long/2addr v5, v7

    invoke-static {p1, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->keyBytes:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->keyBytes:[B

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$500([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    const-wide/32 v5, 0x203c18c

    const/16 v1, 0x40

    invoke-static {p1, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->layout:[B

    .line 65
    nop

    :goto_2
    if-ge v2, v0, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->layout:[B

    mul-int/lit8 v5, v2, 0x8

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$200([BI)J

    move-result-wide v6

    iget-wide v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$600()[I

    move-result-object v1

    aget v1, v1, v2

    int-to-long v10, v1

    add-long/2addr v8, v10

    cmp-long v1, v6, v8

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->layout:[B

    add-int/lit8 v5, v5, 0x4

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$200([BI)J

    move-result-wide v5

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$700()[I

    move-result-object v1

    aget v1, v1, v2

    int-to-long v7, v1

    cmp-long v1, v5, v7

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$600()[I

    move-result-object v8

    aget v8, v8, v2

    int-to-long v8, v8

    add-long/2addr v6, v8

    iget-wide v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$600()[I

    move-result-object v10

    aget v10, v10, v2

    int-to-long v10, v10

    add-long/2addr v8, v10

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$700()[I

    move-result-object v10

    aget v10, v10, v2

    mul-int/2addr v10, v3

    invoke-static {p1, v8, v9, v10}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;-><init>(J[B)V

    aput-object v5, v1, v2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v5, v5, v2

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Monomyth Bag layout changed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 66
    :cond_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    const-wide/16 v5, 0xab4

    add-long/2addr v1, v5

    iget-wide v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    add-long/2addr v7, v5

    invoke-static {p1, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;-><init>(J[B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    const-wide/16 v3, 0x49a

    add-long/2addr v1, v3

    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    add-long/2addr v5, v3

    const/4 v3, 0x2

    invoke-static {p1, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;-><init>(J[B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registered:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    const-wide/16 v3, 0x3b58

    add-long/2addr v1, v3

    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save:J

    add-long/2addr v5, v3

    const/16 v3, 0xe

    invoke-static {p1, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object p1

    invoke-direct {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;-><init>(J[B)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registeredExtra:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registered:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registeredExtra:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->validateBag()V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->stable()V

    .line 67
    return-void

    .line 63
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 62
    :cond_6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Waiting for Monomyth save data."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method add(II)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 82
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    const/4 v3, 0x5

    if-ne v0, v3, :cond_0

    const/16 v0, 0x3e7

    goto :goto_0

    :cond_0
    const/16 v0, 0x63

    :goto_0
    invoke-static {v1, p1, p2, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$1100([BIIII)V

    return-void
.end method

.method commit(Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->stable()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    array-length v1, v1

    invoke-static {v3, v4, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Game state changed. Try again."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 85
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->changed()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    if-ne v2, v4, :cond_3

    if-eqz p1, :cond_3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    array-length v5, v5

    invoke-direct {v4, v2, v3, v5}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;II)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 86
    :cond_3
    nop

    :goto_2
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    array-length v4, v4

    if-ge v3, v4, :cond_4

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    aget-byte v4, v4, v3

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    aget-byte v5, v5, v3

    if-ne v4, v5, :cond_4

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    array-length v4, v4

    :goto_3
    if-le v4, v3, :cond_5

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v6, v4, -0x1

    aget-byte v5, v5, v6

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    aget-byte v6, v7, v6

    if-ne v5, v6, :cond_5

    add-int/lit8 v4, v4, -0x1

    goto :goto_3

    .line 87
    :cond_5
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    if-ne v2, v5, :cond_6

    div-int/lit8 v3, v3, 0x64

    mul-int/lit8 v3, v3, 0x64

    add-int/lit8 v3, v3, 0x1c

    add-int/lit8 v5, v3, 0x34

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_4

    :cond_6
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registered:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    if-eq v2, v5, :cond_7

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->registeredExtra:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    if-eq v2, v5, :cond_7

    div-int/lit8 v3, v3, 0x4

    mul-int/lit8 v3, v3, 0x4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    array-length v5, v5

    add-int/lit8 v4, v4, 0x3

    div-int/lit8 v4, v4, 0x4

    mul-int/lit8 v4, v4, 0x4

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    :cond_7
    :goto_4
    new-instance v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;

    invoke-direct {v5, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;-><init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;II)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 88
    :cond_8
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->stable()V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->before:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->at:J

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->before:[B

    array-length v7, v7

    invoke-static {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v4

    invoke-static {v2, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$1200(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    move-result-object v2

    iget-wide v4, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->at:J

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->after:[B

    invoke-interface {v2, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;->write(J[B)V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->after:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->after:[B

    array-length v1, v1

    invoke-static {v4, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_5

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game did not accept the update."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_6
    throw v0

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game changed while updating. Try again."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    goto :goto_6

    :cond_b
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->stable()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->changes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    array-length v1, v1

    invoke-static {v4, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_7

    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game changed while updating."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    .line 89
    :cond_d
    nop

    .line 90
    return-void

    .line 89
    :catch_0
    move-exception v0

    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x1

    :cond_e
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;

    :try_start_1
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->at:J

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->after:[B

    array-length v7, v7

    invoke-static {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->after:[B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v5

    if-eqz v5, :cond_f

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$1200(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;

    move-result-object v4

    iget-wide v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->at:J

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->before:[B

    invoke-interface {v4, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Memory;->write(J[B)V

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->before:[B

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v6, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->at:J

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->before:[B

    array-length v2, v2

    invoke-static {v5, v6, v7, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v2

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-nez v2, :cond_e

    goto :goto_9

    :cond_f
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Write;->before:[B

    invoke-static {v4, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v2, :cond_e

    :goto_9
    move v1, v3

    goto :goto_8

    :catch_1
    move-exception v1

    move v1, v3

    goto :goto_8

    :cond_10
    if-nez v1, :cond_11

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Game state changed during the action. Check the game before trying again."

    invoke-direct {p1, v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_11
    throw v0
.end method

.method expectedMon(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 75
    if-eqz p1, :cond_3

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ltz v0, :cond_3

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    if-ge v0, v1, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    if-eqz v0, :cond_3

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    mul-int/lit8 v0, v0, 0x64

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v2, v0, 0x64

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object v2

    .line 76
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "nativeRecord"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    const/4 v3, 0x0

    :goto_0
    const-string v4, "Party changed. Choose the Pok\u00e9mon again."

    if-eqz v3, :cond_1

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 77
    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    iget-wide v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    iget-wide v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    cmp-long v1, v5, v7

    if-nez v1, :cond_2

    iget-wide v5, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    iget-wide v7, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    cmp-long v1, v5, v7

    if-nez v1, :cond_2

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    if-ne v1, v3, :cond_2

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->level:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    if-ne v1, v3, :cond_2

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->secure:[B

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$500([BI)I

    move-result v1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->heldItem:I

    if-ne v1, p1, :cond_2

    return v0

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 75
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Choose a current party member."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method pocketOf(I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    const/4 v1, 0x2

    invoke-static {v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$900([BII)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 p1, 0x7

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$800(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;I)I

    move-result p1

    :goto_0
    return p1
.end method

.method remove(II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pocketOf(I)I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v0, v1, v0

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    invoke-static {v0, p1, p2, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$1000([BIII)V

    return-void
.end method

.method seal(I[B)V
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v1, p1, 0x64

    invoke-static {v0, p1, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-static {v0, p2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->encode([B[B)[B

    move-result-object p2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->after:[B

    const/4 v1, 0x0

    const/16 v2, 0x64

    invoke-static {p2, v1, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method secure(I)[B
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->party:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    add-int/lit8 v1, p1, 0x64

    invoke-static {v0, p1, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->decode([B)Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;

    move-result-object p1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->secure:[B

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method stable()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$000(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pointers:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    const-wide/32 v2, 0x3001240

    const/16 v4, 0x8

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->keyBytes:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->save2:J

    const-wide/16 v4, 0x40

    add-long/2addr v2, v4

    const/4 v4, 0x4

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->layout:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    const-wide/32 v2, 0x203c18c

    const/16 v4, 0x40

    invoke-static {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    const-wide/32 v1, 0x2025905

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$100(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;JI)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$400([BI)I

    move-result v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->count:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game state changed. Try again."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method validateBag()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x64

    const/16 v4, 0x1be

    if-ge v2, v3, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->free:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$500([BI)I

    move-result v3

    if-eqz v3, :cond_1

    if-gt v3, v4, :cond_0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Free Space changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 71
    :cond_2
    move v2, v1

    :goto_2
    const/16 v3, 0x8

    if-ge v2, v3, :cond_9

    move v3, v1

    :goto_3
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v5, v5, v2

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    array-length v5, v5

    if-ge v3, v5, :cond_8

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->pockets:[Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;

    aget-object v5, v5, v2

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Change;->before:[B

    invoke-static {v5, v3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$500([BI)I

    move-result v6

    add-int/lit8 v7, v3, 0x2

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$500([BI)I

    move-result v5

    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->key:I

    xor-int/2addr v5, v7

    const-string v7, "Bag changed."

    if-nez v6, :cond_4

    if-nez v5, :cond_3

    :goto_4
    goto :goto_7

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    if-gt v6, v4, :cond_7

    const/4 v8, 0x1

    if-lt v5, v8, :cond_7

    const/4 v8, 0x5

    if-ne v2, v8, :cond_5

    const/16 v8, 0x3e7

    goto :goto_5

    :cond_5
    const/16 v8, 0x63

    :goto_5
    if-gt v5, v8, :cond_7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const/4 v5, 0x7

    goto :goto_6

    :cond_6
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions$Session;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;->access$800(Lcom/chimeragaming/pixelnavigator/ui/MonomythRamActions;I)I

    move-result v5

    :goto_6
    if-ne v5, v2, :cond_7

    goto :goto_4

    :goto_7
    add-int/lit8 v3, v3, 0x4

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 72
    :cond_9
    return-void
.end method
