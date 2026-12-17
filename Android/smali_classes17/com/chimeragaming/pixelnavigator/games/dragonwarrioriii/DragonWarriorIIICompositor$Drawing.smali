.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;
.super Ljava/lang/Object;
.source "DragonWarriorIIICompositor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drawing"
.end annotation


# instance fields
.field public final image:Landroid/graphics/Bitmap;

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrioriii/DragonWarriorIIICompositor$Drawing;->y:I

    return-void
.end method
