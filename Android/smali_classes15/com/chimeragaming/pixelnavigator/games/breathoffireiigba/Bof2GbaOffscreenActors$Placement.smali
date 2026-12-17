.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;
.super Ljava/lang/Object;
.source "Bof2GbaOffscreenActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Placement"
.end annotation


# instance fields
.field final nativeVisible:Z

.field final order:I

.field final sprite:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

.field final worldX:F

.field final worldY:F


# direct methods
.method constructor <init>(IFFLcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;Z)V
    .locals 0

    .line 414
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 415
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->order:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->worldX:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->worldY:F

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->sprite:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    .line 416
    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Placement;->nativeVisible:Z

    .line 417
    return-void
.end method
