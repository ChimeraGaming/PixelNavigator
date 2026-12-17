.class final Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;
.super Ljava/lang/Object;
.source "CrownMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Target"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/RectF;

.field final item:I

.field final map:Ljava/lang/String;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/graphics/RectF;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->bounds:Landroid/graphics/RectF;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->map:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->name:Ljava/lang/String;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;->item:I

    return-void
.end method
