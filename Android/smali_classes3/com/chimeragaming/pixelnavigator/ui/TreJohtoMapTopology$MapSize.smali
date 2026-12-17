.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;
.super Ljava/lang/Object;
.source "TreJohtoMapTopology.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MapSize"
.end annotation


# instance fields
.field final height:I

.field final width:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;->width:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;->height:I

    return-void
.end method
