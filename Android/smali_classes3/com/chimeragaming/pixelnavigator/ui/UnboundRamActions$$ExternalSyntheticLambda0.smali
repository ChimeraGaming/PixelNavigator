.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;ILjava/util/Map;ILjava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$4:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$2:Ljava/util/Map;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$$ExternalSyntheticLambda0;->f$4:Ljava/util/Map;

    move-object v5, p1

    check-cast v5, Ljava/lang/Integer;

    move-object v6, p2

    check-cast v6, Ljava/lang/Integer;

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions;->lambda$apply$0(Lcom/chimeragaming/pixelnavigator/ui/UnboundRamActions$Change;ILjava/util/Map;ILjava/util/Map;Ljava/lang/Integer;Ljava/lang/Integer;)I

    move-result p1

    return p1
.end method
