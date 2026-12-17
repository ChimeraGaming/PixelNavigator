.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;
.super Ljava/lang/Object;
.source "Bof2GbaLiveAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Area"
.end annotation


# instance fields
.field baseX:I

.field baseY:I

.field calibrated:Z

.field grayscale:Z

.field final pages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Page;",
            ">;"
        }
    .end annotation
.end field

.field paletteKnown:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;->pages:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$1;)V
    .locals 0

    .line 76
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaLiveAtlas$Area;-><init>()V

    return-void
.end method
