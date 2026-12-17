.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;
.super Ljava/lang/Object;
.source "FinalFantasyIIIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sprite"
.end annotation


# instance fields
.field final behind:[Z

.field final image:Landroid/graphics/Bitmap;

.field final mask:Z

.field final pixels:[I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;[I[ZZ)V
    .locals 0

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->image:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->pixels:[I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->behind:[Z

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiii/FinalFantasyIIIActorGraphics$Sprite;->mask:Z

    return-void
.end method
