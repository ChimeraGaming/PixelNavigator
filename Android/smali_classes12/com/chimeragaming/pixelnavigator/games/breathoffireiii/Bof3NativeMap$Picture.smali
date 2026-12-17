.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;
.super Ljava/lang/Object;
.source "Bof3NativeMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Picture"
.end annotation


# instance fields
.field area:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Area;

.field image:Landroid/graphics/Bitmap;

.field layers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Layer;",
            ">;"
        }
    .end annotation
.end field

.field margin:F

.field minX:F

.field minY:F

.field rendered:Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Geometry$Rendered;

.field room:I

.field scale:F


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;->layers:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$1;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3NativeMap$Picture;-><init>()V

    return-void
.end method
