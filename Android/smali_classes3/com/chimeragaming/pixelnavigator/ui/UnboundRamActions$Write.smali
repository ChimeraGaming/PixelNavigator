.class final Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;
.super Ljava/lang/Object;
.source "UnboundRamActions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Write"
.end annotation


# instance fields
.field final after:[B

.field final at:J

.field final before:[B


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;II)V
    .locals 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->at:J

    int-to-long v2, p2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->at:J

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->before:[B

    invoke-static {v0, p2, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->before:[B

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;->after:[B

    invoke-static {p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Write;->after:[B

    return-void
.end method
