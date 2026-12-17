.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;
.super Ljava/lang/Object;
.source "TreJohtoPartySummary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Details"
.end annotation


# instance fields
.field public abilityDescription:Ljava/lang/String;

.field public abilityName:Ljava/lang/String;

.field public final contestTypes:[Ljava/lang/String;

.field public experienceNextLevel:I

.field public final maxPp:[I

.field public metPlace:Ljava/lang/String;

.field public final moveDescriptions:[Ljava/lang/String;

.field public final moveNames:[Ljava/lang/String;

.field public final moveTypes:[Ljava/lang/String;

.field public regionalDex:I

.field public ribbon:Ljava/lang/String;

.field public type1:I

.field public type2:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->regionalDex:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type1:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->type2:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->experienceNextLevel:I

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityName:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->abilityDescription:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->metPlace:Ljava/lang/String;

    const-string v0, "NONE"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->ribbon:Ljava/lang/String;

    .line 31
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveNames:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveTypes:[Ljava/lang/String;

    .line 32
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->contestTypes:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->moveDescriptions:[Ljava/lang/String;

    .line 33
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoPartySummary$Details;->maxPp:[I

    return-void
.end method
