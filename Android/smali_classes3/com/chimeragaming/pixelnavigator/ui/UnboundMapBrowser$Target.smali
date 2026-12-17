.class final Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;
.super Ljava/lang/Object;
.source "UnboundMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/RectF;

.field final destination:Ljava/lang/String;

.field final warp:I


# direct methods
.method constructor <init>(Landroid/graphics/RectF;Ljava/lang/String;I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->destination:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;->warp:I

    return-void
.end method
