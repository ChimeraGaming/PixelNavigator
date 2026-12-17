.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;
.super Ljava/lang/Object;
.source "TreJohtoRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Medicine"
.end annotation


# instance fields
.field final amount:I

.field final effectCode:I

.field final kind:I

.field final name:Ljava/lang/String;

.field final pocket:I


# direct methods
.method constructor <init>(Ljava/lang/String;II)V
    .locals 6

    .line 60
    const/4 v4, 0x1

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;-><init>(Ljava/lang/String;IIII)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;IIII)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->amount:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->kind:I

    .line 63
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->pocket:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoRamActions$Medicine;->effectCode:I

    .line 64
    return-void
.end method
