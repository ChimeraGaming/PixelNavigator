.class final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;
.super Ljava/lang/Object;
.source "ClassicMetroidState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field final head:I

.field final pieces:[[I

.field final radius:I


# direct methods
.method constructor <init>(II[[I)V
    .locals 0

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->head:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->radius:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->pieces:[[I

    return-void
.end method
