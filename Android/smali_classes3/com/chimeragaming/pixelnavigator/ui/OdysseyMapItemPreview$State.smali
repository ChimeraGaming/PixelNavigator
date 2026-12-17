.class final Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;
.super Ljava/lang/Object;
.source "OdysseyMapItemPreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field characters:Lorg/json/JSONObject;

.field downX:F

.field downY:F

.field expires:J

.field font:[B

.field final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field label:Landroid/graphics/Bitmap;

.field moved:Z

.field pressed:Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;

.field final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$Target;",
            ">;"
        }
    .end annotation
.end field

.field widths:[B


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->targets:Ljava/util/List;

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->icons:Ljava/util/Map;

    .line 40
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/OdysseyMapItemPreview$State;-><init>()V

    return-void
.end method
