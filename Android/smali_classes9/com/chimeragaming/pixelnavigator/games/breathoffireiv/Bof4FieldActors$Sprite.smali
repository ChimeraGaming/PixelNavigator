.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;
.super Ljava/lang/Object;
.source "Bof4FieldActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Sprite"
.end annotation


# instance fields
.field public final image:Landroid/graphics/Bitmap;

.field public final left:I

.field public final top:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;II)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->left:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->top:I

    return-void
.end method
