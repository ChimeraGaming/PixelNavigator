.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;
.super Ljava/lang/Object;
.source "DragonWarriorTitleArt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Logo"
.end annotation


# instance fields
.field final anchorX:I

.field final anchorY:I

.field final image:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->anchorX:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorTitleArt$Logo;->anchorY:I

    return-void
.end method
