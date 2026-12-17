.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:[B


# direct methods
.method public synthetic constructor <init>(J[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;->f$0:J

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;->f$1:[B

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 3

    .line 0
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;->f$0:J

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame$$ExternalSyntheticLambda0;->f$1:[B

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/UnboundMemoryFrame;->lambda$written$0(J[BLjava/util/Map$Entry;)Z

    move-result p1

    return p1
.end method
