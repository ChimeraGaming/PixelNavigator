.class public final synthetic Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;->f$0:Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexView$caughtRefresh$1;->$r8$lambda$K3z4KtcPr4yrWeb0f25p-EREgYI(Lcom/chimeragaming/pixelnavigator/dex/NationalDexView;Lcom/chimeragaming/pixelnavigator/dex/NationalDexCaughtSnapshot;)V

    return-void
.end method
