.class public final Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;
.super Ljava/lang/Object;
.source "BardsTaleRewards.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Reward"
.end annotation


# instance fields
.field public final item:I

.field public final level:I

.field public final name:Ljava/lang/String;

.field public final prerequisite:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIILjava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->prerequisite:I

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->item:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public available(Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;)Z
    .locals 3

    .line 8
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->level:I

    if-ne v0, v1, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->prerequisite:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->prerequisite:I

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->rawOwns(I)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleRewards$Reward;->y:I

    const/4 v2, 0x4

    invoke-virtual {p1, v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/bardstale/BardsTaleState$Snapshot;->cell(III)I

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
