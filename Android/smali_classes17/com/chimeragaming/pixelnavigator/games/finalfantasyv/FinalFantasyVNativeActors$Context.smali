.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Context"
.end annotation


# instance fields
.field public final priorityOverride:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;

.field public final rom:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

.field public final save:[B

.field public final selectedPaletteSlot:I

.field public final style:I


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;[BIILcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;)V
    .locals 0

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->rom:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorTables;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->save:[B

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->style:I

    .line 152
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->selectedPaletteSlot:I

    .line 153
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$Context;->priorityOverride:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVNativeActors$PriorityOverride;

    .line 154
    return-void
.end method
