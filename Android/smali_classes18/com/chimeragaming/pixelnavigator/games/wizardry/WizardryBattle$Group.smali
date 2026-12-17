.class public final Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;
.super Ljava/lang/Object;
.source "WizardryBattle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Group"
.end annotation


# instance fields
.field public final count:I

.field public final hp:[I

.field public final id:I

.field public final identified:Z

.field public final maxHp:[I


# direct methods
.method constructor <init>(IIZ[I[I)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->count:I

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->identified:Z

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->hp:[I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/wizardry/WizardryBattle$Group;->maxHp:[I

    return-void
.end method
