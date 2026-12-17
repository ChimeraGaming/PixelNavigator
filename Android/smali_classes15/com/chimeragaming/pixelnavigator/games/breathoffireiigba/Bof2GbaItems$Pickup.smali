.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;
.super Ljava/lang/Object;
.source "Bof2GbaItems.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pickup"
.end annotation


# instance fields
.field final flagIndex:I

.field final itemId:I

.field final name:Ljava/lang/String;

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFIILjava/lang/String;)V
    .locals 0

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->y:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->itemId:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->flagIndex:I

    .line 111
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaItems$Pickup;->name:Ljava/lang/String;

    .line 112
    return-void
.end method
