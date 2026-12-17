.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;
.super Ljava/lang/Object;
.source "FinalFantasyVActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

.field final key:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;I)V
    .locals 0

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->actor:Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$Actor;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVActorGraphics$Entry;->key:I

    return-void
.end method
