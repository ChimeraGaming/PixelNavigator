.class public final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;
.super Ljava/lang/Object;
.source "ClassicMetroidState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final hp:I

.field public final item:Z

.field public final max:I

.field public final radius:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIIZ)V
    .locals 0

    .line 207
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->radius:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->hp:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->max:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;->item:Z

    return-void
.end method
