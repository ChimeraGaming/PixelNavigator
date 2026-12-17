.class public final Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$thenBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->targets(Landroid/app/Activity;)Ljava/util/List;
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$thenBy$1\n+ 2 RetroArchLauncher.kt\ncom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,145:1\n74#2:146\n1#3:147\n*E\n"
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
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$thenBy$1"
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
.field final synthetic $this_thenBy:Ljava/util/Comparator;


# direct methods
.method public constructor <init>(Ljava/util/Comparator;)V
    .locals 0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$thenBy$1;->$this_thenBy:Ljava/util/Comparator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 7
    .param p1, "a"    # Ljava/lang/Object;
    .param p2, "b"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$targets$$inlined$thenBy$1;->$this_thenBy:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    .line 145
    .local v0, "previousCompare":I
    if-eqz v0, :cond_0

    move v1, v0

    goto :goto_1

    :cond_0
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    const/4 v2, 0x0

    .line 146
    .local v2, "$i$a$-thenBy-RetroArchLauncher$targets$3":I
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->access$getKNOWN_PACKAGES$p()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 147
    .local v3, "rank":I
    const/4 v4, 0x0

    .line 146
    .local v4, "$i$a$-let-RetroArchLauncher$targets$3$1":I
    const v5, 0x7fffffff

    if-gez v3, :cond_1

    move v3, v5

    .end local v3    # "rank":I
    .end local v4    # "$i$a$-let-RetroArchLauncher$targets$3$1":I
    :cond_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    .line 145
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v2    # "$i$a$-thenBy-RetroArchLauncher$targets$3":I
    move-object v1, p2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;

    .restart local v1    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    const/4 v2, 0x0

    .line 146
    .restart local v2    # "$i$a$-thenBy-RetroArchLauncher$targets$3":I
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher;->access$getKNOWN_PACKAGES$p()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 147
    .local v4, "rank":I
    const/4 v6, 0x0

    .line 146
    .local v6, "$i$a$-let-RetroArchLauncher$targets$3$1":I
    if-gez v4, :cond_2

    goto :goto_0

    :cond_2
    move v5, v4

    .end local v4    # "rank":I
    .end local v6    # "$i$a$-let-RetroArchLauncher$targets$3$1":I
    :goto_0
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    check-cast v4, Ljava/lang/Comparable;

    .line 145
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/emulation/RetroArchLauncher$Target;
    .end local v2    # "$i$a$-thenBy-RetroArchLauncher$targets$3":I
    invoke-static {v3, v4}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v1

    :goto_1
    return v1
.end method
