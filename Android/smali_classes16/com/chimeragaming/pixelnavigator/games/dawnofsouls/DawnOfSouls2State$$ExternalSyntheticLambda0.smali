.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:[B

.field public final synthetic f$1:[I


# direct methods
.method public synthetic constructor <init>([B[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;->f$0:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;->f$1:[I

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;->f$0:[B

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State$$ExternalSyntheticLambda0;->f$1:[I

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    invoke-static {v0, v1, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSouls2State;->lambda$canvasRanks$0([B[ILjava/lang/Integer;Ljava/lang/Integer;)I

    move-result p1

    return p1
.end method
