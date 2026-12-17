.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->render(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionState;)Landroid/graphics/Bitmap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 MetroidFusionRoomRenderer.kt\ncom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer\n*L\n1#1,121:1\n65#2:122\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "a",
        "kotlin.jvm.PlatformType",
        "b",
        "compare",
        "(Ljava/lang/Object;Ljava/lang/Object;)I",
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1"
    }
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $reads$inlined:Ljava/util/Map;

.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;


# direct methods
.method public constructor <init>(Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;)V
    .locals 0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;->$reads$inlined:Ljava/util/Map;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 8
    .param p1, "a"    # Ljava/lang/Object;
    .param p2, "b"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    move-object v0, p2

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;

    .local v0, "it":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    const/4 v1, 0x0

    .line 122
    .local v1, "$i$a$-compareByDescending-MetroidFusionRoomRenderer$render$orderedLayers$1":I
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;->$reads$inlined:Ljava/util/Map;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->access$getCompanion$p()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    move-result-object v3

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerControl(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-eqz v2, :cond_0

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;

    invoke-static {v5, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->access$u16(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;[BI)I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    and-int/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    check-cast v2, Ljava/lang/Comparable;

    .line 121
    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    .end local v1    # "$i$a$-compareByDescending-MetroidFusionRoomRenderer$render$orderedLayers$1":I
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;

    .restart local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    const/4 v1, 0x0

    .line 122
    .restart local v1    # "$i$a$-compareByDescending-MetroidFusionRoomRenderer$render$orderedLayers$1":I
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;->$reads$inlined:Ljava/util/Map;

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->access$getCompanion$p()Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;

    move-result-object v6

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;->getIndex()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$Companion;->layerControl(I)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer$render$$inlined$compareByDescending$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;

    invoke-static {v6, v5, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;->access$u16(Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionRoomRenderer;[BI)I

    move-result v3

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    and-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    .line 121
    .end local v0    # "it":Lcom/chimeragaming/pixelnavigator/games/metroidfusion/MetroidFusionBackgroundLayer;
    .end local v1    # "$i$a$-compareByDescending-MetroidFusionRoomRenderer$render$orderedLayers$1":I
    invoke-static {v2, v3}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    return v0
.end method
