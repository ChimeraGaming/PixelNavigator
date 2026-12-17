.class final Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;
.super Ljava/lang/Object;
.source "GenericMapItemPreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final bounds:Landroid/graphics/Rect;

.field downX:F

.field downY:F

.field expires:J

.field gameId:Ljava/lang/String;

.field iconIds:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field label:Landroid/graphics/Bitmap;

.field moved:Z

.field pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

.field shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

.field final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->targets:Ljava/util/List;

    .line 34
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$1;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;-><init>()V

    return-void
.end method
