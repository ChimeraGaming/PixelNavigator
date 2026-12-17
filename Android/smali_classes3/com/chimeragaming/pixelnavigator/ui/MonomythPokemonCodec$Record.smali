.class public final Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;
.super Ljava/lang/Object;
.source "MonomythPokemonCodec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Record"
.end annotation


# instance fields
.field public final coat:I

.field public final egg:Z

.field public final extra:I

.field public final hp:I

.field public final level:I

.field public final maxHp:I

.field public final otId:J

.field public final personality:J

.field public final secure:[B

.field public final shiny:Z

.field public final species:I


# direct methods
.method constructor <init>([B[B)V
    .locals 10

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->secure:[B

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$000([BI)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$100([BI)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$100([BI)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    .line 20
    const/16 v2, 0x54

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$200([BI)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->level:I

    const/16 v2, 0x56

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$000([BI)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->hp:I

    const/16 v2, 0x58

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$000([BI)I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->maxHp:I

    const/16 v2, 0x27

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$200([BI)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x3

    and-int/lit8 v2, v2, 0xf

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->coat:I

    const/16 v2, 0xa

    invoke-static {p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$200([BI)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x6

    const/4 v3, 0x1

    and-int/2addr v2, v3

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->extra:I

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->otId:J

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->personality:J

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->species:I

    iget v9, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->coat:I

    invoke-static/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->isShiny(JJII)Z

    move-result v2

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->shiny:Z

    .line 21
    const/16 v2, 0x13

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$200([BI)I

    move-result p1

    and-int/2addr p1, v1

    if-nez p1, :cond_0

    const/16 p1, 0x28

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec;->access$100([BI)J

    move-result-wide p1

    const-wide/32 v1, 0x40000000

    and-long/2addr p1, v1

    const-wide/16 v1, 0x0

    cmp-long p1, p1, v1

    if-eqz p1, :cond_1

    :cond_0
    move v0, v3

    :cond_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPokemonCodec$Record;->egg:Z

    return-void
.end method
