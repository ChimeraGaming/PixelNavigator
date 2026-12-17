.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;
.super Ljava/lang/Object;
.source "PokemonRamReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Mon"
.end annotation


# instance fields
.field public ability:I

.field public abilityDescription:Ljava/lang/String;

.field public abilityName:Ljava/lang/String;

.field public abilitySlot:I

.field public attack:I

.field public ball:I

.field public caughtGender:I

.field public final contestTypes:[Ljava/lang/String;

.field public crownEnergy:Ljava/lang/String;

.field public crownMove:Ljava/lang/String;

.field public crownMoveDescription:Ljava/lang/String;

.field public crownRange:Ljava/lang/String;

.field public crownRole:Ljava/lang/String;

.field public defense:I

.field public detail:Ljava/lang/String;

.field public detailsAvailable:Z

.field public dvs:I

.field public egg:Z

.field public final evs:[I

.field public experience:I

.field public experienceAtLevel:I

.field public experienceNextLevel:I

.field public friendship:I

.field public gender:I

.field public growthRate:I

.field public held:Ljava/lang/String;

.field public heldItem:I

.field public hp:I

.field public identityAvailable:Z

.field public final ivs:[I

.field public level:I

.field public linkMode:Z

.field public maxHp:I

.field public final maxPp:[I

.field public metLevel:I

.field public metLocation:I

.field public metPlace:Ljava/lang/String;

.field public final moveNames:[Ljava/lang/String;

.field public final moveTypes:[Ljava/lang/String;

.field public final moves:[I

.field public name:Ljava/lang/String;

.field public nativeCoat:I

.field public nativeExtra:I

.field public nativeOwnTrainer:Z

.field public nativeRecord:[B

.field public nature:I

.field public ot:Ljava/lang/String;

.field public otGender:I

.field public otId:J

.field public personality:J

.field public final pp:[I

.field public final ppUps:[I

.field public shiny:Z

.field public slot:I

.field public spAttack:I

.field public spDefense:I

.field public species:I

.field public speed:I

.field public sprite:Landroid/graphics/Bitmap;

.field public status:I

.field public trainerId:I

.field public type1:I

.field public type2:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->held:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->detail:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ot:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityName:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilityDescription:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->metPlace:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownRole:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownRange:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownEnergy:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMove:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->crownMoveDescription:Ljava/lang/String;

    .line 28
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeCoat:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nativeExtra:I

    .line 30
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->nature:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->gender:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ability:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->abilitySlot:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->growthRate:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ball:I

    .line 31
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceAtLevel:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->experienceNextLevel:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type1:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->type2:I

    .line 33
    const/4 v0, 0x4

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moves:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->pp:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ppUps:[I

    .line 34
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveNames:[Ljava/lang/String;

    .line 35
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->moveTypes:[Ljava/lang/String;

    .line 36
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->contestTypes:[Ljava/lang/String;

    .line 37
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxPp:[I

    const/4 v0, 0x6

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->ivs:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->evs:[I

    return-void
.end method
