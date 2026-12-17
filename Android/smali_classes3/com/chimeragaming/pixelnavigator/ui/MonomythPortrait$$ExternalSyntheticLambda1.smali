.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/MonomythRamData$Reader;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final read(JI)[B
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    invoke-static {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPortrait;->lambda$attachOpponent$1(Ljava/lang/Object;JI)[B

    move-result-object p1

    return-object p1
.end method
