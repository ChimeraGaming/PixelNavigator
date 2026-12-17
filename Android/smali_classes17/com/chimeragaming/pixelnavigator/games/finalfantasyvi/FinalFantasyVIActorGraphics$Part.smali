.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;
.super Ljava/lang/Object;
.source "FinalFantasyVIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Part"
.end annotation


# instance fields
.field final attr0:I

.field final attr1:I

.field attr2:I

.field final key:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIII)V
    .locals 0

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->key:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr0:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr1:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    return-void
.end method


# virtual methods
.method copy()Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;
    .locals 8

    .line 151
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->key:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->x:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->y:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr0:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr1:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;->attr2:I

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Part;-><init>(IIIIII)V

    return-object v7
.end method
