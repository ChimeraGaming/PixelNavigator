.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;
.super Ljava/lang/Object;
.source "Bof3Pickups.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pickup"
.end annotation


# instance fields
.field public final height:F

.field public final slot:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(IFFF)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->x:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->y:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3Pickups$Pickup;->height:F

    return-void
.end method
