.class public final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;
.super Ljava/lang/Object;
.source "ClassicMetroidState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final a:[I

.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final b:[I

.field public final cpu:[B

.field public final drawings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;",
            ">;"
        }
    .end annotation
.end field

.field public final palette:[B

.field public final region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

.field public final wram:[B

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;[B[B[B[I[IIILjava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;",
            "[B[B[B[I[III",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Actor;",
            ">;)V"
        }
    .end annotation

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->region:Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->cpu:[B

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->wram:[B

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->palette:[B

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->a:[I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->b:[I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->x:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->y:I

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->drawings:Ljava/util/List;

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Snapshot;->actors:Ljava/util/List;

    return-void
.end method
