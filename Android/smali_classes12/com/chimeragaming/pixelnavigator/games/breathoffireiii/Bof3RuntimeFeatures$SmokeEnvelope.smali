.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;
.super Ljava/lang/Object;
.source "Bof3RuntimeFeatures.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SmokeEnvelope"
.end annotation


# instance fields
.field final bounds:[F

.field final camera:[F


# direct methods
.method constructor <init>([F[F)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;->camera:[F

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3RuntimeFeatures$SmokeEnvelope;->bounds:[F

    return-void
.end method
