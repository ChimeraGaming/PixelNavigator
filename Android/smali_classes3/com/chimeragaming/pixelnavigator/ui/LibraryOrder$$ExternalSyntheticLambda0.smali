.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/lang/reflect/Method;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/reflect/Method;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;->f$1:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$$ExternalSyntheticLambda0;->f$1:Ljava/lang/reflect/Method;

    invoke-static {v0, v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->lambda$sortedGames$0(Landroid/content/Context;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
