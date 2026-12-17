.class final Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;
.super Ljava/lang/Object;
.source "MapItemTapLabels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field characters:Lorg/json/JSONObject;

.field downX:F

.field downY:F

.field expires:J

.field font:[B

.field items:Lorg/json/JSONObject;

.field label:Landroid/graphics/Bitmap;

.field final mapBounds:Landroid/graphics/Rect;

.field moved:Z

.field final pictures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field target:Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;

.field final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$Target;",
            ">;"
        }
    .end annotation
.end field

.field widths:[B


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->targets:Ljava/util/List;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->pictures:Ljava/util/Map;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;->mapBounds:Landroid/graphics/Rect;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$1;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels$State;-><init>()V

    return-void
.end method
