.class final Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;
.super Ljava/lang/Object;
.source "MegaManBn4RedSunTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Update"
.end annotation


# instance fields
.field final map:Landroid/graphics/Bitmap;

.field final name:Ljava/lang/String;

.field final scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .locals 0

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Scene;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn4/MegaManBn4RedSunTrackingView$Update;->name:Ljava/lang/String;

    return-void
.end method
