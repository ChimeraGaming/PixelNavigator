.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;
.super Ljava/lang/Object;
.source "Bof3FieldState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final actors:[B

.field public final area:I

.field final bankHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field public camera:[B

.field public clock:I

.field public final entry:I

.field public final flags:[B

.field public geometryToggle:I

.field public geometryValue:I

.field public final objects:[B

.field public final phase:I

.field public randomSeed:I

.field public randomValid:Z


# direct methods
.method constructor <init>(II[B[BI[B)V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->bankHeaders:Ljava/util/Map;

    .line 71
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->area:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->entry:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->objects:[B

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->flags:[B

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->phase:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiii/Bof3FieldState$Frame;->actors:[B

    return-void
.end method
