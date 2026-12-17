.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;
.super Ljava/lang/Object;
.source "FinalFantasyIIIState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final animation:I

.field public final graphicsId:I

.field public final id:I

.field public final index:I

.field public final interaction:I

.field public final movement:I

.field public final palette:I

.field public final subX:I

.field public final subY:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIIIIIII)V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->id:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->graphicsId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->x:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->y:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->movement:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->animation:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->palette:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->interaction:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->subX:I

    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIState$Actor;->subY:I

    .line 122
    return-void
.end method
