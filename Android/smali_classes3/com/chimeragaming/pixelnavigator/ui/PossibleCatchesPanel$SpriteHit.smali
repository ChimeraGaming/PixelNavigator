.class final Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;
.super Ljava/lang/Object;
.source "PossibleCatchesPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SpriteHit"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/RectF;

.field final species:I


# direct methods
.method constructor <init>(Landroid/graphics/RectF;I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;->bounds:Landroid/graphics/RectF;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PossibleCatchesPanel$SpriteHit;->species:I

    return-void
.end method
