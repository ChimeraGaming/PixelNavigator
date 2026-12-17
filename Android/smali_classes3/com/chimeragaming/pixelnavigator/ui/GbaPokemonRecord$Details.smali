.class public final Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;
.super Ljava/lang/Object;
.source "GbaPokemonRecord.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Details"
.end annotation


# instance fields
.field public abilitySlot:I

.field public ball:I

.field public egg:Z

.field public final evs:[I

.field public experience:I

.field public friendship:I

.field public heldItem:I

.field public final ivs:[I

.field public metLevel:I

.field public metLocation:I

.field public final moves:[I

.field public nativeCoat:I

.field public nativeExtra:I

.field public nature:I

.field public otGender:I

.field public otId:J

.field public personality:J

.field public final pp:[I

.field public final ppUps:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ball:I

    .line 14
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nativeCoat:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->nativeExtra:I

    .line 16
    const/4 v0, 0x4

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->moves:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->pp:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ppUps:[I

    const/4 v0, 0x6

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->ivs:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->evs:[I

    return-void
.end method
