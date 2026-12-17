.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;
.super Ljava/lang/Object;
.source "DragonQuestVPickups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pickup"
.end annotation


# instance fields
.field public final extra:I

.field public final flag:I

.field public final item:I

.field public final mode:I

.field public final source:I

.field public final x:F

.field public final y:F

.field public final z:F


# direct methods
.method constructor <init>(IIIIIFFF)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->flag:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->item:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->extra:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->mode:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->source:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->x:F

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->y:F

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->z:F

    return-void
.end method


# virtual methods
.method public gold()I
    .locals 2

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->item:I

    const/16 v1, -0x3e8

    if-gt v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;->item:I

    neg-int v0, v0

    add-int/lit16 v0, v0, -0x3e8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
